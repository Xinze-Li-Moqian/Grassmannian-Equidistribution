'use client'

import { useState, useEffect } from 'react'
import { loadProjectEntries } from '../project-resource'
import { parseRecord } from './records'
import { relationFromRecord, type EdgeInfo } from './relations'

export interface LeanRecord { hash: string; record: Record<string, any> }

export interface LeanIndex {
    /** atom hash → parsed record (null when the record is unparseable) */
    atoms: Map<string, Record<string, any> | null>
    /** tex atom hash → its cross-source lean counterpart */
    counterpart: Map<string, LeanRecord>
    /** statement hash → its proof atoms (via "(sort, proof)" edges) */
    proofs: Map<string, LeanRecord[]>
    /** atom hash → degree-1 edges where it is ref[0] / ref[1] */
    edgesOut: Map<string, EdgeInfo[]>
    edgesIn: Map<string, EdgeInfo[]>
}

// One immutable index per published project; failed loads are evicted for retry.
const leanIndexCache = new Map<string, Promise<LeanIndex>>()

async function buildLeanIndex(network: string): Promise<LeanIndex> {
    const entries = await loadProjectEntries(network)

    const recs = new Map<string, Record<string, any> | null>()
    for (const [h, e] of Object.entries(entries)) recs.set(h, parseRecord(e.record))

    const atoms = new Map<string, Record<string, any> | null>()
    for (const [h, e] of Object.entries(entries)) {
        if (e.ref.length === 1) atoms.set(h, recs.get(h) ?? null)
    }
    const isLean = (h: string) => atoms.get(h)?.source === 'lean'

    const counterpart = new Map<string, LeanRecord>()
    const proofs = new Map<string, LeanRecord[]>()
    const edgesOut = new Map<string, EdgeInfo[]>()
    const edgesIn = new Map<string, EdgeInfo[]>()

    for (const [hash, edge] of Object.entries(entries)) {
        if (edge.ref.length !== 2) continue
        const [a, b] = edge.ref
        const edgeRecord = recs.get(hash)
        const legacySort = typeof edgeRecord?.sort === 'string' ? edgeRecord.sort : ''
        const relation = relationFromRecord(edgeRecord ?? null)

        const aLean = isLean(a), bLean = isLean(b)
        if (aLean !== bLean) {
            const leanH = aLean ? a : b
            const texH = aLean ? b : a
            const leanR = atoms.get(leanH)
            if (leanR && !counterpart.has(texH)) counterpart.set(texH, { hash: leanH, record: leanR })
        }

        if (legacySort.endsWith(', proof)')) {
            const proofR = atoms.get(b)
            if (proofR) {
                const list = proofs.get(a) ?? []
                list.push({ hash: b, record: proofR })
                proofs.set(a, list)
            }
        }

        const mk = (targetId: string): EdgeInfo => ({
            edgeHash: hash,
            relation,
            targetId,
            targetTitle: recs.get(targetId)?.title || '',
            targetSource: targetId in entries ? recs.get(targetId)?.source || '' : '',
            targetCategory: targetId in entries ? recs.get(targetId)?.sort || '' : '',
            ref: edge.ref,
        })
        const out = edgesOut.get(a) ?? []
        out.push(mk(b))
        edgesOut.set(a, out)
        const inc = edgesIn.get(b) ?? []
        inc.push(mk(a))
        edgesIn.set(b, inc)
    }

    return { atoms, counterpart, proofs, edgesOut, edgesIn }
}

function loadLeanIndex(network: string): Promise<LeanIndex> {
    const hit = leanIndexCache.get(network)
    if (hit) return hit
    const promise = buildLeanIndex(network)
    leanIndexCache.set(network, promise)
    promise.catch(() => {
        if (leanIndexCache.get(network) === promise) leanIndexCache.delete(network)
    })
    return promise
}

/** The shared per-network index; null while loading/on failure. Pass an empty
 *  network to skip loading entirely (keeps hook order stable). */
export function useLeanIndex(network: string): LeanIndex | null {
    const [index, setIndex] = useState<LeanIndex | null>(null)

    useEffect(() => {
        if (!network) { setIndex(null); return }
        let alive = true
        loadLeanIndex(network)
            .then(idx => { if (alive) setIndex(idx) })
            .catch(() => { if (alive) setIndex(null) })
        return () => { alive = false }
    }, [network])

    return index
}
