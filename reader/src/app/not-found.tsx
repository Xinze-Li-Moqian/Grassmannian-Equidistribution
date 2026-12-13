import Link from 'next/link'

export default function NotFound() {
  return (
    <div className="min-h-screen bg-[var(--surface-base)] text-[var(--text-primary)] flex flex-col items-center justify-center px-6">
      <h1 className="mb-4 text-6xl font-bold text-[var(--accent-primary)]">404</h1>
      <p className="text-[var(--text-secondary)] mb-8">Page not found</p>
      <Link
        href="/"
        className="rounded-lg border border-[var(--accent-primary)] bg-[color-mix(in_srgb,var(--accent-primary)_20%,transparent)] px-6 py-3 text-[var(--accent-primary)] transition-all duration-300 hover:scale-105"
      >
        Back to Home
      </Link>
    </div>
  )
}
