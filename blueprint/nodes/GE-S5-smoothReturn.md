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

Outline. Vary curvature along an isolated arc by three signed controls. The full return map has invertible differential in those parameters.

### Step 1: Smooth family

Justification: Use the local arguments of GE-S5-self and GE-S5-Fermi for arbitrary χ(M). Equal tangents at distinct times modulo T contradict primeness, and opposite tangents force zero speed at the midpoint by geodesic uniqueness. Thus all off-diagonal self-pairs are isolated transverse crossings. Local embeddedness excludes a neighborhood of the diagonal and compactness makes the remaining set finite. Hence choose an interval I compactly inside (0,T) with an isolated Fermi box. For each of three smooth nonnegative bumps χᵢ supported in its interior use the GE-S5-Fermi formula fᵢ(s,r)=−r²χᵢ(s)/2 near the trace, with a normal cutoff and extension by zero (paper/sections/05-selection.tex:50–56,62–76). For p∈ℝ³ set hₚ=exp(2∑pᵢfᵢ)g. Along γ the exponent and its differential vanish, so the connection, arclength and normal parallel transport are unchanged. The conformal curvature formula gives exactly Kₚ=K+∑pᵢχᵢ there. All metric derivatives in finitely many compact chart pieces depend continuously on p in each finite order, hence hₚ→g in the smooth topology.

### Step 2: Full rank

Justification: Use a parallel unit normal on [0,T]. Let Yₚ(0)=Id and Yₚ′=[[0,1],[−Kₚ,0]]Yₚ. The frame at T differs by a fixed sign σ, including σ=−1 on a one-sided orbit. GE-X-symplecticReturn gives Aₚ=σYₚ(T) in the initial Jacobi frame, up to a fixed conjugation. The coefficient matrix has zero trace, so det Yₚ=1. Smooth parameter dependence for this linear ODE and variation of constants give A₀⁻¹∂ᵢA₀=−∫₀ᵀχᵢ(t)Y₀(t)⁻¹E₂₁Y₀(t)dt in that frame, where E₂₁ has just one entry equal to one in row 2, column 1. This is the fixed-arc variation underlying Contreras–Paternain §4, Lemma 4.3 and (19)–(26), pp. 20–23.

### Step 3: Choice of controls and conclusion

Justification: Write the rows of Y₀ as (a,b),(a′,b′). On a smaller interval with a≠0, x=b/a has derivative 1/a² by the Wronskian, and Y₀⁻¹E₂₁Y₀=a²[[−x,−x²],[1,x]]. Such an interval exists because the Wronskian is one. Three distinct interior times therefore give independent traceless matrices by the Vandermonde determinant. Choose the three bumps with integral one and disjoint supports so small that their matrix averages remain independent by continuity. The inverse function theorem on the three-dimensional symplectic group now gives V after restricting p to hₚ∈U. This argument does not infer smooth control from the uniform C² conclusion of Corollary 4.2 on p. 16.

## Lean correspondence

`GrassmannianYangyang.smoothReturn` in `GrassmannianYangyang.Frozen.Paper.SmoothReturn`. The horizontal and covariant vertical derivatives of the transverse slice realize the fixed symplectic frame (X,Y) at the initial point for both metrics. The derivative of the marked Poincaré map is thus already in the initial frame. The determinant-one condition restricts an ambient neighborhood to SL₂(ℝ). Equality of total-space trajectories includes equality of the parametrized base curves and velocities.

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_4ffc05e95680 | scope: statement | verdict: pass | campaign/reviews/geodesics-smooth-return-statement-v1.md
