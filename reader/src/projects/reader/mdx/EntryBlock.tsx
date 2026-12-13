'use client'

import { useState, useEffect, useContext } from 'react'
import { API_BASE } from '@/shared/api-base'
import { NetworkEntryBlock } from '@/projects/reader/rendering/EntryBlockRenderer'
import { useReaderObjectAppearance } from '@/projects/reader/rendering/use-entry-appearance'
import { READER_UI_COLORS } from '@/projects/reader/rendering/entry-colors'
import { EntriesContext } from './EntriesContext'
import { useProjectId } from '@/projects/context'

export function EntryBlock({ id, collapsible, number, children: nested }: { id?: string; collapsible?: string; number?: string; children?: any }) {
    const ctxEntries = useContext(EntriesContext)
    const ctxRecord = (id && ctxEntries?.[id]?.record) || null
    const [record, setRecord] = useState<string | null>(ctxRecord)
    const isCollapsible = collapsible === 'true' || collapsible === ''
    const network = useProjectId()
    const { markColor, textAccent } = useReaderObjectAppearance({
        projectId: network,
        objectId: id || '',
        record,
    })

    useEffect(() => {
        if (ctxRecord != null) setRecord(ctxRecord)
    }, [ctxRecord])

    useEffect(() => {
        if (record !== null || ctxRecord != null || !id || !network) return
        fetch(`${API_BASE}/api/astrolabe/entries/${id}?network=${encodeURIComponent(network)}`)
            .then(r => r.ok ? r.json() : null)
            .then(data => { if (data?.record != null) setRecord(data.record) })
            .catch(() => {})
    }, [id, network, ctxRecord, record])

    if (record === null) {
        return <div className="my-2 text-xs" style={{ color: READER_UI_COLORS.textMuted }}>Loading entry…</div>
    }

    return <NetworkEntryBlock hash={id || ''} record={record} color={markColor} textAccent={textAccent} number={number} collapsible={isCollapsible}>{nested}</NetworkEntryBlock>
}
