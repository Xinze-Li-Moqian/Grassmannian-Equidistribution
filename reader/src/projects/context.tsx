'use client'

import { createContext, useContext } from 'react'

const ProjectContext = createContext('')

/** The published project projection currently being read. */
export function ProjectProvider({ projectId, children }: {
  projectId: string
  children: React.ReactNode
}) {
  return <ProjectContext.Provider value={projectId}>{children}</ProjectContext.Provider>
}

/** Opaque catalog key used by project adapters and reader data sources. */
export function useProjectId(): string {
  return useContext(ProjectContext)
}
