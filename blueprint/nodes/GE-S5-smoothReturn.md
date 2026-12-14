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

Outline. Use the smooth family, full rank and choice of controls argument of [GE-S5-prime](GE-S5-prime.md), Open issues. The local construction is from paper/sections/05-selection.tex:50–56,62–76. Adapt the fixed-arc variation in Contreras–Paternain §4, Lemma 4.3 and (19)–(26), pp. 20–23. Smooth control follows from a finite-dimensional family with fixed supports.

### Step 1: Smooth family on an isolated arc

Justification: By [GE-S5-self](GE-S5-self.md) the finitely many off-diagonal pairs exclude only finitely many parameters. Choose an open interval I with closure in (0,T) avoiding their projections. Each point of I has a unique trace parameter in [0,T). For any three nonnegative smooth bumps χᵢ compactly supported in I, extend by T-periodicity. Apply [GE-S5-Fermi](GE-S5-Fermi.md) once to obtain fixed functions fᵢ with local form −r²χᵢ(s)/2. For p∈ℝ³ let hₚ=exp(2∑pᵢfᵢ)g. Its chart metric and first derivative agree with g along the entire orbit and Kₚ=K+∑pᵢχᵢ there. Hence the original parametrized curve is unit speed with zero hₚ-acceleration. Uniqueness gives the identical velocity lift in TM for every real time and the same marked period T. Parallel transport is unchanged. Joint smoothness in p and chart variables gives uniform convergence on compact chart pieces for each finite jet as p→0, hence convergence in the smooth metric topology.

### Step 2: Realize the prescribed frame for every metric

Justification: The given pair u↦(X u,Y u) maps into the two normal lines. Its alternating form identity gives trivial kernel and thus an isomorphism onto the contact plane. At the initial point the metric and connection are fixed, so these same base and covariant derivatives specify a transverse slice for each hₚ. In a sphere chart take a plane parametrization with this derivative, then flow it for small times. The time derivative is the generator, complementary to the contact plane, so the inverse function theorem gives flow coordinates. Shrink around the marked hit at T for the return branch. By [GE-X-symplecticReturn](GE-X-symplecticReturn.md) (Contreras §2, pp. 766–767), its derivative is the full normal Jacobi evolution. With a parallel unit normal on [0,T], write C for the fixed conversion from the supplied frame to scalar position and derivative. Then Aₚ=C⁻¹σYₚ(T)C, where σ=±1 compares terminal and initial normals and Yₚ′=[[0,1],[−Kₚ,0]]Yₚ, Yₚ(0)=Id. Trace zero gives det Yₚ=1. Thus A=A₀ is framed and has determinant one, including for σ=−1.

### Step 3: Compute the differential in the three parameters

Justification: Smooth dependence for the linear ODE on [0,T] permits differentiation. Writing E₂₁ for the elementary lower-left matrix, differentiate Y₀⁻¹∂ᵢYₚ|₀ in time. The homogeneous terms cancel, leaving −χᵢY₀⁻¹E₂₁Y₀ with initial value zero for the differentiated solution. Hence A₀⁻¹∂ᵢAₚ|₀ is the conjugate by C of −∫₀ᵀχᵢY₀⁻¹E₂₁Y₀ dt in the sense C⁻¹(·)C. The normal sign cancels. Neither this conjugation nor left translation changes rank.

### Step 4: Choose controls of full rank

Justification: Write Y₀ with rows (a,b),(a′,b′). The Wronskian is one, so a cannot vanish throughout I. On a subinterval with a≠0 set x=b/a. Then x′=1/a² and Y₀⁻¹E₂₁Y₀=a²[[−x,−x²],[1,x]]. At three distinct interior times these matrices are independent in the traceless plane-matrix space of dimension three, by the Vandermonde determinant in the three distinct x values. Choose disjoint bumps of integral one near those times. The error of each average from its central value is bounded by the oscillation on the support. Continuity of the determinant therefore preserves independence for sufficiently small fixed supports.

### Step 5: Realize every nearby determinant-one map

Justification: The controls are now fixed before varying p. The determinant differential at A is H↦tr(A⁻¹H), surjective onto ℝ. Its level one is locally a three-dimensional manifold with tangent A times the traceless matrices. The computed derivative is onto this tangent and injective. For any neighborhood U of g restrict p to an open neighborhood of zero mapping into U. The inverse function theorem there gives a relative neighborhood of A in SL₂(ℝ) in the image. Write it as the intersection with an ambient open neighborhood. Each determinant-one D therein has a parameter p, hence the required hₚ, marked orbit, first jet and framed return.

## Lean correspondence

`GrassmannianYangyang.smoothReturn` in `GrassmannianYangyang.Frozen.Paper.SmoothReturn`. The horizontal and covariant vertical derivatives of the transverse slice realize the fixed symplectic frame (X,Y) at the initial point for both metrics. The derivative of the marked Poincaré map is thus already in the initial frame. The determinant-one condition restricts an ambient neighborhood to SL₂(ℝ). Equality of total-space trajectories includes equality of the parametrized base curves and velocities.

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_4ffc05e95680 | scope: statement | verdict: pass | campaign/reviews/geodesics-smooth-return-statement-v1.md
- 2026-12-14 | reviewer: ctx_4a74ea797a5c | scope: expansion | verdict: pass | campaign/reviews/geodesics-smooth-return-expansion-v1.md
