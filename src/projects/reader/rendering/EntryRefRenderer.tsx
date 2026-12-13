'use client'

import { useSelectionStore } from '@/projects/reader/state/selection'
import { SORT_LABELS, parseRecord } from './records'

export function NetworkEntryRef({ hash, record, number, displayText, markColor, textAccent }: {
    hash: string; record: string; number?: string; displayText?: string; markColor: string; textAccent: string
}) {
    const selectObj = useSelectionStore(s => s.select)
    const parsed = parseRecord(record)

    // Manual mode: \entryref{hash}{text} — use displayText as-is
    // Auto mode: \entryref{hash} — derived "Sort chapter.section.item" (the
    // chapter prefix makes it self-describing, so no "of Chapter C" suffix).
    let text = displayText
    if (!text) {
        const label = parsed ? (SORT_LABELS[parsed.sort] || parsed.sort || '') : ''
        if (number) {
            text = label ? `${label} ${number}` : number
        } else if (parsed?.title) {
            text = parsed.title
        } else {
            text = 'Related entry'
        }
    }

    return (
        <button
            type="button"
            className="inline cursor-pointer bg-transparent p-0 text-left underline decoration-dotted underline-offset-2 hover:opacity-80 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-current"
            style={{
                color: textAccent,
                textDecorationColor: markColor,
            }}
            onClick={(e) => { e.stopPropagation(); selectObj(hash) }}
            title="Show in detail panel"
        >
            {text}
        </button>
    )
}
