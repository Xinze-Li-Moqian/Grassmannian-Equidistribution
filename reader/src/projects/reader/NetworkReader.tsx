'use client'

import '@/projects/reader/error-suppression'
import { MinusIcon, PlusIcon, HomeIcon } from '@heroicons/react/24/outline'
import { useRouter } from 'next/navigation'
import { ThemeToggle } from '@/site/ThemeToggle'
import { ProjectProvider, useProjectId } from '@/projects/context'
import { useViewStore } from './state/view'
import { useProjectLoader } from './useProjectLoader'
import { useKeyboardShortcuts } from './useKeyboardShortcuts'
import { Workspace } from './Workspace'

export function NetworkReader({ network, title }: { network: string; title: string }) {
  return (
    <ProjectProvider projectId={network}>
      <ReaderShell title={title} />
    </ProjectProvider>
  )
}

function ReaderShell({ title }: { title: string }) {
  const router = useRouter()
  const projectId = useProjectId()
  const { loading } = useProjectLoader(projectId)
  useKeyboardShortcuts()

  if (loading) {
    return (
      <div className="h-screen flex flex-col items-center justify-center bg-[var(--surface-base)] text-[var(--text-tertiary)] gap-3">
        <div className="w-6 h-6 border-2 border-[var(--border-strong)] border-t-[var(--accent-primary)] rounded-full animate-spin" />
        <span className="text-sm">Loading...</span>
      </div>
    )
  }

  return (
    <div className="h-screen flex flex-col bg-[var(--surface-base)] text-[var(--text-primary)]">
      <div className="h-12 sm:h-10 flex items-center px-2 sm:px-4 border-b border-[color-mix(in_srgb,var(--border-subtle)_70%,transparent)] shrink-0 relative">
        <div className="flex items-center gap-2">
          <button
            onClick={() => router.push('/')}
            className="inline-flex h-11 w-11 sm:h-8 sm:w-8 items-center justify-center text-[var(--text-tertiary)] hover:text-[var(--text-primary)] transition-colors rounded hover:bg-[var(--surface-hover)]"
            title="Home"
            aria-label="Home"
          >
            <HomeIcon className="w-4 h-4" />
          </button>
        </div>
        <span className="absolute left-1/2 -translate-x-1/2 text-sm font-medium text-[var(--text-secondary)] pointer-events-none truncate max-w-[50%]">
          {title}
        </span>
        <div className="flex items-center gap-1 ml-auto">
          <button
            onClick={() => useViewStore.getState().decreaseFontSize()}
            className="inline-flex h-11 w-11 sm:h-8 sm:w-8 items-center justify-center text-[var(--text-tertiary)] hover:text-[var(--text-primary)] transition-colors rounded hover:bg-[var(--surface-hover)]"
            title="Decrease font size"
            aria-label="Decrease font size"
          >
            <MinusIcon className="w-3 h-3" />
          </button>
          <FontSizeDisplay />
          <button
            onClick={() => useViewStore.getState().increaseFontSize()}
            className="inline-flex h-11 w-11 sm:h-8 sm:w-8 items-center justify-center text-[var(--text-tertiary)] hover:text-[var(--text-primary)] transition-colors rounded hover:bg-[var(--surface-hover)]"
            title="Increase font size"
            aria-label="Increase font size"
          >
            <PlusIcon className="w-3 h-3" />
          </button>
          <ThemeToggle className="inline-flex h-11 w-11 sm:h-8 sm:w-8 items-center justify-center text-[var(--text-tertiary)] hover:text-[var(--text-primary)] transition-colors rounded hover:bg-[var(--surface-hover)]" />
        </div>
      </div>

      <div className="flex-1 min-w-0 overflow-hidden">
        <Workspace />
      </div>
    </div>
  )
}

function FontSizeDisplay() {
  const fontSize = useViewStore((s) => s.fontSize)
  return <span className="text-[10px] text-[var(--text-tertiary)] w-5 text-center">{fontSize}</span>
}
