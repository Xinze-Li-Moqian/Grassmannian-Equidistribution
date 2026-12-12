'use client'

import { useState, useEffect, useContext } from 'react'
import { useSelectionStore } from '@/projects/reader/state/selection'
import { API_BASE } from '@/shared/api-base'
import { useReaderObjectAppearance } from '@/projects/reader/rendering/use-entry-appearance'
import { NetworkEntryRef } from '@/projects/reader/rendering/EntryRefRenderer'
import { EntriesContext } from './EntriesContext'
import { useProjectId } from '@/projects/context'

export function EntryLink({ id, number, auto, children }: { id: string; number?: string; auto?: boolean; children?: any }) {
    const ctxEntries = useContext(EntriesContext)
    const ctxRecord = (id && ctxEntries?.[id]?.record) || null
    const [record, setRecord] = useState<string | null>(ctxRecord)
    const selectObj = useSelectionStore(s => s.select)
    const network = useProjectId()
    const { markColor, textAccent } = useReaderObjectAppearance({
        projectId: network,
        objectId: id,
        record,
    })

    // Keep record in sync with the pre-loaded store (no per-link fetch reflow).
    useEffect(() => { if (ctxRecord != null) setRecord(ctxRecord) }, [ctxRecord])

    useEffect(() => {
        if (!id || record !== null || ctxRecord != null || !network) return
        fetch(`${API_BASE}/api/astrolabe/entries/${id}?network=${encodeURIComponent(network)}`)
            .then(r => r.ok ? r.json() : null)
            .then(data => {
                if (!data?.record) return
                setRecord(data.record)
            })
            .catch(() => {})
    }, [id, network, record, ctxRecord])

    // Manual mode: \entryref{hash}{text} — children contains the display text
    const displayText = !auto && children ? (typeof children === 'string' ? children : undefined) : undefined

    if (record !== null || auto) {
        return (
            <NetworkEntryRef
                hash={id}
                record={record || ''}
                number={number}
                displayText={displayText}
                markColor={markColor}
                textAccent={textAccent}
            />
        )
    }

    // Raw fallback
    let fallbackText: string
    if (!auto && children) {
        fallbackText = typeof children === 'string' ? children : 'Related entry'
    } else if (number) {
        fallbackText = `[${number}]`
    } else {
        fallbackText = 'Related entry'
    }

    return (
        <button
            type="button"
            className="inline cursor-pointer bg-transparent p-0 text-left underline decoration-dotted underline-offset-2 hover:opacity-80 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-current"
            style={{ color: textAccent, textDecorationColor: markColor }}
            onClick={(e) => { e.stopPropagation(); selectObj(id) }}
            title="Show in detail panel"
        >
            {fallbackText}
        </button>
    )
}
