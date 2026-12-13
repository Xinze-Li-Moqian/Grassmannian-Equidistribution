'use client'

import { create } from 'zustand'
import type { GraphViewerPhysics } from '@clok/astrolabe'

interface GraphViewerPreferences extends GraphViewerPhysics {
  showLabels: boolean
  setGravity: (value: number) => void
  setRepulsion: (value: number) => void
  setLinkDistance: (value: number) => void
  setFriction: (value: number) => void
  toggleLabels: () => void
  reset: () => void
}

export const GRAPH_VIEWER_DEFAULTS = {
  gravity: 50,
  repulsion: 100,
  linkDistance: 30,
  friction: 40,
  showLabels: false,
} as const satisfies GraphViewerPhysics & { showLabels: boolean }

export const useGraphViewerPreferences = create<GraphViewerPreferences>((set) => ({
  ...GRAPH_VIEWER_DEFAULTS,
  setGravity: (gravity) => set({ gravity }),
  setRepulsion: (repulsion) => set({ repulsion }),
  setLinkDistance: (linkDistance) => set({ linkDistance }),
  setFriction: (friction) => set({ friction }),
  toggleLabels: () => set((state) => ({ showLabels: !state.showLabels })),
  reset: () => set(GRAPH_VIEWER_DEFAULTS),
}))
