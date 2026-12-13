import { notFound } from 'next/navigation'
import { Article, OnThisPage } from '@/reader/Article'
import { Shell, sectionLabel } from '@/reader/Shell'
import { findSection, loadNetwork, nodesOf } from '@/server/network'

export function generateStaticParams() {
  return loadNetwork().sections.map((s) => ({ section: s.id }))
}

export async function generateMetadata({ params }: { params: Promise<{ section: string }> }) {
  const section = findSection(loadNetwork(), (await params).section)
  return section ? { title: sectionLabel(section) } : {}
}

export default async function SectionPage({ params }: { params: Promise<{ section: string }> }) {
  const network = loadNetwork()
  const section = findSection(network, (await params).section)
  if (!section) notFound()
  const nodes = nodesOf(network, section)
  return (
    <Shell network={network} current={section.id} toc={<OnThisPage section={section} nodes={nodes} />}>
      <Article network={network} section={section} nodes={nodes} />
    </Shell>
  )
}
