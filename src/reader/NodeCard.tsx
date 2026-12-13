'use client'

import { useState } from 'react'
import { auditBadge, KIND_WORD, labelNamesKind, SOURCE_LABEL, SOURCE_TITLE, verdictTone } from '@/lib/audit'
import type { NodeData, Part, Source, Status } from '@/lib/types'
import { Html } from './Html'
import { useReader } from './store'

/** Where a node lives in the text. */
export function placeOf(id: string, section: string): string {
  return `/read/${section}#${id}`
}

function SourceTag({ source, where }: { source: Source; where?: string }) {
  if (source === 'reader') return null
  return (
    <span className={`source source-${source}`} title={SOURCE_TITLE[source]}>
      {SOURCE_LABEL[source]}{where ? ` · ${where}` : ''}
    </span>
  )
}

/** A link to a node: hovering it opens the node's card, wherever it is. */
export function NodeLink({ id, children, jump = false }: { id: string; children?: React.ReactNode; jump?: boolean }) {
  const entry = useReader((s) => s.index[id])
  if (!entry) return <>{children ?? id}</>
  return (
    <a className="ref" href={placeOf(id, entry.section)} data-node={id} {...(jump ? { 'data-jump': '' } : {})}>
      {children ?? entry.plain}
    </a>
  )
}

/** The audit badge. For a GAP or an ERROR it leads, in one click, to the finding behind it. */
export function AuditBadge({ node }: { node: NodeData }) {
  const index = useReader((s) => s.index)
  const badge = auditBadge(node)
  if (!badge) return null
  const target = badge.target && index[badge.target]
  const cls = `badge badge-${badge.tone}`
  if (!target) return <span className={cls} title={badge.title}>{badge.text}</span>
  return (
    <a className={cls} title={badge.title} href={placeOf(target.id, target.section)} data-node={target.id} data-jump="">
      {badge.text}
    </a>
  )
}

/** The repair item a repair block belongs to, with the re-audit's verdict on the block; it opens the item's card. */
function RepairChip({ part }: { part: Part }) {
  const entry = useReader((s) => (part.repair ? s.index[part.repair] : undefined))
  if (!part.repair || !part.state) return null
  const verdict = (part.state.startsWith('re-audit: ') ? part.state.slice(10) : null) as Status | null
  const text = `${part.repair} · ${verdict ? `re-audit: ${verdict}` : 'awaiting re-audit'}`
  const title = verdict ? `Repair item ${part.repair}; the re-audit (REAUDIT.md) judges this block ${verdict}` : `Repair item ${part.repair}; the re-audit of this block is pending`
  const cls = `badge badge-${verdictTone(verdict)}`
  if (!entry) return <span className={cls} title={title}>{text}</span>
  return <a className={cls} title={title} href={placeOf(entry.id, entry.section)} data-node={entry.id}>{text}</a>
}

function AuditPanel({ node }: { node: NodeData }) {
  const a = node.audit
  const rows: React.ReactNode[] = []
  if (a.reaudit) {
    const r = a.reaudit
    rows.push(
      <li key="reaudit">
        <span className="audit-key">Re-audit</span> (REAUDIT.md){r.entry ? <>, ledger {r.entry}: {r.before === r.after ? <>{r.after}, unchanged</> : <>{r.before} → {r.after}</>}</> : r.after ? <>: {r.after}</> : <>: pending</>}
        {' — '}<Html inline className="prose-inline" html={r.text} />
      </li>,
    )
  }
  for (const e of a.entries) {
    rows.push(
      <li key={`e-${e.id}`}>
        <span className="audit-key">Ledger {e.id}</span> ({e.role}{e.share ? `: ${e.share}` : ''})
        {' — '}<Html inline className="prose-inline" html={e.status} />
        {e.note && <> <Html inline className="prose-inline" html={e.note} /></>}
      </li>,
    )
  }
  if (a.inherited) {
    rows.push(
      <li key="inherited">
        <span className="audit-key">Inherited</span> from ledger {a.inherited.entry}
        {' ('}{a.inherited.carriers.map((c, i) => <span key={c}>{i > 0 && ', '}<NodeLink id={c} /></span>)}{')'}
        {a.inherited.finding && <>, through <NodeLink id={a.inherited.finding} /></>}
      </li>,
    )
  }
  if (a.open.length) {
    rows.push(
      <li key="open">
        <span className="audit-key">Open before VERIFIED</span>
        <ul>{a.open.map((o, i) => <li key={i}>{o.entry}: <Html inline className="prose-inline" html={o.text} /></li>)}</ul>
      </li>,
    )
  }
  if (a.findings.length) {
    rows.push(<li key="findings"><span className="audit-key">Findings</span> {a.findings.map((f, i) => <span key={f}>{i > 0 && ', '}<NodeLink id={f} /></span>)}</li>)
  }
  if (a.repairs.length) {
    rows.push(<li key="repairs"><span className="audit-key">Repairs</span> {a.repairs.map((r, i) => <span key={r}>{i > 0 && ', '}<NodeLink id={r} /></span>)}</li>)
  }
  if (a.sources) {
    rows.push(
      <li key="sources">
        <span className="audit-key">Source check</span> of [{a.sources.ref}] in DEPENDENCIES.md:{' '}
        <Html inline className="prose-inline" html={a.sources.text} />
      </li>,
    )
  }
  if (a.uncited) {
    rows.push(
      <li key="uncited">
        <span className="audit-key">Used without a reference</span> (DEPENDENCIES.md):{' '}
        <Html inline className="prose-inline" html={a.uncited.comment} />
      </li>,
    )
  }
  for (const x of a.named) {
    rows.push(
      <li key={`n-${x.id}`}>
        <span className="audit-key">Named in ledger {x.id}</span>: <Html inline className="prose-inline" html={x.what} />
      </li>,
    )
  }
  if (!rows.length) return null
  return (
    <details className="part part-audit">
      <summary><span className="part-title">Audit</span><SourceTag source="audit" /></summary>
      <ul className="audit-list">{rows}</ul>
    </details>
  )
}

/**
 * A node as a card. The same card is used in the text, in the stack of hovering cards, and beside the graph;
 * only its frame differs. The title leads to the node's place in the text.
 */
export function NodeCard({ node, variant, onClose }: {
  node: NodeData
  variant: 'inline' | 'layer' | 'panel'
  onClose?: () => void
}) {
  const [showUsedIn, setShowUsedIn] = useState(false)
  const index = useReader((s) => s.index)
  const usedIn = node.usedIn.filter((id) => index[id])
  const titleId = `${variant}-${node.id}-title`
  return (
    <article className={`card card-${variant} kind-${node.kind}`} id={variant === 'inline' ? node.id : undefined} aria-labelledby={titleId}>
      <header className="card-head">
        <a className="card-title" id={titleId} href={placeOf(node.id, node.section)} title="Go to its place in the text">
          {!labelNamesKind(node) && <span className="card-kind">{KIND_WORD[node.kind]}</span>}
          <Html inline className="card-label" html={node.label} />
          {node.title && <span className="card-name"> — <Html inline html={node.title} /></span>}
        </a>
        <span className="card-actions">
          <AuditBadge node={node} />
          {usedIn.length > 0 && (
            <button type="button" className="card-button" aria-expanded={showUsedIn} onClick={() => setShowUsedIn((v) => !v)}>
              Used in {usedIn.length}
            </button>
          )}
          {onClose && (
            <button type="button" className="card-button card-close" aria-label="Close card" data-close="" onClick={onClose}>×</button>
          )}
        </span>
      </header>
      {showUsedIn && (
        <ol className="used-in">
          {usedIn.map((id) => <li key={id}><NodeLink id={id} /></li>)}
        </ol>
      )}
      <div className="card-statement">
        <SourceTag source={node.source} where={node.where} />
        <Html html={node.statement} className="prose" />
      </div>
      {node.parts.map((p, i) => (
        <details key={i} className={`part part-${p.kind} source-rule-${p.source}`} open={variant === 'panel' && p.kind === 'proof'}>
          <summary>
            <Html inline className="part-title" html={p.title} />
            <RepairChip part={p} />
            <SourceTag source={p.source} where={p.where} />
          </summary>
          {p.html !== undefined && <Html html={p.html} className="prose" />}
          {p.note && (
            <div className="part-note">
              <span className="part-note-head">Checked for this repair</span>
              <Html html={p.note} className="prose" />
            </div>
          )}
          {p.at && <p className="part-at">In the draft: <a href={p.at.href}>{p.at.text}</a>.</p>}
        </details>
      ))}
      {node.corrections.length > 0 && (
        <details className="part part-corrections source-rule-audit">
          <summary><span className="part-title">Corrected against the audit ({node.corrections.length})</span><SourceTag source="audit" /></summary>
          <ul className="audit-list">
            {node.corrections.map((c, i) => <li key={i}><span className="audit-key">{c.field}</span>: <Html inline className="prose-inline" html={c.why} /></li>)}
          </ul>
        </details>
      )}
      <AuditPanel node={node} />
      {node.url && <p className="card-url"><a href={node.url} target="_blank" rel="noreferrer">{node.url}</a></p>}
    </article>
  )
}
