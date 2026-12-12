import type { GraphDocument, GraphEdge, GraphNode } from '@clok/astrolabe'
import type { ProjectFacts } from '@/projects/facts'

const ANALYSIS_GROUPS = ['tex', 'lean'] as const

function parseRecord(raw: string): Record<string, unknown> | null {
  try {
    const parsed: unknown = JSON.parse(raw)
    return parsed && typeof parsed === 'object' && !Array.isArray(parsed)
      ? parsed as Record<string, unknown>
      : null
  } catch {
    return null
  }
}

function stringField(record: Record<string, unknown>, field: string): string {
  const value = record[field]
  return typeof value === 'string' ? value : ''
}

function labelFor(title: string, category: string): string {
  if (title) return title
  return category ? category.charAt(0).toUpperCase() + category.slice(1) : 'Entry'
}

function graphStatus(state: string): string | undefined {
  if (state === 'proven') return 'positive'
  if (state === 'sorry') return 'warning'
  if (state === 'error') return 'negative'
  return undefined
}

/** Preserve the project's source-filter semantics before adapting its records. */
function filterBySource(facts: ProjectFacts, source: string): ProjectFacts {
  const keep = new Set<string>()
  for (const [id, entry] of Object.entries(facts)) {
    if (
      entry.ref.length === 1
      && entry.ref[0] === id
      && stringField(parseRecord(entry.record) ?? {}, 'source') === source
    ) keep.add(id)
  }

  const filtered: Record<string, ProjectFacts[string]> = {}
  for (const [id, entry] of Object.entries(facts)) {
    if (entry.ref.length === 1 && keep.has(id)) filtered[id] = entry
    else if (
      entry.ref.length === 2
      && keep.has(entry.ref[0])
      && keep.has(entry.ref[1])
    ) filtered[id] = entry
  }
  return filtered
}

/** Convert project records into the graph capability's standard input document. */
export function projectToGraphDocument(
  facts: ProjectFacts,
  options: { source?: string } = {},
): GraphDocument {
  const selected = options.source && options.source !== 'all'
    ? filterBySource(facts, options.source)
    : facts
  const nodes: GraphNode[] = []
  const nodeById = new Map<string, GraphNode>()

  for (const [id, entry] of Object.entries(selected)) {
    if (entry.ref.length !== 1 || entry.ref[0] !== id) continue
    const record = parseRecord(entry.record) ?? {}
    const category = stringField(record, 'sort')
    const group = stringField(record, 'source')
    const status = graphStatus(stringField(record, 'state'))
    const node: GraphNode = {
      id,
      label: labelFor(stringField(record, 'title'), category),
      attributes: {
        category,
        group,
        ...(status ? { status } : {}),
      },
      ...(ANALYSIS_GROUPS.includes(group as typeof ANALYSIS_GROUPS[number])
        ? { analysisGroup: group }
        : {}),
    }
    nodes.push(node)
    nodeById.set(id, node)
  }

  const edges: GraphEdge[] = []
  for (const entry of Object.values(selected)) {
    if (entry.ref.length < 2) continue
    const source = entry.ref[0]
    const category = stringField(parseRecord(entry.record) ?? {}, 'sort')
    const higherOrder = entry.ref.length > 2
    const secondary = category.endsWith(', proof)')
    const relationGroups = entry.ref.map((id) => nodeById.get(id)?.analysisGroup)
    const firstGroup = relationGroups[0]
    const analysisGroup = firstGroup && relationGroups.every((group) => group === firstGroup)
      ? firstGroup
      : null
    for (const target of entry.ref.slice(1)) {
      if (!nodeById.has(source) || !nodeById.has(target)) continue
      edges.push({
        id: `${source}:${target}:${edges.length}`,
        source,
        target,
        analysisGroup,
        attributes: {
          ...(higherOrder ? { higherOrder: true } : {}),
          ...(secondary ? { secondary: true } : {}),
        },
      })
    }
  }

  return { nodes, edges, analysisGroups: ANALYSIS_GROUPS }
}
