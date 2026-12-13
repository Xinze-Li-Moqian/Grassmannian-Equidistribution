'use client'

import { useEffect } from 'react'
import { useReader, type Theme } from './store'

/** Light or dark; the choice is kept in this browser. The page script in the root layout applies it before the first paint. */
export function ThemeToggle() {
  const theme = useReader((s) => s.theme)
  const setTheme = useReader((s) => s.setTheme)
  useEffect(() => {
    setTheme(document.documentElement.classList.contains('light') ? 'light' : 'dark')
  }, [setTheme])
  const flip = () => {
    const next: Theme = theme === 'dark' ? 'light' : 'dark'
    document.documentElement.classList.toggle('light', next === 'light')
    try { window.localStorage.setItem('theme', next) } catch { /* private window: the choice lasts for this page only */ }
    setTheme(next)
  }
  return (
    <button type="button" className="topbar-button" onClick={flip} aria-label={theme === 'dark' ? 'Light theme' : 'Dark theme'}>
      {theme === 'dark' ? 'Light' : 'Dark'}
    </button>
  )
}
