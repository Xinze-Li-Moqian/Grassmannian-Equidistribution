import { API_BASE } from '@/shared/api-base'

export interface ProjectEntry {
    ref: string[]
    record: string
}

export type ProjectEntries = Record<string, ProjectEntry>

export interface ProjectDocument {
    name: string
    path: string
    title: string
}

export interface ProjectDocumentContent {
    content: string
    name: string
}

interface SharedRequest<T> {
    promise: Promise<T>
    controller: AbortController
    consumers: number
    unabortable: boolean
    settled: boolean
}

type SharedCache<T> = Map<string, SharedRequest<T>>

// Published project data is immutable for the lifetime of a page. Concurrent
// reader consumers share one request; failures and unused in-flight requests
// are evicted so a later consumer can retry.
const entriesByProject: SharedCache<ProjectEntries> = new Map()
const documentsByProject: SharedCache<ProjectDocument[]> = new Map()
const contentByDocument: SharedCache<ProjectDocumentContent> = new Map()

function loadOnce<T>(
    cache: SharedCache<T>,
    key: string,
    load: (signal: AbortSignal) => Promise<T>,
): SharedRequest<T> {
    const hit = cache.get(key)
    if (hit) return hit

    const controller = new AbortController()
    const request: SharedRequest<T> = {
        promise: Promise.resolve().then(() => load(controller.signal)),
        controller,
        consumers: 0,
        unabortable: false,
        settled: false,
    }
    cache.set(key, request)
    request.promise.then(
        () => { request.settled = true },
        () => { request.settled = true },
    )
    request.promise.catch(() => {
        if (cache.get(key) === request) cache.delete(key)
    })
    return request
}

async function fetchJson<T>(url: string, signal: AbortSignal): Promise<T> {
    const response = await fetch(url, { signal })
    if (!response.ok) throw new Error(`Request failed (${response.status})`)
    return response.json() as Promise<T>
}

function aborted(signal: AbortSignal): unknown {
    return signal.reason ?? new DOMException('The operation was aborted.', 'AbortError')
}

/** Cancel one wait; cancel transport only after its last live consumer leaves. */
function consume<T>(
    cache: SharedCache<T>,
    key: string,
    request: SharedRequest<T>,
    signal?: AbortSignal,
): Promise<T> {
    if (!signal) {
        // Without a lifecycle signal the caller has explicitly made a request
        // that cannot be abandoned before it settles.
        request.unabortable = true
        return request.promise
    }
    request.consumers++

    return new Promise<T>((resolve, reject) => {
        let released = false
        const release = () => {
            if (released) return
            released = true
            request.consumers--
            if (request.settled || request.unabortable || request.consumers > 0) return
            if (cache.get(key) === request) cache.delete(key)
            request.controller.abort()
        }
        const onAbort = () => {
            signal.removeEventListener('abort', onAbort)
            release()
            reject(aborted(signal))
        }
        signal.addEventListener('abort', onAbort, { once: true })
        request.promise.then(
            value => {
                signal.removeEventListener('abort', onAbort)
                release()
                resolve(value)
            },
            error => {
                signal.removeEventListener('abort', onAbort)
                release()
                reject(error)
            },
        )
    })
}

function loadShared<T>(
    cache: SharedCache<T>,
    key: string,
    load: (signal: AbortSignal) => Promise<T>,
    signal?: AbortSignal,
): Promise<T> {
    if (signal?.aborted) return Promise.reject(aborted(signal))
    return consume(cache, key, loadOnce(cache, key, load), signal)
}

export function loadProjectEntries(projectId: string, signal?: AbortSignal): Promise<ProjectEntries> {
    const project = encodeURIComponent(projectId)
    return loadShared(entriesByProject, projectId, (requestSignal) =>
        fetchJson<ProjectEntries>(
            `${API_BASE}/api/astrolabe/entries?network=${project}`,
            requestSignal,
        ),
        signal,
    )
}

export function loadProjectDocuments(projectId: string, signal?: AbortSignal): Promise<ProjectDocument[]> {
    const project = encodeURIComponent(projectId)
    return loadShared(documentsByProject, projectId, async (requestSignal) => {
        const result = await fetchJson<{ files?: ProjectDocument[] }>(
            `${API_BASE}/api/docs/list?network=${project}`,
            requestSignal,
        )
        return result.files ?? []
    }, signal)
}

export function loadProjectDocument(
    projectId: string,
    file: string,
    signal?: AbortSignal,
): Promise<ProjectDocumentContent> {
    const key = `${projectId}\0${file}`
    const project = encodeURIComponent(projectId)
    const filename = encodeURIComponent(file)
    return loadShared(contentByDocument, key, (requestSignal) =>
        fetchJson<ProjectDocumentContent>(
            `${API_BASE}/api/docs/read?network=${project}&file=${filename}`,
            requestSignal,
        ),
        signal,
    )
}
