'use client'

import { useObjectAppearance } from '@/projects/object-appearance'
import { deriveTextAccent, READER_SURFACE_COLORS } from '@/shared/color'
import { useSiteColorScheme } from '@/site/theme'
import { categoryFromRecord, getReaderCategoryFallback } from './entry-colors'

export interface ReaderObjectAppearance {
  /** Canonical mark color shared with the graph node. */
  readonly markColor: string
  /** Same-hue derivative safe for normal text on the Reader canvas. */
  readonly textAccent: string
  /** False only while this object is using its deterministic category fallback. */
  readonly resolved: boolean
}

function safeTextAccent(markColor: string, fallback: string, background: string): string {
  try {
    return deriveTextAccent(markColor, background)
  } catch {
    return fallback
  }
}

/** Reader-specific materialization of a canonical graph mark. */
export function resolveReaderObjectAppearance(
  sharedColor: string | undefined,
  fallbackMarkColor: string,
  background: string = READER_SURFACE_COLORS.dark,
): ReaderObjectAppearance {
  const markColor = sharedColor ?? fallbackMarkColor
  return {
    markColor,
    textAccent: safeTextAccent(markColor, fallbackMarkColor, background),
    resolved: sharedColor !== undefined,
  }
}

/** Reader adapter: shared graph appearance first, stable category color during first load. */
export function useReaderObjectAppearance({
  projectId,
  objectId,
  record,
  category,
}: {
  projectId: string
  objectId: string
  record?: string | null
  category?: unknown
}) {
  const fallbackCategory = category === undefined && record
    ? categoryFromRecord(record)
    : category
  const scheme = useSiteColorScheme()
  const appearance = useObjectAppearance(projectId)
  return resolveReaderObjectAppearance(
    appearance?.colors[objectId],
    getReaderCategoryFallback(fallbackCategory),
    READER_SURFACE_COLORS[scheme],
  )
}
