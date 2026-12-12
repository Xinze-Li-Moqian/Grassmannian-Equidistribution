import { notFound, redirect } from 'next/navigation'
import { findPiece } from '@/server/catalog/projects'
import { NetworkReader } from '@/projects/reader/NetworkReader'

export const dynamic = 'force-dynamic'

export async function generateMetadata({ params }: { params: Promise<{ slug: string }> }) {
  const piece = findPiece((await params).slug)
  return piece ? { title: `${piece.title} — Astrolabe Visualizer` } : {}
}

export default async function NetworkPage({ params }: { params: Promise<{ slug: string }> }) {
  const piece = findPiece((await params).slug)
  if (!piece) notFound()
  if (piece.kind === 'notebook') redirect(`/docs/${encodeURIComponent(piece.name)}`)
  return <NetworkReader network={piece.name} title={piece.title} />
}
