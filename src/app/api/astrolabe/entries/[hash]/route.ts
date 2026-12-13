import { loadStore } from '@/server/derived-cache/entries'
import { publishedNetworkHome } from '@/server/derived-cache/access'

export const dynamic = 'force-dynamic'
export const runtime = 'nodejs'

export async function GET(req: Request, { params }: { params: Promise<{ hash: string }> }) {
  const { hash } = await params
  const { searchParams } = new URL(req.url)
  const network = searchParams.get('network')
  if (!network) return Response.json({ detail: 'network required' }, { status: 400 })
  const home = publishedNetworkHome(network)
  if (!home) return Response.json({ detail: 'Network not found' }, { status: 404 })

  const entry = loadStore(home)[hash]
  if (!entry) return Response.json({ detail: 'Not found' }, { status: 404 })
  return Response.json(entry)
}
