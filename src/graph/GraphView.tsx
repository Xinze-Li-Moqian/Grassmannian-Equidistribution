'use client'

import { useEffect, useMemo, useState } from 'react'
import type { GraphPresentation, GraphViewerConfig } from '@clok/astrolabe'
import { GraphViewer } from '@clok/astrolabe/viewer'
import { NodeCard } from '@/reader/NodeCard'
import { useReader, type GraphChoice } from '@/reader/store'

const COLOR: { id: GraphChoice['color']; label: string }[] = [
  { id: 'audit', label: 'Audit status' }, { id: 'kind', label: 'Kind' }, { id: 'section', label: 'Section' },
  { id: 'importance', label: 'Importance' }, { id: 'community', label: 'Communities' },
]
const SIZE: { id: GraphChoice['size']; label: string }[] = [
  { id: 'uniform', label: 'Uniform' }, { id: 'importance', label: 'Importance' }, { id: 'degree', label: 'Degree' }, { id: 'in-degree', label: 'Used by' },
]
const CLUSTER: { id: GraphChoice['cluster']; label: string }[] = [
  { id: 'none', label: 'None' }, { id: 'louvain', label: 'Communities' }, { id: 'sort', label: 'Kind' },
]

function Choice<T extends string>({ label, options, value, onChange }: {
  label: string
  options: { id: T; label: string }[]
  value: T
  onChange: (v: T) => void
}) {
  return (
    <div className="graph-choice" role="radiogroup" aria-label={label}>
      <span className="graph-choice-label">{label}</span>
      {options.map((o) => (
        <button key={o.id} type="button" role="radio" aria-checked={o.id === value} onClick={() => onChange(o.id)}>{o.label}</button>
      ))}
    </div>
  )
}

/** The dependency graph. Selecting a node shows its card beside the graph, the same card as everywhere else. */
export function GraphView() {
  const choice = useReader((s) => s.graph)
  const setGraph = useReader((s) => s.setGraph)
  const selected = useReader((s) => s.selected)
  const select = useReader((s) => s.select)
  const nodes = useReader((s) => s.nodes)
  const loadAll = useReader((s) => s.loadAll)
  const [presentation, setPresentation] = useState<GraphPresentation>({ nodes: [], edges: [] })
  const [failed, setFailed] = useState(false)

  useEffect(() => { void loadAll() }, [loadAll])
  useEffect(() => {
    const controller = new AbortController()
    const q = new URLSearchParams({ color: choice.color, size: choice.size, cluster: choice.cluster })
    fetch(`/api/graph?${q}`, { signal: controller.signal })
      .then((r) => { if (!r.ok) throw new Error(String(r.status)); return r.json() })
      .then((p: GraphPresentation) => { setPresentation(p); setFailed(false) })
      .catch(() => { if (!controller.signal.aborted) setFailed(true) })
    return () => controller.abort()
  }, [choice.color, choice.size, choice.cluster])

  const config: GraphViewerConfig = useMemo(() => ({
    physics: { gravity: 50, repulsion: 100, linkDistance: 30, friction: 40 },
    showLabels: choice.labels,
    clusterStrength: 0.9,
    sizeSpread: 50,
    colorBalance: 50,
    colorSeparation: 50,
  }), [choice.labels])

  const node = selected ? nodes[selected] : undefined
  return (
    <div className="graph">
      <div className="graph-tools">
        <Choice label="Colour" options={COLOR} value={choice.color} onChange={(color) => setGraph({ color })} />
        <Choice label="Size" options={SIZE} value={choice.size} onChange={(size) => setGraph({ size })} />
        <Choice label="Cluster" options={CLUSTER} value={choice.cluster} onChange={(cluster) => setGraph({ cluster })} />
        <label className="graph-labels"><input type="checkbox" checked={choice.labels} onChange={(e) => setGraph({ labels: e.target.checked })} /> Labels</label>
        {failed && <span role="alert" className="graph-error">The graph could not be loaded.</span>}
      </div>
      <div className="graph-body">
        <div className="graph-canvas">
          <GraphViewer document={presentation} config={config} visible selectedNodeId={selected} onSelectNode={select} />
        </div>
        <aside className="graph-panel" aria-label="Selected node">
          {node
            ? <NodeCard node={node} variant="panel" />
            : <p className="graph-hint">Select a node to see its card. In the audit colouring a double ring marks a GAP or an ERROR; its badge leads to the finding.</p>}
        </aside>
      </div>
    </div>
  )
}
