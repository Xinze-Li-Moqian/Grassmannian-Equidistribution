'use client'

import {
  useEffect,
  useMemo,
  useRef,
  useState,
} from 'react'
import type { GraphPresentation } from '@clok/astrolabe'
import {
  applyGraphObjectAppearance,
  createGraphObjectAppearance,
} from '@clok/astrolabe/appearance'
import {
  clearObjectAppearance,
  createProjectObjectAppearance,
  getObjectAppearance,
  publishObjectAppearance,
} from '@/projects/object-appearance'
import { GraphViewer } from '@clok/astrolabe/viewer'
import { useGraphViewerPreferences } from '@/projects/to-graph/viewer-preferences'
import { useProjectId } from '@/projects/context'
import { useSelectionStore } from '@/projects/reader/state/selection'
import { API_BASE } from '@/shared/api-base'
import { GraphToolbar } from './GraphToolbar'
import { ProjectGraphSettings } from './ProjectGraphSettings'
import { useGraphSettings, useGraphSettingsSession } from './settings'

const EMPTY_PRESENTATION: GraphPresentation = { nodes: [], edges: [] }
const SETTINGS_REQUEST_DEBOUNCE_MS = 120

function graphUrl(projectId: string, {
  source,
  sizeBy,
  colorBy,
  cluster,
}: {
  source: string
  sizeBy: string
  colorBy: string
  cluster: string
}) {
  const query = new URLSearchParams({
    network: projectId,
    source,
    size: sizeBy,
    color: colorBy,
    cluster,
  })
  return `${API_BASE}/api/network/graph?${query}`
}

async function loadGraph(url: string, signal: AbortSignal): Promise<GraphPresentation> {
  const response = await fetch(url, { signal })
  if (!response.ok) throw new Error(response.statusText)
  return response.json()
}

function sameColorLegend(
  left: GraphPresentation['colorLegend'],
  right: GraphPresentation['colorLegend'],
): boolean {
  if (!left || !right) return left === right
  const sameItem = (
    item: NonNullable<GraphPresentation['colorLegend']>['items'][number] | undefined,
    other: NonNullable<GraphPresentation['colorLegend']>['items'][number] | undefined,
  ) => !!item && !!other
    && item.color === other.color
    && item.label === other.label
    && item.value === other.value
  const leftStops = 'stops' in left ? left.stops : []
  const rightStops = 'stops' in right ? right.stops : []
  return left.kind === right.kind
    && left.title === right.title
    && (left.unmapped || right.unmapped
      ? sameItem(left.unmapped, right.unmapped)
      : true)
    && left.items.length === right.items.length
    && left.items.every((item, index) => sameItem(item, right.items[index]))
    && leftStops.length === rightStops.length
    && leftStops.every((stop, index) => (
      stop.color === rightStops[index]?.color
      && stop.position === rightStops[index]?.position
    ))
}

function samePresentation(left: GraphPresentation, right: GraphPresentation): boolean {
  if (left.clusterMode !== right.clusterMode) return false
  if (!sameColorLegend(left.colorLegend, right.colorLegend)) return false
  if (left.nodes.length !== right.nodes.length || left.edges.length !== right.edges.length) return false
  const nodesMatch = left.nodes.every((node, index) => {
    const other = right.nodes[index]
    return node.id === other.id
      && node.label === other.label
      && node.color === other.color
      && node.colorPosition === other.colorPosition
      && node.radius === other.radius
      && node.cluster === other.cluster
      && node.ringColor === other.ringColor
      && node.statusLabel === other.statusLabel
      && node.ringStyle === other.ringStyle
      && node.outline === other.outline
  })
  if (!nodesMatch) return false
  return left.edges.every((edge, index) => {
    const other = right.edges[index]
    return edge.id === other.id
      && edge.source === other.source
      && edge.target === other.target
      && edge.color === other.color
      && edge.dashed === other.dashed
  })
}

interface ProjectGraphPanelProps {
  visible: boolean
}

type PrimaryLoadStatus = 'idle' | 'loading' | 'error'

interface ScopedPresentation {
  readonly projectId: string
  readonly requestKey: string
  readonly document: GraphPresentation
}

/** Host project transport and pass a complete presentation to the pure viewer. */
export function ProjectGraphPanel({ visible }: ProjectGraphPanelProps) {
  const projectId = useProjectId()
  const selectedNodeId = useSelectionStore((state) => state.selectedId)
  const selectNode = useSelectionStore((state) => state.select)
  const preferences = useGraphViewerPreferences()
  const settings = useGraphSettings()
  const settingsReady = useGraphSettingsSession(`published:${projectId}`)
  const [loadedPresentation, setLoadedPresentation] = useState<ScopedPresentation | null>(null)
  const [reload, setReload] = useState(0)
  const [primaryStatus, setPrimaryStatus] = useState<PrimaryLoadStatus>('idle')
  const [hasLoadedPrimary, setHasLoadedPrimary] = useState(false)
  const loadedRequestKeyRef = useRef<string | null>(null)
  const previousProjectIdRef = useRef<string | null>(null)
  const requestImmediatelyRef = useRef(true)
  const sourceIsAll = settings.source === 'all'

  useEffect(() => {
    const previousProjectId = previousProjectIdRef.current
    if (previousProjectId && previousProjectId !== projectId) {
      clearObjectAppearance(previousProjectId)
    }
    if (previousProjectId !== projectId) {
      clearObjectAppearance(projectId)
      previousProjectIdRef.current = projectId
    }
    loadedRequestKeyRef.current = null
    requestImmediatelyRef.current = true
    setLoadedPresentation(null)
    setPrimaryStatus('idle')
    setHasLoadedPrimary(false)
    return () => clearObjectAppearance(projectId)
  }, [projectId])

  useEffect(() => {
    if (!projectId || !visible || !settingsReady) return
    // Keep UI selection identity separate from transport optimization. The
    // canonical appearance owns every color that will be committed below, so
    // a projection request whose colors will be replaced need not rerun the
    // selected (potentially expensive) color analysis.
    const selectionUrl = graphUrl(projectId, settings)
    const requestKey = `${reload}:${selectionUrl}`
    const storedAppearance = getObjectAppearance(projectId)
    const currentAppearance = storedAppearance?.colorBy === settings.colorBy
      ? storedAppearance
      : null
    const needsAppearance = !currentAppearance
    const primaryUrl = graphUrl(projectId, {
      ...settings,
      colorBy: sourceIsAll && needsAppearance ? settings.colorBy : 'sort',
    })
    if (loadedRequestKeyRef.current === requestKey && !needsAppearance) {
      setPrimaryStatus('idle')
      return
    }

    setPrimaryStatus('loading')
    let alive = true
    let primaryController: AbortController | null = null
    let appearanceController: AbortController | null = null
    let timeoutId: ReturnType<typeof setTimeout> | null = null
    const startRequest = () => {
      primaryController = new AbortController()
      const primaryRequest = loadGraph(primaryUrl, primaryController.signal)
      const appearanceRequest = needsAppearance && !sourceIsAll
        ? (() => {
            appearanceController = new AbortController()
            return loadGraph(graphUrl(projectId, {
              source: 'all',
              sizeBy: 'uniform',
              colorBy: settings.colorBy,
              cluster: 'none',
            }), appearanceController.signal)
          })()
        : Promise.resolve<GraphPresentation | null>(null)

      Promise.all([primaryRequest, appearanceRequest])
        .then(([primary, completePresentation]) => {
          if (!alive) return
          const nextAppearance = needsAppearance
            ? createProjectObjectAppearance(
              projectId,
              settings.colorBy,
              createGraphObjectAppearance(completePresentation ?? primary),
            )
            : currentAppearance
          const nextDocument = nextAppearance
            ? applyGraphObjectAppearance(primary, nextAppearance)
            : primary

          // A color change is one success-only transaction. React batches the
          // external-store notification with the graph state update, so graph,
          // cards, inline refs, and detail never expose two color identities.
          if (needsAppearance && nextAppearance) {
            publishObjectAppearance(nextAppearance)
          }
          setLoadedPresentation((current) => {
            const stableDocument = current?.projectId === projectId
              && samePresentation(current.document, nextDocument)
              ? current.document
              : nextDocument
            if (
              current?.projectId === projectId
              && current.requestKey === requestKey
              && current.document === stableDocument
            ) return current
            return { projectId, requestKey, document: stableDocument }
          })
          loadedRequestKeyRef.current = requestKey
          setHasLoadedPrimary(true)
          setPrimaryStatus('idle')
        })
        // Keep the last successful graph visible. A refresh is an atomic swap,
        // not a destructive clear followed by a best-effort replacement.
        .catch(() => {
          if (!alive || primaryController?.signal.aborted || appearanceController?.signal.aborted) return
          primaryController?.abort()
          appearanceController?.abort()
          setPrimaryStatus('error')
        })
    }
    const shouldStartImmediately = requestImmediatelyRef.current
    requestImmediatelyRef.current = false
    if (shouldStartImmediately) startRequest()
    else timeoutId = setTimeout(startRequest, SETTINGS_REQUEST_DEBOUNCE_MS)
    return () => {
      alive = false
      if (timeoutId) clearTimeout(timeoutId)
      primaryController?.abort()
      appearanceController?.abort()
    }
  }, [
    projectId,
    visible,
    settingsReady,
    reload,
    settings.source,
    settings.sizeBy,
    settings.colorBy,
    settings.cluster,
    sourceIsAll,
  ])

  const config = useMemo(() => ({
    physics: {
      gravity: preferences.gravity,
      repulsion: preferences.repulsion,
      linkDistance: preferences.linkDistance,
      friction: preferences.friction,
    },
    showLabels: preferences.showLabels,
    clusterStrength: settings.clusterStrength / 100,
    sizeSpread: settings.sizeSpread,
    colorBalance: settings.colorBalance,
    colorSeparation: settings.colorSeparation,
  }), [
    preferences.gravity,
    preferences.repulsion,
    preferences.linkDistance,
    preferences.friction,
    preferences.showLabels,
    settings.clusterStrength,
    settings.sizeSpread,
    settings.colorBalance,
    settings.colorSeparation,
  ])

  // Project navigation can reuse this client component. Passive cleanup runs
  // after that first commit, so scope the rendered value synchronously instead
  // of exposing the previous project's graph for one frame.
  const document = loadedPresentation?.projectId === projectId
    ? loadedPresentation.document
    : EMPTY_PRESENTATION
  const noVisibleNodes = hasLoadedPrimary
    && primaryStatus === 'idle'
    && document.nodes.length === 0
  const noDistinctGroups = hasLoadedPrimary
    && primaryStatus === 'idle'
    && document.nodes.length > 0
    && settings.cluster !== 'none'
    && !document.clusterMode

  const retryPrimaryLoad = () => {
    requestImmediatelyRef.current = true
    setReload((value) => value + 1)
  }

  return (
    <div className="w-full h-full relative bg-[#0a0a0f]">
      <GraphViewer
        document={document}
        config={config}
        visible={visible}
        selectedNodeId={selectedNodeId}
        onSelectNode={selectNode}
      />
      <GraphToolbar
        visible={visible}
        status={(
          <>
            {primaryStatus === 'loading' && (
              <div role="status" className="inline-flex rounded-md bg-black/75 px-3 py-2 text-xs text-white/60">
                {hasLoadedPrimary ? 'Updating graph…' : 'Loading graph…'}
              </div>
            )}
            {primaryStatus === 'error' && (
              <div role="alert" className="pointer-events-auto inline-flex items-center gap-2 rounded-md border border-red-400/20 bg-black/85 px-3 py-1 text-xs text-red-200">
                <span>
                  {hasLoadedPrimary
                    ? 'Couldn’t update the graph. Showing the previous view.'
                    : 'Couldn’t load the graph.'}
                </span>
                <button
                  type="button"
                  onClick={retryPrimaryLoad}
                  className="min-h-11 rounded px-2 font-medium text-white hover:bg-white/10"
                >
                  Retry
                </button>
              </div>
            )}
            {noVisibleNodes && (
              <div role="status" className="inline-flex rounded-md bg-black/75 px-3 py-2 text-xs text-amber-200/80">
                No entries are visible for this source.
              </div>
            )}
            {noDistinctGroups && (
              <div role="status" className="inline-flex rounded-md bg-black/75 px-3 py-2 text-xs text-amber-200/80">
                Only one group is visible, so the arrangement is unchanged.
              </div>
            )}
          </>
        )}
        customize={<ProjectGraphSettings />}
      />
    </div>
  )
}
