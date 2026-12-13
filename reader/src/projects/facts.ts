/** Rebuildable facts projected from one pinned, authoritative repository version. */
export interface ProjectEntry {
  readonly ref: readonly string[]
  readonly record: string
}

export type ProjectFacts = Readonly<Record<string, ProjectEntry>>
