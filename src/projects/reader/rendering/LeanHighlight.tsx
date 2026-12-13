'use client'

import { useEffect, useId, useMemo, useRef, type ReactNode } from 'react'

/**
 * Lean 4 syntax highlighting — lightweight, no external deps.
 */

const KEYWORDS = new Set([
    'def', 'theorem', 'lemma', 'instance', 'class', 'structure', 'inductive',
    'where', 'let', 'have', 'show', 'by', 'do', 'return', 'match', 'with',
    'if', 'then', 'else', 'for', 'in', 'open', 'import', 'namespace', 'end',
    'section', 'variable', 'noncomputable', 'private', 'protected', 'partial',
    'unsafe', 'axiom', 'abbrev', 'example', 'deriving',
])

const TACTICS = new Set([
    'simp', 'rw', 'rewrite', 'exact', 'apply', 'intro', 'intros', 'constructor',
    'cases', 'rcases', 'induction', 'unfold', 'norm_num', 'omega', 'linarith',
    'aesop', 'grind', 'decide', 'trivial', 'rfl', 'ring', 'field_simp',
    'ext', 'funext', 'congr', 'conv', 'calc', 'sorry',
])

const TYPES = new Set([
    'Prop', 'Type', 'Sort', 'Nat', 'Int', 'Bool', 'String', 'List', 'Array',
    'Option', 'Fin', 'Finset', 'Set', 'True', 'False',
])

function tokenize(code: string): { text: string; kind: string }[] {
    const tokens: { text: string; kind: string }[] = []
    let i = 0

    while (i < code.length) {
        // Line comment --
        if (code[i] === '-' && code[i + 1] === '-') {
            const end = code.indexOf('\n', i)
            const e = end === -1 ? code.length : end
            tokens.push({ text: code.slice(i, e), kind: 'comment' })
            i = e
            continue
        }

        // Block comment /- ... -/
        if (code[i] === '/' && code[i + 1] === '-') {
            let depth = 1, j = i + 2
            while (j < code.length && depth > 0) {
                if (code[j] === '/' && code[j + 1] === '-') { depth++; j++ }
                else if (code[j] === '-' && code[j + 1] === '/') { depth--; j++ }
                j++
            }
            tokens.push({ text: code.slice(i, j), kind: 'comment' })
            i = j
            continue
        }

        // String
        if (code[i] === '"') {
            let j = i + 1
            while (j < code.length && code[j] !== '"') { if (code[j] === '\\') j++; j++ }
            tokens.push({ text: code.slice(i, j + 1), kind: 'string' })
            i = j + 1
            continue
        }

        // Number
        if (/[0-9]/.test(code[i]) && (i === 0 || /[\s(,[\]{}:+\-*/=<>]/.test(code[i - 1]))) {
            let j = i
            while (j < code.length && /[0-9._]/.test(code[j])) j++
            tokens.push({ text: code.slice(i, j), kind: 'number' })
            i = j
            continue
        }

        // Word
        if (/[a-zA-Z_α-ωΑ-Ω]/.test(code[i])) {
            let j = i
            while (j < code.length && /[a-zA-Z0-9_'α-ωΑ-Ω.!?]/.test(code[j])) j++
            const word = code.slice(i, j)
            const base = word.split('.').pop() || word
            if (KEYWORDS.has(base)) tokens.push({ text: word, kind: 'keyword' })
            else if (TACTICS.has(base)) tokens.push({ text: word, kind: 'tactic' })
            else if (TYPES.has(base)) tokens.push({ text: word, kind: 'type' })
            else tokens.push({ text: word, kind: 'ident' })
            i = j
            continue
        }

        // Operators / symbols
        if (/[←→↔∀∃∧∨¬≤≥≠∈∉⊆⊇∪∩∅λ⟨⟩▸·∘⁻¹²³⁴⁺⁻]/.test(code[i])) {
            tokens.push({ text: code[i], kind: 'symbol' })
            i++
            continue
        }

        // Other single char
        tokens.push({ text: code[i], kind: 'plain' })
        i++
    }

    return tokens
}

export const LEAN_SYNTAX_COLORS: Readonly<Record<string, string>> = {
    keyword: '#c586c0',   // purple
    tactic: '#dcdcaa',    // yellow
    type: '#4ec9b0',      // teal
    comment: '#6a9955',   // green
    string: '#ce9178',    // orange
    number: '#b5cea8',    // light green
    symbol: '#569cd6',    // blue
    ident: '#9cdcfe',     // light blue
    plain: '#d4d4d4',     // gray
}

function highlightedChildren(
    tokens: readonly { text: string; kind: string }[],
    maxHighlightSegments: number,
): ReactNode[] {
    const limit = Math.max(0, Math.floor(maxHighlightSegments))
    const children: ReactNode[] = []
    let plain = ''

    const flushPlain = () => {
        if (!plain) return
        children.push(plain)
        plain = ''
    }

    for (const token of tokens) {
        if (token.kind === 'plain' || limit === 0) {
            plain += token.text
            continue
        }
        flushPlain()
        children.push(
            <span key={children.length} style={{ color: LEAN_SYNTAX_COLORS[token.kind] }}>
                {token.text}
            </span>,
        )
    }
    flushPlain()
    return children
}

type HighlightRegistry = {
    set: (name: string, highlight: unknown) => void
    delete: (name: string) => boolean
}

type HighlightSet = { add: (range: Range) => void }
type HighlightConstructor = new () => HighlightSet

function semanticHighlightApi(): {
    registry: HighlightRegistry
    Highlight: HighlightConstructor
} | null {
    const registry = (globalThis.CSS as unknown as { highlights?: HighlightRegistry } | undefined)?.highlights
    const Highlight = (globalThis as typeof globalThis & { Highlight?: HighlightConstructor }).Highlight
    return registry && Highlight ? { registry, Highlight } : null
}

export function LeanCode({
    children,
    wrap = true,
    maxHighlightSegments = Number.POSITIVE_INFINITY,
    maxSemanticRanges = Number.POSITIVE_INFINITY,
}: {
    children: string
    /** Existing reader views wrap by default; narrow source panes may opt into horizontal scrolling. */
    wrap?: boolean
    /** Bound colored DOM spans; long previews preserve token colors with CSS highlight ranges. */
    maxHighlightSegments?: number
    /**
     * Bound those ranges in turn. Trading thousands of spans for thousands of
     * ranges changes the form of the cost, not its size: a 295-line Lean proof
     * measures 1300–2000 semantic tokens, and painting that many highlight
     * ranges stalls the page. Past this count the code is rendered uncoloured —
     * every line still there, which is the part a reader cannot do without.
     */
    maxSemanticRanges?: number
}) {
    const code = children || ''
    const tokens = useMemo(() => tokenize(code), [code])
    const highlightLimit = Math.max(0, Math.floor(maxHighlightSegments))
    const rangeLimit = Math.max(0, Math.floor(maxSemanticRanges))
    const semanticTokenCount = tokens.reduce(
        (count, token) => count + (token.kind === 'plain' ? 0 : 1),
        0,
    )
    // Three tiers, cheapest colouring first: spans while there are few enough
    // of them, ranges while there are few enough of those, then no colour.
    const mode = !(highlightLimit > 0 && semanticTokenCount > highlightLimit)
        ? 'spans'
        : semanticTokenCount <= rangeLimit ? 'ranges' : 'plain'
    const useSemanticRanges = mode === 'ranges'
    const preRef = useRef<HTMLPreElement>(null)
    const highlightId = useId().replace(/[^A-Za-z0-9_-]/g, '')
    const highlightPrefix = `lean-syntax-${highlightId || 'source'}`

    useEffect(() => {
        if (!useSemanticRanges) return
        const api = semanticHighlightApi()
        const textNode = preRef.current?.firstChild
        if (!api || !textNode || textNode.nodeType !== Node.TEXT_NODE) return

        const rangesByKind = new Map<string, Range[]>()
        let offset = 0
        for (const token of tokens) {
            if (token.kind !== 'plain') {
                const range = document.createRange()
                range.setStart(textNode, offset)
                range.setEnd(textNode, offset + token.text.length)
                const ranges = rangesByKind.get(token.kind) ?? []
                ranges.push(range)
                rangesByKind.set(token.kind, ranges)
            }
            offset += token.text.length
        }

        const names: string[] = []
        for (const [kind, ranges] of rangesByKind) {
            const name = `${highlightPrefix}-${kind}`
            const highlight = new api.Highlight()
            for (const range of ranges) highlight.add(range)
            api.registry.set(name, highlight)
            names.push(name)
        }

        const style = document.createElement('style')
        style.textContent = names.map((name) => {
            const kind = name.slice(highlightPrefix.length + 1)
            return `::highlight(${name}) { color: ${LEAN_SYNTAX_COLORS[kind]}; }`
        }).join('\n')
        document.head.append(style)

        return () => {
            for (const name of names) api.registry.delete(name)
            style.remove()
        }
    }, [highlightPrefix, tokens, useSemanticRanges])

    const className = `rounded bg-[var(--surface-code)] p-2 font-mono text-[11px] leading-relaxed overflow-x-auto ${wrap ? 'whitespace-pre-wrap' : 'whitespace-pre'}`
    return (
        <pre ref={preRef} className={className} style={{ color: LEAN_SYNTAX_COLORS.plain }}>
            {mode === 'spans' ? highlightedChildren(tokens, highlightLimit) : code}
        </pre>
    )
}
