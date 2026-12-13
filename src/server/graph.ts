import type { GraphColorLegend, GraphDocument, GraphPresentation, GraphPresentationNode } from '@clok/astrolabe'
import { getCategoryColor } from '@clok/astrolabe/colors'
import { buildGraphPresentation } from '@clok/astrolabe/presentation'
import { KIND_WORD } from '@/lib/audit'
import type { Kind, Network, NodeData } from '@/lib/types'

export const COLORS = ['audit', 'kind', 'section', 'importance', 'community'] as const
export const SIZES = ['uniform', 'importance', 'degree', 'in-degree'] as const
export const CLUSTERS = ['none', 'louvain', 'sort'] as const
export type GraphColor = (typeof COLORS)[number]

/** Colours of the audit view, chosen for the graph's dark canvas (contrast at least 3 against it). */
const AUDIT = {
  VERIFIED: '#4cc38a',
  GAP: '#f5a524',
  ERROR: '#f26b6b',
  'NOT CHECKED': '#86a9d9',
  none: '#7c7c88',
  finding: '#d68fd0',
  repair: '#a78bfa',
  added: '#5fbfb4',
  pending: '#e0b45a',
} as const

function graphLabel(n: NodeData): string {
  return n.plain.split(' — ')[0]
}

/** Every node, and every edge: what a statement names, what a proof uses, a quotation's source, where the audit read it. */
export function graphDocument(network: Network): GraphDocument {
  const nodes = Object.values(network.nodes)
  return {
    nodes: nodes.map((n) => ({ id: n.id, label: graphLabel(n), attributes: { category: n.kind, group: n.section } })),
    edges: nodes.flatMap((n) => [...new Set([...n.about, ...n.uses, ...(n.work ? [n.work] : []), ...n.readAt.map((r) => r.id)])]
      .map((t) => ({ id: `${n.id}>${t}`, source: n.id, target: t }))),
  }
}

function auditMark(n: NodeData): Partial<GraphPresentationNode> {
  const s = n.audit.status
  if (n.kind === 'finding') {
    const tone = n.cls === 'gap' ? AUDIT.GAP : n.cls === 'error' ? AUDIT.ERROR : undefined
    return { color: AUDIT.finding, ...(tone ? { ringColor: tone, ringStyle: 'double', statusLabel: `finding (${n.cls})` } : { statusLabel: 'finding' }) }
  }
  if (n.kind === 'repair') return { color: AUDIT.repair, outline: 'dashed', statusLabel: `repair item: ${n.audit.repair?.state ?? ''}` }
  if (n.kind === 'example' || (n.kind === 'work' && n.source !== 'draft')) {
    return { color: AUDIT.added, outline: 'dashed', statusLabel: n.source === 'repair' ? 'source read for a repair' : 'added by the audit' }
  }
  if (n.source === 'repair') {
    const v = n.audit.reaudit?.after ?? null
    return { color: v ? AUDIT[v] : AUDIT.pending, outline: 'dashed', statusLabel: `added by a repair: ${v ? `re-audit ${v}` : 'awaiting re-audit'}` }
  }
  if (!s) return { color: AUDIT.none, statusLabel: 'no ledger entry' }
  const loud = s === 'GAP' || s === 'ERROR'
  return { color: AUDIT[s], statusLabel: s, ...(loud ? { ringColor: AUDIT[s], ringStyle: 'double' as const } : {}) }
}

const AUDIT_LEGEND: GraphColorLegend = {
  kind: 'categorical',
  title: 'Audit status',
  items: [
    { color: AUDIT.VERIFIED, label: 'VERIFIED' },
    { color: AUDIT.GAP, label: 'GAP (double ring)' },
    { color: AUDIT.ERROR, label: 'ERROR (double ring)' },
    { color: AUDIT['NOT CHECKED'], label: 'NOT CHECKED' },
    { color: AUDIT.none, label: 'no ledger entry' },
    { color: AUDIT.finding, label: 'finding of the audit' },
    { color: AUDIT.repair, label: 'repair item (dashed)' },
    { color: AUDIT.pending, label: 'added by a repair, re-audit pending (dashed)' },
    { color: AUDIT.added, label: 'example or source (dashed)' },
  ],
}

/** The presentation for the chosen encodings; the audit, kind and section colourings are this reader's own. */
export function graphPresentation(network: Network, choice: { color: GraphColor; size: (typeof SIZES)[number]; cluster: (typeof CLUSTERS)[number] }): GraphPresentation {
  const doc = graphDocument(network)
  const base = buildGraphPresentation(doc, {
    color: choice.color === 'importance' ? 'importance' : choice.color === 'community' ? 'community' : 'sort',
    size: choice.size,
    cluster: choice.cluster,
  })
  if (choice.color === 'importance' || choice.color === 'community') return base
  if (choice.color === 'audit') {
    return { ...base, nodes: base.nodes.map((m) => ({ ...m, ...auditMark(network.nodes[m.id]) })), colorLegend: AUDIT_LEGEND }
  }
  const keyOf = (n: NodeData) => (choice.color === 'kind' ? n.kind : n.section)
  const title = (key: string) => (choice.color === 'kind'
    ? KIND_WORD[key as Kind]
    : network.sections.find((s) => s.id === key)?.title ?? key)
  const keys = [...new Set(Object.values(network.nodes).map(keyOf))]
  return {
    ...base,
    nodes: base.nodes.map((m) => ({ ...m, color: getCategoryColor(keyOf(network.nodes[m.id])) })),
    colorLegend: { kind: 'categorical', title: choice.color === 'kind' ? 'Kind' : 'Section', items: keys.map((k) => ({ color: getCategoryColor(k), label: title(k) })) },
  }
}
