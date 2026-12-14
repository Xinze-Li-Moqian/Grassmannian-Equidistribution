---
id: GE-S4-densityBox
kind: step
status: statement-frozen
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

Pending statement freeze.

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
compact metrizable unit sphere bundle. Lusin–Souslin therefore gives Borel
measurability of Ψ[A × J] from continuity and injectivity on the box.

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_202d118175e3 | scope: statement | verdict: pass | campaign/reviews/currents-density-box-statement-v1.md
- 2026-12-14 | reviewer: ctx_81cd5f3c71d4 | scope: statement | verdict: pass | campaign/reviews/currents-density-box-statement-v2.md
