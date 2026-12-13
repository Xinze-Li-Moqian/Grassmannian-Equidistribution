import { loadStore } from '@/server/derived-cache/entries'
import { buildGraphPresentation } from '@clok/astrolabe/presentation'
import { projectToGraphDocument } from '@/projects/to-graph/document'
import { publishedNetworkHome } from '@/server/derived-cache/access'
import { parseGraphPresentationSelection } from '@clok/astrolabe/presentation'

export const dynamic = 'force-dynamic'
export const runtime = 'nodejs'

export async function GET(req: Request) {
  const { searchParams } = new URL(req.url)
  const network = searchParams.get('network')
  if (!network) return Response.json({ detail: 'network required' }, { status: 400 })
  const home = publishedNetworkHome(network)
  if (!home) return Response.json({ detail: 'Network not found' }, { status: 404 })

  const selection = parseGraphPresentationSelection({
    size: searchParams.get('size'),
    color: searchParams.get('color'),
    cluster: searchParams.get('cluster'),
  })
  if (!selection) {
    return Response.json({ detail: 'Invalid graph presentation option' }, { status: 400 })
  }

  const graph = projectToGraphDocument(loadStore(home), {
    source: searchParams.get('source') ?? 'all',
  })
  const view = buildGraphPresentation(graph, selection)
  return Response.json(view)
}
