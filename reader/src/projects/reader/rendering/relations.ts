export interface EdgeInfo {
  edgeHash: string
  /** Current records use `rel`; legacy records stored their label in `sort`. */
  relation: string
  targetId: string
  targetTitle: string
  targetSource: string
  targetCategory: string
  ref: string[]
}

export function relationFromRecord(record: Record<string, unknown> | null): string {
  if (!record) return 'related'
  const relation = typeof record.rel === 'string' ? record.rel.trim() : ''
  if (relation) return relation
  const legacySort = typeof record.sort === 'string' ? record.sort.trim() : ''
  return legacySort || 'related'
}
