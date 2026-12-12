'use client'

import { memo, useMemo } from 'react'
import ReactMarkdown from 'react-markdown'
import remarkGfm from 'remark-gfm'
import remarkMath from 'remark-math'
import rehypeKatex from 'rehype-katex'
import rehypeRaw from 'rehype-raw'
import 'katex/dist/katex.min.css'
import { preprocess } from './mdx/preprocess'
import type { Numbering } from './mdx/numbering'
import { EntriesContext } from './mdx/EntriesContext'
import { useViewStore } from './state/view'
import { EntryBlock } from './mdx/EntryBlock'
import { EntryLink } from './mdx/EntryLink'

// eslint-disable-next-line @typescript-eslint/no-explicit-any
const components: Record<string, any> = {
    h1: ({ children }: any) => <h1 className="text-lg font-bold text-[var(--text-primary)] mb-2 mt-3 first:mt-0">{children}</h1>,
    h2: ({ children }: any) => <h2 className="text-base font-semibold text-[var(--text-primary)] mb-2 mt-3">{children}</h2>,
    h3: ({ children }: any) => <h3 className="text-sm font-semibold text-[var(--text-primary)] mb-1.5 mt-2">{children}</h3>,
    p: ({ children }: any) => <p className="text-inherit text-[var(--text-secondary)] mb-2 leading-relaxed">{children}</p>,
    ul: ({ children }: any) => <ul className="list-disc list-inside text-inherit text-[var(--text-secondary)] mb-2 space-y-0.5">{children}</ul>,
    ol: ({ children }: any) => <ol className="list-decimal list-inside text-inherit text-[var(--text-secondary)] mb-2 space-y-0.5">{children}</ol>,
    li: ({ children }: any) => <li className="text-[var(--text-secondary)]">{children}</li>,
    code: ({ className, children, ...props }: any) => {
        if (!className) return <code className="bg-[var(--surface-control)] text-[var(--accent-primary)] px-1 py-0.5 rounded text-[11px] font-mono" {...props}>{children}</code>
        return <code className={`block bg-[var(--surface-control)] text-[var(--status-success)] p-2 rounded text-[11px] font-mono overflow-x-auto ${className}`} {...props}>{children}</code>
    },
    pre: ({ children }: any) => <pre className="bg-[var(--surface-control)] rounded p-2 mb-2 overflow-x-auto">{children}</pre>,
    blockquote: ({ children }: any) => <blockquote className="border-l-2 border-[var(--border-strong)] pl-3 text-[var(--text-secondary)] italic mb-2">{children}</blockquote>,
    a: ({ href, children }: any) => <a href={href} className="text-[var(--accent-primary)] hover:text-[var(--text-primary)] underline" target="_blank" rel="noopener noreferrer">{children}</a>,
    table: ({ children }: any) => <div className="overflow-x-auto mb-2"><table className="text-xs border-collapse">{children}</table></div>,
    th: ({ children }: any) => <th className="border border-[var(--border-strong)] bg-[var(--surface-control)] px-2 py-1 text-left text-[var(--text-primary)]">{children}</th>,
    td: ({ children }: any) => <td className="border border-[var(--border-strong)] px-2 py-1 text-[var(--text-secondary)]">{children}</td>,
    hr: () => <hr className="border-[var(--border-subtle)] my-3" />,
    strong: ({ children }: any) => <strong className="font-semibold text-[var(--text-primary)]">{children}</strong>,
    em: ({ children }: any) => <em className="italic text-[var(--text-primary)]">{children}</em>,
    input: ({ checked, ...props }: any) => <input type="checkbox" checked={checked} readOnly className="mr-1.5 accent-[var(--accent-primary)]" {...props} />,

    // Entry components
    div: ({ node, children, ...props }: any) => {
        const entryId = node?.properties?.dataEntry
        if (entryId) {
            const collapsible = node?.properties?.dataCollapsible
            const number = node?.properties?.dataNumber
            return <EntryBlock id={entryId} collapsible={collapsible} number={number}>{children}</EntryBlock>
        }
        return <div {...props}>{children}</div>
    },
    span: ({ node, children, ...props }: any) => {
        const entryId = node?.properties?.dataEntry
        if (entryId) {
            const number = node?.properties?.dataNumber
            const auto = node?.properties?.dataAuto === 'true'
            return <EntryLink id={entryId} number={number} auto={auto}>{children}</EntryLink>
        }
        return <span {...props}>{children}</span>
    },
}

const remarkPlugins = [remarkGfm, remarkMath]
// rehypeRaw MUST run before rehypeKatex: it parses the raw HTML emitted by
// `preprocess` (entryblock/entryref spans); running it after KaTeX re-parses and
// corrupts KaTeX's output (breaking display math such as `\begin{aligned}`).
const rehypePlugins = [rehypeRaw, rehypeKatex]

interface Props {
    content: string
    className?: string
    /** Pre-loaded entry records (EntriesContext): lets entryblock cards render
     *  synchronously instead of each firing its own fetch. */
    entries?: Record<string, { record: string }>
    /** Numbering to use instead of the network reader's. An article page builds
     *  it on the server from its own docs; the reader keeps it in viewStore. */
    numbering?: Numbering
}

export default memo(function MarkdownRenderer({ content, className, entries, numbering }: Props) {
    // Numbering is network-wide and derived (built once in useNetworkLoader);
    // here we only consume it. An article page supplies its own.
    const fromStore = useViewStore(s => s.numbering)
    const active = numbering ?? fromStore
    const rendered = useMemo(() => preprocess(content, active), [content, active])

    return (
        <EntriesContext.Provider value={entries}>
            <div className={className}>
                <ReactMarkdown
                    remarkPlugins={remarkPlugins}
                    rehypePlugins={rehypePlugins}
                    components={components}
                >
                    {rendered}
                </ReactMarkdown>
            </div>
        </EntriesContext.Provider>
    )
})
