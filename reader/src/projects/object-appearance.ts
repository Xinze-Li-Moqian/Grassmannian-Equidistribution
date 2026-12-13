'use client'

import { useCallback, useSyncExternalStore } from 'react'
import type { GraphObjectAppearance } from '@clok/astrolabe/appearance'

/** A graph appearance published within one project and one color selection. */
export interface ProjectObjectAppearance extends GraphObjectAppearance {
  readonly projectId: string
  readonly colorBy: string
}

const documents = new Map<string, ProjectObjectAppearance>()
const listeners = new Map<string, Set<() => void>>()

function notify(projectId: string) {
  listeners.get(projectId)?.forEach(listener => listener())
}

/** Add project scope to an already-complete graph appearance. */
export function createProjectObjectAppearance(
  projectId: string,
  colorBy: string,
  appearance: GraphObjectAppearance,
): ProjectObjectAppearance {
  return Object.freeze({ projectId, colorBy, ...appearance })
}

/** Publish only complete successful results; callers retain old data while loading/failing. */
export function publishObjectAppearance(document: ProjectObjectAppearance) {
  documents.set(document.projectId, document)
  notify(document.projectId)
}

/** Project navigation is the only lifecycle event that clears an appearance. */
export function clearObjectAppearance(projectId: string) {
  if (!documents.delete(projectId)) return
  notify(projectId)
}

export function getObjectAppearance(projectId: string): ProjectObjectAppearance | null {
  return documents.get(projectId) ?? null
}

export function subscribeObjectAppearance(projectId: string, listener: () => void): () => void {
  const projectListeners = listeners.get(projectId) ?? new Set<() => void>()
  projectListeners.add(listener)
  listeners.set(projectId, projectListeners)
  return () => {
    projectListeners.delete(listener)
    if (projectListeners.size === 0) listeners.delete(projectId)
  }
}

/** Stable React subscription scoped to one project; server rendering has no appearance. */
export function useObjectAppearance(projectId: string): ProjectObjectAppearance | null {
  const subscribe = useCallback(
    (listener: () => void) => subscribeObjectAppearance(projectId, listener),
    [projectId],
  )
  const getSnapshot = useCallback(() => getObjectAppearance(projectId), [projectId])
  return useSyncExternalStore(subscribe, getSnapshot, () => null)
}
