'use client'

import { memo, useEffect, useMemo, useRef, useState } from 'react'
import { RecordRenderer } from './rendering/RecordRenderer'
import { DetailEdges } from './rendering/DetailEdges'
import { READER_UI_COLORS } from './rendering/entry-colors'
import { useReaderObjectAppearance } from './rendering/use-entry-appearance'
import { useViewStore } from './state/view'
import { InlineMath } from './mdx/InlineMath'
import { useProjectId } from '@/projects/context'
import { SORT_LABELS, parseRecord } from './rendering/records'
import { loadProjectEntries, type ProjectEntry } from './project-resource'

export const EntryDetail = memo(function EntryDetail({ id }: { id: string }) {
    const fontSize = useViewStore(s => s.fontSize)
    const number = useViewStore(s => s.getNumber(id))
    const [loadedEntry, setLoadedEntry] = useState<{
        key: string
        entry: ProjectEntry | null
        error: boolean
    }>({ key: '', entry: null, error: false })
    const network = useProjectId()
    const entryRequest = useRef(0)
    const entryKey = network && id ? `${network}\0${id}` : ''
    const current = loadedEntry.key === entryKey ? loadedEntry : null
    const entry = current?.entry ?? null
    const error = current?.error ?? false

    useEffect(() => {
        if (!id || !network) return
        const request = ++entryRequest.current
        const controller = new AbortController()
        loadProjectEntries(network, controller.signal)
            .then(entries => {
                if (request !== entryRequest.current) return
                const next = entries[id]
                if (!next) {
                    setLoadedEntry({ key: entryKey, entry: null, error: true })
                    return
                }
                setLoadedEntry({ key: entryKey, entry: next, error: false })
            })
            .catch(() => {
                if (!controller.signal.aborted && request === entryRequest.current) {
                    setLoadedEntry({ key: entryKey, entry: null, error: true })
                }
            })
        return () => controller.abort()
    }, [id, network, entryKey])

    const parsed = useMemo(() => entry ? parseRecord(entry.record) : null, [entry])
    const { markColor, textAccent } = useReaderObjectAppearance({
        projectId: network,
        objectId: id,
        record: entry?.record,
        category: parsed?.sort,
    })
    const kind = parsed?.sort ? (SORT_LABELS[parsed.sort] || parsed.sort) : 'Entry'
    if (error) {
        return <div style={{ padding: '0.75em', color: READER_UI_COLORS.textMuted }}>Entry unavailable</div>
    }
    if (!entry) {
        return <div className="animate-pulse" style={{ padding: '0.75em', color: READER_UI_COLORS.textMuted }}>Loading entry…</div>
    }

    return (
        <article style={{ padding: '0.9em', borderLeft: `2px solid ${markColor}66` }}>
            <header style={{ marginBottom: '0.75em' }}>
                <div className="flex min-h-6 items-center flex-wrap" style={{ gap: '0.5em' }}>
                    <span className="inline-block rounded-full" aria-hidden="true" style={{ width: '0.5em', height: '0.5em', backgroundColor: markColor }} />
                    <span className="text-xs font-semibold" style={{ color: textAccent }}>
                        {kind}{number ? ` ${number}` : ''}
                    </span>
                    {parsed?.source && (
                        <span className="rounded bg-white/5 px-1.5 py-0.5 text-xs" style={{ color: READER_UI_COLORS.textMuted }}>
                            {parsed.source}
                        </span>
                    )}
                    {parsed?.state && (
                        <span className="rounded bg-white/5 px-1.5 py-0.5 text-xs" style={{
                            color: parsed.state === 'proven'
                                ? READER_UI_COLORS.positive
                                : parsed.state === 'sorry'
                                    ? READER_UI_COLORS.warning
                                    : READER_UI_COLORS.negative,
                        }}>
                            {parsed.state}
                        </span>
                    )}
                </div>
                {parsed?.title && (
                    <h2 className="mt-1 font-semibold leading-snug" style={{ color: READER_UI_COLORS.textPrimary }}>
                        <InlineMath>{parsed.title}</InlineMath>
                    </h2>
                )}
            </header>

            <div style={{ fontSize }}>
                <RecordRenderer
                    record={entry.record}
                    color={textAccent}
                    entryId={id}
                    showTitle={false}
                    showMetadata={false}
                />
            </div>

            <DetailEdges entryId={id} />
        </article>
    )
})
