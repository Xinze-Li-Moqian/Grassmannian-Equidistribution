#!/usr/bin/env node
// Compile the vault written by source/make_vault.py into what the reader reads:
//
//   node scripts/vault-export.mjs --vault vault --out .compiled
//   → <out>/<topic>/network.json
//
// Every text is rendered here, once: Markdown with remark, formulas with KaTeX. A formula KaTeX cannot render stops the
// compilation with its node and source, so the reader never shows a formula error. Links [[id|text]] become anchors that
// carry the node id (the reader opens a card on them) and point at the node's place in the text. What the network
// contains is never stored twice: "Used in", reading order and places are computed here from the cards and sections.
import fs from 'node:fs'
import path from 'node:path'
import { unified } from 'unified'
import remarkParse from 'remark-parse'
import remarkGfm from 'remark-gfm'
import remarkMath from 'remark-math'
import remarkRehype from 'remark-rehype'
import rehypeKatex from 'rehype-katex'
import { visit } from 'unist-util-visit'
import { toJsxRuntime } from 'hast-util-to-jsx-runtime'
import { Fragment, jsx, jsxs } from 'react/jsx-runtime'
import { renderToStaticMarkup } from 'react-dom/server'

const WIKILINK = /\[\[([A-Za-z][^|[\]]*)\|([^\]]*)\]\]/g

function readFront(file) {
  const text = fs.readFileSync(file, 'utf8')
  const end = text.indexOf('\n---\n', 4)
  if (!text.startsWith('---\n') || end < 0) throw new Error(`${file}: no front matter`)
  return { meta: JSON.parse(text.slice(4, end)), body: text.slice(end + 5) }
}

// ── reading the vault ───────────────────────────────────────────────────────

function readCard(file) {
  const { meta, body } = readFront(file)
  const [head, ...rest] = body.split(/\n(?=%% part \{)/)
  const statement = head.split('\n## Statement\n')[1]
  if (statement === undefined) throw new Error(`${file}: no statement`)
  const parts = rest.map((chunk) => {
    const nl = chunk.indexOf('\n')
    const pm = JSON.parse(chunk.slice('%% part '.length, chunk.lastIndexOf(' %%', nl)))
    const after = chunk.slice(nl + 1).replace(/^## .*\n/, '')
    return 'at' in pm ? pm : { ...pm, body: after.trim() }
  })
  return { ...meta, statement: statement.trim(), parts }
}

function readSection(file) {
  const { meta, body } = readFront(file)
  const blocks = []
  let from = null   // the source of a fenced text that is not the section's own
  for (const chunk of body.replace(/^\n?# .*\n/, '').trim().split(/\n\n/)) {
    let m
    if ((m = /^%% from (\w+) %%$/.exec(chunk))) from = m[1]
    else if (chunk === '%% end %%') from = null
    else if ((m = /^%% page (\d+) %%$/.exec(chunk))) blocks.push({ t: 'page', n: Number(m[1]) })
    else if ((m = /^%% readas (.+) %%$/.exec(chunk))) blocks.push({ t: 'readas', ids: m[1].split(' ') })
    else if ((m = /^!\[\[([^\]#]+)#Proof\]\]$/.exec(chunk))) blocks.push({ t: 'proof', of: m[1] })
    else if ((m = /^!\[\[([^\]#]+)\]\]$/.exec(chunk))) blocks.push({ t: 'node', id: m[1] })
    else if ((m = /^## (.*) \^([\w-]+)$/.exec(chunk))) blocks.push({ t: 'heading', text: m[1], anchor: m[2] })
    else if (chunk.split('\n').every((l) => l.startsWith('> '))) blocks.push({ t: 'quote', md: chunk.replace(/^> /gm, ''), from })
    else blocks.push({ t: 'text', md: chunk, from })
  }
  if (from) throw new Error(`${file}: a "%% from ${from} %%" fence is not closed`)
  // a text block of the source may hold several paragraphs; they were split above and are joined again
  const joined = []
  for (const b of blocks) {
    const prev = joined[joined.length - 1]
    if (b.t === 'text' && prev?.t === 'text' && prev.from === b.from && meta.part !== 'draft') prev.md += '\n\n' + b.md
    else joined.push(b)
  }
  return { ...meta, blocks: joined }
}

function walk(dir) {
  return fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) =>
    e.isDirectory() ? walk(path.join(dir, e.name)) : e.name.endsWith('.md') ? [path.join(dir, e.name)] : [])
}

// ── rendering ───────────────────────────────────────────────────────────────

/** Anchors for [[id|text]] links: node links open cards; section links only navigate. */
function rehypeLinks({ place }) {
  return (tree) => {
    visit(tree, 'element', (node) => {
      if (node.tagName !== 'a') return
      const href = String(node.properties.href || '')
      if (href.startsWith('node:')) {
        const id = href.slice(5)
        node.properties = { href: place(id), className: ['ref'], dataNode: id }
      } else if (href.startsWith('sec:')) {
        node.properties = { href: place(href), className: ['sec-ref'] }
      } else {
        node.properties = { ...node.properties, target: '_blank', rel: 'noreferrer' }
      }
    })
  }
}

/** `$$…$$` written inside a line is a displayed formula: give it lines of its own, as remark-math wants. */
function displays(md) {
  return md.replace(/[ \t]*\$\$([\s\S]+?)\$\$[ \t]*/g, (_, body) => `\n$$\n${body.trim()}\n$$\n`)
    .replace(/\n\n(\$\$\n)/g, '\n$1').replace(/\n{3,}/g, '\n\n').trim()
}

function makeRenderer(place) {
  const processor = unified()
    .use(remarkParse)
    .use(remarkGfm)
    .use(remarkMath)
    .use(remarkRehype)
    .use(rehypeKatex, { strict: 'ignore', trust: false })
    .use(rehypeLinks, { place })
  return (md, where, { inline = false } = {}) => {
    const source = displays(md).replace(WIKILINK, (_, id, label) => `[${label}](${id.startsWith('sec:') ? id : 'node:' + id})`)
    const tree = processor.runSync(processor.parse(source))
    visit(tree, 'element', (n) => {
      if ((n.properties.className || []).includes('katex-error')) {
        throw new Error(`KaTeX cannot render a formula in ${where}: ${n.properties.title || ''}\n${md.slice(0, 400)}`)
      }
    })
    let children = tree.children
    if (inline && children.length === 1 && children[0].tagName === 'p') children = children[0].children
    return renderToStaticMarkup(toJsxRuntime({ type: 'root', children }, { Fragment, jsx, jsxs }))
  }
}

const UNI = [['\\mathcal P', '𝒫'], ['\\mathcal N', '𝒩'], ['\\mathcal C', '𝒞'], ['\\mathcal O', '𝒪'], ['\\mathrm{Met}^\\infty', 'Met∞'],
  ['\\mathrm{Prob}', 'Prob'], ['\\mathrm{WF}_A', 'WF_A'], ['\\mathbb{RP}', 'ℝP'], ['\\varphi', 'φ'], ['\\nu', 'ν'], ['\\eta', 'η'],
  ['\\gamma', 'γ'], ['\\ell', 'ℓ'], ['\\alpha', 'α'], ['\\Lambda', 'Λ'], ['\\mu', 'μ'], ['\\chi', 'χ'], ['\\rho', 'ρ'], ['\\pm', '±'],
  ['\\ge', '≥'], ['\\le', '≤'], ['\\varnothing', '∅'], ['\\mapsto', '↦'], ['\\cup', '∪'], ['\\sin', 'sin'], ['\\pi', 'π'],
  ['\\infty', '∞'], ['\\to', '→']]

/** A plain-text form of a short label, for the graph canvas and for tooltips. */
function plain(md) {
  return md.replace(/\$([^$]*)\$/g, (_, t) => {
    for (const [a, b] of UNI) t = t.split(a).join(b)
    return t.replace(/[_^]\{?([^{}\s]+?)\}?(?=[\s,)]|$)/g, '$1').replace(/[{}\\]/g, '')
  }).replace(/\*\*?|`/g, '')
}

/** The audit field, its texts rendered: ledger status lines and claims, open items, source checks. */
function renderAudit(c, render) {
  const a = c.audit
  const r = (md, what) => render(md, `${c.id} (audit: ${what})`, { inline: true })
  return {
    ...a,
    entries: a.entries.map((e) => ({ ...e, status: r(e.status, e.id), claim: r(e.claim, e.id), note: e.note ? r(e.note, e.id) : '' })),
    named: a.named.map((x) => ({ ...x, what: r(x.what, x.id) })),
    open: a.open.map((x) => ({ ...x, text: r(x.text, x.entry) })),
    sources: a.sources ? { ...a.sources, text: r(a.sources.text, 'sources') } : null,
    uncited: a.uncited ? { ...a.uncited, comment: r(a.uncited.comment, 'uncited'), result: r(a.uncited.result, 'uncited') } : null,
    ...(a.reaudit ? { reaudit: { ...a.reaudit, text: r(a.reaudit.text, 're-audit') } } : {}),
  }
}

// ── main ────────────────────────────────────────────────────────────────────

function main() {
  const argv = process.argv.slice(2)
  const flag = (name) => { const i = argv.indexOf(`--${name}`); return i < 0 ? null : argv[i + 1] }
  if (!flag('vault') || !flag('out')) {
    console.error('[vault-export] --vault <dir> and --out <dir> are both required')
    process.exit(1)
  }
  const vault = path.resolve(flag('vault'))
  const sectionFiles = fs.readdirSync(vault).filter((f) => /^\d\d-.*\.md$/.test(f)).sort()
  const sections = sectionFiles.map((f) => readSection(path.join(vault, f)))
  const first = sections[0]
  const topic = first.topic
  const cards = walk(path.join(vault, 'GEHypergraph', 'atoms')).map(readCard)
  const byId = new Map(cards.map((c) => [c.id, c]))

  const place = (target) => {
    if (target.startsWith('sec:')) {
      const key = target.slice(4)
      if (sections.some((s) => s.id === key)) return `/read/${key}`
      const sid = first.subsections[key]
      if (!sid) throw new Error(`unknown section reference ${target}`)
      return key.includes('.') ? `/read/${sid}#sec-${key.replace('.', '-')}` : `/read/${sid}`
    }
    const card = byId.get(target)
    if (!card) throw new Error(`link to unknown node ${target}`)
    return `/read/${card.section}#${target}`
  }
  const render = makeRenderer(place)

  // reading order: the order in which nodes are placed in the sections
  const order = []
  for (const s of sections) for (const b of s.blocks) if (b.t === 'node') order.push(b.id)
  if (order.length !== cards.length || new Set(order).size !== cards.length) {
    throw new Error(`every node must be placed exactly once (${order.length} placements, ${cards.length} nodes)`)
  }
  const rank = new Map(order.map((id, i) => [id, i]))

  const targetsOf = (c) => [...c.about, ...c.uses, ...(c.work ? [c.work] : []), ...c.read_at.map((r) => r.id)]
  const usedIn = new Map(cards.map((c) => [c.id, new Set()]))
  for (const c of cards) for (const t of targetsOf(c)) if (t !== c.id) usedIn.get(t).add(c.id)

  const nodes = {}
  for (const c of cards) {
    nodes[c.id] = {
      id: c.id, kind: c.kind, section: c.section, where: c.where || '', source: c.source,
      label: render(c.label, `${c.id} (label)`, { inline: true }),
      title: render(c.title, `${c.id} (title)`, { inline: true }),
      plain: plain(c.label) + (c.title ? ' — ' + plain(c.title) : ''),
      statement: render(c.statement, `${c.id} (statement)`),
      parts: c.parts.map((p, i) => ({
        kind: p.kind, source: p.source, title: render(p.title, `${c.id} (part ${i} title)`, { inline: true }),
        ...(p.body !== undefined ? { html: render(p.body, `${c.id} (part ${i}: ${p.title})`) } : {}),
        ...(p.at ? { at: { href: `/read/${p.at.section}`, text: p.at.text } } : {}),
        ...(p.where ? { where: p.where } : {}),
        ...(p.finding ? { finding: p.finding } : {}),
        ...(p.script ? { script: p.script } : {}),
        ...(p.repair ? { repair: p.repair } : {}),
        ...(p.state ? { state: p.state } : {}),
        ...(p.note ? { note: render(p.note, `${c.id} (part ${i}: note)`) } : {}),
      })),
      corrections: (c.corrections || []).map((k) => ({ field: k.field, why: render(k.why, `${c.id} (correction)`, { inline: true }) })),
      about: c.about, uses: c.uses, work: c.work || null, readAt: c.read_at,
      usedIn: [...usedIn.get(c.id)].sort((a, b) => rank.get(a) - rank.get(b)),
      audit: renderAudit(c, render), url: c.url || null,
      ...(c.cls ? { cls: c.cls } : {}), ...(c.priority ? { priority: c.priority } : {}),
    }
  }

  const out = {
    topic, title: first.title_of_work, source: first.source, extracted: first.extracted, audited: first.audited,
    sections: sections.map((s) => ({
      id: s.id, part: s.part, number: s.number, title: s.title,
      blocks: s.blocks.map((b, i) => {
        if (b.t === 'text' || b.t === 'quote') {
          const own = s.part === 'draft' ? 'draft' : s.part === 'network' ? 'reader' : s.part
          return { t: b.t, html: render(b.md, `section ${s.id}, block ${i}`), source: b.from || own }
        }
        return b
      }),
    })),
    order,
    nodes,
  }

  const home = path.join(flag('out'), topic)
  fs.rmSync(home, { recursive: true, force: true })
  fs.mkdirSync(home, { recursive: true })
  fs.writeFileSync(path.join(home, 'network.json'), JSON.stringify(out))
  const formulas = JSON.stringify(out).split('class=\\"katex\\"').length - 1
  console.log(`[vault-export] ${topic}: ${cards.length} nodes, ${sections.length} sections, ${formulas} formulas rendered → ${home}/network.json`)
}

main()
