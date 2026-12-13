'use client'

import { memo } from 'react'
import { useSelectionStore } from './state/selection'
import { EntryDetail } from './EntryDetail'

export const DetailView = memo(function DetailView() {
    const selectedId = useSelectionStore(s => s.selectedId)

    if (!selectedId) {
        return (
            <div className="h-full flex items-center justify-center">
                <div className="text-center text-[color-mix(in_srgb,var(--text-primary)_20%,transparent)]">
                    <div className="text-3xl mb-2">◇</div>
                    <div className="text-xs">Select an entry</div>
                </div>
            </div>
        )
    }

    return (
        <div className="h-full overflow-y-auto">
            <EntryDetail id={selectedId} />
        </div>
    )
})
