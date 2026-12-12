import { useEffect } from 'react'
import { useSelectionStore } from './state/selection'
import { useViewStore, type ViewTab } from './state/view'

export function useKeyboardShortcuts() {
    useEffect(() => {
        const showTab = (tab: ViewTab) => {
            const view = useViewStore.getState()
            view.setActiveTab(tab)
            if (view.layoutMode !== 'single') view.setLayoutMode('single')
        }
        const handler = (e: KeyboardEvent) => {
            // Contextual controls handle Escape first; don't turn closing a
            // menu or sheet into an unrelated reader-selection change.
            if (e.defaultPrevented) return
            const meta = e.metaKey || e.ctrlKey

            if (meta && e.key === '1') { e.preventDefault(); showTab('read') }
            if (meta && e.key === '2') { e.preventDefault(); showTab('network') }
            if (meta && e.key === '3') { e.preventDefault(); showTab('detail') }

            if (e.key === 'Escape') {
                useSelectionStore.getState().select(null)
            }
        }
        window.addEventListener('keydown', handler)
        return () => window.removeEventListener('keydown', handler)
    }, [])
}
