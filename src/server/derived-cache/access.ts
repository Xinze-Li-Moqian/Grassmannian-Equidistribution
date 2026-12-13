import fs from 'node:fs'
import path from 'node:path'

/** Where the prebuild writes what it compiled. Not source, and named so. */
export const COMPILED = '.compiled'

/** An explicit server-side compiled root, absolute for safe path joining. */
export function compiledRoot(root = COMPILED): string {
  return path.isAbsolute(root) ? root : path.join(process.cwd(), root)
}

/**
 * Compiled graph partitions: authored vault data, Lean declarations, and
 * `formalizes` joins. Directory membership is the ownership source of truth.
 */
const HALVES = ['vault', 'lean', 'join'] as const

/** Where a compiled network keeps its entries, in reading order. */
export function entryDirs(home: string): string[] {
  return HALVES.flatMap((h) => [path.join(home, h, 'atoms'), path.join(home, h, 'edges')])
}

/** Networks with a compiled topic manifest; scratch directories are excluded. */
export function networkHomes(root = COMPILED): string[] {
  const base = compiledRoot(root)
  let names: string[]
  try { names = fs.readdirSync(base).sort() } catch { return [] }
  return names
    .map((n) => path.join(base, n))
    .filter((d) => fs.existsSync(path.join(d, '.astrolabe', 'topic.json')))
}

/**
 * Resolve one safe path segment to a published network. Request handlers must
 * not pass caller-supplied filesystem paths or expose manifest-less scratch data.
 */
export function publishedNetworkHome(name: string, root = COMPILED): string | null {
  if (!name || name === '.' || name === '..' || name.startsWith('.') || /[\\/]/.test(name)) return null
  const home = path.join(compiledRoot(root), name)
  try {
    return fs.statSync(home).isDirectory()
      && fs.statSync(path.join(home, '.astrolabe', 'topic.json')).isFile()
      ? home
      : null
  } catch {
    return null
  }
}
