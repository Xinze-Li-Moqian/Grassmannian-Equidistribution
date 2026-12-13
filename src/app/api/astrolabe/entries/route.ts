import { loadStore } from '@/server/derived-cache/entries'
import { publishedNetworkHome } from '@/server/derived-cache/access'

export const dynamic = 'force-dynamic'
export const runtime = 'nodejs'

export async function GET(req: Request) {
  const { searchParams } = new URL(req.url)
  const network = searchParams.get('network')
  if (!network) return Response.json({ detail: 'network required' }, { status: 400 })
  const home = publishedNetworkHome(network)
  if (!home) return Response.json({ detail: 'Network not found' }, { status: 404 })

  const store = loadStore(home)
  const degree = searchParams.get('degree')
  if (degree !== null) {
    const d = Number(degree)
    const filtered: Record<string, (typeof store)[string]> = {}
    for (const [h, e] of Object.entries(store)) if (e.ref.length - 1 === d) filtered[h] = e
    return Response.json(filtered)
  }
  return Response.json(store)
}
