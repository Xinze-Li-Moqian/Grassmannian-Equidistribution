---
id: GE-S4-Bonahon
kind: theorem
status: statement-specified
source: "paper/references.tex Bonahon · Irmer–Przytycki–Tapie translation, Props. 4.4–4.5 pp. 5, 7–8 · paper/sections/04-currents.tex:24-29"
package: currents
statement_inputs: [GE-D4-curve, GE-D4-intersection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
external: true
---

# GE-S4-Bonahon: Bonahon density and intersection on oriented surfaces

## Statement

[Proposition 4.4](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=5). “The homotheties of the geodesic currents defined by closed geodesics on S are dense in C(S).” [Proposition 4.5](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=7) states “The function ‘intersection number’ defined on the set of closed geodesics on S extends to a continuous symmetric bilinear mapping $i:\mathcal C(S)\times\mathcal C(S)\to\mathbb R_+$.”

In the setting of §4.1, let S be a finite-type surface without boundary with χ(S)<0 and a hyperbolic metric without cusps. In the cone C(S) of geodesic currents, every neighborhood of every α contains w[c] for some w>0 and a single closed unoriented geodesic c. The intersection pairing i:C(S)×C(S)→ℝ≥0 of Proposition 4.5 agrees on closed geodesics with geometric intersection number, is jointly continuous and symmetric, and is additive and homogeneous for nonnegative scalars in each argument.

## Conventions

For the comparison outside the citation, lift a small transversal in P(S) to the hyperbolic disk. Shrink it so sending a crossing line to its unordered ends is a homeomorphism onto an open set of pairs. Overlap maps are holonomy followed by deck transformations. Transport of transverse measures therefore glues to a deck-invariant measure, and restriction to these charts is the inverse. Compactly supported tests transfer by finite partitions of unity. The core condition means both ends lie in the limit set. On linked ordered pairs the unique crossing identifies the product measure with the transverse product. The draft uses this disk description in the case without cusps (Bonahon translation pp. 1–3, 5, 7–8 and paper/sections/04-currents.tex:10–30).

Irmer–Przytycki–Tapie translation pp. 1–3, 5, 7–8. Currents are positive holonomy-invariant transverse Radon measures for the geodesic foliation of P(S), supported on lines staying in the convex core. Use the weak topology tested by compactly supported continuous functions on transversals. A closed leaf carries transverse counting measure. The pairing is the mass of the transverse product off the diagonal of P(S)×_S P(S), with tangent lines in order.

**Project application outside the stub.** Use the closed oriented case, for which the convex core is all of S. Pass to invariant endpoint measures and extract a sequence in GE-S4-density. Compare ordered tangent lines to linked pairs in GE-S4-pair. Traversal multiplicities enter by positive scaling. Descent along the orientation cover is internal.

Checked PDF SHA-256 `254f7cee5368c264cba56741662f3f1c38ee33c91d87fc9403888f6dd9454219`.

## Proof

Outline. External input from Bonahon, Propositions 4.4 and 4.5 in the Irmer–Przytycki–Tapie translation, pp. 5 and 7–8.

## Lean correspondence

New external obligation in the campaign. This extends the registry used by the older reductions.

## Open issues

Registration of the reviewed external declaration remains open. The paper uses only the closed oriented input before descent.

## Review log
