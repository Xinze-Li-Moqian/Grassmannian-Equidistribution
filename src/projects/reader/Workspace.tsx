'use client'

/** Resizable Read, Network and Detail views whose mounted DOM survives layout changes. */
import { memo, useState, useEffect, useRef, useLayoutEffect } from 'react'
import { createPortal } from 'react-dom'
import { Panel, PanelGroup, PanelResizeHandle } from 'react-resizable-panels'
import { useViewStore, type LayoutMode, type ViewTab } from './state/view'
import { BookOpenIcon, CubeTransparentIcon, DocumentMagnifyingGlassIcon } from '@heroicons/react/24/outline'
import { ReadView } from './ReadView'
import { ProjectGraphPanel } from '@/projects/to-graph/ProjectGraphPanel'
import { DetailView } from './DetailView'

const ALL_VIEWS: ViewTab[] = ['read', 'network', 'detail']

const VIEW_TABS: { id: ViewTab; Icon: typeof BookOpenIcon; label: string }[] = [
    { id: 'read', Icon: BookOpenIcon, label: 'Read' },
    { id: 'network', Icon: CubeTransparentIcon, label: 'Network' },
    { id: 'detail', Icon: DocumentMagnifyingGlassIcon, label: 'Detail' },
]

function LayoutIcon({ mode, active }: { mode: LayoutMode; active: boolean }) {
    const s = active
        ? 'var(--text-primary)'
        : 'var(--text-tertiary)'
    const f = active
        ? 'color-mix(in srgb, var(--text-primary) 13%, transparent)'
        : 'none'
    const icons: Record<LayoutMode, JSX.Element> = {
        'single': <rect x="0.5" y="0.5" width="13" height="9" rx="1" stroke={s} fill={f} strokeWidth="0.8" />,
        'split-right': <>
            <rect x="0.5" y="0.5" width="8" height="9" rx="1" stroke={s} fill={f} strokeWidth="0.8" />
            <rect x="9.5" y="0.5" width="4" height="4" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
            <rect x="9.5" y="5.5" width="4" height="4" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
        </>,
        'split-left': <>
            <rect x="0.5" y="0.5" width="4" height="4" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
            <rect x="0.5" y="5.5" width="4" height="4" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
            <rect x="5.5" y="0.5" width="8" height="9" rx="1" stroke={s} fill={f} strokeWidth="0.8" />
        </>,
        'split-bottom': <>
            <rect x="0.5" y="0.5" width="13" height="5" rx="1" stroke={s} fill={f} strokeWidth="0.8" />
            <rect x="0.5" y="6.5" width="6" height="3" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
            <rect x="7.5" y="6.5" width="6" height="3" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
        </>,
        'split-top': <>
            <rect x="0.5" y="0.5" width="6" height="3" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
            <rect x="7.5" y="0.5" width="6" height="3" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
            <rect x="0.5" y="4.5" width="13" height="5" rx="1" stroke={s} fill={f} strokeWidth="0.8" />
        </>,
        'three-equal': <>
            <rect x="0.5" y="0.5" width="3.5" height="9" rx="0.5" stroke={s} fill={f} strokeWidth="0.8" />
            <rect x="5.25" y="0.5" width="3.5" height="9" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
            <rect x="10" y="0.5" width="3.5" height="9" rx="0.5" stroke={s} fill="none" strokeWidth="0.8" />
        </>,
    }
    return <svg width="14" height="10" viewBox="0 0 14 10">{icons[mode]}</svg>
}

const LAYOUT_IDS: LayoutMode[] = ['single', 'split-right', 'split-left', 'split-bottom', 'split-top', 'three-equal']
const HANDLE_CLASS = "bg-[color-mix(in_srgb,var(--border-subtle)_70%,transparent)] hover:bg-[color-mix(in_srgb,var(--text-primary)_30%,transparent)] active:bg-[color-mix(in_srgb,var(--accent-primary)_50%,transparent)] transition-colors"

function SlotHeader({ view, onSwitch }: { view: ViewTab; onSwitch: (v: ViewTab) => void }) {
    return (
        <div className="h-8 flex items-center gap-0.5 px-1 bg-[color-mix(in_srgb,var(--surface-overlay)_63%,transparent)] border-b border-[color-mix(in_srgb,var(--border-subtle)_70%,transparent)] shrink-0">
            {VIEW_TABS.map(({ id, Icon }) => (
                <button
                    key={id}
                    onClick={() => onSwitch(id)}
                    className={`inline-flex h-7 w-7 items-center justify-center rounded transition-colors ${view === id
                        ? 'text-[var(--text-secondary)]'
                        : 'text-[var(--text-tertiary)] hover:text-[var(--text-primary)]'}`}
                    title={id}
                    aria-label={`Show ${id} in this pane`}
                >
                    <Icon className="w-3 h-3" />
                </button>
            ))}
        </div>
    )
}

function ViewSlot({ view, showHeader, onSwitch, registerTarget }: {
    view: ViewTab; showHeader: boolean; onSwitch: (v: ViewTab) => void
    registerTarget: (el: HTMLDivElement | null) => void
}) {
    return (
        <div className="h-full flex flex-col overflow-hidden bg-[var(--surface-base)]">
            {showHeader && <SlotHeader view={view} onSwitch={onSwitch} />}
            <div ref={registerTarget} className="flex-1 min-h-0" />
        </div>
    )
}

export const Workspace = memo(function Workspace() {
    const layoutMode = useViewStore(s => s.layoutMode)
    const setLayoutMode = useViewStore(s => s.setLayoutMode)
    const activeTab = useViewStore(s => s.activeTab)
    const setActiveTab = useViewStore(s => s.setActiveTab)
    const isSingle = layoutMode === 'single'

    const [slots, setSlots] = useState<[ViewTab, ViewTab, ViewTab]>(['read', 'network', 'detail'])

    const switchSlot = (slotIndex: number) => (view: ViewTab) => {
        const currentIndex = slots.indexOf(view)
        if (currentIndex === slotIndex) return
        const newSlots = [...slots] as [ViewTab, ViewTab, ViewTab]
        newSlots[slotIndex] = view
        newSlots[currentIndex] = slots[slotIndex]
        setSlots(newSlots)
    }

    // Create portal hosts after hydration; moving them preserves each view's state.
    const [containers, setContainers] = useState<Record<ViewTab, HTMLDivElement> | null>(null)
    useEffect(() => {
        const mk = () => { const d = document.createElement('div'); d.className = 'h-full w-full min-h-0'; return d }
        setContainers({ read: mk(), network: mk(), detail: mk() })
    }, [])
    const targets = useRef<(HTMLDivElement | null)[]>([])
    const parkRef = useRef<HTMLDivElement>(null)
    const slotViews: ViewTab[] = isSingle ? [activeTab] : slots
    const networkVisible = slotViews.includes('network')

    useLayoutEffect(() => {
        if (!containers) return
        const shown = new Set<ViewTab>()
        slotViews.forEach((view, i) => {
            const target = targets.current[i]
            if (!target) return
            const el = containers[view]
            if (el.parentElement !== target) target.appendChild(el)
            shown.add(view)
        })
        ALL_VIEWS.forEach(view => {
            if (shown.has(view) || !parkRef.current) return
            const el = containers[view]
            if (el.parentElement !== parkRef.current) parkRef.current.appendChild(el)
        })
    })

    const slot = (i: number) => (
        <ViewSlot view={slots[i]} showHeader onSwitch={switchSlot(i)} registerTarget={el => { targets.current[i] = el }} />
    )

    const renderContent = () => {
        if (isSingle) {
            return <ViewSlot view={activeTab} showHeader={false} onSwitch={() => {}} registerTarget={el => { targets.current[0] = el }} />
        }

        const hHandle = <PanelResizeHandle className={`h-px ${HANDLE_CLASS}`} />
        const vHandle = <PanelResizeHandle className={`w-px ${HANDLE_CLASS}`} />

        switch (layoutMode) {
            case 'three-equal':
                return (
                    <PanelGroup direction="horizontal" autoSaveId="ws-three">
                        <Panel defaultSize={33} minSize={15}>{slot(0)}</Panel>
                        {vHandle}
                        <Panel defaultSize={34} minSize={15}>{slot(1)}</Panel>
                        {vHandle}
                        <Panel defaultSize={33} minSize={15}>{slot(2)}</Panel>
                    </PanelGroup>
                )
            case 'split-right':
                return (
                    <PanelGroup direction="horizontal" autoSaveId="ws-split-r">
                        <Panel defaultSize={65} minSize={20}>{slot(0)}</Panel>
                        {vHandle}
                        <Panel defaultSize={35} minSize={15}>
                            <PanelGroup direction="vertical" autoSaveId="ws-split-r-v">
                                <Panel defaultSize={50} minSize={15}>{slot(1)}</Panel>
                                {hHandle}
                                <Panel defaultSize={50} minSize={15}>{slot(2)}</Panel>
                            </PanelGroup>
                        </Panel>
                    </PanelGroup>
                )
            case 'split-left':
                return (
                    <PanelGroup direction="horizontal" autoSaveId="ws-split-l">
                        <Panel defaultSize={35} minSize={15}>
                            <PanelGroup direction="vertical" autoSaveId="ws-split-l-v">
                                <Panel defaultSize={50} minSize={15}>{slot(1)}</Panel>
                                {hHandle}
                                <Panel defaultSize={50} minSize={15}>{slot(2)}</Panel>
                            </PanelGroup>
                        </Panel>
                        {vHandle}
                        <Panel defaultSize={65} minSize={20}>{slot(0)}</Panel>
                    </PanelGroup>
                )
            case 'split-bottom':
                return (
                    <PanelGroup direction="vertical" autoSaveId="ws-split-b">
                        <Panel defaultSize={60} minSize={20}>{slot(0)}</Panel>
                        {hHandle}
                        <Panel defaultSize={40} minSize={15}>
                            <PanelGroup direction="horizontal" autoSaveId="ws-split-b-h">
                                <Panel defaultSize={50} minSize={15}>{slot(1)}</Panel>
                                {vHandle}
                                <Panel defaultSize={50} minSize={15}>{slot(2)}</Panel>
                            </PanelGroup>
                        </Panel>
                    </PanelGroup>
                )
            case 'split-top':
                return (
                    <PanelGroup direction="vertical" autoSaveId="ws-split-t">
                        <Panel defaultSize={40} minSize={15}>
                            <PanelGroup direction="horizontal" autoSaveId="ws-split-t-h">
                                <Panel defaultSize={50} minSize={15}>{slot(1)}</Panel>
                                {vHandle}
                                <Panel defaultSize={50} minSize={15}>{slot(2)}</Panel>
                            </PanelGroup>
                        </Panel>
                        {hHandle}
                        <Panel defaultSize={60} minSize={20}>{slot(0)}</Panel>
                    </PanelGroup>
                )
            default:
                return null
        }
    }

    return (
        <div className="h-full w-full flex flex-col bg-[var(--surface-base)]">
            <div className="h-10 flex items-center justify-between px-2 sm:px-3 border-b border-[color-mix(in_srgb,var(--border-subtle)_70%,transparent)] shrink-0 bg-[color-mix(in_srgb,var(--surface-overlay)_42%,transparent)]">
                {isSingle ? (
                    <div className="flex items-center gap-1">
                        {VIEW_TABS.map(({ id, Icon, label }) => (
                            <button
                                key={id}
                                onClick={() => setActiveTab(id)}
                                className={`flex min-h-8 items-center gap-1 px-2 py-1 text-[10px] uppercase tracking-wider font-medium rounded transition-colors ${
                                    activeTab === id
                                        ? 'text-[var(--text-primary)] bg-[var(--surface-muted)]'
                                        : 'text-[var(--text-tertiary)] hover:text-[var(--text-primary)]'
                                }`}
                                aria-label={`Show ${label}`}
                            >
                                <Icon className="w-3.5 h-3.5" />
                                {label}
                            </button>
                        ))}
                    </div>
                ) : <div />}
                <div className="flex items-center gap-0.5">
                    {LAYOUT_IDS.map(id => (
                        <button
                            key={id}
                            onClick={() => setLayoutMode(id)}
                            className={`inline-flex h-8 w-8 items-center justify-center rounded transition-colors ${layoutMode === id
                                ? 'bg-[var(--surface-muted)]'
                                : 'hover:bg-[var(--surface-hover)]'}`}
                            title={id}
                            aria-label={`Use ${id} layout`}
                        >
                            <LayoutIcon mode={id} active={layoutMode === id} />
                        </button>
                    ))}
                </div>
            </div>

            <div className="flex-1 min-h-0">
                {renderContent()}
            </div>

            {containers && (
                <>
                    {createPortal(<ReadView />, containers.read)}
                    {createPortal(<ProjectGraphPanel visible={networkVisible} />, containers.network)}
                    {createPortal(<DetailView />, containers.detail)}
                </>
            )}
            <div ref={parkRef} className="hidden" />
        </div>
    )
})
