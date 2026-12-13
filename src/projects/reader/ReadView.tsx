'use client'

import { useState, useEffect, useRef, useMemo } from 'react'
import { useViewStore } from './state/view'
import { useReadStore } from './state/read'
import MarkdownRenderer from './MarkdownRenderer'
import type { Numbering } from './mdx/numbering'
import {
    loadProjectDocument,
    loadProjectDocuments,
    loadProjectEntries,
    type ProjectDocument,
    type ProjectEntries,
} from './project-resource'
import { ChevronDoubleLeftIcon, ChevronDoubleRightIcon } from '@heroicons/react/24/outline'
import { useProjectId } from '@/projects/context'

interface Outline {
    level: number
    text: string
    hash?: string
    h2index?: number
}

const cap = (s: string) => s ? s.charAt(0).toUpperCase() + s.slice(1) : ''

/** Build section and numbered-entry navigation from one document. */
function parseOutline(
    content: string,
    entries?: Record<string, { record: string }>,
    numbering?: Numbering,
): Outline[] {
    const out: Outline[] = []
    let h2i = -1
    for (const line of content.split('\n')) {
        const sec = line.match(/^##\s+(.+?)\s*$/)
        if (sec) {
            h2i++
            out.push({ level: 2, h2index: h2i, text: sec[1].replace(/\$([^$]*)\$/g, '$1').replace(/[*_`]/g, '') })
            continue
        }
        const eb = line.match(/^\\entryblock\{([0-9a-f]+)\}/)
        if (eb && entries?.[eb[1]]) {
            try {
                const r = JSON.parse(entries[eb[1]].record)
                const num = numbering?.get(eb[1])?.num || ''
                const label = `${cap(r.sort)} ${num}${r.title ? ` (${r.title})` : ''}`.trim()
                out.push({ level: 3, hash: eb[1], text: label })
            } catch { /* skip unparseable */ }
        }
    }
    return out
}

export function ReadView() {
    const [files, setFiles] = useState<ProjectDocument[]>([])
    const selected = useReadStore(s => s.selectedDoc)
    const setSelected = useReadStore(s => s.setSelectedDoc)
    const sidebarOpen = useReadStore(s => s.sidebarOpen)
    const setSidebarOpen = useReadStore(s => s.setSidebarOpen)
    const [loadedDocument, setLoadedDocument] = useState({ key: '', content: '' })
    const [entries, setEntries] = useState<ProjectEntries | undefined>(undefined)
    const fontSize = useViewStore(s => s.fontSize)
    const contentRef = useRef<HTMLDivElement>(null)
    const documentRequest = useRef(0)

    const network = useProjectId()
    const documentKey = network && selected ? `${network}\0${selected}` : ''
    const content = loadedDocument.key === documentKey ? loadedDocument.content : ''

    const numbering = useViewStore(s => s.numbering)
    const headings = useMemo(() => parseOutline(content, entries, numbering), [content, entries, numbering])

    useEffect(() => {
        if (!network) return
        const controller = new AbortController()
        loadProjectDocuments(network, controller.signal)
            .then(files => {
                setFiles(files)
                // Do not carry a chapter filename into a different project.
                const current = useReadStore.getState().selectedDoc
                if (files.length > 0 && (!current || !files.some(file => file.path === current))) {
                    setSelected(files[0].path)
                }
            })
            .catch(() => {})
        return () => controller.abort()
    }, [network])

    useEffect(() => {
        if (!network) return
        const controller = new AbortController()
        loadProjectEntries(network, controller.signal)
            .then(setEntries)
            .catch(() => {
                if (!controller.signal.aborted) setEntries({})
            })
        return () => controller.abort()
    }, [network])

    useEffect(() => {
        if (!selected || !network) return
        const request = ++documentRequest.current
        const controller = new AbortController()
        loadProjectDocument(network, selected, controller.signal)
            .then(document => {
                if (request === documentRequest.current) {
                    setLoadedDocument({ key: documentKey, content: document.content || '' })
                }
            })
            .catch(() => {
                if (!controller.signal.aborted && request === documentRequest.current) {
                    setLoadedDocument({ key: documentKey, content: 'Failed to load' })
                }
            })
        return () => controller.abort()
    }, [selected, network, documentKey])

    // Restore only after the document has rendered.
    useEffect(() => {
        if (!content) return
        const saved = useReadStore.getState().scrollTop
        const id = requestAnimationFrame(() => {
            if (contentRef.current) contentRef.current.scrollTop = saved
        })
        return () => cancelAnimationFrame(id)
    }, [content])

    // Scroll WITHIN the content pane only (never scrollIntoView, which also
    // scrolls window ancestors and pushes the top bar out of view).
    const scrollToEl = (el: Element | null | undefined, gap = 8) => {
        const root = contentRef.current
        if (!root || !el) return
        const top = el.getBoundingClientRect().top - root.getBoundingClientRect().top + root.scrollTop - gap
        root.scrollTo({ top, behavior: 'smooth' })
    }

    const scrollToOutline = (o: Outline) => {
        const root = contentRef.current
        if (!root) return
        scrollToEl(o.hash
            ? root.querySelector(`[data-entry="${o.hash}"]`)
            : root.querySelectorAll('h2')[o.h2index ?? 0])
    }

    return (
        <div className="h-full flex">
            {/* Collapsed: a thin strip to reopen the contents sidebar. */}
            {!sidebarOpen && (
                <button
                    onClick={() => setSidebarOpen(true)}
                    title="Show contents"
                    aria-label="Show contents"
                    className="w-11 sm:w-8 shrink-0 border-r border-[color-mix(in_srgb,var(--border-subtle)_70%,transparent)] flex items-start justify-center pt-3 text-[var(--text-tertiary)] hover:text-[var(--text-primary)] hover:bg-[var(--surface-hover)] transition-colors"
                >
                    <ChevronDoubleRightIcon className="w-3.5 h-3.5" />
                </button>
            )}
            {/* Chapter list + per-chapter outline */}
            <div className={`${sidebarOpen ? 'w-56' : 'hidden'} shrink-0 border-r border-[color-mix(in_srgb,var(--border-subtle)_40%,transparent)] overflow-y-auto`}>
                <div className="flex min-h-11 sm:min-h-8 items-center justify-between pl-3 pr-1.5 border-b border-[color-mix(in_srgb,var(--border-subtle)_70%,transparent)]">
                    <span className="text-[10px] uppercase tracking-wider text-[var(--text-tertiary)]">Contents</span>
                    <button
                        onClick={() => setSidebarOpen(false)}
                        title="Collapse"
                        aria-label="Collapse contents"
                        className="inline-flex h-11 w-11 sm:h-8 sm:w-8 items-center justify-center text-[var(--text-tertiary)] hover:text-[var(--text-primary)] rounded hover:bg-[var(--surface-hover)] transition-colors"
                    >
                        <ChevronDoubleLeftIcon className="w-3.5 h-3.5" />
                    </button>
                </div>
                {files.length === 0 ? (
                    <div className="p-3 text-xs text-[var(--text-tertiary)]">No docs</div>
                ) : (
                    files.map(f => (
                        <div key={f.path}>
                            <button
                                onClick={() => setSelected(f.path)}
                                className={`w-full min-h-11 sm:min-h-8 text-left px-3 py-2 text-xs truncate transition-colors ${
                                    selected === f.path
                                        ? 'bg-[var(--surface-muted)] text-[var(--text-primary)] font-medium'
                                        : 'text-[var(--text-tertiary)] hover:text-[var(--text-primary)] hover:bg-[var(--surface-hover)]'
                                }`}
                            >
                                {f.name}
                            </button>
                            {selected === f.path && headings.length > 0 && (
                                <div className="pb-1">
                                    {headings.map((h, i) => (
                                        <button
                                            key={i}
                                            onClick={() => scrollToOutline(h)}
                                            className={`block w-full min-h-11 sm:min-h-7 text-left truncate transition-colors hover:text-[var(--text-primary)] ${
                                                h.level === 2
                                                    ? 'pl-4 pr-2 py-1 text-[11px] text-[var(--text-secondary)]'
                                                    : 'pl-7 pr-2 py-1 text-[10px] text-[var(--text-tertiary)]'
                                            }`}
                                            title={h.text}
                                        >
                                            {h.text}
                                        </button>
                                    ))}
                                </div>
                            )}
                        </div>
                    ))
                )}
            </div>
            {/* Rendered content */}
            <div
                ref={contentRef}
                className="flex-1 overflow-auto p-6"
                style={{ fontSize }}
                onScroll={(e) => useReadStore.getState().setScrollTop((e.target as HTMLDivElement).scrollTop)}
            >
                {content && entries !== undefined ? (
                    <MarkdownRenderer content={content} entries={entries} />
                ) : (
                    <div className="text-xs text-[var(--text-tertiary)]">{selected ? 'Loading…' : 'Select a file'}</div>
                )}
            </div>
        </div>
    )
}
