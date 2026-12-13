'use client'

/** Lean formalization badge — ∀ symbol indicating formal counterpart exists. */
export function LeanBadge({ interactive, state, onClick }: {
    interactive?: boolean
    state?: 'proven' | 'sorry' | string
    onClick?: () => void
}) {
    const warning = state === 'sorry'
    const background = warning
        ? 'bg-[var(--status-warning-surface)]'
        : 'bg-[var(--status-success-surface)]'
    const foreground = warning
        ? 'text-[var(--status-warning)]'
        : 'text-[var(--status-success)]'
    const hover = interactive
        ? warning
            ? 'cursor-pointer hover:bg-[var(--status-warning-surface-hover)]'
            : 'cursor-pointer hover:bg-[var(--status-success-surface-hover)]'
        : ''
    const className = `inline-flex items-center justify-center rounded font-bold ${background} ${foreground} ${hover} select-none`
    const style = { fontSize: '0.75em', padding: '0 0.3em' }

    if (interactive) return (
        <button
            type="button"
            className={className}
            style={style}
            onClick={(event) => { event.stopPropagation(); onClick?.() }}
            aria-label="Show Lean formalization"
            title="Show Lean formalization"
        >
            ∀
        </button>
    )

    return (
        <span
            className={className}
            style={style}
            title="Lean source"
        >
            ∀
        </span>
    )
}
