import { COMPILED } from '../derived-cache/access'
/**
 * Formalizations derived exclusively from submitted Lake repositories. Counts
 * and topic metadata come from the same pinned commit as the compiled network.
 */
import fs from 'node:fs'
import path from 'node:path'

export interface FormalLibrary {
  name: string
  /** One line: what it contains, not what it aspires to. */
  blurb: string
  url: string
  /** Counted in the repository named, on `counted`. */
  files: number
  declarations?: number
  sorries: number
  counted: string
  /** Edges between declarations, and how they were arrived at. */
  edges?: number
  /** Dependency source: compiler-resolved `.ilean` data or parsed source text. */
  edgesFrom?: 'ilean' | 'source'
  /** The pre-formalization network this one came from, if there is one. */
  network?: string
  /** Read from that network, so the two halves credit the same people. */
  authors: string[]
  tags: string[]
  date: string | null
  sections: number
  statements: number
  /** Submission history, so the listing can date the entry by when it arrived. */
  versions: { date: string; sha: string }[]
}

/** What the prebuild counted, keyed by repository. */
interface Counts {
  repo: string
  files: number
  declarations: number
  sorries: number
  counted: string
  edges?: number
  edgesFrom?: 'ilean' | 'source'
  sha?: string
}

function readCounts(root: string): Counts[] {
  try {
    const raw = fs.readFileSync(path.join(root, 'formalized.json'), 'utf8')
    return Object.values(JSON.parse(raw) as Record<string, Counts>)
  } catch {
    // No manifest is the ordinary state of a deployment that carries no Lean
    // project, and of every dev checkout before its first prebuild.
    return []
  }
}

interface Topic {
  name: string
  title: string
  lead: string
  repo: string
  authors: string[]
  tags: string[]
  date: string | null
  sections: number
  cites: number
  versions: { date: string; sha: string }[]
}

/** Published topic metadata produced by each repository. */
function readTopics(root: string): Topic[] {
  const out: Topic[] = []
  let entries: string[]
  try {
    entries = fs.readdirSync(root)
  } catch {
    return []
  }
  for (const name of entries) {
    try {
      const t = JSON.parse(fs.readFileSync(path.join(root, name, '.astrolabe', 'topic.json'), 'utf8'))
      if (t?.repo) out.push({
        name: t.name ?? name,
        title: t.title ?? name,
        lead: t.lead ?? '',
        repo: t.repo,
        authors: Array.isArray(t.authors) ? t.authors.map(String) : [],
        tags: Array.isArray(t.tags) ? t.tags.map(String) : [],
        date: t.date ?? null,
        sections: Number(t.sections) || 0,
        cites: Array.isArray(t.cites) ? t.cites.length : 0,
        versions: Array.isArray(t.versions) ? t.versions : [],
      })
    } catch {
      // Not every directory under .compiled/ is a topic.
    }
  }
  return out
}

/** Repositories classified as formalizations by the prebuild manifest. */
export function formalizedRepos(root = COMPILED): Set<string> {
  // Re-resolving an absolute root against cwd would silently disable filtering.
  const dir = path.isAbsolute(root) ? root : path.join(process.cwd(), root)
  return new Set(readCounts(dir).map((c) => c.repo).filter(Boolean))
}

/** Formalizations present in this deployment; missing topic prose is not invented. */
export function formalizedLibraries(): FormalLibrary[] {
  const root = path.join(process.cwd(), COMPILED)
  const topics = readTopics(root)

  return readCounts(root).map((c) => {
    const topic = topics.find((t) => t.repo === c.repo)
    return {
      name: topic?.title ?? c.repo.split('/').pop() ?? c.repo,
      blurb: topic?.lead ?? '',
      url: `https://github.com/${c.repo}`,
      files: c.files,
      declarations: c.declarations,
      sorries: c.sorries,
      counted: c.counted,
      ...(c.edges !== undefined ? { edges: c.edges } : {}),
      ...(c.edgesFrom ? { edgesFrom: c.edgesFrom } : {}),
      authors: topic?.authors ?? [],
      tags: topic?.tags ?? [],
      date: topic?.date ?? null,
      sections: topic?.sections ?? 0,
      statements: topic?.cites ?? 0,
      versions: topic?.versions ?? [],
      ...(topic ? { network: topic.name } : {}),
    }
  })
}
