---
id: GE-S4-Bonahon
kind: theorem
status: statement-frozen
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
lean_target: GrassmannianYangyang.externalBonahon
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalBonahon
lean_fingerprint: n1:00000000dbb89592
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

`GrassmannianYangyang.externalBonahon` in `GrassmannianYangyang.Frozen.Paper.ExternalBonahon` gives the two transverse assertions. The declared endpoint inputs GE-D4-curve and GE-D4-intersection specify the project conventions to which the consumers transfer them.

**Surface.** Use the Klein disk D. The quantity `coshSq` is the squared hyperbolic distance cosine from the hyperboloid lift x ↦ (1,x)/√(1−|x|²), so its preservation is exactly isometry. The signed area condition preserves orientation. The countable deck action is free and properly discontinuous. The convex hull of the orbit limit set, closed and intersected with D, has nonempty interior and compact quotient. These are the non-elementary convex-cocompact surface hypotheses of §4.1 in disk coordinates. The quotient has no boundary, and its compact core has geodesic boundary or is the whole surface. In particular there are no cusps. For the closed oriented quotients in GE-S4-pair Step 1 and GE-S5-current Step 1, the core is all of D and a compact set meeting every orbit is obtained from finitely many relatively compact lifted charts.

**Transversal.** A Klein geodesic is a chord. For a Euclidean unit vector v in its direction, set q=v². Reflection across the direction is z ↦ q conjugate(z). Its fixed line is the real span of v and its negative eigenspace is the perpendicular. Thus the condition on the foot p in L puts p in that perpendicular and `onLine` means z−p is parallel to v. Conversely the perpendicular foot and q recover the unoriented chord uniquely, including diameters. Choosing either local square root of q gives smooth local parameters and both choices give the same points and projective directions. Along a lifted leaf the signed coordinate in direction v has nonzero derivative and vanishes just at the foot. These feet with their directions give a complete transversal upstairs. Following the leaf to a local transversal supplies the local coordinate changes. The incidence equivalence uniquely specifies the induced action a on L, even though isometries need not carry feet to feet.

A compatible transverse law pulls back to one Radon measure on this transversal, invariant under a. Conversely move the measure by local holonomy and use invariance to change lifts. The support constraint says the whole chord lies in the core, a closed condition in L since a point outside the core persists on nearby chords. Finite partitions on compact test supports give the weak topology in §4.1. A nonidentity stabilizer translates the chord, since reversing it would fix a point. The compact leaf therefore counts each distinct lifted chord once. A power scales that count, which the positive weight in Proposition 4.4 absorbs. The ambient neighborhood formulation gives relative density because positive scaling preserves the current cone.

**Pairing.** W chooses one lift of each base point. The set X records two distinct lines in order through that lift. Their intersection point is unique and varies continuously on the open crossing locus, so X is Borel. In the local product charts of Proposition 4.5, pp. 7–8, the transverse product is precisely the product of the two laws in these coordinates. Disjointize countably many evenly covered base boxes and restrict to the pieces of W in each lift. Invariance under simultaneous change of lift gives the same mass. For two leaf counts this is the count of ordered triples in the first paragraph of the proof on p. 7, with both orders at a self-crossing and no half factor. The explicit finiteness clause identifies the extended nonnegative values with Bonahon’s nonnegative reals. The weak topology and continuity use all compactly supported real tests and joint variation of both currents.

**Consumer boundary.** In GE-S4-pair Steps 1–3 use the upstairs group, and in the oriented branch of GE-S5-current Step 1 use the full group. Klein coordinates send the endpoints of a chord to the two ideal roots, continuously in either direction after local ordering. The endpoint transfer, primitive class identification, selection of a sequence and comparison of the crossing representatives over W with the supplied linked-pair transversal by GE-S4-domain remain internal. One may choose W by disjointizing a countable evenly covered base atlas and selecting one lift per piece. No orientation-cover descent is asserted here.

## Open issues

The external theorem is a cited obligation. The paper uses only the closed oriented case before descent.

## Review log
- 2026-12-14 | reviewer: ctx_7e0596c3146d | scope: statement | verdict: pass | campaign/reviews/currents-bonahon-statement-v1.md
