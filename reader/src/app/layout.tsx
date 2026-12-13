import '@clok/astrolabe/styles.css'
import type { Metadata } from "next";
import "@fontsource/stix-two-text/400.css";
import "@fontsource/stix-two-text/500.css";
import "@fontsource/stix-two-text/600.css";
import "@fontsource/stix-two-text/700.css";
import "@fontsource/stix-two-text/400-italic.css";
import "@fontsource/jost/latin-400.css";
import "@fontsource/jost/latin-500.css";
import "@fontsource/jost/latin-600.css";
import "@fontsource/jost/latin-700.css";
import "@fontsource/ibm-plex-mono/latin-400.css";
import "@fontsource/ibm-plex-mono/latin-600.css";
import "@/site/typography.css";
import "./globals.css";
import { SiteBackground } from "@/site/SiteBackground";
import { SITE } from "@/shared/site";

export const metadata: Metadata = {
  applicationName: SITE.name,
  metadataBase: new URL(SITE.url),
  title: {
    default: "CloK — Closure of Knowledge",
    template: "%s — CloK",
  },
  description: SITE.description,
  icons: { icon: "/icon.svg?v=transparent" },
  openGraph: {
    type: "website",
    siteName: SITE.name,
    description: SITE.description,
  },
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en" suppressHydrationWarning>
      <head>
        <script
          dangerouslySetInnerHTML={{
            __html: "try{if(localStorage.getItem('theme')==='light')document.documentElement.classList.add('light')}catch(e){}",
          }}
        />
      </head>
      <body>
        <SiteBackground />
        {children}
      </body>
    </html>
  );
}
