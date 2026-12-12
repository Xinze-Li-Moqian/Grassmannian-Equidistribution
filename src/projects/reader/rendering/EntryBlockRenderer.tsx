'use client'

import { useId, useState } from 'react'
import { useSelectionStore } from '@/projects/reader/state/selection'
import { InlineMath } from '@/projects/reader/mdx/InlineMath'
import { Prose } from '@/projects/reader/mdx/Prose'
import { LeanCode } from './LeanHighlight'
import { LeanBadge } from './LeanBadge'
import { Folded } from './Folded'
import { SORT_LABELS, parseRecord } from './records'
import { useLeanIndex, type LeanRecord } from './lean-index'
import { useProjectId } from '@/projects/context'
import { READER_UI_COLORS } from './entry-colors'

/** Find the cross-source lean counterpart for a tex atom (in-memory lookup). */
function useLeanCounterpart(hash: string, source: string | undefined, network: string): LeanRecord | null {
    const index = useLeanIndex(source === 'tex' && hash ? network : '')
    return index?.counterpart.get(hash) ?? null
}

/** Find proof entries for a lean theorem via (theorem, proof) edges (in-memory). */
function useLeanProofs(leanHash: string | undefined, network: string): LeanRecord[] {
    const index = useLeanIndex(leanHash ? network : '')
    return (leanHash && index?.proofs.get(leanHash)) || []
}

export function NetworkEntryBlock({ hash, record, color, textAccent, number, collapsible, children }: {
    hash: string; record: string; color: string; textAccent: string; number?: string; collapsible?: boolean; children?: React.ReactNode
}) {
    const [open, setOpen] = useState(false)
    const [leanExpanded, setLeanExpanded] = useState(false)
    const [proofOpen, setProofOpen] = useState(false)
    const bodyId = useId()
    const proofId = useId()
    const selectObj = useSelectionStore(s => s.select)
    const network = useProjectId()

    const parsed = parseRecord(record)

    // Hooks stay unconditional; empty identifiers simply skip index loading.
    const leanCounterpart = useLeanCounterpart(hash, parsed?.source, network)
    const leanProofs = useLeanProofs(leanCounterpart?.hash, network)

    if (!parsed || typeof parsed !== 'object') {
        return <div className="my-2 text-xs" style={{ color: READER_UI_COLORS.textMuted }}>Entry unavailable</div>
    }

    const label = SORT_LABELS[parsed.sort] || parsed.sort || ''
    const displayText = parsed.notes || parsed.content || ''
    const statement = parsed.source !== 'lean' && parsed.content && parsed.content !== parsed.notes
        ? parsed.content : null
    const isLean = parsed.source === 'lean'
    const isTex = parsed.source === 'tex'
    const showBody = !collapsible || open
    const numberStr = number ? ` ${number}` : ''

    return (
        <div data-entry={hash} className="my-3 pl-3 rounded-r" style={{ borderLeftColor: color, borderLeftWidth: 2 }}>
            <div className="font-semibold flex items-center" style={{ color: READER_UI_COLORS.textPrimary, fontSize: '0.85em', gap: '0.3em', marginBottom: '0.25em' }}>
                {collapsible && (
                    <button
                        type="button"
                        aria-expanded={open}
                        aria-controls={bodyId}
                        onClick={(e) => { e.stopPropagation(); setOpen(!open) }}
                        className="flex min-h-11 min-w-11 items-center justify-center rounded hover:bg-[var(--surface-hover)] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-current"
                        style={{ color: READER_UI_COLORS.textMuted }}
                    >
                        <span aria-hidden="true">{open ? '▾' : '▸'}</span>
                        <span className="sr-only">{open ? 'Collapse' : 'Expand'} {label || 'entry'}</span>
                    </button>
                )}
                <button
                    type="button"
                    className="cursor-pointer bg-transparent p-0 text-left hover:opacity-80 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-current"
                    style={{ color: textAccent }}
                    onClick={(e) => { e.stopPropagation(); selectObj(hash) }}
                    title="Show in detail panel"
                >
                    {label}{numberStr}
                    {parsed.title && <> (<InlineMath>{parsed.title}</InlineMath>)</>}
                    {parsed.state === 'sorry' && <span style={{ marginLeft: '0.3em', color: READER_UI_COLORS.negative }}>sorry</span>}
                </button>
                {isLean && <LeanBadge interactive={false} state={parsed.state} />}
                {isTex && leanCounterpart && (
                    <LeanBadge
                        interactive={true}
                        state={leanCounterpart.record.state}
                        onClick={() => setLeanExpanded(!leanExpanded)}
                    />
                )}
            </div>
            {showBody && (
                <div id={bodyId}>
                    <div style={{ color: READER_UI_COLORS.textSecondary }}>
                        {isLean ? (
                            <LeanCode>{displayText}</LeanCode>
                        ) : (
                            <Prose>{displayText}</Prose>
                        )}
                    </div>
                    {statement && (
                        <div style={{ marginTop: '0.4em', color: READER_UI_COLORS.textPrimary }}>
                            <Prose>{statement}</Prose>
                        </div>
                    )}
                    {parsed.proof && <Folded label="Proof">{parsed.proof}</Folded>}
                    {parsed.commentary && <Folded label="Notes">{parsed.commentary}</Folded>}
                    {leanExpanded && leanCounterpart && (
                        <div className="border-l-2 border-[var(--status-success)]" style={{ marginTop: '0.4em', paddingLeft: '0.5em' }}>
                            <div
                                onClick={(e) => { e.stopPropagation(); selectObj(leanCounterpart.hash) }}
                                className="flex items-center cursor-pointer hover:bg-[var(--surface-hover)] rounded"
                                title={leanCounterpart.record.lean || leanCounterpart.record.title || ''}
                                style={{ gap: '0.4em', marginBottom: '0.25em', fontSize: '0.8em' }}
                            >
                                    <span className="font-medium" style={{ color: READER_UI_COLORS.positive }}>
                                    {SORT_LABELS[leanCounterpart.record.sort] || leanCounterpart.record.sort || 'Lean'}
                                </span>
                                {leanCounterpart.record.title && (
                                    <span style={{ color: READER_UI_COLORS.textSecondary }}>{leanCounterpart.record.title}</span>
                                )}
                                {leanCounterpart.record.state && (
                                    <span className={`rounded ${leanCounterpart.record.state === 'proven'
                                        ? 'bg-[var(--status-success-surface)] text-[var(--status-success)]'
                                        : 'bg-[var(--status-warning-surface)] text-[var(--status-warning)]'}`} style={{ fontSize: '0.85em', padding: '0 0.3em' }}>
                                        {leanCounterpart.record.state}
                                    </span>
                                )}
                            </div>
                            {leanCounterpart.record.content && (
                                <LeanCode>{leanCounterpart.record.content}</LeanCode>
                            )}
                            {leanProofs.length > 0 && (
                                <div className="border-l border-[var(--border-subtle)]" style={{ marginTop: '0.3em', paddingLeft: '0.5em' }}>
                                    <button
                                        type="button"
                                        aria-expanded={proofOpen}
                                        aria-controls={proofId}
                                        onClick={(e) => { e.stopPropagation(); setProofOpen(!proofOpen) }}
                                        className="flex min-h-11 items-center rounded px-1 hover:bg-[var(--surface-hover)] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-current"
                                        style={{ fontSize: '0.8em', gap: '0.3em', color: READER_UI_COLORS.textMuted }}
                                    >
                                        <span aria-hidden="true">{proofOpen ? '▾' : '▸'}</span>
                                        <span>Proof ({leanProofs.length})</span>
                                    </button>
                                    {proofOpen && <div id={proofId}>{leanProofs.map(p => (
                                        <div key={p.hash} style={{ marginTop: '0.3em' }}>
                                            {p.record.content && (
                                                <LeanCode>{p.record.content}</LeanCode>
                                            )}
                                            {p.record.notes && !p.record.content && (
                                                <div className="leading-relaxed" style={{ marginTop: '0.25em', color: READER_UI_COLORS.textSecondary }}>
                                                    <InlineMath>{p.record.notes}</InlineMath>
                                                </div>
                                            )}
                                        </div>
                                    ))}</div>}
                                </div>
                            )}
                        </div>
                    )}
                    {children}
                </div>
            )}
        </div>
    )
}
