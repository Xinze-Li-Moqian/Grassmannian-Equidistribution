'use client'

import { useEffect, useRef, useState, type ReactNode } from 'react'

interface GraphToolbarProps {
  readonly visible: boolean
  readonly customize: ReactNode
  readonly status?: ReactNode
  readonly idPrefix?: string
}

/** A deliberately small host for the graph's three presentation controls. */
export function GraphToolbar({
  visible,
  customize,
  status,
  idPrefix = 'graph',
}: GraphToolbarProps) {
  const [open, setOpen] = useState(false)
  const rootRef = useRef<HTMLDivElement>(null)
  const triggerRef = useRef<HTMLButtonElement>(null)
  const panelId = `${idPrefix}-settings-panel`

  useEffect(() => {
    if (!open) return
    const closeOnPointerDown = (event: PointerEvent) => {
      if (!rootRef.current?.contains(event.target as Node)) setOpen(false)
    }
    const closeOnEscape = (event: KeyboardEvent) => {
      if (event.key !== 'Escape') return
      event.preventDefault()
      setOpen(false)
      triggerRef.current?.focus()
    }
    globalThis.document.addEventListener('pointerdown', closeOnPointerDown)
    globalThis.document.addEventListener('keydown', closeOnEscape)
    return () => {
      globalThis.document.removeEventListener('pointerdown', closeOnPointerDown)
      globalThis.document.removeEventListener('keydown', closeOnEscape)
    }
  }, [open])

  useEffect(() => {
    if (!visible) setOpen(false)
  }, [visible])

  return (
    <div ref={rootRef} className="graph-controls pointer-events-none absolute inset-0 z-10 font-sans">
      <div className="pointer-events-auto absolute inset-y-3 left-3 flex flex-col items-start">
        <button
          ref={triggerRef}
          type="button"
          aria-label="Graph settings"
          aria-expanded={open}
          aria-controls={panelId}
          onClick={() => setOpen((value) => !value)}
          className={`flex min-h-11 min-w-11 shrink-0 items-center justify-center rounded-md text-base transition-colors
            focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[var(--focus-ring)] ${open
              ? 'bg-[var(--surface-selected)] text-[var(--text-primary)]'
              : 'bg-[var(--surface-overlay)] text-[var(--text-secondary)] hover:bg-[var(--surface-hover)] hover:text-[var(--text-primary)]'}`}
        >
          <span aria-hidden="true">⚙</span>
        </button>
        {open && (
          <div
            id={panelId}
            role="dialog"
            aria-label="Graph settings"
            className="mt-1 min-h-0 w-64 flex-1 touch-pan-y overflow-y-auto overscroll-contain rounded-lg border border-[var(--border-subtle)] bg-[var(--surface-overlay)] p-3 shadow-xl backdrop-blur-sm [scrollbar-gutter:stable]"
          >
            {customize}
          </div>
        )}
        {status && <div className="pointer-events-none mt-1">{status}</div>}
      </div>
    </div>
  )
}
