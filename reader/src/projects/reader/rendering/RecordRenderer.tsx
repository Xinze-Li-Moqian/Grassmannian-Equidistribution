'use client'

import { useViewStore } from '@/projects/reader/state/view'
import { InlineMath } from '@/projects/reader/mdx/InlineMath'
import { Prose } from '@/projects/reader/mdx/Prose'
import { LeanCode } from './LeanHighlight'
import { Folded } from './Folded'
import { SORT_LABELS, parseRecord } from './records'
import { READER_UI_COLORS } from './entry-colors'

/** Core mathematical record renderer. */
export function RecordRenderer({ record, color, entryId, showTitle = true, showMetadata = true }: {
    record: string
    color: string
    entryId?: string
    showTitle?: boolean
    showMetadata?: boolean
}) {
    const parsed = parseRecord(record)
    const number = useViewStore(s => entryId ? s.getNumber(entryId) : undefined)

    if (!parsed || typeof parsed !== 'object') {
        return <div style={{ color: READER_UI_COLORS.textMuted }}>Entry unavailable</div>
    }

    const { sort, source, title, notes, content, state, key, proof, commentary } = parsed
    // A tex card may carry the gloss in `notes` and the mathematics in
    // `content`; the store reader mirrors content→notes when a card has only
    // one prose field, so render `content` only when it says something new.
    const statement = source !== 'lean' && content && content !== notes ? content : null
    const sortLabel = sort ? (SORT_LABELS[sort] || sort) : ''
    const numberDisplay = sortLabel && number ? `${sortLabel} ${number}` : number ? `[${number}]` : null

    return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.4em' }}>
            {showMetadata && (
                <div className="flex items-center flex-wrap" style={{ gap: '0.4em' }}>
                    {numberDisplay && <span className="rounded font-semibold" style={{ padding: '0.1em 0.4em', fontSize: '0.8em', backgroundColor: `${color}20`, color }}>{numberDisplay}</span>}
                    {sort && !number && <span className="rounded font-medium" style={{ padding: '0.1em 0.4em', fontSize: '0.8em', backgroundColor: `${color}20`, color }}>{sort}</span>}
                    {source && <span className="rounded bg-white/5" style={{ padding: '0.1em 0.4em', fontSize: '0.8em', color: READER_UI_COLORS.textMuted }}>{source}</span>}
                    {state && (
                        <span className="rounded bg-white/5 font-medium" style={{
                            padding: '0.1em 0.4em',
                            fontSize: '0.8em',
                            color: state === 'proven'
                                ? READER_UI_COLORS.positive
                                : state === 'sorry'
                                    ? READER_UI_COLORS.warning
                                    : READER_UI_COLORS.negative,
                        }}>
                            {state}
                        </span>
                    )}
                    {key && <span className="rounded bg-white/5 font-mono" style={{ padding: '0.1em 0.4em', fontSize: '0.8em', color: READER_UI_COLORS.textMuted }}>{key}</span>}
                </div>
            )}

            {showTitle && title && <div className="font-medium" style={{ fontSize: '1.1em', color: READER_UI_COLORS.textPrimary }}><InlineMath>{title}</InlineMath></div>}

            {notes && (
                <div className="leading-relaxed" style={{ color: READER_UI_COLORS.textSecondary }}>
                    <Prose>{notes}</Prose>
                </div>
            )}

            {statement && (
                <div className="leading-relaxed" style={{ color: READER_UI_COLORS.textPrimary }}>
                    <Prose>{statement}</Prose>
                </div>
            )}

            {content && source === 'lean' && <LeanCode>{content}</LeanCode>}

            {proof && <Folded label="Proof">{proof}</Folded>}
            {commentary && <Folded label="Notes">{commentary}</Folded>}
        </div>
    )
}
