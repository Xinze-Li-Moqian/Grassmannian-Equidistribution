import { useEffect, useState } from 'react'
import { buildProjectNumbering } from './mdx/numbering'
import {
  loadProjectDocument,
  loadProjectDocuments,
  loadProjectEntries,
  type ProjectDocument,
  type ProjectEntries,
} from './project-resource'
import { useReadStore } from './state/read'
import { useSelectionStore } from './state/selection'
import { useViewStore } from './state/view'

/**
 * Reset reader coordination state and derive numbering for one published
 * project. It does not load graph data; that belongs to the project adapter.
 */
export function useProjectLoader(projectId: string) {
  const [loading, setLoading] = useState(Boolean(projectId))

  useEffect(() => {
    if (!projectId) {
      setLoading(false)
      return
    }
    let cancelled = false
    useSelectionStore.getState().select(null)
    useReadStore.getState().setSelectedDoc(null)
    useViewStore.getState().setNumbering(new Map())
    setLoading(true)

    const controller = new AbortController()

    const content = (file: ProjectDocument) => loadProjectDocument(
      projectId,
      file.path,
      controller.signal,
    ).then(document => document.content).catch(() => '')

    const load = async () => {
      const [files, entries] = await Promise.all([
        loadProjectDocuments(projectId, controller.signal).catch(() => [] as ProjectDocument[]),
        loadProjectEntries(projectId, controller.signal).catch(() => ({} as ProjectEntries)),
      ])
      if (cancelled) return

      // Make the first readable chapter the bootstrap boundary. Its body,
      // entries and initial numbering are ready before Workspace mounts; the
      // remaining chapters extend numbering in the background without holding
      // the whole reader behind a full-screen spinner.
      const first = files[0]
      const firstDoc = first
        ? { filename: first.path, content: await content(first) }
        : null
      if (cancelled) return
      if (firstDoc) {
        useReadStore.getState().setSelectedDoc(first!.path)
        useViewStore.getState().setNumbering(buildProjectNumbering([firstDoc], entries))
      }
      setLoading(false)

      const rest = await Promise.all(files.slice(1).map(async (file) => ({
        filename: file.path,
        content: await content(file),
      })))
      if (!cancelled && firstDoc) {
        useViewStore.getState().setNumbering(buildProjectNumbering([firstDoc, ...rest], entries))
      }
    }

    load().catch(() => {
      if (!cancelled) setLoading(false)
    })

    return () => {
      cancelled = true
      controller.abort()
    }
  }, [projectId])

  return { loading }
}
