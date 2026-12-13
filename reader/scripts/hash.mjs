// The address of an entry.
//
//   canon(record)  JSON, keys sorted, ", " and ": " separators, non-ASCII as-is
//   atom           SHA256("__self__" ‖ 0 ‖ canon(record))[:12]
//   edge           SHA256(ref₁ ‖ 0 ‖ … ‖ refₖ ‖ 0 ‖ canon(record))[:12]
//
// An atom cannot hash over its own address, so a fixed placeholder stands in.
//
// One copy. There were three — this function transcribed into each compiler,
// because they run under plain node with no TypeScript loader, plus a test
// asserting the three agreed. They agreed because somebody kept them agreeing.
//
// The bytes are fixed: change them and every published address changes.
// `hash.test.ts` pins them to known values.
import { createHash } from 'node:crypto'

export function canon(v) {
  if (v === null) return 'null'
  if (Array.isArray(v)) return '[' + v.map(canon).join(', ') + ']'
  if (typeof v === 'object') {
    return '{' + Object.keys(v).sort().map((k) => JSON.stringify(k) + ': ' + canon(v[k])).join(', ') + '}'
  }
  if (typeof v === 'string') return JSON.stringify(v)
  return String(v)
}

const sha12 = (buf) => createHash('sha256').update(buf).digest('hex').slice(0, 12)

export const atomHash = (record) =>
  sha12(Buffer.concat([Buffer.from('__self__'), Buffer.from([0]), Buffer.from(canon(record), 'utf8')]))

export const edgeHash = (ref, record) => {
  const parts = []
  for (const h of ref) parts.push(Buffer.from(h, 'utf8'), Buffer.from([0]))
  parts.push(Buffer.from(canon(record), 'utf8'))
  return sha12(Buffer.concat(parts))
}
