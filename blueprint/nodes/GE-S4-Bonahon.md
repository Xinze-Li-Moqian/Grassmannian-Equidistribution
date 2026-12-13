---
id: GE-S4-Bonahon
kind: theorem
status: statement-specified
source: "paper/references.tex Bonahon · Irmer–Przytycki–Tapie translation, Props. 4.4–4.5 pp. 5, 7 · paper/sections/04-currents.tex:24-29"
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

[Proposition 4.4](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=5). “The homotheties of the geodesic currents defined by closed geodesics on S are dense in C(S).” [Proposition 4.5](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=7) states “The function ‘intersection number’ defined on the set of closed geodesics on S extends to a continuous symmetric bilinear mapping $i:\mathcal C(S)\times\mathcal C(S)\to\mathbb R_+$.” Use the weak topology, nonnegative scaling, unoriented lifts with traversal multiplicity and ordered crossings, so each self-crossing counts twice.

For a closed orientable hyperbolic surface, positive multiples of single closed curves are dense in currents. Intersection is continuous, symmetric and bilinear.

Here density means that for each α there exist w_n>0 and single nontrivial classes c_n with w_n c_n→α. Continuity is joint for the vague topology.

## Conventions

Use the existing external theorem node for both oriented assertions. In the translation, Prop. 4.5 proof p. 8 defines the pairing on two distinct tangent lines at a common basepoint, in order.

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

Checked PDF SHA-256 `254f7cee5368c264cba56741662f3f1c38ee33c91d87fc9403888f6dd9454219`.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-curve](GE-D4-curve.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. The unique hyperbolic intersection identifies linked pairs upstairs equivariantly with the two tangent lines at their intersection. In lifted transverse boxes both measures are the product of the same two transverse measures. Partition into countably many disjoint Borel pieces subordinate to these boxes and descend by GE-S4-domain in GE-S4-pair. For sequential density use a countable family of compactly supported tests determining vague convergence on the locally compact second countable line space, including cutoffs for a compact exhaustion.

External input on the oriented model. GE-S4-pair applies GE-S4-domain for the quotient convention and the covering argument stays downstream.

## Lean correspondence

New external obligation in the campaign. This extends the registry used by the older reductions.

## Open issues

GE-S4-Bonahon is already marked external. Register its reviewed declaration once, retaining Props. 4.4–4.5 together. Keep the quotient identification and nonorientable descent outside the cited result.

## Review log
