import { publishedNetworkHome } from '@/server/derived-cache/access'
import { listDocuments } from '@/server/derived-cache/documents'

export const dynamic = 'force-dynamic'
export const runtime = 'nodejs'

export async function GET(req: Request) {
  const network = new URL(req.url).searchParams.get('network')
  if (!network) return Response.json({ detail: 'network required' }, { status: 400 })
  const home = publishedNetworkHome(network)
  if (!home) return Response.json({ detail: 'Network not found' }, { status: 404 })
  return Response.json({ files: listDocuments(home) })
}
