'use client'

import { createContext } from 'react'

/** Preloaded records let entry cards render synchronously without per-card fetches. */
export const EntriesContext = createContext<Record<string, { record: string }> | undefined>(undefined)
