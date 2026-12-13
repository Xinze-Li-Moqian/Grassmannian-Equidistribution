import type { Kind, NodeData, Source, Status } from './types'

/** The tone of an audit badge; colour is never its only cue, since the badge always spells its word. */
export type Tone = 'verified' | 'gap' | 'error' | 'unchecked' | 'none' | 'omission' | 'repair'

export interface Badge {
  text: string
  tone: Tone
  /** What the badge means, for its tooltip. */
  title: string
  /** The finding (or repair) the badge leads to in one click. */
  target: string | null
}

const STATUS_TONE: Record<Status, Tone> = { VERIFIED: 'verified', GAP: 'gap', ERROR: 'error', 'NOT CHECKED': 'unchecked' }

/** The tone of a verdict of the re-audit; a pending one is the repair's own tone. */
export function verdictTone(v: Status | null): Tone {
  return v ? STATUS_TONE[v] : 'repair'
}

/**
 * The audit badge of a node: the ledger's status for a claim (as REAUDIT.md leaves or changes it), the state of a finding or a
 * repair, the re-audit's verdict on a statement a repair added; none for an example or a source.
 */
export function auditBadge(n: NodeData): Badge | null {
  const a = n.audit
  if (a.finding) {
    const { cls, state, verdict } = a.finding
    const open = state === 'open'
    const tone: Tone = !open ? verdictTone(verdict) : cls === 'gap' ? 'gap' : cls === 'error' ? 'error' : 'omission'
    const text = !open ? state : cls === 'omission' ? 'omitted argument' : cls
    return { text: text.toUpperCase(), tone, title: findingTitle(cls, state), target: a.repairs[0] ?? null }
  }
  if (a.repair) {
    const { verdict, state, priority } = a.repair
    return { text: verdict ? `RE-AUDIT: ${verdict}` : 'AWAITING RE-AUDIT', tone: verdictTone(verdict), title: `Repair item, priority ${priority}: ${state}`, target: null }
  }
  if (n.kind === 'example' || (n.kind === 'work' && n.source !== 'draft')) return null
  if (n.source === 'repair' && a.reaudit) {
    const v = a.reaudit.after
    return { text: v ? `RE-AUDIT: ${v}` : 'AWAITING RE-AUDIT', tone: verdictTone(v), title: 'Added by a repair; no ledger entry is about it. Its verdict is the re-audit’s (REAUDIT.md)', target: null }
  }
  if (!a.status) {
    return { text: 'no ledger entry', tone: 'none', title: 'No entry of the claim ledger is about this node', target: null }
  }
  // one click from a GAP or an ERROR to the gap or error behind it; from NOT CHECKED to what the audit says is missing
  const target = a.status === 'VERIFIED' ? null : a.findings[0] ?? null
  const via = a.inherited ? `, inherited from ${a.inherited.entry}` : ''
  const re = a.reaudit?.entry ? (a.reaudit.before === a.reaudit.after ? `; REAUDIT.md keeps ${a.reaudit.after}` : `; REAUDIT.md: ${a.reaudit.before} → ${a.reaudit.after}`) : ''
  return {
    text: a.status,
    tone: STATUS_TONE[a.status],
    title: `Ledger ${a.entries.map((e) => e.id).join(', ')}: ${a.reaudit?.entry ? a.reaudit.before : a.status}${via}${re}${target ? ` — go to finding ${target}` : ''}`,
    target,
  }
}

function findingTitle(cls: string, state: string): string {
  const what = cls === 'gap' ? 'A gap found by the audit' : cls === 'error' ? 'A citation error found by the audit' : 'A standard argument the draft omits; the audit supplies it'
  return state === 'open' ? what : `${what}: ${state}`
}

export const SOURCE_LABEL: Record<Source, string> = {
  draft: 'Draft',
  extraction: 'Extraction',
  audit: 'Audit',
  repair: 'Repair',
  reaudit: 'Re-audit',
  reader: '',
}

export const SOURCE_TITLE: Record<Source, string> = {
  draft: 'The draft’s own words, transcribed from paper/draft.pdf',
  extraction: 'Written by the extraction of 2026-12-11, not by the draft',
  audit: 'Written by the audit of 2026-12-11 (translated where the audit is in Chinese)',
  repair: 'A repair made after the audit (source/repair.py), beside the draft’s text; it does not replace it',
  reaudit: 'From audit/REAUDIT.md, the re-audit of the repairs by independent reviewers',
  reader: '',
}

export const KIND_WORD: Record<Kind, string> = {
  theorem: 'Theorem', lemma: 'Lemma', proposition: 'Proposition', corollary: 'Corollary', remark: 'Remark',
  definition: 'Definition', step: 'Step', cited: 'Quoted result', standard: 'Standard fact', work: 'Work',
  finding: 'Finding', repair: 'Repair item', example: 'Example',
}

/** Whether the node's label already names its kind ("Lemma 3.3"), so that the kind need not be shown again. */
export function labelNamesKind(n: NodeData): boolean {
  return ['theorem', 'lemma', 'proposition', 'corollary', 'remark'].includes(n.kind)
}
