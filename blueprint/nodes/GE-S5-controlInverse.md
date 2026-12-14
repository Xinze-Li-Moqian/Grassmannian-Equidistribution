---
id: GE-S5-controlInverse
kind: step
status: statement-specified
source: "Internal fixed-arc argument · paper/sections/05-selection.tex:50–56,62–76 · Contreras–Paternain §4 equations (19)–(26), pp. 20–23"
package: geodesics
statement_inputs: []
proof_inputs: [GE-S5-controlSpan]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
---

# GE-S5-controlInverse: Smooth local right inverse for the Jacobi endpoint

## Statement

For every smooth K:ℝ→ℝ, T>0 and 0<a<b<T there exist three smooth nonnegative χⱼ:ℝ→ℝ with pairwise disjoint compact supports inside (a,b) and ∫₀ᵀχⱼ=1, a map Y:ℝ³→ℝ→Mat₂(ℝ), and λ:Mat₂(ℝ)→ℝ³ with the following properties.

* For all p,t, Yₚ(0)=Id, Yₚ′(t)=(A(t)+∑ⱼpⱼχⱼ(t)E)Yₚ(t) and det Yₚ(t)=1.
* Put S=Y₀(T). Then λ is C∞ at S, λ(S)=0, and for all D sufficiently near S in the ambient matrix space, det D=1 implies Y_{λ(D)}(T)=D.

## Conventions

Use real two-by-two matrices, E=[[0,0],[1,0]], A(t)=[[0,1],[−K(t),0]], and left multiplication in the ODE. Let π(Z)=(Z₁₁,Z₁₂,Z₂₁) in one-based notation. Triples are real functions on Fin 3. Integrals are entrywise on [0,T]. The lower-left sign corresponds to curvature K−∑pⱼχⱼ. The endpoint time is arbitrary T>0, including T=1.

## Proof

Outline. Prove local solvability internally by variation of constants and the ordinary inverse function theorem (Contreras–Paternain §4, (19)–(26), pp. 20–23).

### Step 1: Select the smooth family

Justification: Solve the unperturbed equation with initial matrix Id and use [GE-S5-controlSpan](GE-S5-controlSpan.md) on (a,b). For these fixed controls solve the perturbed equation for every p. Linear growth on each compact time interval gives global existence by the Gronwall bound in both time directions. Trace zero gives determinant one by differentiation of the two-column determinant. Smooth dependence follows by adjoining p′=0 to the smooth time-dependent system and composing the local smooth solution maps over finitely many intervals covering [0,T].

### Step 2: Compute the derivative at zero

Justification: For the j-th parameter derivative Zⱼ at zero the initial value vanishes and Zⱼ′=A Zⱼ+χⱼ E Y₀. Differentiate Y₀⁻¹ Zⱼ to cancel A, then integrate. The j-th column of the derivative of p↦π(S⁻¹Yₚ(T)) is exactly the projected integral in the span lemma. The derivative is thus invertible.

### Step 3: Invert three entries and recover the fourth

Justification: Apply the real inverse function theorem to this projected map at zero. Its smooth local inverse L sends π(Id) to zero. Set λ(D)=L(π(S⁻¹D)) near S, extending arbitrarily elsewhere. For det D=1 the matrices S⁻¹D and S⁻¹Y_{λ(D)}(T) have determinant one and identical three projected entries. Shrink so their common entry 11 is nonzero. The remaining entry is (1+Z₁₂Z₂₁)/Z₁₁, proving equality.

## Lean correspondence

Suggested target `controlInverse`. Use `ContDiffAt ℝ ∞ λ S` and `∀ᶠ D in 𝓝 S, D.det = 1 → …`. No manifold structure on the determinant level set is needed.

## Open issues

## Review log
