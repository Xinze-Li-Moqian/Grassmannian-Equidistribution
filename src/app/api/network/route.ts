import { loadNetwork } from '@/server/network'

/** Every node in full, for the cards. */
export function GET() {
  return Response.json(loadNetwork().nodes)
}
