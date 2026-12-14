---
id: GE-S5-smoothReturn
kind: step
status: statement-frozen
source: "Internal signed-control argument adapting Contreras–Paternain §4, Lemma 4.3 and (19)–(26), pp. 20–23 · paper/sections/05-selection.tex:50–56,62–76"
package: geodesics
statement_inputs: [GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-self, GE-S5-Fermi, GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.smoothReturn
lean_module: GrassmannianYangyang.Frozen.Paper.SmoothReturn
lean_fingerprint: n1:000000006412bd72
---

# GE-S5-smoothReturn: Smooth realization of nearby prime returns

## Statement

On a closed connected smooth surface with smooth metric g, fix a unit-speed prime closed geodesic γ of period T>0. In a fixed symplectic frame of normal Jacobi data at γ̇(0) write A for the full linear return. For every smooth neighborhood U of g there is a neighborhood V of A in Sp(1)=SL₂(ℝ) such that for each B∈V there is a smooth h∈U agreeing with g to first order along γ, with β(t)=γ(t) for all real t as parametrized base curves, where β is the h-geodesic with the same initial data. Its velocity lift is therefore unchanged in TM, its marked period is T and its full return in that frame is B. The radius may depend on g, γ, the frame and U. No curvature or orientability condition enters the construction.

## Conventions

Use the smooth metric topology, the marked hit at T of [GE-D2-return](GE-D2-return.md) and the initial symplectic Jacobi frame with the terminal normal sign included. The surface need not be orientable.

## Proof

Outline. Prove realization internally on the marked interval [0,T] by a smooth local inverse for three supported controls. Use paper/sections/05-selection.tex:50–56,62–76 and the fixed-arc calculation of Contreras–Paternain §4, (19)–(26), pp. 20–23. All neighborhoods may depend on this orbit and the chosen frame.

### Step 1: Fix an isolated interval and a common return frame

Justification: Write c for the parametrized base curve. By [GE-S5-self](GE-S5-self.md) only finitely many times in [0,T) appear in off-diagonal meetings. Pick 0<a<b<T with [a,b] avoiding them. Thus each s∈(a,b) has no other preimage in [0,T). Apply [GE-S5-framedTransfer](GE-S5-framedTransfer.md) to γ and the given X,Y. Fix its sign σ and determinant-one conversion C before varying the metric. This uses [GE-X-symplecticReturn](GE-X-symplecticReturn.md) on the slice at the marked hit, with the terminal sign retained.

### Step 2: Solve the endpoint problem on the full period

Justification: Let K(t)=scalarCurvature_g(c(t))/2, smooth on ℝ. Apply [GE-S5-controlInverse](GE-S5-controlInverse.md) with this K,T,a,b. It uses [GE-S5-controlSpan](GE-S5-controlSpan.md) to select the three nonnegative supported functions χⱼ, then inverts three independent entries of the endpoint by the ordinary inverse function theorem. Write Yₚ for the fundamental matrix with lower-left entry −K(t)+∑pⱼχⱼ(t) in its coefficient matrix. For S=Y₀(T), λ(S)=0 and Y_{λ(D)}(T)=D for every determinant-one D sufficiently near S. All Yₚ have determinant one. Apply the common frame result at g and Y₀ to obtain A=C⁻¹(σ S)C. The marked orbit furnished there is γ since the lift at zero and period coincide. Hence A is framed and det A=1.

### Step 3: Realize the same controls in the metric topology

Justification: Apply [GE-S5-controlFamily](GE-S5-controlFamily.md) to these fixed χⱼ and the isolated interval. It uses [GE-S5-Fermi](GE-S5-Fermi.md) with coefficients −pⱼ. The resulting hₚ has h₀=g, depends continuously on p at zero in the smooth topology, agrees to first order along the whole orbit, and has curvature K−∑pⱼχⱼ on [0,T]. Thus Yₚ solves precisely the normal Jacobi system for hₚ. The finite arc support has no additional visits, even for a self-intersecting prime curve.

### Step 4: Match every nearby endomorphism in the prescribed frame

Justification: Given U∈𝓝 g, let B range over ambient endomorphisms near A and set D(B)=σ C B C⁻¹ in plane coordinates. This continuous map sends A to S and preserves determinant. The parameters λ(D(B)) tend to zero, so shrink the ambient neighborhood until h_{λ(D(B))}∈U and D(B) lies in the inverse neighborhood. For each such B of determinant one take p=λ(D(B)). The transfer result gives β with the original period and identical velocity lift at all real times. Its framed derivative C⁻¹(σ Yₚ(T))C=B since σ²=1. Together with the chart first jets this gives all witnesses in the required order.

## Lean correspondence

`GrassmannianYangyang.smoothReturn` in `GrassmannianYangyang.Frozen.Paper.SmoothReturn`. The horizontal and covariant vertical derivatives of the transverse slice realize the fixed symplectic frame (X,Y) at the initial point for both metrics. The derivative of the marked Poincaré map is thus already in the initial frame. The determinant-one condition restricts an ambient neighborhood to SL₂(ℝ). Equality of total-space trajectories includes equality of the parametrized base curves and velocities.

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_4ffc05e95680 | scope: statement | verdict: pass | campaign/reviews/geodesics-smooth-return-statement-v1.md
- 2026-12-14 | reviewer: ctx_4a74ea797a5c | scope: expansion | verdict: pass | campaign/reviews/geodesics-smooth-return-expansion-v1.md
