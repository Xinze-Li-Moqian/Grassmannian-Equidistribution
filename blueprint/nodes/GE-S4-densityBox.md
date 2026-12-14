---
id: GE-S4-densityBox
kind: step
status: audited
source: "paper/sections/04-currents.tex:135-143"
package: currents
statement_inputs: [GE-D4-mass, GE-D4-push, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.liouvilleCrossingFlowBox
lean_module: GrassmannianYangyang.Frozen.Paper.LiouvilleCrossingFlowBox
lean_fingerprint: n1:000000002b27ae81
provider_target: GrassmannianYangyang.Provider.liouvilleCrossingFlowBox
provider_module: GrassmannianYangyang.Provider.Paper.LiouvilleCrossingFlowBox
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-densityBox: Liouville volume in a crossing flow box

## Statement

Let M be a nonempty closed connected smooth surface with smooth metric g.
Write 𝔻 for the open unit disk. Let p : 𝔻 → M be a covering map and let
P = {(x,v) ∈ 𝔻 × S_gM | p(x) = π_g(v)} be the lifted unit-sphere bundle,
where π_g is the base projection. Suppose Φ is a continuous real flow on P
whose unit-vector coordinate is the geodesic flow of g. Equip P with its
Borel sigma-algebra. Let ν be a measure on P invariant under every time map
of Φ. Assume its pushforward by the incidence inclusion P → 𝔻 × S_gM
satisfies the local sheet lift predicate of [GE-D4-push](GE-D4-push.md) for
the unnormalized Liouville measure of g.

Fix real a < b and a continuous arc α : ℝ → 𝔻 such that p ∘ α is smooth
on (a,b). On that interval let T(s) and N(s) be continuous unit tangent
vectors based at p(α(s)), with T(s) = (p ∘ α)′(s) and g(T(s),N(s)) = 0.
Put Q = (a,b) × ((0,2π) ∖ {π}) and set
σ(s,θ) = (α(s), cos(θ)T(s) + sin(θ)N(s)) in P.

For every q₀ ∈ Q, there are an open V ⊆ Q containing q₀ and ε > 0 such
that Ψ(q,u) = Φ_u(σ(q)) is continuous and injective on
V × (−ε,ε). For every Borel A ⊆ V and Borel J ⊆ (−ε,ε), its image
Ψ[A × J] is Borel and
```text
ν(Ψ[A × J]) = volume(J) · ∫⁻ (s, θ) ∈ A, ENNReal.ofReal (|sin θ| / (2π)) dvolume.
```

## Conventions

The measure on the right is Lebesgue product measure on arclength and
oriented angle. The time set has real Lebesgue measure. Both sides take
values in the extended nonnegative reals. The notation S_gM denotes the
unit sphere bundle. The box uses signed unit-speed flow time and no
orientation of M. The endpoint current and folding of the two oriented
contributions belong to [GE-S4-densityAngle](GE-S4-densityAngle.md).

The normalization is the one in [GE-D4-mass](GE-D4-mass.md). Write dA_g for
the Riemannian area measure given by [GE-D1-area](GE-D1-area.md), and A_g for
its total mass. The Liouville probability mixes dA_g/A_g with the uniform
angular probability dθ/(2π). Multiplying by A_g leaves dA_g dθ/(2π). The
crossing Jacobian contributes |sin θ| to one oriented strip.

## Proof

Outline. Construct the oriented section from the given frame. On one covering sheet, compute the Liouville measure in base and angle coordinates. In these coordinates, use the inverse function theorem and change of variables to obtain a continuous density in the flow box. Compute its time-zero value from the transverse velocity and use invariance to obtain the measure of a Borel rectangle. This expands paper/sections/04-currents.tex:130–143.

### Step 1: Construct the section and a smooth local angle coordinate

Justification: For q = (s, θ) in Q, the two vectors in the hypotheses form an orthonormal basis of the two-dimensional tangent plane at p(α(s)). Their combination cos(θ)T(s) + sin(θ)N(s) has unit norm, so it gives the phase σ(q) on the incidence subtype. The tangent-space values are unique because the total-space embeddings of the individual tangent fibers are injective. Extend σ by the phase at ((a + b)/2, π/2) off Q. Fix q₀ = (s₀, θ₀) in Q. Choose a smooth chart at p(α(s₀)) and apply Gram–Schmidt for g to its two coordinate vectors, shrinking the chart if necessary, to obtain a smooth local orthonormal frame. The tangent T is smooth in this frame because it is the derivative of the smooth curve p ∘ α. In the frame, the normal N is one of the two quarter-turns of T. The inner product of N with the positive quarter-turn is continuous in s and has values in {−1, 1}, hence is constant on a small interval containing s₀. Thus N is smooth there as well. The local frame gives circle coordinates for every unit vector in the chart. Choose an open angular interval of length less than 2π about the frame angle of σ(q₀), and use the smooth local inverse of the circle parametrization on that interval for the real angle readout.

### Step 2: Identify the local phase measure in these coordinates

Justification: Take an open sheet W containing α(s₀) on which p is a homeomorphism onto its open image. The projection of the incidence bundle over W to the unit sphere is a homeomorphism onto the unit vectors with base in p(W), with inverse given by the sheet inverse at the base of the vector. The sheet lift condition identifies the pushforward of the restriction of ν to this sheet with the restriction of the downstairs unnormalized Liouville measure. Thus for any Borel phase subset of the sheet, its ν-volume equals the Liouville volume of its downstairs image. In the local frame of Step 1, the fiber angular probability is the pushforward of dβ/(2π) from angles modulo 2π. On the chosen open angular interval it therefore restricts to dβ/(2π), since that interval maps injectively to the circle. The Liouville probability uses normalized Riemannian area on the base. Multiplying by the total area cancels that normalization, as in [GE-D4-mass](GE-D4-mass.md). Choose Euclidean coordinates for the base chart using an orthonormal basis of its model space, so its reference Lebesgue measure is the ordinary two-dimensional Lebesgue measure. If G(x) is the matrix of the metric in these coordinates, the chart density is sqrt(det G(x))/(2π) relative to Lebesgue measure of (x, β). The density is positive and smooth in the chart.

### Step 3: Compute the derivative at time zero and obtain an injective box

Justification: Write Ψ(s, θ, u) = Φ_u(σ(s, θ)). By continuity, choose a neighborhood of (s₀, θ₀, 0) on which its lifted base remains in W and its downstairs phase stays in the base and angle chart. In that neighborhood the coordinates F of the downstairs phase are smooth, since σ projects to a smooth unit vector near q₀ and the smooth geodesic flow gives the downstairs evolution. At time zero, the derivatives of the base coordinates of F in the s, θ, u directions are Dχ(T), zero, and Dχ(cos(θ)T + sin(θ)N), where χ is the base chart. The u derivative follows from the velocity identity of the unit-speed geodesic with that initial vector. The angular derivative in θ is ±1: for fixed s the ordered orthonormal pair differs from the local frame by a rotation or a rotation followed by reflection, so the local angle is a lift of a translate of θ or −θ. Expanding the three-dimensional determinant along the θ column gives the absolute determinant of the two base columns, since the remaining θ derivative has absolute value one. These columns have determinant sin(θ) times that of the pair Dχ(T), Dχ(N). If A is the two-column matrix of this pair, then Aᵀ G A is the identity by orthonormality. Taking determinants gives sqrt(det G) |det A| = 1. The absolute Jacobian multiplied by the base volume density at u = 0 is therefore |sin(θ)|. The sine is nonzero on the angle domain Q, so DF at (s₀, θ₀, 0) is invertible. The inverse function theorem gives a neighborhood there on which F is injective. Choose V open with q₀ in V, V contained in Q, and ε > 0 so that V × (−ε, ε) is contained in this neighborhood and in the sheet and chart restrictions above. Since F is a coordinate map of Ψ, injectivity of F gives injectivity of Ψ on that box.

### Step 4: Pull back the volume on all Borel subsets of the box

Justification: The open box is Polish, and the incidence subtype is closed in the product of the open disk and the compact Hausdorff second-countable unit sphere bundle. Hence it is Polish. The continuous injective restriction of Ψ has Borel images of Borel sets by Lusin–Souslin. The same property holds for F, with Euclidean target. For any Borel D inside the box, combine the sheet identity of Step 2 with the change-of-variables formula for the smooth injective map F. The resulting formula is ν(Ψ[D]) = ∫⁻_D f, where f is the product of the absolute Jacobian of F and the downstairs chart density evaluated at F, coerced to a nonnegative extended real. This density is continuous on the box and can be extended by zero off it as a measurable function. Step 3 evaluates f(s, θ, 0) as ENNReal.ofReal (|sin(θ)|/(2π)).

### Step 5: Transport the density along the time coordinate

Justification: Fix a signed increment r and write Tᵣ(s, θ, u) = (s, θ, u + r). On the open overlap of the box and its inverse image by Tᵣ, the flow law gives Ψ ∘ Tᵣ = Φ_r ∘ Ψ. For every Borel D in that overlap, the measure of Ψ[TᵣD] equals that of Ψ[D] by invariance and invertibility of Φ_r. Step 4 identifies those two volumes with the integrals of f over TᵣD and D. Translation invariance of Lebesgue measure rewrites the former as the integral of f ∘ Tᵣ over D. Agreement on all Borel subsets gives almost-everywhere equality of f and f ∘ Tᵣ on the overlap. The two functions are continuous there. Any failure of pointwise equality would give a nonempty open subset where they differ, which has positive Lebesgue measure. Thus the equality holds everywhere on the overlap. For each (s, θ, u) in the box take r = u and start at (s, θ, 0), both in the box, to get f(s, θ, u) = f(s, θ, 0).

### Step 6: Evaluate a Borel rectangle

Justification: For Borel A ⊆ V and Borel J ⊆ (−ε, ε), the product A × J is Borel, so its image is Borel by Step 4. Use Step 5 in the pullback integral and apply Tonelli to the product of Lebesgue measure on (s, θ) and on u. The density depends only on (s, θ), so the inner time integral is volume(J) times that density. Factoring out volume(J) gives the frozen identity in the extended nonnegative reals.

Source correspondence: The local normalization and velocity contraction in paper/sections/04-currents.tex:130–143 are retained. The source leaves the coordinate determinant, the Borel image argument, and the extension from time zero to whole strips implicit. These gaps are filled in Steps 3–5. The orientation fold remains in [GE-S4-densityAngle](GE-S4-densityAngle.md).

## Lean correspondence

The lifted flow is a `Flow ℝ` on the incidence subtype. Its projection to
the unit sphere intertwines `geodesicFlow`. Invariance means that each
time map pushes the phase measure to itself. The local sheet lift uses the
first projection of `endpointCurrent`. The vectors T and N use the parent
statement's tangent-map and orthogonality equalities in `UnitSphere g`.
Injectivity is on the full box. The conclusion includes measurability of the
image of each Borel rectangle in it.

Lean extends σ by an arbitrary phase outside Q so the image can use an
ordinary product of ambient sets. The formula for σ and every box in the
conclusion use only points in Q.

The open box is Polish as an open subset of Euclidean three-space. The
target is Polish as a closed incidence subtype of the open disk times the
compact metrizable unit sphere bundle. In the Lean proof, Borel
measurability of Ψ[A × J] (and of its unit-sphere and chart images) is
proved directly without Lusin–Souslin by intersecting the continuous
preimages of the open partial homeomorphism inverse, the local polar
readout, and the injective covering sheet with their open domains.

Provider: `GrassmannianYangyang.Provider.liouvilleCrossingFlowBox` in
`GrassmannianYangyang.Provider.Paper.LiouvilleCrossingFlowBox`, with
reusable local Liouville chart-angle disintegration, Gram-determinant
conversion, sheet-lift measure identity, crossing-section construction,
and flow-box stationarity helpers in
`GrassmannianYangyang.Library.Measures.LiouvilleChart`. The proof is
unconditional (axioms `propext`, `Classical.choice`, `Quot.sound` only,
no `Section04` imports).

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_202d118175e3 | scope: statement | verdict: pass | campaign/reviews/currents-density-box-statement-v1.md
- 2026-12-14 | reviewer: ctx_81cd5f3c71d4 | scope: statement | verdict: pass | campaign/reviews/currents-density-box-statement-v2.md
- 2026-12-14 | reviewer: ctx_d8931ecadc97 | scope: expansion | verdict: pass | campaign/reviews/currents-density-box-expansion-v1.md
- 2026-12-14 | reviewer: ctx_b0fc28b7ee70 | scope: acceptance | verdict: pass | campaign/reviews/currents-density-box-acceptance-v1.md
