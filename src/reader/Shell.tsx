import type { Network, Section } from '@/lib/types'
import { ThemeToggle } from './ThemeToggle'

const PART_TITLE: Record<Section['part'], string> = {
  draft: 'The draft',
  network: 'The network',
  audit: 'The audit',
  repair: 'The repairs',
  reaudit: 'The re-audit',
}

function sectionLabel(s: Section): string {
  return s.number ? `${s.number}. ${s.title}` : s.title
}

/** How many statements of a section carry a GAP or an ERROR, so that the contents show them at a glance. */
function flagsOf(network: Network, s: Section): { gap: number; error: number } {
  let gap = 0
  let error = 0
  for (const b of s.blocks) {
    if (b.t !== 'node') continue
    const status = network.nodes[b.id].audit.status
    if (status === 'GAP') gap++
    if (status === 'ERROR') error++
  }
  return { gap, error }
}

/** The frame of every page: the title bar, the contents on the left, the page, and what is on it on the right. */
export function Shell({ network, current, toc, children }: {
  network: Network
  current: string
  toc?: React.ReactNode
  children: React.ReactNode
}) {
  const parts = (['draft', 'network', 'audit', 'repair', 'reaudit'] as const)
    .map((part) => ({ part, sections: network.sections.filter((s) => s.part === part) }))
    .filter((p) => p.sections.length)
  return (
    <div className={`shell${toc ? '' : ' shell-wide'}`}>
      <header className="topbar">
        <a className="topbar-title" href="/read/front">{network.title}</a>
        <nav className="topbar-nav" aria-label="Views">
          <a href="/read/front" aria-current={current !== 'graph' ? 'page' : undefined}>Read</a>
          <a href="/graph" aria-current={current === 'graph' ? 'page' : undefined}>Graph</a>
        </nav>
        <ThemeToggle />
      </header>
      <nav className="contents" aria-label="Contents">
        {parts.map(({ part, sections }) => (
          <div key={part} className="contents-part">
            <div className="contents-head">{PART_TITLE[part]}</div>
            <ol>
              {sections.map((s) => {
                const f = flagsOf(network, s)
                return (
                  <li key={s.id}>
                    <a href={`/read/${s.id}`} aria-current={s.id === current ? 'page' : undefined}>
                      <span>{sectionLabel(s)}</span>
                      {f.gap > 0 && <span className="flag flag-gap" title={`${f.gap} statement(s) with status GAP`}>{f.gap}</span>}
                      {f.error > 0 && <span className="flag flag-error" title={`${f.error} statement(s) with status ERROR`}>{f.error}</span>}
                    </a>
                  </li>
                )
              })}
            </ol>
          </div>
        ))}
      </nav>
      <main className="main">{children}</main>
      {toc && <aside className="toc" aria-label="On this page">{toc}</aside>}
    </div>
  )
}

export { sectionLabel }
