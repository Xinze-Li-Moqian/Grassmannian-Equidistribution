---
id: GE-X-contrerasOliveira
kind: theorem
status: statement-frozen
source: "Contreras–Oliveira Thm. A, arXiv 2205.14848v2 p. 2 · overleaf/sections/02-preliminaries.tex:349-354 · paper/sections/02-preliminaries.tex:161-166 · paper/sections/03-conjugate-points.tex:261-265"
package: literature
statement_inputs: [GE-D2-KS, GE-D1-orbit, GE-D1-metric, GE-D1-flow, GE-D1-sphere, GE-D2-return]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalHomoclinics
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalHomoclinics
lean_fingerprint: n1:000000006212b9ae
---

# GE-X-contrerasOliveira: Contreras–Oliveira Thm. A, arXiv 2205.14848v2 p. 2

## Statement

[Contreras–Oliveira, 2205.14848v2, Theorem A and definitions, p. 2](https://arxiv.org/pdf/2205.14848v2#page=2)

> “For a Kupka-Smale riemannian metric on a closed surface every hyperbolic closed geodesic $\gamma$ has homoclinic orbits in all the components of $W^s(\dot\gamma)\setminus\dot\gamma$ and of $W^u(\dot\gamma)\setminus\dot\gamma$ and satisfy $\overline{W^s(\dot\gamma)}=\overline{W^u(\dot\gamma)}$.”

Let (M,ρ) be a closed Riemannian surface with Kupka–Smale geodesic flow φ on SM. For every hyperbolic periodic orbit Γ, every connected component of Wˢ(Γ)∖Γ and every connected component of Wᵘ(Γ)∖Γ contains an orbit through some q∈(Wˢ(Γ)∩Wᵘ(Γ))∖Γ. The closures of Wˢ(Γ) and Wᵘ(Γ) in SM coincide.

## Conventions

To read immersed components in coordinates, use uniform convergence of the full forward trajectories on Wˢ and of the backward trajectories on Wᵘ, for any compatible distance on compact SM. At a given point advance by a fixed time into the interior of a local weak stable plaque. Sufficiently close forward trajectories then remain in the periodic orbit tube and belong to the local weak stable manifold there. Conversely local plaque convergence gives uniform tail convergence by stable contraction and continuous phase, and finite-time dependence handles the initial interval. Pull back by the fixed time and reverse time for Wᵘ. Thus immersed components may be read by paths in this topology after deleting Γ. Closures in Theorem A (p. 2) still use ambient SM.

Use the smooth Riemannian setting. Closed means compact without boundary. For z∈SM let Wˢ(z) consist of w with d(φₜw,φₜz)→0 as t→+∞ and Wᵘ(z) use t→−∞. Take the union over z∈Γ for each orbit manifold, with components in its immersed manifold topology. Hyperbolic means every transverse Floquet multiplier has modulus different from one. The two conditions on p. 2 are that no periodic multiplier is a root of unity and the stable and unstable manifolds of hyperbolic orbits intersect transversely at heteroclinic intersections.

**Project application outside the stub.** GE-D2-KS supplies transversality also for the same orbit. For a marked point z write the two witnesses on Γ as φ_{s₊}z and φ_{s₋}z. This gives the two possibly different asymptotic phases. Obtain transversality of the chosen homoclinic from the project hypothesis.

Checked PDF SHA-256 `afb8242a98a8e03c2c03d6c3c64dc655fd410af33479cbd26fed02c207049dff`.

See [GE-D2-KS](GE-D2-KS.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology
open GrassmannianEquidistribution
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [Fact (Module.finrank ℝ B = 2)]
local notation "IB" => 𝓘(ℝ, B)
variable (B M) in
theorem contrerasOliveira : External.ContrerasOliveira B M
```

Predicate body in its original local context.

```lean
def External.ContrerasOliveira : Prop :=
  ∀ (_ : TauCeti.Manifold.Orientation IB M (Fin 2)) (g : SmoothMetric B M),
    g.KupkaSmale → ∀ γ : g.flow.PeriodicTrajectory,
      g.HyperbolicReturn γ.point γ.period →
      ∃ q, q ∉ g.flow.orbit γ.point ∧ AsymptoticPhase g.flow γ.point q atTop ∧
        AsymptoticPhase g.flow γ.point q atBot
```

- Adapt `ExternalInputs.contrerasOliveira` from `formalization/ExternalInputs/ContrerasOliveira.lean:35` at `836d63c`.
- Import `GrassmannianEquidistribution.External.ContrerasOliveira` from `formalization/GrassmannianEquidistribution/Paper/External/ContrerasOliveira.lean:27` at `836d63c`.

## Open issues

Theorem A does not specify a minimal differentiability class. The Cʳ residuality statement preceding it is separate. Use smooth metrics here.

## Review log
- 2026-12-13 | reviewer: ctx_1a861a7d3a9e | scope: statement | verdict: pass | campaign/reviews/literature-eight-statement-v1.md
