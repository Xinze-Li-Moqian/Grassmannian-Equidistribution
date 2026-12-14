---
id: GE-S3-mark
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:245-265"
package: density
statement_inputs: [GE-D2-index, GE-D2-cover, GE-D2-KS, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-L2.13, GE-S2-cross, GE-S2-persist, GE-D1-base]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientedMark
lean_module: GrassmannianYangyang.Frozen.Paper.OrientedMark
provider_target: GrassmannianYangyang.Provider.orientedMark
provider_module: GrassmannianYangyang.Provider.Paper.OrientedMark
layer: paper
lean_fingerprint: n1:00000000163767b7
---

# GE-S3-mark: Off-orbit crossing on the prescribed surface

## Statement

Lift the chosen mark only if necessary, preserving its test. Use the lifted Kupka–Smale property on the prescribed pullback and obtain the transverse homoclinic.

The designated oriented surface has a hyperbolic periodic mark with the same negative test and an off-orbit transverse homoclinic point.

## Conventions

Use a single witness (z,T,[a,b],f,w) with w off the marked orbit in its transverse homoclinic intersection. Keep the phase of the tested point and the entire test, even across several periods. Choose the identity cover for oriented M and a fixed connected orientation cover otherwise. Lift the mark and take its actual closing period, doubling the prime period if the sheets interchange. Use genericity downstairs and transfer Kupka–Smale to that pullback (paper/sections/03-conjugate-points.tex:217–265).

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-index](GE-D2-index.md), [GE-D2-cover](GE-D2-cover.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. On the oriented base obtain the crossing at the displayed mark. In the nonorientable case use the prescribed cover, preserving the phase, the test and the Kupka–Smale property, and apply the same oriented crossing result there.

### Step 1: Obtain the crossing on an oriented base

Justification: In the orientable alternative choose a surface orientation with index set $\mathrm{Fin}\,2$. Apply [GE-S2-cross](GE-S2-cross.md) on the original metric to the given Kupka–Smale condition, the marked orbit and its hyperbolicity. Its output is the transverse homoclinic predicate at the same point, which includes existence of a point off the orbit. Pair this with the given index inequality and hyperbolicity.

### Step 2: Lift the phase, hyperbolicity and the original compact test

Justification: In the nonorientable alternative, the prescribed orientation cover is connected and canonically oriented. Its sphere covering is surjective, so choose a preimage of the marked point. The first and third conjuncts of [GE-L2.13](GE-L2.13.md) give Kupka–Smale for the pullback and a hyperbolic mark through this preimage, with period twice the given marked period. A multiple period suffices in the frozen conclusion. The lift projects to the selected phase by construction. The index integrand for the same function $b$ agrees at each time upstairs and downstairs: the sphere covering intertwines unit-speed flows, curvature is preserved by the local isometry, and the derivative term of the test is unchanged. Integrate to get the same strict negativity upstairs.

### Step 3: Obtain the crossing on the lifted branch

Justification: Apply [GE-S2-cross](GE-S2-cross.md) on the connected canonical cover, with its orientation, pullback metric, transferred Kupka–Smale property, and the hyperbolic lift of Step 2. Its output combines with the lift's projection identity and retained negative test to give the nonorientable alternative. The theorem's membership is on that prescribed pullback.

## Lean correspondence

Port the case split and lift in `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Homoclinic.lean:53–65`. Apply the normal-index local-isometry identity to the displayed test, as in the original orientation index computation, before packaging the lifted witness.

## Open issues

- [filled] Use the doubled marked period supplied by Lemma 2.13. The phase is fixed by the sphere projection identity, and the index equality is for the original test function.



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_a8e9ef54f790 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-dynamics-ports-v1.md
- 2026-12-13 | reviewer: ctx_19723b8cbc1c | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v2.md
