'use client'

import { useCallback, useEffect, useLayoutEffect, useRef, useState } from 'react'
import { createPortal } from 'react-dom'
import { usePathname, useRouter } from 'next/navigation'
import type { NodeData } from '@/lib/types'
import { NodeCard } from './NodeCard'
import { useReader, useReaderApi, type Layer } from './store'

/*
 * Cards. Every link to a node is an <a data-node="id">, in the text, in a card or beside the graph; this component
 * listens to the whole document and gives all of them the same behaviour:
 *
 *   hover        opens the node's card after a short delay (at once when a card is already open at that depth);
 *                a link inside card d opens card d+1, beside it when there is room
 *   leave        the cards stay while the pointer is on a link or a card, and for a moment after; moving toward an
 *                open card keeps it from being replaced by a link the pointer crosses on the way
 *   click        opens the card and pins it; pressing inside a card pins it; pressing outside every card closes them
 *   Escape       closes the top card, and gives the focus back to its link
 *   card title   goes to the node's place in the text and closes the cards
 *
 * A link marked data-jump (an audit badge) previews its target on hover and goes there on click.
 */

const FIRST_DELAY = 200
const NEXT_DELAY = 60
const LEAVE_GRACE = 300
const WHEEL_QUIET = 180
const INTENT_WAIT = 280
const MARGIN = 8
const WIDTH = 544
const WIDE = 736
const SHEET_BELOW = 544

function depthOf(el: Element): number {
  const panel = el.closest('[data-layer-depth]')
  return panel ? Number(panel.getAttribute('data-layer-depth')) + 1 : 0
}

function panelAt(depth: number): HTMLElement | null {
  return document.querySelector(`[data-layer-depth="${depth}"]`)
}

/** Whether the pointer's last movement points into the rectangle (slightly enlarged) within reach. */
function headingInto(r: DOMRect, p: { x: number; y: number; px: number; py: number }): boolean {
  const dx = p.x - p.px
  const dy = p.y - p.py
  if (Math.hypot(dx, dy) < 1) return false
  const pad = 24
  let t0 = 0
  let t1 = 600 / Math.hypot(dx, dy)
  for (const [o, d, lo, hi] of [[p.x, dx, r.left - pad, r.right + pad], [p.y, dy, r.top - pad, r.bottom + pad]] as const) {
    if (Math.abs(d) < 1e-9) {
      if (o < lo || o > hi) return false
      continue
    }
    const a = (lo - o) / d
    const b = (hi - o) / d
    t0 = Math.max(t0, Math.min(a, b))
    t1 = Math.min(t1, Math.max(a, b))
  }
  return t0 <= t1
}

export function reveal(hash: string) {
  if (!hash || hash === '#') return
  const el = document.getElementById(decodeURIComponent(hash.slice(1)))
  if (!el) return
  const reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches
  el.scrollIntoView({ block: 'start', behavior: reduce ? 'auto' : 'smooth' })
  el.classList.remove('flash')
  void el.offsetWidth
  el.classList.add('flash')
}

export function CardEngine() {
  const api = useReaderApi()
  const router = useRouter()
  const pathname = usePathname()
  const pointer = useRef({ x: 0, y: 0, px: 0, py: 0 })

  useEffect(() => {
    let pending: ReturnType<typeof setTimeout> | null = null
    let pendingLink: Element | null = null
    let pruneTimer: ReturnType<typeof setTimeout> | null = null
    let lastWheel = -Infinity
    let returningFocus: Element | null = null
    const state = () => api.getState()

    const cancel = () => {
      if (pending) clearTimeout(pending)
      pending = null
      pendingLink = null
    }

    const prune = () => {
      const { layers, closeFrom } = state()
      let keep = -1
      layers.forEach((l, i) => {
        const panel = panelAt(i)
        const focusHere = !!panel && panel.contains(document.activeElement)
        if (l.pinned || l.anchor.matches(':hover') || panel?.matches(':hover') || focusHere
          || (l.anchor === document.activeElement && l.anchor.matches(':focus-visible'))) keep = i
      })
      closeFrom(keep + 1)
    }
    const schedulePrune = () => {
      if (pruneTimer) clearTimeout(pruneTimer)
      if (state().layers.length) pruneTimer = setTimeout(prune, LEAVE_GRACE)
    }

    const requestHover = (link: HTMLElement) => {
      const depth = depthOf(link)
      const id = link.dataset.node!
      // a pointerover repeated on the same link (a re-render under a still pointer) must not restart the delay
      if (link === pendingLink && pending) return
      if (state().layers[depth]?.anchor === link) return
      cancel()
      const run = () => {
        pending = null
        if (!link.isConnected || !link.matches(':hover')) return
        if (performance.now() - lastWheel < WHEEL_QUIET) { pending = setTimeout(run, WHEEL_QUIET); return }
        const here = state().layers[depth]
        const panel = panelAt(depth)
        if (here && here.anchor !== link && panel && headingInto(panel.getBoundingClientRect(), pointer.current)) {
          pending = setTimeout(run, INTENT_WAIT)
          return
        }
        state().open(depth, id, link, { pin: false, focus: false })
        void state().loadAll()
      }
      pendingLink = link
      pending = setTimeout(run, state().layers.length > depth ? NEXT_DELAY : FIRST_DELAY)
    }

    const onPointerMove = (e: PointerEvent) => {
      if (e.pointerType !== 'mouse') return
      const p = pointer.current
      if (Math.abs(e.clientX - p.x) + Math.abs(e.clientY - p.y) < 2) return
      pointer.current = { x: e.clientX, y: e.clientY, px: p.x, py: p.y }
    }
    const onPointerOver = (e: PointerEvent) => {
      if (e.pointerType !== 'mouse') return
      schedulePrune()
      const link = (e.target as Element).closest?.('a[data-node]') as HTMLElement | null
      if (link && !(e.relatedTarget instanceof Node && link.contains(e.relatedTarget))) requestHover(link)
    }
    const onPointerOut = (e: PointerEvent) => {
      if (e.pointerType !== 'mouse') return
      schedulePrune()
      const link = (e.target as Element).closest?.('a[data-node]')
      if (link && link === pendingLink && !(e.relatedTarget instanceof Node && link.contains(e.relatedTarget))) cancel()
    }
    const onWheel = () => { lastWheel = performance.now() }

    const navigate = (href: string) => {
      const url = new URL(href, window.location.href)
      state().closeFrom(0)
      if (url.pathname === window.location.pathname) {
        window.history.pushState(null, '', url.hash || url.pathname)
        reveal(url.hash)
      } else {
        router.push(url.pathname + url.hash)
      }
    }

    const onClick = (e: MouseEvent) => {
      if (e.defaultPrevented || e.button !== 0) return
      const a = (e.target as Element).closest?.('a') as HTMLAnchorElement | null
      if (!a) return
      const modified = e.metaKey || e.ctrlKey || e.shiftKey || e.altKey
      if (a.dataset.node && !a.hasAttribute('data-jump') && !modified) {
        e.preventDefault()
        cancel()
        state().open(depthOf(a), a.dataset.node, a, { pin: true, focus: true })
        void state().loadAll()
        return
      }
      const href = a.getAttribute('href')
      if (!href || modified || a.target === '_blank' || !href.startsWith('/')) return
      e.preventDefault()
      navigate(href)
    }

    const onPointerDown = (e: PointerEvent) => {
      const target = e.target as Element
      const panel = target.closest?.('[data-layer-depth]')
      if (panel) {
        const depth = Number(panel.getAttribute('data-layer-depth'))
        state().pin(depth)
        if (!target.closest('a, button, summary, input, [role=button]')) state().closeFrom(depth + 1)
        return
      }
      if (!target.closest?.('a[data-node]')) state().closeFrom(0)
    }

    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key !== 'Escape') return
      const { layers, closeFrom } = state()
      if (!layers.length) return
      const top = layers.length - 1
      const hadFocus = !!panelAt(top)?.contains(document.activeElement)
      closeFrom(top)
      if (hadFocus) {
        // giving the focus back to the link must not open its card again
        returningFocus = layers[top].anchor
        layers[top].anchor.focus({ preventScroll: true })
        returningFocus = null
      }
      e.preventDefault()
    }

    const onFocusIn = (e: FocusEvent) => {
      const link = (e.target as Element).closest?.('a[data-node]') as HTMLElement | null
      if (link && link !== returningFocus && link.matches(':focus-visible')) {
        state().open(depthOf(link), link.dataset.node!, link, { pin: false, focus: false })
        void state().loadAll()
      }
      schedulePrune()
    }

    const onPopState = () => { state().closeFrom(0); reveal(window.location.hash) }

    document.addEventListener('pointermove', onPointerMove, true)
    document.addEventListener('pointerover', onPointerOver, true)
    document.addEventListener('pointerout', onPointerOut, true)
    document.addEventListener('pointerdown', onPointerDown, true)
    document.addEventListener('wheel', onWheel, { capture: true, passive: true })
    document.addEventListener('click', onClick)
    document.addEventListener('keydown', onKeyDown, true)
    document.addEventListener('focusin', onFocusIn)
    window.addEventListener('popstate', onPopState)
    return () => {
      cancel()
      if (pruneTimer) clearTimeout(pruneTimer)
      document.removeEventListener('pointermove', onPointerMove, true)
      document.removeEventListener('pointerover', onPointerOver, true)
      document.removeEventListener('pointerout', onPointerOut, true)
      document.removeEventListener('pointerdown', onPointerDown, true)
      document.removeEventListener('wheel', onWheel, true)
      document.removeEventListener('click', onClick)
      document.removeEventListener('keydown', onKeyDown, true)
      document.removeEventListener('focusin', onFocusIn)
      window.removeEventListener('popstate', onPopState)
    }
  }, [api, router])

  // a new page: no card survives it, and the target of the link is shown
  useEffect(() => {
    api.getState().closeFrom(0)
    const t = setTimeout(() => reveal(window.location.hash), 30)
    return () => clearTimeout(t)
  }, [api, pathname])

  return <Layers />
}

function Layers() {
  const layers = useReader((s) => s.layers)
  const nodes = useReader((s) => s.nodes)
  const closeFrom = useReader((s) => s.closeFrom)
  const [mounted, setMounted] = useState(false)
  useEffect(() => setMounted(true), [])
  if (!mounted) return null
  return createPortal(
    <>{layers.map((l, i) => <LayerCard key={l.key} layer={l} depth={i} onClose={() => closeFrom(i)} node={nodes[l.id]} />)}</>,
    document.body,
  )
}

interface Place { left: number; top: number; width: number; maxHeight: number; sheet: boolean }

function samePlace(a: Place | null, b: Place): boolean {
  return !!a && a.sheet === b.sheet && Math.abs(a.left - b.left) < 0.5 && Math.abs(a.top - b.top) < 0.5
    && Math.abs(a.width - b.width) < 0.5 && Math.abs(a.maxHeight - b.maxHeight) < 0.5
}

function LayerCard({ layer, depth, node, onClose }: {
  layer: Layer
  depth: number
  node: NodeData | undefined
  onClose: () => void
}) {
  const ref = useRef<HTMLElement>(null)
  const [place, setPlaceState] = useState<Place | null>(null)
  const closeFrom = useReader((s) => s.closeFrom)
  const setPlace = useCallback((next: Place) => setPlaceState((prev) => (samePlace(prev, next) ? prev : next)), [])

  const compute = useCallback(() => {
    const el = ref.current
    if (!el) return
    const vw = window.innerWidth
    const vh = window.innerHeight
    if (vw <= SHEET_BELOW) {
      setPlace({ left: 0, top: 0, width: vw, maxHeight: Math.round(vh * 0.7), sheet: true })
      return
    }
    const a = layer.anchor.getBoundingClientRect()
    if (!layer.anchor.isConnected || (!layer.pinned && (a.bottom < 0 || a.top > vh))) {
      closeFrom(depth)
      return
    }
    const width = Math.min(el.querySelector('details[open]') ? WIDE : WIDTH, vw - 2 * MARGIN)
    const natural = el.scrollHeight
    const parent = depth > 0 ? panelAt(depth - 1)?.getBoundingClientRect() : undefined
    let left: number
    let top: number
    let maxHeight: number
    if (parent && (vw - parent.right - MARGIN >= width || parent.left - MARGIN >= width)) {
      left = vw - parent.right - MARGIN >= width ? parent.right + 6 : parent.left - 6 - width
      top = Math.max(MARGIN, Math.min(a.top - 12, vh - MARGIN - Math.min(natural, vh * 0.7)))
      maxHeight = vh - top - MARGIN
    } else {
      const below = vh - a.bottom - 6 - MARGIN
      const above = a.top - 6 - MARGIN
      if (natural <= below || below >= above) {
        top = a.bottom + 6
        maxHeight = below
      } else {
        maxHeight = above
        top = a.top - 6 - Math.min(natural, above, vh * 0.7)
      }
      left = Math.max(MARGIN, Math.min(a.left, vw - width - MARGIN))
    }
    setPlace({ left, top, width, maxHeight: Math.min(maxHeight, vh * 0.7), sheet: false })
  }, [layer, depth, closeFrom, setPlace])

  useLayoutEffect(() => {
    compute()
    const el = ref.current
    const ro = new ResizeObserver(() => compute())
    if (el) ro.observe(el)
    window.addEventListener('resize', compute)
    window.addEventListener('scroll', compute, true)
    el?.addEventListener('toggle', compute, true)
    return () => {
      ro.disconnect()
      window.removeEventListener('resize', compute)
      window.removeEventListener('scroll', compute, true)
      el?.removeEventListener('toggle', compute, true)
    }
  }, [compute, node])

  useEffect(() => {
    if (layer.focus && node) ref.current?.querySelector<HTMLElement>('[data-close]')?.focus({ preventScroll: true })
  }, [layer.focus, node])

  const style: React.CSSProperties = place
    ? place.sheet ? { maxHeight: place.maxHeight } : { left: place.left, top: place.top, width: place.width, maxHeight: place.maxHeight }
    : { visibility: 'hidden' }
  return (
    <aside
      ref={ref}
      role="dialog"
      aria-label={node ? node.plain : 'Loading card'}
      data-layer-depth={depth}
      className={`layer${place?.sheet ? ' layer-sheet' : ''}${layer.pinned ? ' layer-pinned' : ''}`}
      style={style}
    >
      {node
        ? <NodeCard node={node} variant="layer" onClose={onClose} />
        : <div className="card card-layer card-loading" aria-busy="true">Loading…</div>}
    </aside>
  )
}
