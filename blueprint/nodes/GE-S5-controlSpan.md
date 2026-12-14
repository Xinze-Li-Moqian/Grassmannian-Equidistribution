---
id: GE-S5-controlSpan
kind: step
status: statement-specified
source: "Internal fixed-arc argument · paper/sections/05-selection.tex:50–56,62–76 · Contreras–Paternain §4 equations (19)–(26), pp. 20–23"
package: geodesics
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
---

# GE-S5-controlSpan: Three independent localized Jacobi variations

## Statement

For every smooth K:ℝ→ℝ, T>0 and 0<a<b<T, let Y:ℝ→Mat₂(ℝ) satisfy Y(0)=Id and Y′(t)=A(t)Y(t) on ℝ. There exist three smooth nonnegative functions χⱼ:ℝ→ℝ with pairwise disjoint compact supports contained in (a,b) and ∫₀ᵀχⱼ=1, such that the three vectors π(∫₀ᵀ χⱼ(t)Y(t)⁻¹ E Y(t) dt) are linearly independent over ℝ.

## Conventions

Use real two-by-two matrices, E=[[0,0],[1,0]], A(t)=[[0,1],[−K(t),0]], and left multiplication in the ODE. Let π(Z)=(Z₁₁,Z₁₂,Z₂₁) in one-based notation. Triples are real functions on Fin 3. Integrals are entrywise on [0,T].

## Proof

Outline. Prove rank for the unperturbed equation inside the designated interval (fixed-arc variation in Contreras–Paternain §4, pp. 20–23).

### Step 1: Compute the transported control direction

Justification: Write Y with rows (u,v),(u′,v′). Differentiating u v′−u′v by the scalar Jacobi equations gives zero, so det Y=1. On some open subinterval of (a,b) we have u≠0, since otherwise u and u′ would both vanish there. Set x=v/u. Then x′=1/u² and Y⁻¹ E Y=u²[[−x,−x²],[1,x]].

### Step 2: Select three times

Justification: The derivative is positive, hence three ordered interior times give distinct x values. Their projected columns are positive multiples of (−x,−x²,1). Permuting rows and changing signs gives a Vandermonde matrix whose determinant is a product of nonzero differences.

### Step 3: Replace each evaluation by an integral

Justification: By continuity of determinant choose a common positive tolerance for perturbing the three columns. Choose disjoint intervals with closures inside the subinterval on which the projected matrix differs from the respective central column by less than half that tolerance. In each take a nonnegative smooth interior bump positive at its center, divided by its positive integral. The integral norm inequality bounds the column errors by the selected half tolerance. Thus the averaged columns remain independent.

## Lean correspondence

Suggested target `controlSpan`. Quantify Y with `HasDerivAt` at every real time. The conclusion uses `LinearIndependent ℝ` on the three projected integrals and `tsupport` on ℝ.

## Open issues

## Review log
