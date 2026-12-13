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

On a closed oriented hyperbolic surface, positive multiples of individual closed-geodesic currents are dense in the space of geodesic currents. Bonahon’s intersection number extends the geometric intersection number of closed geodesics to a jointly continuous symmetric bilinear pairing on currents.

## Conventions

Use the weak topology on transverse invariant measures of the unoriented geodesic foliation. In the proof of Proposition 4.5, p. 8, the pairing is the mass of the transverse product measure on ordered pairs of distinct unoriented tangent lines at a common point.

Checked PDF SHA-256 `254f7cee5368c264cba56741662f3f1c38ee33c91d87fc9403888f6dd9454219`.

## Proof

Outline. External input from Bonahon, Propositions 4.4 and 4.5 in the Irmer–Przytycki–Tapie translation, pp. 5 and 7–8.

## Lean correspondence

New external obligation in the campaign. This extends the registry used by the older reductions.

## Open issues

Registration of the reviewed external declaration for both propositions remains open. The identification with the linked-pair convention and the extraction of approximating sequences are separate project obligations for the consumers.

## Review log
