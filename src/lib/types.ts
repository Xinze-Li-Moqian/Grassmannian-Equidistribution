/** The compiled network, as scripts/vault-export.mjs writes it. Every text is already HTML. */

export type Status = 'VERIFIED' | 'GAP' | 'ERROR' | 'NOT CHECKED'
/** Who wrote a text: the draft, the extraction of 2026-12-11, the audit of 2026-12-11, a repair, or the reader's own captions. */
export type Source = 'draft' | 'extraction' | 'audit' | 'repair' | 'reader'
export type Kind =
  | 'theorem' | 'lemma' | 'proposition' | 'corollary' | 'remark'
  | 'definition' | 'step' | 'cited' | 'standard' | 'work'
  | 'finding' | 'repair' | 'example'

export interface LedgerEntry {
  id: string
  role: 'claim' | 'proof' | 'step' | 'case'
  share: string
  code: Status
  status: string
  claim: string
  note: string
}

export interface Audit {
  /** The ledger status of the claim the node states; null when no ledger entry is about the node. */
  status: Status | null
  entries: LedgerEntry[]
  named: { id: string; what: string }[]
  open: { entry: string; text: string }[]
  inherited: { entry: string; finding: string | null; carriers: string[] } | null
  findings: string[]
  repairs: string[]
  /** What DEPENDENCIES.md found for the cited work, in its own words. */
  sources: { ref: number; text: string } | null
  uncited: { result: string; where: string; comment: string } | null
  finding?: { cls: 'gap' | 'error' | 'omission'; state: string }
  repair?: { priority: number; tag: string; state: string }
}

export interface Part {
  kind: 'proof' | 'expansion' | 'supplement' | 'run' | 'repair' | 'reaudit'
  source: Source
  title: string
  html?: string
  at?: { href: string; text: string }
  where?: string
  finding?: string
  script?: string
}

export interface NodeData {
  id: string
  kind: Kind
  section: string
  where: string
  source: Source
  label: string
  title: string
  plain: string
  statement: string
  parts: Part[]
  corrections: { field: string; why: string }[]
  about: string[]
  uses: string[]
  work: string | null
  readAt: { id: string; at: string }[]
  usedIn: string[]
  audit: Audit
  url: string | null
  cls?: 'gap' | 'error' | 'omission'
  priority?: number
}

export type Block =
  | { t: 'page'; n: number }
  | { t: 'heading'; text: string; anchor: string }
  | { t: 'text' | 'quote'; html: string; source: Source }
  | { t: 'node'; id: string }
  | { t: 'proof'; of: string }
  | { t: 'readas'; ids: string[] }

export interface Section {
  id: string
  part: 'draft' | 'network' | 'audit' | 'repair'
  number: string
  title: string
  blocks: Block[]
}

export interface Network {
  topic: string
  title: string
  source: string
  extracted: string
  audited: string
  sections: Section[]
  order: string[]
  nodes: Record<string, NodeData>
}

/** What every page knows about every node, for links and badges; the full node is fetched for cards. */
export interface NodeIndexEntry {
  id: string
  kind: Kind
  section: string
  plain: string
  status: Status | null
}
