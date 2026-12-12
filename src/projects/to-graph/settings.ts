'use client'

import { useLayoutEffect } from 'react'
import { create } from 'zustand'
import {
  CLUSTER_OPTION_IDS,
  COLOR_OPTION_IDS,
  SIZE_OPTION_IDS,
  type ClusterOptionId,
  type ColorOptionId,
  type SizeOptionId,
} from '@clok/astrolabe/catalog'

export const SOURCE_OPTIONS = ['all', 'tex', 'lean', 'bib'] as const
export {
  CLUSTER_OPTION_IDS as CLUSTER_OPTIONS,
  COLOR_OPTION_IDS as COLOR_OPTIONS,
  SIZE_OPTION_IDS as SIZE_OPTIONS,
}

export interface GraphSettings {
  /** Which cards to draw. `all` is every source in the network. */
  source: (typeof SOURCE_OPTIONS)[number]
  sizeBy: SizeOptionId
  colorBy: ColorOptionId
  cluster: ClusterOptionId
  /** How strongly clusters separate toward their targets and tighten internally, 0–100. */
  clusterStrength: number
  /** How far quantitative radii spread from the uniform baseline, 0–100. */
  sizeSpread: number
  /** How sequential colors redistribute long-tailed values, 0–100. */
  colorBalance: number
  /** How strongly colors separate from a neutral mid-tone, 0–100. */
  colorSeparation: number
}

export const GRAPH_DEFAULTS: GraphSettings = {
  source: 'all',
  sizeBy: 'importance',
  colorBy: 'importance',
  cluster: 'louvain',
  clusterStrength: 90,
  sizeSpread: 50,
  colorBalance: 50,
  colorSeparation: 50,
}

interface Store extends GraphSettings {
  activeSessionKey: string | null
  enterSession: (sessionKey: string) => void
  set: <K extends keyof GraphSettings>(key: K, value: GraphSettings[K]) => void
  update: (patch: Partial<GraphSettings>) => void
}

/** Project source policy plus choices exposed by the graph presentation capability. */
export const useGraphSettings = create<Store>((set) => ({
  ...GRAPH_DEFAULTS,
  activeSessionKey: null,
  enterSession: (sessionKey) => set((state) => (
    state.activeSessionKey === sessionKey
      ? state
      : {
          activeSessionKey: sessionKey,
          sizeBy: GRAPH_DEFAULTS.sizeBy,
          colorBy: GRAPH_DEFAULTS.colorBy,
          cluster: GRAPH_DEFAULTS.cluster,
        }
  )),
  set: (key, value) => set({ [key]: value } as Partial<Store>),
  update: (patch) => set(patch),
}))

/** Reset presentation channels exactly once when a different graph session becomes active. */
export function useGraphSettingsSession(sessionKey: string): boolean {
  const activeSessionKey = useGraphSettings((state) => state.activeSessionKey)
  const enterSession = useGraphSettings((state) => state.enterSession)

  useLayoutEffect(() => {
    enterSession(sessionKey)
  }, [enterSession, sessionKey])

  return activeSessionKey === sessionKey
}
