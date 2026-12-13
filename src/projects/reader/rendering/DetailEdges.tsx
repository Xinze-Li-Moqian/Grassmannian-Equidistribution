'use client'

import { useId, useState } from 'react'
import { useSelectionStore } from '@/projects/reader/state/selection'
import type { EdgeInfo } from './relations'
import { useLeanIndex } from './lean-index'
import { InlineMath } from '@/projects/reader/mdx/InlineMath'
import { useProjectId } from '@/projects/context'
import { READER_UI_COLORS } from './entry-colors'
import { useReaderObjectAppearance } from './use-entry-appearance'

const PREVIEW_LIMIT = 4

/** Reader-owned relation summary; graph display settings never filter it. */
export function DetailEdges({ entryId }: { entryId: string }) {
    const selectObj = useSelectionStore(s => s.select)
    const network = useProjectId()
    const headingId = useId()

    // One project index serves every selection in the detail pane.
    const index = useLeanIndex(entryId ? network : '')
    const isAtom = !!index?.atoms.has(entryId)
    const mySource = index?.atoms.get(entryId)?.source || ''
    const edges = index && isAtom
        ? { outgoing: index.edgesOut.get(entryId) ?? [], incoming: index.edgesIn.get(entryId) ?? [] }
        : null

    if (!edges) return null
    const total = edges.outgoing.length + edges.incoming.length
    if (total === 0) return null

    const outByRelation = groupBy(edges.outgoing, edge => edge.relation)
    const inByRelation = groupBy(edges.incoming, edge => edge.relation)

    return (
        <section aria-labelledby={headingId} className="mt-4 border-t border-white/10 pt-3">
            <div className="mb-2 flex min-h-8 items-center justify-between gap-3">
                <h3 id={headingId} className="text-sm font-semibold" style={{ color: READER_UI_COLORS.textPrimary }}>
                    Connections
                </h3>
                <span className="text-xs tabular-nums" style={{ color: READER_UI_COLORS.textMuted }}>{total}</span>
            </div>
            {Object.entries(outByRelation).map(([relation, items]) => (
                <EdgeGroup
                    key={`out-${relation}`}
                    relation={relation}
                    items={items}
                    direction="out"
                    onSelect={selectObj}
                    mySource={mySource}
                    projectId={network}
                />
            ))}
            {Object.entries(inByRelation).map(([relation, items]) => (
                <EdgeGroup
                    key={`in-${relation}`}
                    relation={relation}
                    items={items}
                    direction="in"
                    onSelect={selectObj}
                    mySource={mySource}
                    projectId={network}
                />
            ))}
        </section>
    )
}

function EdgeGroup({ relation, items, direction, onSelect, mySource, projectId }: {
    relation: string
    items: EdgeInfo[]
    direction: 'out' | 'in'
    onSelect: (id: string) => void
    mySource: string
    projectId: string
}) {
    const [expanded, setExpanded] = useState(false)
    const listId = useId()
    const label = relationLabel(relation, direction)
    const visibleItems = expanded ? items : items.slice(0, PREVIEW_LIMIT)
    const hiddenCount = items.length - PREVIEW_LIMIT
    const arrow = direction === 'out' ? '→' : '←'

    return (
        <div className="mb-3">
            <div className="mb-1 flex min-h-6 items-center gap-1.5">
                <h4 className="text-xs font-medium" style={{ color: READER_UI_COLORS.textSecondary }}>{label}</h4>
                <span className="text-xs tabular-nums" style={{ color: READER_UI_COLORS.textMuted }}>({items.length})</span>
            </div>
            <div id={listId}>
                {visibleItems.map(item => (
                    <EdgeRow
                        key={item.edgeHash}
                        item={item}
                        arrow={arrow}
                        projectId={projectId}
                        mySource={mySource}
                        onSelect={onSelect}
                    />
                ))}
            </div>
            {hiddenCount > 0 && (
                <button
                    type="button"
                    aria-expanded={expanded}
                    aria-controls={listId}
                    onClick={() => setExpanded(value => !value)}
                    className="mt-1 min-h-11 rounded-lg px-2 text-xs font-medium hover:bg-white/5 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-current"
                    style={{ color: READER_UI_COLORS.textMuted }}
                >
                    {expanded ? 'Show less' : `Show ${hiddenCount} more`}
                </button>
            )}
        </div>
    )
}

function EdgeRow({ item, arrow, projectId, mySource, onSelect }: {
    item: EdgeInfo
    arrow: string
    projectId: string
    mySource: string
    onSelect: (id: string) => void
}) {
    const { markColor, textAccent } = useReaderObjectAppearance({
        projectId,
        objectId: item.targetId,
        category: item.targetCategory,
    })
    const isCrossSource = !!(mySource && item.targetSource && mySource !== item.targetSource)
    const title = item.targetTitle || 'Related entry'
    return (
        <button
            type="button"
            onClick={() => onSelect(item.targetId)}
            className="flex min-h-11 w-full items-center gap-2 rounded-lg px-2 text-left transition-colors hover:bg-white/5 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-current"
            style={{ color: textAccent }}
            title={title}
        >
            <span className="inline-block h-2 w-2 shrink-0 rounded-full" aria-hidden="true" style={{ backgroundColor: markColor }} />
            <span aria-hidden="true" style={{ color: READER_UI_COLORS.textMuted }}>{arrow}</span>
            <span className="min-w-0 flex-1 truncate"><InlineMath>{title}</InlineMath></span>
            {isCrossSource && (
                <span className="shrink-0 rounded bg-white/5 px-1.5 py-0.5 text-[10px]" style={{ color: READER_UI_COLORS.textMuted }}>
                    {item.targetSource}
                </span>
            )}
        </button>
    )
}

function relationLabel(relation: string, direction: 'out' | 'in'): string {
    const labels: Record<string, readonly [string, string]> = {
        references: ['References', 'Referenced by'],
        cites: ['Citations', 'Cited by'],
        uses: ['Uses', 'Used by'],
        formalizes: ['Formalization', 'Formalization'],
        related: ['Related entries', 'Related entries'],
    }
    const known = labels[relation.toLowerCase()]
    if (known) return known[direction === 'out' ? 0 : 1]
    if (relation.endsWith(', proof)')) return 'Proof'
    return relation.replaceAll('-', ' ').replace(/^./, character => character.toUpperCase())
}

function groupBy<T>(items: T[], key: (item: T) => string): Record<string, T[]> {
    const result: Record<string, T[]> = Object.create(null)
    for (const item of items) {
        const value = key(item)
        if (!result[value]) result[value] = []
        result[value].push(item)
    }
    return result
}
