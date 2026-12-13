import { publishedNetworkHome } from '@/server/derived-cache/access'
import { readDocument } from '@/server/derived-cache/documents'

export const dynamic = 'force-dynamic'
export const runtime = 'nodejs'

export async function GET(req: Request) {
  const { searchParams } = new URL(req.url)
  const network = searchParams.get('network')
  const file = searchParams.get('file')
  if (!network || !file) {
    return Response.json({ detail: 'network and file required' }, { status: 400 })
  }
  const home = publishedNetworkHome(network)
  if (!home) return Response.json({ detail: 'Network not found' }, { status: 404 })

  const result = readDocument(home, file)
  if (!result.ok) {
    return result.reason === 'denied'
      ? Response.json({ detail: 'Access denied' }, { status: 403 })
      : Response.json({ detail: 'File not found' }, { status: 404 })
  }
  return Response.json({ content: result.content, name: result.name })
}
