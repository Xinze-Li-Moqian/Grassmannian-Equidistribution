'use client'

import { useSyncExternalStore } from 'react'

type SiteColorScheme = 'dark' | 'light'

const listeners = new Set<() => void>()

function getSiteColorScheme(): SiteColorScheme {
  if (typeof document === 'undefined') return 'dark'
  return document.documentElement.classList.contains('light') ? 'light' : 'dark'
}

function subscribeSiteColorScheme(listener: () => void): () => void {
  listeners.add(listener)
  return () => listeners.delete(listener)
}

/** The only runtime mutation path for the persisted site theme. */
export function setSiteColorScheme(scheme: SiteColorScheme) {
  document.documentElement.classList.toggle('light', scheme === 'light')
  try { localStorage.setItem('theme', scheme) } catch { /* ignore */ }
  listeners.forEach(listener => listener())
}

export function useSiteColorScheme(): SiteColorScheme {
  return useSyncExternalStore(
    subscribeSiteColorScheme,
    getSiteColorScheme,
    () => 'dark',
  )
}
