import fs from 'node:fs'
import path from 'node:path'
import { compiledRoot, COMPILED } from '../derived-cache/access'
import { loadStore } from '../derived-cache/entries'

import { formalizedRepos } from './formalized'

export interface ProjectSummary {
  /** Server-side home of this compiled network. Never accepted from a request. */
  path: string
  name: string
  /** A narrative's own title, else the first doc's `# ` heading, else the folder. */
  title: string
  docs: number
  atoms: number
  edges: number
  /** Present when the project is a published narrative rather than a store. */
  date?: string
  lead?: string
  /** Free-form tags — the only classification the site has. */
  tags: string[]
  /** When the vault last changed it, from its own git history. */
  updated?: string
  /** Every revision, oldest first: the submission history, from the same place. */
  versions: { date: string; sha: string }[]
  /** `owner/name` on GitHub — only for a public vault, so the link resolves. */
  repo?: string
  /** The network this one was forked from, when it was. */
  upstream?: string
  /** Whether the upstream owner has confirmed it. Only meaningful with `upstream`. */
  verified?: boolean
  /** The statements this piece shows, by hash. */
  cites: string[]
  /** `mathematics` for an exposition, `notes` for a single shorter piece. */
  kind?: string
  /** Repository-declared authors; empty when no source identifies one. */
  authors: string[]
  /** Distinguishes declared authors from a repository-owner fallback. */
  authorsFrom?: 'the network' | 'CITATION.cff' | 'repository'
  /** GitHub handles parallel to `authors`; null for names without handles. */
  authorHandles: (string | null)[]
  /** Optional collection identity and chapter order. */
  collection?: string
  chapter?: number
  collectionTitle?: string
}


const titleCase = (s: string) =>
  s.split(/[-_]/).map((w) => w.charAt(0).toUpperCase() + w.slice(1)).join(' ')

/** First `# ` heading of an mdx file, else ''. */
function mdxTitle(filePath: string): string {
  try {
    for (const raw of fs.readFileSync(filePath, 'utf8').split('\n')) {
      const line = raw.trim()
      if (line.startsWith('# ')) return line.slice(2).trim()
      if (line && !line.startsWith('---')) break
    }
  } catch { /* unreadable — fall back to the folder name */ }
  return ''
}

/** Stores physically present under `.compiled/` with an `.astrolabe/` directory. */
export function listProjects(root = COMPILED): ProjectSummary[] {
  const dir = compiledRoot(root)
  if (!fs.existsSync(dir)) return []

  const out: ProjectSummary[] = []
  for (const name of fs.readdirSync(dir).sort()) {
    const base = path.join(dir, name, '.astrolabe')
    if (!fs.existsSync(base)) continue

    const docsDir = path.join(base, 'docs')
    const docFiles = fs.existsSync(docsDir)
      ? fs.readdirSync(docsDir).filter((n) => n.endsWith('.mdx') || n.endsWith('.md')).sort()
      : []

    let atoms = 0, edges = 0
    try {
      for (const e of Object.values(loadStore(path.join(root, name)))) {
        if (e.ref.length === 1) atoms++
        else edges++
      }
    } catch { /* a malformed store still deserves a row */ }

    // Only compiled narratives carry topic metadata.
    let meta: {
      title?: string; date?: string; lead?: string; tags?: string[]; sections?: number
      updated?: string; cites?: string[]; authors?: string[]; kind?: string
      versions?: { date: string; sha: string }[]
      repo?: string
      upstream?: string
      verified?: boolean
      authorsFrom?: 'the network' | 'CITATION.cff' | 'repository'
      authorHandles?: (string | null)[]
      collection?: string; chapter?: number; collectionTitle?: string
    } = {}
    try {
      meta = JSON.parse(fs.readFileSync(path.join(base, 'topic.json'), 'utf8'))
    } catch { /* not a narrative */ }

    out.push({
      path: path.join(dir, name),
      name,
      title: meta.title
        || (docFiles.length && mdxTitle(path.join(docsDir, docFiles[0])))
        || titleCase(name),
      docs: meta.kind === 'notebook' ? (meta.sections ?? 0) : docFiles.length,
      atoms,
      edges,
      date: meta.date ?? undefined,
      lead: meta.lead ?? undefined,
      tags: meta.tags ?? [],
      updated: meta.updated ?? undefined,
      versions: meta.versions ?? [],
      repo: meta.repo ?? undefined,
      upstream: meta.upstream ?? undefined,
      verified: meta.verified ?? undefined,
      cites: meta.cites ?? [],
      authors: meta.authors ?? [],
      authorsFrom: meta.authorsFrom ?? undefined,
      authorHandles: meta.authorHandles ?? [],
      kind: meta.kind ?? undefined,
      collection: meta.collection ?? undefined,
      chapter: meta.chapter ?? undefined,
      collectionTitle: meta.collectionTitle ?? undefined,
    })
  }
  return out
}

/** Published non-Lean narratives, newest first; undated pieces sort last. */
export function listWriting(root = COMPILED): ProjectSummary[] {
  const formal = formalizedRepos(root)
  return listPieces(root).filter((p) => !(p.repo && formal.has(p.repo)))
}

/** Every readable narrative, including those listed under Formalized. */
export function listPieces(root = COMPILED): ProjectSummary[] {
  return listProjects(root)
    .filter((p) => p.lead !== undefined)
    .sort((a, b) => submittedOn(b).localeCompare(submittedOn(a)) || a.title.localeCompare(b.title))
}

/** Resolve one published narrative without loading its documents or entries. */
export function findPiece(slug: string, root = COMPILED): ProjectSummary | null {
  return listPieces(root).find((piece) => piece.name === slug) ?? null
}

/**
 * Date of the served submission version, falling back to the author's date for
 * stores compiled outside the submission path.
 */
export function submittedOn(p: { versions: { date: string }[]; date?: string | null }): string {
  return p.versions.at(-1)?.date ?? p.date ?? ''
}
