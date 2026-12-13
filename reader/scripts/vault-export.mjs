#!/usr/bin/env node
// Compile an Obsidian proof vault into an Astrolabe store.
//
// The vault is the working artifact — cards and edges as Markdown files, grown
// by hand. This script publishes a SUBSET of it: the topic narratives you name,
// plus exactly the cards those narratives embed (and, with --depth, what those
// cards reference in turn). Nothing else reaches the store, so nothing else
// reaches the deployed site — the export IS the act of publishing.
//
//   node scripts/vault-export.mjs --vault <checkout> --out .compiled
//   node scripts/vault-export.mjs --vault <checkout> --out .compiled --depth 2 --dry-run
//
// Vault side:
//   topics/<topic>/NN-*.md        narrative: prose + ![[card]] embeds
//                                 (`draft: true` in the first section holds
//                                  the whole topic back)
//   <Pool>Hypergraph/atoms/**     one card per statement, filed by type
//   <Pool>Hypergraph/edges/**     one file per edge, filed by kind
//                                 (a vault may hold several curated pools —
//                                  one per body of mathematics — and cards
//                                  link across them freely: a wikilink
//                                  resolves by filename, not by directory)
//
// Store side — one network per topic, each owning what it publishes:
//   <out>/<topic>/vault/atoms/<hash>.md   { ref: [hash], record: {...} }
//   <out>/<topic>/vault/edges/<hash>.md   { ref: [a, b], record: { rel } }
//   <out>/<topic>/.astrolabe/docs/*.mdx   the narrative, ![[…]] → \entryblock
//   <out>/<topic>/.astrolabe/topic.json   title, date, lead — for the index
//
// This writes `vault/` and nothing else. `lean/` and `join/` beside it belong
// to lean-import.mjs, and access.ts's HALVES says what the three are. One topic
// per network is what keeps two narratives from overwriting each other's
// `00-introduction.mdx`, and gives each one its own URL.
//
// Identity is recomputed on the Astrolabe side: the vault's own `id` (a hash of
// the normalized Statement) is its internal address, while the store's hash is
// SHA-256 over the canonical record. Both are content-addressed, so the mapping
// is deterministic — but they are different addresses and must not be confused.
// `__tests__/vault-export.test.ts` pins the hashing here against storeOps.ts.
import fs from 'node:fs'
import path from 'node:path'
import { atomHash, edgeHash } from './hash.mjs'
import { execFileSync } from 'node:child_process'
import { parse as parseYaml, stringify as stringifyYaml } from 'yaml'

export { canon, atomHash, edgeHash } from './hash.mjs'

const KEY_ORDER = ['source', 'sort', 'from', 'rel', 'key', 'state', 'title', 'ref', 'at', 'content', 'notes']
function ordered(rec) {
  if (Array.isArray(rec)) return rec.map(ordered)
  if (rec && typeof rec === 'object') {
    const rank = (k) => { const i = KEY_ORDER.indexOf(k); return i < 0 ? KEY_ORDER.length : i }
    const o = {}
    for (const k of Object.keys(rec).sort((a, b) => rank(a) - rank(b) || a.localeCompare(b))) o[k] = ordered(rec[k])
    return o
  }
  return rec
}
export function dumpNode(ref, record) {
  return `---\n${stringifyYaml({ ref, record: ordered(record) }, { sortMapEntries: false, lineWidth: 0 })}---\n`
}

// ── vault parsing ───────────────────────────────────────────────────────────

function splitFrontmatter(text) {
  if (!text.startsWith('---\n')) return { fm: {}, body: text }
  const end = text.indexOf('\n---', 3)
  if (end === -1) return { fm: {}, body: text }
  return { fm: parseYaml(text.slice(4, end + 1)) || {}, body: text.slice(end + 4).replace(/^\n/, '') }
}

/** Body of the callout under `## <heading>`: '>' stripped, callout header dropped. */
function calloutBody(body, heading) {
  const m = new RegExp(`^## ${heading}\\s*$`, 'm').exec(body)
  if (!m) return ''
  const lines = []
  let started = false
  for (const ln of body.slice(m.index + m[0].length).split('\n')) {
    if (/^\s*>/.test(ln)) {
      started = true
      const s = ln.replace(/^\s*>+\s?/, '')
      if (/^\[![a-z]+\]/.test(s)) continue      // callout header carries no content
      lines.push(s)
    } else if (started && ln.trim() !== '') {
      break                                     // callout ends at the next real line
    }
  }
  return lines.join('\n').trim()
}

/** The prose between the `# Title` line and the first `## ` section. */
function intuition(body) {
  const afterTitle = body.replace(/^#\s+.*$/m, '')
  const upToSection = afterTitle.split(/^## /m)[0]
  return upToSection.trim()
}

const WIKILINK = /!?\[\[([^\]|#]+)(?:#[^\]|]*)?(?:\|([^\]]*))?\]\]/g

/** Every wikilink target in a chunk of vault prose, embeds included. */
export function linkedSlugs(text) {
  const out = new Set()
  for (const m of text.matchAll(WIKILINK)) out.add(m[1].trim())
  return out
}

/** Every curated pool in the vault: a directory named `…Hypergraph`. */
export function curatedPools(vault) {
  return fs.readdirSync(vault)
    .filter((n) => n.endsWith('Hypergraph') && fs.existsSync(path.join(vault, n, 'atoms')))
    .sort()
}

/**
 * Every figure the pools carry, by filename — `assets/perron-tree.svg` is
 * embedded as `![[perron-tree.svg]]`, since Obsidian resolves an embed by
 * filename and not by path.
 */
function loadAssets(vault) {
  const assets = new Map()
  for (const pool of curatedPools(vault)) {
    const walk = (dir) => {
      if (!fs.existsSync(dir)) return
      for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
        const f = path.join(dir, e.name)
        if (e.isDirectory()) walk(f)
        else if (e.name.endsWith('.svg')) assets.set(e.name, fs.readFileSync(f, 'utf8'))
      }
    }
    walk(path.join(vault, pool))
  }
  return assets
}

export function loadCards(vault) {
  const cards = new Map()
  for (const pool of curatedPools(vault)) {
  const dir = path.join(vault, pool, 'atoms')
  for (const sub of fs.readdirSync(dir)) {
    const d = path.join(dir, sub)
    if (!fs.statSync(d).isDirectory()) continue
    for (const f of fs.readdirSync(d)) {
      if (!f.endsWith('.md')) continue
      const slug = f.slice(0, -3)
      const { fm, body } = splitFrontmatter(fs.readFileSync(path.join(d, f), 'utf8'))
      const titleLine = (/^#\s+(.+)$/m.exec(body) || [, slug])[1]
      // `references: ["[[ref-x|Author, work, §5]]"]` — the source a statement
      // was read out of, and where in it.
      const cites = (fm.references || []).map((r) => {
        const m = /^\s*\[\[([^\]|]+)(?:\|([^\]]*))?\]\]\s*$/.exec(String(r))
        return m ? { slug: m[1].trim(), at: (m[2] || '').trim() } : null
      }).filter(Boolean)

      cards.set(slug, {
        slug,
        vaultId: fm.id,
        type: fm.type || sub.replace(/s$/, ''),
        status: fm.status,
        cites,
        title: titleLine.replace(/^\s*[A-Z][a-z]+\s+—\s+/, '').trim(),
        statement: calloutBody(body, 'Statement'),
        proof: calloutBody(body, 'Proof'),
        commentary: calloutBody(body, 'Notes'),
        intuition: intuition(body),
      })
    }
  }
  }
  return cards
}

/**
 * The bibliography: one card per cited work. These carry no vault id — they
 * need none, since a citation has no cross-references to make its address
 * circular — so they are addressed the ordinary way, by hashing their record.
 */
function loadBibliography(vault) {
  const dir = path.join(vault, 'bibliography', 'references')
  const bib = new Map()
  if (!fs.existsSync(dir)) return bib
  for (const f of fs.readdirSync(dir)) {
    if (!f.endsWith('.md')) continue
    const { fm, body } = splitFrontmatter(fs.readFileSync(path.join(dir, f), 'utf8'))
    // The label — [CM05] — is how a citation reads in running text; the card's
    // heading carries it too, but the field is what the site displays.
    const label = fm?.label ? String(fm.label) : null
    const heading = (/^#\s+(.+)$/m.exec(body) || [, f.slice(0, -3)])[1].trim()
    const citation = body
      .replace(/^#\s+.*$/m, '')
      .replace(/```bibtex[\s\S]*?```/g, '')   // the entry is data, not prose
      .trim()
    bib.set(f.slice(0, -3), { label, title: label ? `[${label}]` : heading, citation })
  }
  return bib
}

function loadEdges(vault) {
  const edges = []
  for (const pool of curatedPools(vault)) {
  const dir = path.join(vault, pool, 'edges')
  if (!fs.existsSync(dir)) continue
  for (const sub of fs.readdirSync(dir)) {
    const d = path.join(dir, sub)
    if (!fs.statSync(d).isDirectory()) continue
    for (const f of fs.readdirSync(d)) {
      if (!f.endsWith('.md')) continue
      const { fm } = splitFrontmatter(fs.readFileSync(path.join(d, f), 'utf8'))
      const ends = (fm.ref || []).map((r) => String(r).replace(/^\[\[|\]\]$/g, '').split('|')[0].trim())
      if (ends.length === 2) edges.push({ kind: fm.kind || sub, from: ends[0], to: ends[1] })
    }
  }
  }
  return edges
}

/**
 * Everything the vault offers to read, and the pieces held back.
 *
 * Two shapes, one structure. A `topics/<name>/` directory is an exposition in
 * numbered sections; a `notes/<name>.md` file is a single shorter piece —
 * what was read, what a proof needs, where an argument is stuck. A note is
 * just a one-section topic, so nothing downstream has to know the difference.
 *
 * `draft: true` in the FIRST section withholds the whole piece. The flag lives
 * in the vault rather than in this config because that is where the writing
 * happens: a half-written piece can be pushed, iterated on and read in
 * Obsidian without appearing on the site, and publishing it is one deleted
 * line in the file itself. A draft is never published, not even when `topics`
 * names it — the author's own word about their text wins.
 */
export function loadTopics(vault, only) {
  const topics = []
  const drafts = []

  const take = (name, sections, kind, rel) => {
    if (!sections.length) return
    if (only.length && !only.includes(name)) return
    if (sections[0].fm?.draft) drafts.push(name)
    else topics.push({
      name, sections, kind,
      updated: lastTouched(vault, rel),
    })
  }
  const read = (p, file) => ({ file, ...splitFrontmatter(fs.readFileSync(p, 'utf8')) })

  const topicRoot = path.join(vault, 'topics')
  if (fs.existsSync(topicRoot)) {
    for (const name of fs.readdirSync(topicRoot).sort()) {
      const d = path.join(topicRoot, name)
      if (!fs.statSync(d).isDirectory()) continue
      take(name, fs.readdirSync(d).filter((f) => f.endsWith('.md')).sort()
        .map((f) => read(path.join(d, f), f)), 'mathematics', `topics/${name}`)
    }
  }

  const noteRoot = path.join(vault, 'notes')
  if (fs.existsSync(noteRoot)) {
    for (const f of fs.readdirSync(noteRoot).sort()) {
      if (!f.endsWith('.md')) continue
      take(f.slice(0, -3), [read(path.join(noteRoot, f), f)], 'notes', `notes/${f}`)
    }
  }

  // A vault that IS one network: the numbered sections sit at the root, with
  // no `topics/` to nest them under.
  //
  // `topics/<name>/` is right for a working vault growing several expositions
  // over one pool, and wrong for a repository whose whole subject is one of
  // them — there the directory is a container holding a single thing, named
  // after the repository that already said it. A submitted network is nearly
  // always this shape, so the format has to have it.
  //
  // The name comes from the sections' own `topic:` field rather than the
  // directory: a repository can be renamed or cloned to any path, and the
  // topic name is the entry's address on the site.
  if (!topics.length && !drafts.length) {
    const flat = fs.readdirSync(vault).filter((f) => /^\d.*\.md$/.test(f)).sort()
    if (flat.length) {
      const sections = flat.map((f) => read(path.join(vault, f), f))
      const name = sections[0].fm?.topic ? String(sections[0].fm.topic) : path.basename(vault)
      take(name, sections, 'mathematics', '.')
    }
  }

  return { topics, drafts }
}

/**
 * How a narrative appears in a list of writing: its title, when it was
 * written, and enough of its opening to know whether to read on.
 *
 * The date is the vault's — `date:` in the first section — because a build
 * timestamp would say when the site was rebuilt, not when the piece was
 * written, and every topic would jump to today on any unrelated push.
 */
/**
 * When a piece was last touched, from the vault's own history.
 *
 * A hand-maintained `updated:` would be wrong within a week; the commit that
 * last changed the piece is the truth and costs nothing to read. Needs real
 * history — build-stores clones with `--filter=blob:none` rather than
 * `--depth 1` for exactly this.
 */
/**
 * Who wrote the NETWORK — which is not always who owns the repository it sits
 * in, and the difference is the whole point of this function.
 *
 * Three sources, narrowest first:
 *
 * 1. **The narrative's own `authors:`.** A piece saying who wrote it is the
 *    only source that is about the piece. It matters most in the case this
 *    site is built for: somebody forks an open-source formalisation, writes a
 *    network about it in their fork, and submits that. The vault is theirs;
 *    the repository is not.
 * 2. **`CITATION.cff`.** Authoritative about the REPOSITORY — the authors wrote
 *    it, GitHub renders it as "Cite this repository", and it is the file they
 *    would correct. In a repository that IS the network the two coincide. In a
 *    fork of somebody's Lean project it does not: reading it there would credit
 *    the Lean authors for a network they never saw, which is a misattribution
 *    in both directions at once.
 * 3. **The repository's contributors**, from its own history. Weakest, and the
 *    caller says so. It replaced "the account the repository belongs to", which
 *    named one person for work several had done and named the wrong one
 *    whenever a repository sits in an organisation — and once anyone may submit
 *    any repository, the holder is not even the person publishing it. Commit
 *    authors are not the same set as a paper's authors, which is why this is
 *    last and why the two sources above exist.
 *
 * None of these is a form field. Declaring yourself in your own vault is the
 * same act as declaring yourself in `CITATION.cff`; what this refuses to do is
 * GUESS, which is what the third source is labelled for.
 *
 * `alias` before a name, since a GitHub handle addresses a person and a
 * display name does not.
 */
export function repoAuthors(vault, repo, declared) {
  // The piece's own claim about itself, before anything about its container.
  if (declared?.length) {
    return {
      authors: declared.map(String),
      handles: declared.map(() => null),
      from: 'the network',
    }
  }

  const cff = path.join(vault, 'CITATION.cff')
  if (fs.existsSync(cff)) {
    try {
      const doc = parseYaml(fs.readFileSync(cff, 'utf8'))
      const people = (doc?.authors || []).map((a) => {
        // `alias` is the GitHub login; a name is a name. Only the first can be
        // linked to a profile, so which one this is has to survive — a real
        // name sent to github.com/<name> is a 404 with someone's name on it.
        const handle = a?.alias ? String(a.alias) : null
        const name = String(
          a?.name || [a?.['given-names'], a?.['family-names']].filter(Boolean).join(' ') || handle || '',
        )
        return name ? { name, handle } : null
      }).filter(Boolean)
      if (people.length) {
        return {
          authors: people.map((p) => p.name),
          handles: people.map((p) => p.handle),
          from: 'CITATION.cff',
        }
      }
    } catch { /* malformed CITATION.cff falls through to the owner */ }
  }
  const contributors = gitContributors(vault)
  if (contributors.length) {
    return {
      authors: contributors.map((c) => c.name),
      // A commit's author line carries a name and an email, not a GitHub
      // handle. The noreply address encodes one, so that case is recoverable;
      // everything else is left unlinked rather than guessed into a 404.
      handles: contributors.map((c) => c.handle),
      from: 'contributors',
    }
  }
  if (repo) {
    const owner = String(repo).split('/')[0]
    return { authors: [owner], handles: [owner], from: 'repository' }
  }
  return { authors: [], handles: [], from: null }
}

/**
 * Who has committed to this repository, most first.
 *
 * Read from the checkout that was cloned anyway — no API call, no credential,
 * and the same commit the network was compiled from. Merged on name, since one
 * person routinely has several addresses.
 */
export function gitContributors(vault) {
  let out
  try {
    out = execFileSync('git', ['log', '--format=%an\t%ae'], {
      cwd: vault, encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'],
    })
  } catch {
    return []                       // not a checkout: a fixture, or an export from a plain directory
  }
  const byName = new Map()
  for (const line of out.split('\n')) {
    const [name, email] = line.split('\t')
    if (!name) continue
    const seen = byName.get(name) ?? { name, handle: null, n: 0 }
    seen.n++
    // `70414198+Xinze-Li-Moqian@users.noreply.github.com` names a profile;
    // an ordinary address names nobody this side of an API call.
    const m = /^(?:\d+\+)?([A-Za-z0-9-]+)@users\.noreply\.github\.com$/.exec(email ?? '')
    if (m && !seen.handle) seen.handle = m[1]
    byName.set(name, seen)
  }
  return [...byName.values()].sort((a, b) => b.n - a.n || a.name.localeCompare(b.name))
}

export function lastTouched(vault, relPath) {
  try {
    const out = execFileSync('git', ['log', '-1', '--format=%cI', '--', relPath],
      { cwd: vault, encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] }).trim()
    return out ? out.slice(0, 10) : null
  } catch {
    return null   // not a git checkout, or the path has no history yet
  }
}

export function topicMeta(topic) {
  const first = topic.sections[0]
  const title = (/^#\s+(.+)$/m.exec(first.body) || [, topic.name])[1].trim()
  const afterTitle = first.body.replace(/^#\s+.*$/m, '')
  const lead = (afterTitle.trim().split(/\n\s*\n/)[0] || '')
    .replace(/\s+/g, ' ')
    .trim()
  return {
    name: topic.name,
    // Which shape the vault filed it under: `mathematics` for topics/<name>/,
    // an exposition in numbered sections, `notes` for notes/<name>.md, a
    // single shorter piece. The loader has always known; it stopped here.
    kind: topic.kind || 'mathematics',
    title,
    date: first.fm?.date ? String(first.fm.date) : null,
    // Free-form tags, the site's only classification. There is no taxonomy of
    // sections: the writing is a journal, newest first, and a tag is how a
    // reader finds the other pieces about the same thing. What shape a piece
    // is — an exposition in ten sections or a note in one — the row already
    // shows by counting them.
    tags: Array.isArray(first.fm?.tags) ? first.fm.tags.map(String)
        : (first.fm?.tags ? [String(first.fm.tags)] : []),
    // A piece may belong to a book. `collection:` names it, `chapter:` orders
    // it, and `collection-title:` — carried by whichever chapter declares it —
    // is what the book is called. Without these the index can only sort by
    // date, which reads a book backwards.
    collection: first.fm?.collection ? String(first.fm.collection) : null,
    chapter: Number.isFinite(Number(first.fm?.chapter)) ? Number(first.fm.chapter) : null,
    collectionTitle: first.fm?.['collection-title'] ? String(first.fm['collection-title']) : null,
    // Resolved in repoAuthors: the network's own claim, else the repository's
    // CITATION.cff, else the account it belongs to. `authorsFrom` says which,
    // so a page can decline to call a repository owner an author.
    authors: topic.authors ?? [],
    // Parallel to `authors`: the GitHub login when there is one, null when the
    // name is only a name. What the page can turn into a link.
    authorHandles: topic.authorHandles ?? [],
    authorsFrom: topic.authorsFrom ?? null,
    lead,
    sections: topic.sections.length,
    updated: topic.updated || null,
    // Every accepted submission, oldest first — the piece's submission
    // history. It comes from the deployment's record of what was submitted,
    // not from the repository's log: most commits in a repository were never
    // submitted, and a version is a version because somebody submitted it.
    versions: topic.versions || [],
    // `owner/name` on GitHub, when the vault is public. Absent for a private
    // one: a link nobody can follow is worse than no link.
    repo: topic.repo || null,
    // The network this one was forked from, and whether its owner has said so.
    // An entry derived from someone else's work credits it and says plainly
    // that the credit is unconfirmed until they confirm it.
    upstream: topic.upstream || null,
    verified: Boolean(topic.verified),
    // Which statements the piece shows. Pieces share one pool, so this is
    // what makes "what did this one add" and "what do these two have in
    // common" answerable exactly, instead of guessed from tags.
    cites: topic.cites || [],
  }
}

// ── selection: what gets published ──────────────────────────────────────────

/**
 * Cards the narratives name, then `depth` more rounds of what those cards cite.
 *
 * Exported because `vault-subset.mjs` must select the SAME cards: the public
 * vault it writes and the store this file compiles are two renderings of one
 * publishing decision, and a second implementation of the closure would let
 * them drift. `depth` lives in `stores.config.mjs` for the same reason —
 * one knob, moved once, moves both.
 */
export function select(topics, cards, depth) {
  let frontier = new Set()
  for (const t of topics) for (const s of t.sections) {
    for (const slug of linkedSlugs(s.body)) if (cards.has(slug)) frontier.add(slug)
  }
  const chosen = new Set(frontier)
  const perRound = [frontier.size]
  for (let i = 0; i < depth; i++) {
    const next = new Set()
    for (const slug of frontier) {
      const c = cards.get(slug)
      // The Statement alone, since the gloss above it is not published: a link
      // that will never be rendered should not pull another card onto the site.
      for (const s of linkedSlugs(c.statement)) {
        if (cards.has(s) && !chosen.has(s)) { next.add(s); chosen.add(s) }
      }
    }
    perRound.push(next.size)
    if (!next.size) break
    frontier = next
  }
  return { chosen, perRound }
}

// ── emit ────────────────────────────────────────────────────────────────────

/**
 * Spans of `$…$` and `$$…$$`, so link rewriting can stay out of them.
 * `\$` is a literal dollar and does not open or close anything.
 */
export function mathRanges(text) {
  const ranges = []
  let i = 0
  while (i < text.length) {
    if (text[i] === '$' && text[i - 1] !== '\\') {
      const display = text[i + 1] === '$'
      const close = display ? '$$' : '$'
      let j = i + close.length
      while (j < text.length) {
        if (text[j] === '$' && text[j - 1] !== '\\' && (!display || text[j + 1] === '$')) break
        j++
      }
      if (j >= text.length) break                 // unterminated: not math, leave it alone
      ranges.push([i, j + close.length])
      i = j + close.length
    } else i++
  }
  return ranges
}

/**
 * Rewrite vault wikilinks against the published set: links to what is
 * published, plain text otherwise.
 *
 * A link INSIDE math stays plain text no matter what. `\entryref` expands to
 * an HTML span, and a span inside `$…$` is handed to KaTeX as if it were
 * mathematics — the formula then renders as its own markup. The vault does
 * write links there (`$\det A = -\tfrac12 [[…|\lvert A\rvert^2]]$`), so this
 * is not hypothetical. Losing the link is the cheap half of that trade.
 */
export function rewriteLinks(text, hashOf, assets = new Map()) {
  const math = mathRanges(text)
  const inMath = (at) => math.some(([a, b]) => at >= a && at < b)
  // How many times each figure has been inlined here already. A narrative that
  // shows the same drawing twice would otherwise inline one id space twice, and
  // the second copy would borrow the first's letters exactly the way two
  // different figures used to. Counted per call rather than globally so the
  // output stays a function of its input — the records are content-addressed,
  // and a counter that carried across runs would move every hash.
  const seen = new Map()

  return text.replace(WIKILINK, (whole, target, label, offset) => {
    const slug = target.trim()
    const hash = hashOf.get(slug)
    const shown = (label ?? slug).trim()
    if (whole.startsWith('!') && assets.has(slug)) {
      const nth = seen.get(slug) ?? 0
      seen.set(slug, nth + 1)
      return inlineSvg(assets.get(slug), label, nth ? `${slug}-${nth}` : slug)
    }
    if (!hash || inMath(offset)) return shown                // unpublished, or inside a formula
    if (whole.startsWith('!')) return `\\entryblock{${hash}}` // embed → block
    return label == null ? `\\entryref{${hash}}` : `\\entryref{${hash}}{${shown}}`
  })
}

/**
 * Give every id in one drawing a prefix of its own.
 *
 * **An inlined SVG shares the page's id space.** Two figures from the same TeX
 * toolchain both define `glyph-0-0`, `clip-0`, and so on — unique within each
 * file, which is all the exporter that wrote them had to promise — and once
 * both are in one document a `<use href="#glyph-0-0">` resolves to whichever
 * came first. Every figure after the first one on a page then draws with the
 * first one's letters: a vertex labelled 1 comes out labelled Q, and a matrix
 * comes out as its braces piled on somebody else's digits.
 *
 * Only the ids this file defines are rewritten, and only references pointing at
 * them. A `href="#"` to something not defined here is left alone — it was
 * already pointing outside the drawing and prefixing it would break a link that
 * works.
 */
function namespaceIds(svg, prefix) {
  const ids = new Set([...svg.matchAll(/\bid="([^"]+)"/g)].map((m) => m[1]))
  let out = svg
  for (const id of ids) {
    const esc = id.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')
    out = out
      .replace(new RegExp(`\\bid="${esc}"`, 'g'), `id="${prefix}${id}"`)
      // `xlink:href` is what dvisvgm emits; `href` is the modern spelling.
      .replace(new RegExp(`\\b(xlink:href|href)="#${esc}"`, 'g'), `$1="#${prefix}${id}"`)
      // clip-path, fill, mask, marker-end — every functional reference.
      .replace(new RegExp(`url\\(#${esc}\\)`, 'g'), `url(#${prefix}${id})`)
  }
  return out
}

/**
 * A figure, inlined into the prose as raw SVG.
 *
 * Inlined rather than linked because a drawing using `stroke="currentColor"`
 * has to inherit a colour from the page, and an `<img>` cannot — it would
 * render the whole diagram black on black. The markdown renderers run
 * rehype-raw, so the element arrives as real DOM with its attributes intact.
 *
 * Inlining is also why `namespaceIds` above has to exist: raw DOM means a
 * shared id space, which a file on disk never had to think about.
 *
 * Before this existed the embed fell through to "unpublished, show the label",
 * which put the width hint into the text: `![[surgery.svg|673]]` rendered as
 * the number 673 sitting in the middle of a sentence.
 */
function inlineSvg(source, width, slug = '') {
  const svg = source.replace(/<\?xml[^>]*\?>\s*/g, '').trim()
  // Named after the figure rather than hashed: a readable prefix makes the
  // rewritten markup something a person can still debug in devtools, and the
  // filename is already unique within a vault — that is how the embed found it.
  const prefix = `${slug.replace(/\.svg$/i, '').replace(/[^a-zA-Z0-9_-]/g, '-')}-`
  // The drawings carry a viewBox and no width, so they fill their container;
  // the vault's `|673` is a maximum, not a size, and phones get the rest.
  const style = `max-width:${/^\d+$/.test(width ?? '') ? width : 680}px`
  return `\n\n<figure style="${style};margin:1.25em auto">${namespaceIds(svg, prefix)}</figure>\n\n`
}

/**
 * Records as they will be STORED — cross-references already rewritten to
 * `\entryref{hash}` — together with their addresses.
 *
 * The address is the VAULT's own id, not a hash of the exported record. That
 * is deliberate. Hashing the whole record cannot work here: a card's record
 * would then cover the addresses of its neighbours, while theirs cover its
 * own — and proofs cite freely enough that the mutual dependency has cycles,
 * so no assignment is consistent. The vault's id hashes the normalized
 * Statement and nothing else, which breaks the loop and buys something the
 * site needs anyway: fixing a typo in a proof leaves every published address
 * untouched, so links people saved keep working.
 *
 * The five well-formedness rules all still hold; what does not is the
 * hypergraph-pool habit of `hash == atomHash(record)` — this store follows the
 * older "pinned identity" convention instead, where the stored record is
 * larger than the hashed one. Editing such a card through storeOps would
 * re-address it, so the store is generated, never hand-edited.
 */
function buildRecords(chosen, cards, opts, assets = new Map()) {
  // A card publishes its Statement, its Proof and its Notes. Nothing else.
  //
  // **The gloss above the Statement does not travel.** A vault card may open
  // with a sentence or two of intuition between its title and `## Statement`
  // — "a saddle found by min-max: sweep across a mountain range…" — and the
  // vault itself does not count that as the statement: it is the one section
  // excluded from the card's hash, because the mathematics has to be able to
  // stay fixed while the way into it is rewritten.
  //
  // It used to be exported as `notes`, which the renderer shows FIRST, above
  // the mathematics. So a definition opened with a metaphor and the actual
  // definition — the `Let …` — began several lines down, under prose that was
  // never part of it. What a reader needs from a definition card is the
  // definition; the walk up to it belongs in the vault, where it is written
  // for someone reading the whole chapter in order.
  const raw = new Map()
  for (const slug of [...chosen].sort()) {
    const c = cards.get(slug)
    const rec = { source: 'tex', sort: c.type, title: c.title, content: c.statement }
    if (opts.withProofs && c.proof) rec.proof = c.proof
    if (opts.withCommentary && c.commentary) rec.commentary = c.commentary
    if (opts.withStatus && c.status) rec.state = c.status
    raw.set(slug, rec)
  }

  const render = (hashOf) => {
    const out = new Map()
    for (const [slug, rec] of raw) {
      const r = { ...rec, content: rewriteLinks(rec.content, hashOf, assets) }
      for (const f of ['notes', 'proof', 'commentary']) if (r[f]) r[f] = rewriteLinks(rec[f], hashOf, assets)
      out.set(slug, r)
    }
    return out
  }

  // Cited works join the store as bib atoms, so a reader can follow a
  // statement to the paper it was read out of.
  const bibRecords = new Map()   // bib slug → record
  const addBib = (slug) => {
    if (bibRecords.has(slug) || !opts.bib.has(slug)) return
    const b = opts.bib.get(slug)
    bibRecords.set(slug, { source: 'bib', sort: 'ref', title: b.title, content: b.citation })
  }
  if (opts.withBibliography) {
    for (const slug of [...chosen].sort()) for (const c of cards.get(slug).cites) addBib(c.slug)
    // A narrative cites works of its own — the source it follows, the companion
    // paper — that no card happens to reference. Without these the link has no
    // target and degrades to the bare slug in the middle of a sentence.
    for (const s of opts.proseCites) addBib(s)
  }

  const hashOf = new Map([...raw.keys()].map((slug) => [slug, cards.get(slug).vaultId]))
  for (const [slug, rec] of bibRecords) { hashOf.set(slug, atomHash(rec)); raw.set(slug, rec) }
  const missing = [...hashOf].filter(([, id]) => !/^[0-9a-f]{12}$/.test(id || '')).map(([s]) => s)
  const seen = new Map()
  const collisions = []
  for (const [slug, id] of hashOf) {
    if (seen.has(id)) collisions.push(`${seen.get(id)} / ${slug}`)
    seen.set(id, slug)
  }
  return { records: render(hashOf), hashOf, missing, collisions, bibSlugs: new Set(bibRecords.keys()) }
}


function main() {
  const argv = process.argv.slice(2)
  const flag = (name, dflt) => {
    const i = argv.indexOf(`--${name}`)
    return i === -1 ? dflt : argv[i + 1]
  }
  const has = (name) => argv.includes(`--${name}`)

  // Neither takes a default. The two this script used to carry — a sibling
  // `../PoincareNet` and an in-repository `projects/poincare` — were exactly
  // the sibling-checkout shortcut and the committed store the pipeline removed
  // on purpose, so a bare run put both back at once: a private vault read out
  // of a neighbouring directory, exported to a path nothing ignores.
  // build-stores always passes both, and nothing should run without saying
  // which vault it read and where the store went.
  if (!flag('vault') || !flag('out')) {
    console.error('[vault-export] --vault <dir> and --out <dir> are both required')
    process.exit(1)
  }
  const vault = path.resolve(flag('vault'))
  const out = flag('out')
  const depth = Number(flag('depth', 0))
  const only = (flag('topic', '') || '').split(',').filter(Boolean)
  // Set by build-stores from stores.config.mjs, and only for a public vault.
  const repo = flag('repo', null)
  const upstream = flag('upstream', null)
  const verified = has('verified')
  // `sha:date,sha:date` — every accepted submission, oldest first.
  const versions = (flag('versions', '') || '').split(',').filter(Boolean).map((v) => {
    const i = v.lastIndexOf(':')
    return { sha: v.slice(0, i), date: v.slice(i + 1) }
  })
  // Proofs and commentary ship folded, as they read in the vault. `--no-*`
  // withholds them entirely — nothing to unfold because nothing was sent.
  if (!fs.existsSync(vault)) { console.error(`[vault-export] no vault at ${vault}`); process.exit(1) }

  const cards = loadCards(vault)
  const edges = loadEdges(vault)
  const assets = loadAssets(vault)
  const { topics, drafts } = loadTopics(vault, only)
  // The repository, and who it says wrote it, are facts about the vault rather
  // than about any one topic, so they are stamped here rather than threaded
  // through the loader.
  for (const t of topics) {
    // Read per topic: two networks in one repository can have different authors,
    // and only the piece itself knows.
    const first = t.sections[0]
    const own = Array.isArray(first?.fm?.authors) ? first.fm.authors
              : (first?.fm?.authors ? [first.fm.authors] : [])
    const by = repoAuthors(vault, repo, own)
    t.repo = repo
    t.upstream = upstream
    t.verified = verified
    t.versions = versions
    t.authors = by.authors
    t.authorHandles = by.handles
    t.authorsFrom = by.from
  }
  if (!topics.length) {
    // A vault every one of whose topics is a draft is a vault being written,
    // not a broken one — publishing nothing is exactly what `draft: true` was
    // asked to do, and failing here would take a whole multi-vault build down
    // over one author's decision. Nothing to publish is only an error when
    // there was nothing to hold back either.
    const why = drafts.length
      ? `${drafts.length} held back as drafts: ${drafts.join(', ')}`
      : 'and none held back — is `topics:` in the config naming a topic that exists?'
    console[drafts.length ? 'warn' : 'error'](`[vault-export] no topics to publish (${why})`)
    if (!drafts.length) process.exit(1)
    return
  }

  const proseCites = new Set()
  for (const t of loadTopics(vault, only).topics) for (const s of t.sections) {
    for (const slug of linkedSlugs(s.body)) if (slug.startsWith('ref-')) proseCites.add(slug)
  }

  const opts = {
    proseCites,
    withProofs: !has('no-proofs'),
    withCommentary: !has('no-commentary'),
    withStatus: has('with-status'),
    withBibliography: !has('no-bibliography'),
    bib: loadBibliography(vault),
  }

  const { chosen, perRound } = select(topics, cards, depth)
  const { records, hashOf, missing, collisions, bibSlugs } = buildRecords(chosen, cards, opts, assets)
  if (missing.length) {
    console.error(`[vault-export] ${missing.length} cards have no usable id — run the vault's assign_ids.py`)
    console.error(`  ${missing.slice(0, 5).join(', ')}${missing.length > 5 ? ' …' : ''}`)
    process.exit(1)
  }
  if (collisions.length) {
    console.error(`[vault-export] id collision — two cards share an address: ${collisions.join('; ')}`)
    process.exit(1)
  }

  const keptEdges = edges.filter((e) => chosen.has(e.from) && chosen.has(e.to))
    .map((e) => ({ ref: [hashOf.get(e.from), hashOf.get(e.to)], record: { rel: e.kind } }))

  // One `cites` edge per (statement, source) pair, carrying the locator — the
  // page or numbered result the statement was actually read from.
  const citeEdges = []
  for (const slug of [...chosen].sort()) {
    for (const c of cards.get(slug).cites) {
      if (!bibSlugs.has(c.slug)) continue
      const rec = { rel: 'cites' }
      if (c.at) rec.at = c.at
      citeEdges.push({ ref: [hashOf.get(slug), hashOf.get(c.slug)], record: rec })
    }
  }
  const allEdges = [...keptEdges, ...citeEdges]

  console.log(`[vault-export] vault ${vault}`)
  console.log(`  topics    ${topics.map((t) => `${t.name} (${t.sections.length} sections)`).join(', ')}`)
  if (drafts.length) console.log(`  drafts    ${drafts.join(', ')} — held back, not published`)
  console.log(`  cards     ${chosen.size} of ${cards.size} in the vault` +
              `  — by round: ${perRound.join(' + ')}`)
  console.log(`  sources   ${bibSlugs.size} of ${opts.bib.size} cited works, ${citeEdges.length} citations`)
  console.log(`  edges     ${keptEdges.length} of ${edges.length} (both ends published)`)
  const folded = [opts.withProofs && 'proofs', opts.withCommentary && 'commentary'].filter(Boolean)
  console.log(`  folded    ${folded.join(' + ') || 'nothing'} (shipped, collapsed by default)`)
  console.log(`  withheld  ${cards.size - chosen.size} cards, ${edges.length - keptEdges.length} edges` +
              `${opts.withProofs ? '' : ', all proofs'}${opts.withCommentary ? '' : ', all commentary'}` +
              `${opts.withStatus ? '' : ', all statuses'}`)
  if (has('dry-run')) return

  // Clear only what this export owns: the networks it is about to write.
  // Anything else under the same root is not ours to delete.
  //
  // Each network owns what it publishes. A card goes under the network that
  // published it, not into a root shared by everything the site carries —
  // membership is then the directory a file is in, and cannot disagree with a
  // list kept somewhere else. Cards stay content-addressed, so two networks
  // publishing one statement still write identical bytes under identical
  // names; sharing storage later is a decision this layout leaves open rather
  // than one it forces now.
  for (const t of topics) {
    const home = path.join(out, t.name)
    fs.rmSync(home, { recursive: true, force: true })
    const base = path.join(home, '.astrolabe')
    fs.mkdirSync(path.join(base, 'docs'), { recursive: true })

    // What this narrative reaches, on its own. `chosen` is the union over every
    // topic in the vault, and two narratives in one vault are still two.
    const mine = select([t], cards, depth).chosen
    const ids = new Set()
    for (const slug of mine) {
      const h = hashOf.get(slug)
      if (h) ids.add(h)
      for (const c of cards.get(slug).cites ?? []) {
        const b = hashOf.get(c.slug)
        if (b) ids.add(b)          // the works it cites travel with it
      }
    }

    // vault/ — the statements and the edges between them.
    for (const d of ['atoms', 'edges']) fs.mkdirSync(path.join(home, 'vault', d), { recursive: true })
    for (const [slug, rec] of records) {
      const hash = hashOf.get(slug)
      if (ids.has(hash)) fs.writeFileSync(path.join(home, 'vault', 'atoms', `${hash}.md`), dumpNode([hash], rec))
    }
    for (const { ref, record } of allEdges) {
      // Both ends inside: an edge with one end elsewhere is an edge into
      // another network, and drawing it would put that network on this canvas.
      if (ref.every((h) => ids.has(h))) {
        fs.writeFileSync(path.join(home, 'vault', 'edges', `${edgeHash(ref, record)}.md`), dumpNode(ref, record))
      }
    }

    for (const s of t.sections) {
      const name = `${s.file.replace(/\.md$/, '')}.mdx`
      fs.writeFileSync(path.join(base, 'docs', name), rewriteLinks(s.body, hashOf, assets).trimStart() + '\n')
    }
    const cites = new Set()
    for (const s of t.sections) {
      for (const m of rewriteLinks(s.body, hashOf, assets).matchAll(/entry(?:block|ref)\{([0-9a-f]{12})\}/g)) {
        cites.add(m[1])
      }
    }
    fs.writeFileSync(path.join(base, 'topic.json'),
      JSON.stringify(topicMeta({ ...t, cites: [...cites].sort() }), null, 2) + '\n')
  }

  // Aggregate state of the whole vault, not per-card status: how large the
  // network is and how much of it is settled. The counts are the project's
  // own headline and change every working day; which particular statement is
  // owed stays in the vault.
  for (const t of topics) {
    const home = path.join(out, t.name)
    const count = (d) => { try { return fs.readdirSync(path.join(home, 'vault', d)).length } catch { return 0 } }
    console.log(`[vault-export] ${t.name}: ${count('atoms')} atoms, ${count('edges')} edges,` +
                ` ${t.sections.length} ${t.sections.length === 1 ? 'doc' : 'docs'}`)
  }
}

if (import.meta.url === `file://${process.argv[1]}`) main()
