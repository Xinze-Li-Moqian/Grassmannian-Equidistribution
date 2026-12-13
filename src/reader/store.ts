'use client'

import { createContext, createElement, useContext, useState } from 'react'
import { createStore, useStore, type StoreApi } from 'zustand'
import type { NodeData, NodeIndexEntry } from '@/lib/types'

/** One open card. Layer 0 is opened from the text; layer d+1 from a link inside layer d. */
export interface Layer {
  key: number
  id: string
  anchor: HTMLElement
  pinned: boolean
  /** Move the keyboard focus into the card when it opens (it was opened by a click). */
  focus: boolean
}

export type Theme = 'dark' | 'light'

export interface GraphChoice {
  color: 'audit' | 'kind' | 'section' | 'importance' | 'community'
  size: 'uniform' | 'importance' | 'degree' | 'in-degree'
  cluster: 'none' | 'louvain' | 'sort'
  labels: boolean
}

export interface ReaderState {
  /** A small entry for every node, from the server. */
  index: Record<string, NodeIndexEntry>
  /** Full nodes known so far; all of them once fetched. */
  nodes: Record<string, NodeData>
  complete: boolean
  layers: Layer[]
  theme: Theme
  graph: GraphChoice
  /** The node selected in the dependency graph. */
  selected: string | null

  loadAll: () => Promise<void>
  open: (depth: number, id: string, anchor: HTMLElement, how: { pin: boolean; focus: boolean }) => void
  pin: (depth: number) => void
  closeFrom: (depth: number) => void
  setTheme: (theme: Theme) => void
  setGraph: (patch: Partial<GraphChoice>) => void
  select: (id: string | null) => void
}

function makeStore(index: Record<string, NodeIndexEntry>): StoreApi<ReaderState> {
  let nextKey = 1
  let loading: Promise<void> | null = null
  return createStore<ReaderState>((set, get) => ({
    index,
    nodes: {},
    complete: false,
    layers: [],
    theme: 'dark',
    graph: { color: 'audit', size: 'uniform', cluster: 'none', labels: true },
    selected: null,

    loadAll: () => {
      if (get().complete) return Promise.resolve()
      loading ??= fetch('/api/network')
        .then((r) => {
          if (!r.ok) throw new Error(`/api/network: ${r.status}`)
          return r.json() as Promise<Record<string, NodeData>>
        })
        .then((nodes) => set({ nodes, complete: true }))
        .finally(() => { loading = null })
      return loading
    },

    open: (depth, id, anchor, how) => set((s) => {
      if (depth > s.layers.length) return s
      const here = s.layers[depth]
      if (here && here.id === id && here.anchor === anchor) {
        if (!how.pin || here.pinned) return s
        const layers = s.layers.slice(0, depth + 1)
        layers[depth] = { ...here, pinned: true, focus: how.focus }
        return { layers }
      }
      // a card opened by hovering never takes the place of one the reader pinned
      if (here?.pinned && !how.pin) return s
      return { layers: [...s.layers.slice(0, depth), { key: nextKey++, id, anchor, pinned: how.pin, focus: how.focus }] }
    }),
    pin: (depth) => set((s) => {
      const here = s.layers[depth]
      if (!here || here.pinned) return s
      const layers = [...s.layers]
      layers[depth] = { ...here, pinned: true }
      return { layers }
    }),
    closeFrom: (depth) => set((s) => (depth >= s.layers.length ? s : { layers: s.layers.slice(0, depth) })),
    setTheme: (theme) => set({ theme }),
    setGraph: (patch) => set((s) => ({ graph: { ...s.graph, ...patch } })),
    select: (selected) => set({ selected }),
  }))
}

const ReaderContext = createContext<StoreApi<ReaderState> | null>(null)

/** The reader's single store: cards, the node cache, the theme and the graph's choices all live here. */
export function ReaderStore({ index, children }: { index: Record<string, NodeIndexEntry>; children: React.ReactNode }) {
  const [store] = useState(() => makeStore(index))
  return createElement(ReaderContext.Provider, { value: store }, children)
}

export function useReaderApi(): StoreApi<ReaderState> {
  const store = useContext(ReaderContext)
  if (!store) throw new Error('useReader outside <ReaderStore>')
  return store
}

export function useReader<T>(selector: (s: ReaderState) => T): T {
  return useStore(useReaderApi(), selector)
}
