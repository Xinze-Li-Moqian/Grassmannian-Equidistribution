import fs from 'node:fs'
import path from 'node:path'
import type { Network, NodeData, NodeIndexEntry, Section } from '@/lib/types'

/** The one network this repository holds, compiled by `npm run network`. */
export const TOPIC = 'grassmannian-equidistribution'
const FILE = path.join(process.cwd(), '.compiled', TOPIC, 'network.json')

let cache: { mtime: number; network: Network } | null = null

/** Read the compiled network; re-read only when the file changes. */
export function loadNetwork(): Network {
  const mtime = fs.statSync(FILE).mtimeMs
  if (!cache || cache.mtime !== mtime) cache = { mtime, network: JSON.parse(fs.readFileSync(FILE, 'utf8')) }
  return cache.network
}

export function findSection(network: Network, id: string): Section | undefined {
  return network.sections.find((s) => s.id === id)
}

/** The nodes a section shows in its text, in full: those placed there, and the targets of its proofs. */
export function nodesOf(network: Network, section: Section): Record<string, NodeData> {
  const out: Record<string, NodeData> = {}
  for (const b of section.blocks) {
    if (b.t === 'node') out[b.id] = network.nodes[b.id]
    if (b.t === 'proof') out[b.of] = network.nodes[b.of]
  }
  return out
}

/** A small entry per node, enough for links, badges and the table of contents. */
export function nodeIndex(network: Network): Record<string, NodeIndexEntry> {
  const out: Record<string, NodeIndexEntry> = {}
  for (const n of Object.values(network.nodes)) {
    out[n.id] = { id: n.id, kind: n.kind, section: n.section, plain: n.plain, status: n.audit.status }
  }
  return out
}
