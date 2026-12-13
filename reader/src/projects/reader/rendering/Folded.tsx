'use client'

import { useId, useState } from 'react'
import { Prose } from '@/projects/reader/mdx/Prose'
import { READER_UI_COLORS } from './entry-colors'

/** A proof or commentary section collapsed by default. */
export function Folded({ label, children }: { label: string; children: string }) {
    const [open, setOpen] = useState(false)
    const contentId = useId()

    return (
        <div className="border-l border-white/10" style={{ marginTop: '0.3em', paddingLeft: '0.5em' }}>
            <button
                type="button"
                aria-expanded={open}
                aria-controls={contentId}
                onClick={(e) => { e.stopPropagation(); setOpen(!open) }}
                className="flex min-h-11 items-center rounded px-1 hover:bg-white/5 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-current"
                style={{ fontSize: '0.8em', gap: '0.3em', color: READER_UI_COLORS.textMuted }}
            >
                <span aria-hidden="true">{open ? '▾' : '▸'}</span>
                <span>{label}</span>
            </button>
            {open && (
                <div id={contentId} className="leading-relaxed" style={{ marginTop: '0.25em', color: READER_UI_COLORS.textSecondary }}>
                    <Prose>{children}</Prose>
                </div>
            )}
        </div>
    )
}
