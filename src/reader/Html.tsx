'use client'

import { memo } from 'react'

/**
 * A piece of compiled HTML. Memoised on the string: React compares `dangerouslySetInnerHTML` by object identity and
 * would otherwise rewrite the markup on every render — replacing the very link a card was opened from.
 */
export const Html = memo(function Html({ html, className, inline = false }: { html: string; className?: string; inline?: boolean }) {
  return inline
    ? <span className={className} dangerouslySetInnerHTML={{ __html: html }} />
    : <div className={className} dangerouslySetInnerHTML={{ __html: html }} />
})
