---
id: GE-S5-framedTransfer
kind: step
status: statement-specified
source: "Internal fixed-arc argument · paper/sections/05-selection.tex:50–56,62–76 · Contreras–Paternain §4 equations (19)–(26), pp. 20–23"
package: geodesics
statement_inputs: [GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D2-return]
proof_inputs: [GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
---

# GE-S5-framedTransfer: Transfer the Jacobi endpoint to a common marked frame

## Statement

Let g be a smooth metric on a closed connected smooth surface, γ a marked unit orbit with period T, and c(t)=π(φᵍₜ γ.point). Take X,Y:ℝ²→T_{c(0)}M real linear, both normal to c′(0), satisfying ⟨Y u,X v⟩−⟨X u,Y v⟩=u₂v₁−u₁v₂ for all u,v. There are a sign σ∈{−1,1} and a real two-by-two matrix C of determinant one such that the following holds for **every** smooth metric h agreeing with the chart first jet of g at c(t) for all real t.

For every Z:ℝ→Mat₂(ℝ) with Z(0)=Id and Z′(t)=[[0,1],[−K_h(c(t)),0]]Z(t) on [0,T], there exists β:MarkedOrbit h with β.period=T and (φʰₜ β.point).val=(φᵍₜ γ.point).val in TM for all t∈ℝ. The predicate `framed` of the frozen `smoothReturn` holds for h, β and the plane endomorphism with matrix C⁻¹(σ Z(T))C in the standard ordered basis.

## Conventions

Use the surface assumptions and marked-orbit types of [GE-S5-smoothReturn](GE-S5-smoothReturn.md). For x on the trace the chart first jet means equality of the two chart metric functions and their first Fréchet derivatives evaluated at chartAt(x)(x), as in the frozen `SmoothReturn.lean` statement. Use K=scalarCurvature/2. Expand `framed` verbatim with γ,X,Y fixed. The transverse slice is allowed to depend on h. The sign and change of frame must be chosen before h.

## Proof

Outline. Use the full marked hit and compare parallel normal data even for one-sided orbits (Contreras §2, pp. 766–767, paper/sections/05-selection.tex:62–76).

### Step 1: Fix the frame once

Justification: Choose a unit normal N₀ at time zero and transport it along c with g. Since the velocity returns, N(T)=σN₀ for a sign σ. Put C u=(⟨X u,N₀⟩,⟨Y u,N₀⟩). The alternating-form identity on the two coordinate vectors gives det C=1.

### Step 2: Preserve the parametrized orbit

Justification: The coordinate Christoffel formula uses only the metric, its inverse and first derivatives. Hence h has the same connection coefficients at every trace point. The original c is h-unit and solves the h-geodesic equation on ℝ. Uniqueness identifies velocity lifts at all times, giving β with marked hit T. The same N solves the parallel equation for h and stays h-unit, so σ and C are unchanged.

### Step 3: Realize the two slice derivatives

Justification: In the base and covariant velocity splitting of the unit bundle, u↦(X u,Y u) is an isomorphism onto the contact plane by normality and det C=1. Compose its image in a centered bundle chart with the inverse chart to parametrize a local slice. Its base derivative is X and the covariant velocity derivative along t↦tu is Y u by construction. The flow direction complements this plane, so flowing the slice gives a local flow box by the inverse function theorem. Shrink it for the hit near T using transversality and the implicit function theorem.

### Step 4: Read the marked derivative

Justification: Apply [GE-X-symplecticReturn](GE-X-symplecticReturn.md) to this contact-tangent slice at period T. The normal Jacobi initial coordinates of u are C u. In the parallel frame the Jacobi system has the stated coefficient, so uniqueness gives terminal coordinates Z(T)C u. Expressing both components back in N₀ multiplies by σ. Applying C⁻¹ therefore gives precisely the required derivative in slice coordinates.

## Lean correspondence

Suggested target `framedTransfer`. Use `HasDerivWithinAt` on the closed time interval, and the same `framed` local predicate as the parent. The matrix-to-endomorphism conversion is via the ordered coordinate basis of ℝ × ℝ.

## Open issues

## Review log
