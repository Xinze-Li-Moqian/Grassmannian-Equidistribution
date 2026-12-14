---
id: GE-S5-prime
kind: step
status: statement-frozen
source: "Contreras–Mazzucchelli arXiv 2407.02995v2 App. A.1 p. 15 · Contreras–Paternain §4 Thm. 4.1 proof and Cor. 4.2 pp. 14–25 · Contreras §2 pp. 766–767 · replaces paper 5:62–95 (paper/sections/05-selection.tex:62-95)"
package: geodesics
statement_inputs: [GE-D2-return, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-X-symplecticReturn, GE-X-greenLine, GE-X-primeReturnPerturbation]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.primeHyperbolic
lean_module: GrassmannianYangyang.Frozen.Paper.PrimeHyperbolic
lean_fingerprint: n1:00000000d3ccc70a
---

# GE-S5-prime: Robust real spectrum implies prime hyperbolicity

## Statement

For g in the smooth interior all nearby returns have a real root of λ²−τλ+1 by the Green line. For every prime closed geodesic the linearized return is hyperbolic. A hypothetical prime multiplier of modulus one forces τ²=4, contradicted by nearby small rotations with trace squared below four.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. This project generalization of the Section 5 argument requires no Euler characteristic bound. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Write A for the prime return. The Green line and det A=1 give real reciprocal eigenvalues for every nearby realization. At trace ±2, tr(Rθ A)=tr(A)cos θ+(A₁₂−A₂₁)sin θ. Choose the sign of θ to decrease the absolute trace, using the cosine term alone if necessary. Realize the rotation inside O, contradicting the real spectrum.

Use a real eigenline and determinant one to reduce the nonhyperbolic case to trace ±2. Perturb the fixed prime return in the smooth interior and contradict existence of a real eigenline.

## Lean correspondence

Owner-approved project route at `2341bde`. The Green line and fixed-orbit perturbation are non-paper inputs. This argument replaces paper 5:62–95. The alternative via GE-S5-Fermi, GE-S5-periodic and GE-L5.1 stays outside the chosen nondegeneracy proof.

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.real_return_root` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:28` at `2341bde`.
- Import `GrassmannianEquidistribution.SmoothMetric.prime_hyperbolic` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:43` at `2341bde`.
- Import `GrassmannianEquidistribution.Planar.trace_sq_ne_four_of_small_rotations` from `formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Rotation.lean:17` at `2341bde`.

## Open issues

- [note] Proposed node title “Smooth realization of nearby prime returns”. Use id GE-S5-smoothReturn, kind step, variant project, difficulty hard. Source is the internal signed-control argument below, adapting Contreras–Paternain §4, Lemma 4.3 and (19)–(26), pp. 20–23 and paper/sections/05-selection.tex:50–56,62–76. Use the following input list and Statement, then the three proof paragraphs from “Smooth family” through “Choice of controls and conclusion”. Conventions for the node are the smooth metric topology, the marked hit at T of GE-D2-return and the initial Jacobi frame with terminal normal sign included. Lean correspondence is open. The final rotation application belongs to GE-S5-prime.
- [note] Proposed internal project helper GE-S5-smoothReturn, package geodesics, consumer GE-S5-prime. Statement inputs GE-D1-metric, GE-D1-orbit and GE-D2-return. Proof inputs GE-S5-self, GE-S5-Fermi and GE-X-symplecticReturn. Use only the local curvature calculation of GE-S5-Fermi. No periodic index argument or prime hyperbolicity is needed. When this helper is created, replace the GE-X-primeReturnPerturbation edge with it. The cited corollary concerns C² neighborhoods only.
- [note] Statement of GE-S5-smoothReturn. On a closed connected smooth surface with smooth metric g, fix a unit-speed prime closed geodesic γ of period T>0. In a fixed symplectic frame of normal Jacobi data at γ̇(0) write A for the full linear return. For every smooth neighborhood U of g there is a neighborhood V of A in Sp(1)=SL₂(ℝ) such that for each B∈V there is a smooth h∈U agreeing with g to first order along γ, with β(t)=γ(t) for all real t as parametrized base curves, where β is the h-geodesic with the same initial data. Its velocity lift is therefore unchanged in TM, its marked period is T and its full return in that frame is B. The radius may depend on g, γ, the frame and U. No curvature or orientability condition enters the construction.
- [note] Smooth family. Use the local arguments of GE-S5-self and GE-S5-Fermi for arbitrary χ(M). Equal tangents at distinct times modulo T contradict primeness, and opposite tangents force zero speed at the midpoint by geodesic uniqueness. Thus all off-diagonal self-pairs are isolated transverse crossings. Local embeddedness excludes a neighborhood of the diagonal and compactness makes the remaining set finite. Hence choose an interval I compactly inside (0,T) with an isolated Fermi box. For each of three smooth nonnegative bumps χᵢ supported in its interior use the GE-S5-Fermi formula fᵢ(s,r)=−r²χᵢ(s)/2 near the trace, with a normal cutoff and extension by zero (paper/sections/05-selection.tex:50–56,62–76). For p∈ℝ³ set hₚ=exp(2∑pᵢfᵢ)g. Along γ the exponent and its differential vanish, so the connection, arclength and normal parallel transport are unchanged. The conformal curvature formula gives exactly Kₚ=K+∑pᵢχᵢ there. All metric derivatives in finitely many compact chart pieces depend continuously on p in each finite order, hence hₚ→g in the smooth topology.
- [note] Full rank. Use a parallel unit normal on [0,T]. Let Yₚ(0)=Id and Yₚ′=[[0,1],[−Kₚ,0]]Yₚ. The frame at T differs by a fixed sign σ, including σ=−1 on a one-sided orbit. GE-X-symplecticReturn gives Aₚ=σYₚ(T) in the initial Jacobi frame, up to a fixed conjugation. The coefficient matrix has zero trace, so det Yₚ=1. Smooth parameter dependence for this linear ODE and variation of constants give A₀⁻¹∂ᵢA₀=−∫₀ᵀχᵢ(t)Y₀(t)⁻¹E₂₁Y₀(t)dt in that frame, where E₂₁ has just one entry equal to one in row 2, column 1. This is the fixed-arc variation underlying Contreras–Paternain §4, Lemma 4.3 and (19)–(26), pp. 20–23.
- [note] Choice of controls and conclusion. Write the rows of Y₀ as (a,b),(a′,b′). On a smaller interval with a≠0, x=b/a has derivative 1/a² by the Wronskian, and Y₀⁻¹E₂₁Y₀=a²[[−x,−x²],[1,x]]. Such an interval exists because the Wronskian is one. Three distinct interior times therefore give independent traceless matrices by the Vandermonde determinant. Choose the three bumps with integral one and disjoint supports so small that their matrix averages remain independent by continuity. The inverse function theorem on the three-dimensional symplectic group now gives V after restricting p to hₚ∈U. This argument does not infer smooth control from the uniform C² conclusion of Corollary 4.2 on p. 16.
- [note] Apply with U=O at g∈O. For all sufficiently small θ take B=RθA with Rθ=[[cos θ,−sin θ],[sin θ,cos θ]]. Its trace is cos θ tr(A)+sin θ(A₁₂−A₂₁), giving the precise nearby traces needed above. The construction uses the existing scalar Fermi formula with three disjoint supports and works on a single arc even for a one-sided orbit.

## Review log

- 2026-12-13 | reviewer: ctx_a222261f9c01 | scope: statement | verdict: fail | campaign/reviews/geodesics-bridges-statement-v1.md
- 2026-12-13 | reviewer: ctx_43b2811bf0ac | scope: statement | verdict: fail | campaign/reviews/geodesics-returns-statement-v2.md
- 2026-12-13 | reviewer: ctx_6657efe7d85c | scope: statement | verdict: pass | campaign/reviews/geodesics-prime-statement-v3.md
