---
id: GE-S5-Fermi
kind: step
status: statement-frozen
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:62-76"
package: geodesics
statement_inputs: [GE-D1-region, GE-D5-conformal, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-self]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.fermiControls
lean_module: GrassmannianYangyang.Frozen.Paper.FermiControls
lean_fingerprint: n1:000000004dd68760
---

# GE-S5-Fermi: Curvature bump along one embedded arc

## Statement

On an isolated arc choose f=−r²χ(s)/2 near the trace, extended by cutoffs. The metric exp(2εf)g preserves speed and connection along the curve and increases curvature by εχ there.

Here χ≥0 is smooth, nonzero and compactly supported inside the arc, Δ=div grad, and χ is zero on the rest of the trace. The formula holds for every real ε. More generally, for any finite collection of such bumps and real coefficients εⱼ, exp(2Σεⱼfⱼ)g has the same first jet as g on the trace and curvature K_g+Σεⱼχⱼ there.

## Conventions

Take s to be unit arclength and r signed normal distance in a local choice of unit normal. The cutoff in r is identically one near zero. Reversing that normal does not change the second jet of −r²χ(s)/2. On the trace the value and gradient vanish and Δf=−χ, so the curvature increments add even when the supports overlap. The sign restriction belongs to the later index argument (paper/sections/05-selection.tex:62–95).

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

Use the isolated-arc calculation in paper/sections/05-selection.tex:62–76 also for the proposed smooth prime-return helper. The subsequent periodic index argument stays outside the project route.

For surface statements take M closed, connected and smooth of real dimension two. This local calculation is independent of χ(M). Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-region](GE-D1-region.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Multiply by a normal cutoff equal to one near r=0. On the trace f=df=0 and Δf=−χ. Substitute into K_new=e^(−2εf)(K_g−εΔf) and the conformal connection formula.

Use [GE-S5-self](GE-S5-self.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:62-76.

## Lean correspondence

`GrassmannianYangyang.fermiControls` in `GrassmannianYangyang.Frozen.Paper.FermiControls`. The functions are chosen simultaneously before the signed coefficients. The arc is isolated among times in one half-open period. Periodic extension expresses the controls along the entire marked orbit. Equality of the metric components and their first derivatives fixes the speed and Levi-Civita connection along the trace. Gaussian curvature is half the scalar curvature.

## Open issues

- [note] For GE-S5-smoothReturn use the calculation directly for either sign of ε. At the trace f=df=0, so the exact formula reduces to K_new=K_g−εΔf=K_g+εχ for every real ε. Disjointly supported controls give the sum of the signed increments by linearity of Δ. No positivity hypothesis on the parameters is used.

## Review log
- 2026-12-14 | reviewer: ctx_4ffc05e95680 | scope: statement | verdict: pass | campaign/reviews/geodesics-smooth-return-statement-v1.md
