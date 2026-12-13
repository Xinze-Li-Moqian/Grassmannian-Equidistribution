import { GraphView } from '@/graph/GraphView'
import { Shell } from '@/reader/Shell'
import { loadNetwork } from '@/server/network'

export const metadata = { title: 'Dependency graph' }

export default function GraphPage() {
  return (
    <Shell network={loadNetwork()} current="graph">
      <GraphView />
    </Shell>
  )
}
