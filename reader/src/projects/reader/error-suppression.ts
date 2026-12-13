const HARMLESS_ERRORS: Array<string | RegExp> = [
  /ResizeObserver loop/,
  'Script error.',
]

function isHarmlessError(error: unknown): boolean {
  if (!error) return false
  const messages: string[] = []
  if (typeof error === 'string') {
    messages.push(error)
  } else if (typeof error === 'object') {
    const value = error as { message?: string; name?: string; reason?: unknown }
    if (value.message) messages.push(value.message)
    if (value.name) messages.push(value.name)
    if (typeof value.reason === 'string') messages.push(value.reason)
    if (value.reason && typeof value.reason === 'object') {
      const reason = value.reason as { message?: string }
      if (reason.message) messages.push(reason.message)
    }
  }
  return HARMLESS_ERRORS.some((pattern) => messages.some((message) => (
    typeof pattern === 'string' ? message.includes(pattern) : pattern.test(message)
  )))
}

let installed = false

function installGlobalErrorHandlers(): void {
  if (installed || typeof window === 'undefined') return

  window.addEventListener('error', (event) => {
    if (!isHarmlessError(event.error) && !isHarmlessError(event.message)) return
    event.preventDefault()
    event.stopPropagation()
  }, true)

  window.addEventListener('unhandledrejection', (event) => {
    if (isHarmlessError(event.reason)) event.preventDefault()
  }, true)

  const originalConsoleError = console.error
  console.error = (...args: unknown[]) => {
    if (!args.some(isHarmlessError)) originalConsoleError.apply(console, args)
  }

  const originalReportError = window.reportError?.bind(window)
  window.reportError = (error: unknown) => {
    if (!isHarmlessError(error)) originalReportError?.(error)
  }

  installed = true
}

installGlobalErrorHandlers()
