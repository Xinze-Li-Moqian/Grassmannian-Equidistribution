import { getCategoryColor } from '@clok/astrolabe/colors'

/** UI roles for Reader prose and chrome; object identity accents are passed separately. */
export const READER_UI_COLORS = {
  textPrimary: 'var(--text-primary)',
  textSecondary: 'var(--text-secondary)',
  textMuted: 'var(--text-tertiary)',
  positive: 'var(--status-success)',
  warning: 'var(--status-warning)',
  negative: 'var(--status-error)',
} as const

/** Default-sort fallback; it is replaced as soon as shared appearance arrives. */
export function getReaderCategoryFallback(category: unknown): string {
  return typeof category === 'string' && category.trim()
    ? getCategoryColor(category.trim())
    : getCategoryColor('')
}

export function categoryFromRecord(record: string): string {
  try {
    const parsed: unknown = JSON.parse(record)
    if (!parsed || typeof parsed !== 'object' || Array.isArray(parsed)) return ''
    const category = (parsed as Record<string, unknown>).sort
    return typeof category === 'string' ? category : ''
  } catch {
    return ''
  }
}
