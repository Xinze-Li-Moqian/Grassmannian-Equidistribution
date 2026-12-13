import { create } from 'zustand'
import type { Numbering } from '@/projects/reader/mdx/numbering'

export type LayoutMode = 'single' | 'split-right' | 'split-left' | 'split-bottom' | 'split-top' | 'three-equal'
export type ViewTab = 'read' | 'network' | 'detail'

interface ViewState {
  layoutMode: LayoutMode
  activeTab: ViewTab
  fontSize: number
  numbering: Numbering
  setLayoutMode: (mode: LayoutMode) => void
  setActiveTab: (tab: ViewTab) => void
  increaseFontSize: () => void
  decreaseFontSize: () => void
  setNumbering: (map: Numbering) => void
  getNumber: (entryId: string) => string | undefined
}

export const useViewStore = create<ViewState>((set, get) => ({
  layoutMode: 'split-right',
  activeTab: 'read',
  fontSize: 14,
  numbering: new Map(),
  setLayoutMode: (mode) => set({ layoutMode: mode }),
  setActiveTab: (tab) => set({ activeTab: tab }),
  increaseFontSize: () => set((s) => ({ fontSize: Math.min(24, s.fontSize + 1) })),
  decreaseFontSize: () => set((s) => ({ fontSize: Math.max(10, s.fontSize - 1) })),
  setNumbering: (map) => set({ numbering: map }),
  getNumber: (entryId) => get().numbering.get(entryId)?.num,
}))
