'use client'

import { SunIcon, MoonIcon } from '@heroicons/react/24/outline'
import { setSiteColorScheme, useSiteColorScheme } from './theme'

/** Swap semantic UI tokens without transforming canonical data colors. */
export function ThemeToggle({ className }: { className?: string }) {
  const scheme = useSiteColorScheme()
  const light = scheme === 'light'

  const toggle = () => {
    setSiteColorScheme(light ? 'dark' : 'light')
  }

  return (
    <button
      onClick={toggle}
      title={light ? 'Switch to dark mode' : 'Switch to light mode'}
      aria-label={light ? 'Switch to dark mode' : 'Switch to light mode'}
      className={className ?? 'hover:text-[color-mix(in_srgb,var(--text-primary)_75%,transparent)] transition-colors'}
    >
      {light ? <MoonIcon className="w-4 h-4" /> : <SunIcon className="w-4 h-4" />}
    </button>
  )
}
