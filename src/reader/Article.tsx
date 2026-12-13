import { SOURCE_LABEL, SOURCE_TITLE } from '@/lib/audit'
import type { Network, NodeData, Section, Source } from '@/lib/types'
import { Html } from './Html'
import { AuditBadge, NodeCard, NodeLink } from './NodeCard'
import { sectionLabel } from './Shell'

const INTRO: Partial<Record<Section['part'], { source: Source; text: string }>> = {
  audit: { source: 'audit', text: 'This part is the audit’s. Its texts are taken from audit/ — those of AUDIT.md translated from Chinese — and every statement it is about is linked.' },
  repair: { source: 'repair', text: 'This part is the repairs’, written after the audit (source/repair.py). The draft is unchanged: each repair stands beside the text it concerns, on its node.' },
  reaudit: { source: 'reaudit', text: 'This part is audit/REAUDIT.md, verbatim: the re-audit of the repairs. It alone sets the repairs’ verdicts and any change of an audit status.' },
}

/** A section of the reader: the draft's text with its statements in place, or a part of the network or of the audit. */
export function Article({ network, section, nodes }: { network: Network; section: Section; nodes: Record<string, NodeData> }) {
  const front = section.id === 'front'
  return (
    <article className={`article article-${section.part}`}>
      {front ? <h1 className="paper-title">{network.title}</h1> : <h1>{sectionLabel(section)}</h1>}
      {INTRO[section.part] && (() => {
        const { source, text } = INTRO[section.part]!
        return <p className="part-intro"><span className={`source source-${source}`} title={SOURCE_TITLE[source]}>{SOURCE_LABEL[source]}</span> {text}</p>
      })()}
      {section.blocks.map((b, i) => {
        switch (b.t) {
          case 'page':
            return <div key={i} className="page-mark" id={`p${b.n}`}>p. {b.n}</div>
          case 'heading':
            return <h2 key={i} id={b.anchor}>{b.text}</h2>
          case 'text':
            return b.source !== 'reader' && b.source !== section.part && !(section.part === 'draft')
              ? (
                <div key={i} className={`prose block source-text-${b.source} source-rule-${b.source} foreign-block`}>
                  <span className={`source source-${b.source}`} title={SOURCE_TITLE[b.source]}>{SOURCE_LABEL[b.source]}</span>
                  <Html html={b.html} />
                </div>
              )
              : <div key={i} className={`prose block source-text-${b.source}`} dangerouslySetInnerHTML={{ __html: b.html }} />
          case 'quote':
            return <blockquote key={i} className="prose block" dangerouslySetInnerHTML={{ __html: b.html }} />
          case 'node':
            return <NodeCard key={i} node={nodes[b.id]} variant="inline" />
          case 'proof': {
            const n = nodes[b.of]
            const part = n.parts.find((p) => p.kind === 'proof' && p.source === 'draft')!
            return (
              <section key={i} className="proof-block" id={`proof-${b.of}`}>
                <header className="proof-head">
                  <NodeLink id={b.of}><Html inline html={part.title} /></NodeLink>
                  <AuditBadge node={n} />
                  <span className="source source-draft" title={SOURCE_TITLE.draft}>{SOURCE_LABEL.draft}{part.where ? ` · ${part.where}` : ''}</span>
                </header>
                <Html className="prose" html={part.html ?? ''} />
              </section>
            )
          }
          case 'readas':
            return (
              <p key={i} className="readas">
                Read as {b.ids.map((id, k) => <span key={id}>{k > 0 && ', '}<NodeLink id={id} /></span>)}
              </p>
            )
        }
      })}
    </article>
  )
}

/** What is on the page: its headings and its statements, each with its audit badge. */
export function OnThisPage({ section, nodes }: { section: Section; nodes: Record<string, NodeData> }) {
  const items = section.blocks.filter((b) => b.t === 'heading' || b.t === 'node')
  if (!items.length) return null
  return (
    <>
      <div className="toc-head">On this page</div>
      <ol className="toc-list">
        {items.map((b, i) => b.t === 'heading'
          ? <li key={i} className="toc-heading"><a href={`#${b.anchor}`}>{b.text}</a></li>
          : b.t === 'node' && (
            <li key={i} className="toc-node">
              <a href={`#${b.id}`}>{nodes[b.id].plain.split(' — ')[0]}</a>
              <AuditBadge node={nodes[b.id]} />
            </li>
          ))}
      </ol>
    </>
  )
}
