// Read-only Markdown store reader. Parsing stays byte-compatible with the
// original implementation so content hashes remain stable. Supports legacy
// self-contained stores and compiled vault/Lean/join partitions.
import fs from 'node:fs'
import path from 'node:path'
import { parse as parseYaml } from 'yaml'
import { entryDirs } from './access'
import type { ProjectEntry, ProjectFacts } from '@/projects/facts'

interface CachedStore {
  readonly version: string
  readonly facts: ProjectFacts
}

const storeCache = new Map<string, CachedStore>()

/**
 * Written atomically by build-stores only after every compiled network is
 * complete. Its absence is intentional while a dev/prebuild is rewriting the
 * projection, so an incomplete read can be returned but never memoized.
 */
function factsVersion(projectDir: string): string | null {
  try {
    const version = fs.readFileSync(
      path.join(projectDir, '.astrolabe', 'facts-version'),
      'utf8',
    ).trim()
    return version || null
  } catch {
    return null
  }
}

function nodeDirs(projectDir: string): string[] {
  // Internal path only; request handlers resolve names with publishedNetworkHome.
  const root = path.isAbsolute(projectDir) ? projectDir : path.join(process.cwd(), projectDir)
  const base = path.join(root, '.astrolabe')
  const legacy = [path.join(base, 'atoms'), path.join(base, 'edges'), path.join(base, 'nodes')]
  if (fs.existsSync(path.join(base, 'atoms'))) return legacy // hand-made project
  return [...entryDirs(root), ...legacy]
}

/** Inverse of the original _record_to_md: md text → (ref, canonical record JSON). */
function mdToEntry(text: string): ProjectEntry {
  let front: any = {}
  let body = text
  if (text.startsWith('---\n')) {
    const idx = text.indexOf('\n---\n', 3)
    if (idx !== -1) {
      // Never coerce hashes such as `33454896e057` into scientific notation.
      front = parseYaml(text.slice(4, idx + 1), { schema: 'failsafe' }) || {}
      body = text.slice(idx + 5)
    }
  }
  const ref: string[] = front.ref ?? []
  let rec: Record<string, unknown>
  if (front.record && typeof front.record === 'object') {
    // Canonical nested format; expose prose as `notes` for existing renderers.
    rec = { ...front.record }
    if (rec.notes == null) {
      const c = rec.content as any
      if (typeof c === 'string') rec.notes = c
      else if (c && typeof c === 'object') {
        rec.notes = (c.title
          ? `${c.author ? c.author + '. ' : ''}${c.title}.${c.year ? ' ' + c.year + '.' : ''}`
          : '').trim()
      }
    }
  } else {
    // Legacy flat format: record fields sit at top level, prose in the body.
    rec = { ...front }
    delete rec.ref
    if (body !== '') rec.notes = body
  }
  return { ref, record: JSON.stringify(rec) }
}

function readStore(projectDir: string): { facts: ProjectFacts; complete: boolean } {
  const data: Record<string, ProjectEntry> = {}
  let complete = true
  for (const dir of nodeDirs(projectDir)) {
    if (!fs.existsSync(dir)) continue
    for (const f of fs.readdirSync(dir).sort()) {
      if (!f.endsWith('.md')) continue
      try {
        data[f.slice(0, -3)] = mdToEntry(fs.readFileSync(path.join(dir, f), 'utf8'))
      } catch {
        // Preserve the reader's tolerant output, but do not make a transient
        // unreadable/half-written file the cached answer for this version.
        complete = false
      }
    }
  }
  return { facts: data, complete }
}

/** Load entries owned by this network's directories. */
export function loadStore(projectDir: string): ProjectFacts {
  const root = path.resolve(projectDir)
  const versionBefore = factsVersion(root)
  const cached = storeCache.get(root)
  if (versionBefore && cached?.version === versionBefore) return cached.facts

  // A missing or changed marker means a rebuild may be in flight. Discard the
  // old generation immediately and keep this read request-local.
  storeCache.delete(root)
  const { facts, complete } = readStore(root)
  const versionAfter = factsVersion(root)
  if (complete && versionBefore && versionBefore === versionAfter) {
    storeCache.set(root, { version: versionBefore, facts })
  }
  return facts
}
