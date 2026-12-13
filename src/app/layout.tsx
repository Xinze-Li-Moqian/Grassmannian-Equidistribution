import type { Metadata } from 'next'
import 'katex/dist/katex.min.css'
import '@clok/astrolabe/styles.css'
import '@fontsource/stix-two-text/400.css'
import '@fontsource/stix-two-text/600.css'
import '@fontsource/stix-two-text/400-italic.css'
import '@fontsource/jost/latin-400.css'
import '@fontsource/jost/latin-500.css'
import '@fontsource/jost/latin-600.css'
import '@fontsource/ibm-plex-mono/latin-400.css'
import './reader.css'
import { CardEngine } from '@/reader/Cards'
import { ReaderStore } from '@/reader/store'
import { loadNetwork, nodeIndex } from '@/server/network'

export const metadata: Metadata = {
  title: { default: 'Grassmannian equidistribution — reader', template: '%s — Grassmannian equidistribution' },
  description: 'The draft “Grassmannian equidistribution of closed geodesics for generic metrics on surfaces”, its dependency network and its audit.',
}

const THEME_SCRIPT = "try{if(localStorage.getItem('theme')==='light')document.documentElement.classList.add('light')}catch(e){}"

export default function RootLayout({ children }: { children: React.ReactNode }) {
  const index = nodeIndex(loadNetwork())
  return (
    <html lang="en" suppressHydrationWarning>
      <head>
        <script dangerouslySetInnerHTML={{ __html: THEME_SCRIPT }} />
      </head>
      <body>
        <ReaderStore index={index}>
          {children}
          <CardEngine />
        </ReaderStore>
      </body>
    </html>
  )
}
