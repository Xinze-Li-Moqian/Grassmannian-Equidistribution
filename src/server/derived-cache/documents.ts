import fs from 'node:fs'
import path from 'node:path'

export interface ProjectDocument {
  name: string
  path: string
  title: string
}

function documentTitle(filePath: string): string {
  try {
    for (const raw of fs.readFileSync(filePath, 'utf8').split('\n')) {
      const line = raw.trim()
      if (line.startsWith('# ')) return line.slice(2).trim()
      if (line && !line.startsWith('---')) break
    }
  } catch { /* use the filename */ }
  return path.basename(filePath).replace(/\.[^.]+$/, '')
}

export function listDocuments(projectHome: string): ProjectDocument[] {
  const root = path.join(projectHome, '.astrolabe', 'docs')
  if (!fs.existsSync(root)) return []
  return fs.readdirSync(root)
    .filter((name) => name.endsWith('.mdx') || name.endsWith('.md'))
    .sort()
    .flatMap((name) => {
      const filePath = path.join(root, name)
      return fs.statSync(filePath).isFile()
        ? [{ name, path: name, title: documentTitle(filePath) }]
        : []
    })
}

export type ReadDocumentResult =
  | { ok: true; content: string; name: string }
  | { ok: false; reason: 'denied' | 'missing' }

export function readDocument(projectHome: string, name: string): ReadDocumentResult {
  const root = path.resolve(projectHome, '.astrolabe', 'docs')
  const filePath = path.resolve(root, name)
  if (!filePath.startsWith(root + path.sep)) return { ok: false, reason: 'denied' }
  if (!fs.existsSync(filePath) || !fs.statSync(filePath).isFile()) {
    return { ok: false, reason: 'missing' }
  }
  return {
    ok: true,
    content: fs.readFileSync(filePath, 'utf8'),
    name: path.basename(filePath),
  }
}
