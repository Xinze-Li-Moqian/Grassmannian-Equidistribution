'use client'

import { usePathname } from 'next/navigation'
import ParticleBackground from './ParticleBackground'

// Full-screen readers omit global animation.
const BARE = ['/network/']

export function SiteBackground() {
  const path = usePathname() ?? ''
  if (path === '/' || path === '/people' || BARE.some((p) => path.startsWith(p))) return null

  // Dense enough for empty pages without competing with prose.
  return <ParticleBackground particleCount={110} mouseRadius={260} />
}
