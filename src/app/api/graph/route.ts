import { CLUSTERS, COLORS, graphPresentation, SIZES } from '@/server/graph'
import { loadNetwork } from '@/server/network'

function pick<T extends string>(value: string | null, allowed: readonly T[], fallback: T): T | null {
  if (value === null) return fallback
  return (allowed as readonly string[]).includes(value) ? (value as T) : null
}

/** The dependency graph, laid out for the chosen colour, size and clustering. */
export function GET(req: Request) {
  const q = new URL(req.url).searchParams
  const color = pick(q.get('color'), COLORS, 'audit')
  const size = pick(q.get('size'), SIZES, 'uniform')
  const cluster = pick(q.get('cluster'), CLUSTERS, 'none')
  if (!color || !size || !cluster) return Response.json({ detail: 'unknown graph option' }, { status: 400 })
  return Response.json(graphPresentation(loadNetwork(), { color, size, cluster }))
}
