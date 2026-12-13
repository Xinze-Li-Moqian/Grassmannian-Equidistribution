---
id: GE-X-contrerasOliveira
kind: theorem
status: statement-specified
source: "Contreras–Oliveira Thm. A, arXiv 2205.14848v2 p. 2 · overleaf/sections/02-preliminaries.tex:349-354 · paper/sections/02-preliminaries.tex:161-166 · paper/sections/03-conjugate-points.tex:261-265"
package: literature
statement_inputs: [GE-D2-KS, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
---

# GE-X-contrerasOliveira: Contreras–Oliveira Thm. A, arXiv 2205.14848v2 p. 2

## Statement

[Contreras–Oliveira, 2205.14848v2, Theorem A and definitions, p. 2](https://arxiv.org/pdf/2205.14848v2#page=2)

> “For a Kupka-Smale riemannian metric on a closed surface every hyperbolic closed geodesic $\gamma$ has homoclinic orbits in all the components of $W^s(\dot\gamma)\setminus\dot\gamma$ and of $W^u(\dot\gamma)\setminus\dot\gamma$ and satisfy $\overline{W^s(\dot\gamma)}=\overline{W^u(\dot\gamma)}$.”

For a Kupka–Smale metric on a closed surface every hyperbolic closed geodesic has homoclinics in every component of each of $W^s(\dot\gamma)\setminus\dot\gamma$ and $W^u(\dot\gamma)\setminus\dot\gamma$, and $\overline{W^s(\dot\gamma)}=\overline{W^u(\dot\gamma)}$. The authors define $W^{s,u}(z)=\{w:\lim_{t\to\pm\infty}d(\varphi_t w,\varphi_t z)=0\}$ and $W^{s,u}(A)=\bigcup_{a\in A}W^{s,u}(a)$.

## Conventions

**Normalization.** Choose an off-orbit homoclinic q. Membership in the two unions gives two points $\varphi_{s_+}z,\varphi_{s_-}z$ on the marked orbit. The displayed limits are exactly the two asymptotic phases, which may differ. This follows from the authors’ definitions without a separate phase theorem. Restrict to smooth oriented surfaces and drop the closure and component conclusions. Transversality comes from Kupka–Smale.

Checked PDF SHA-256 `afb8242a98a8e03c2c03d6c3c64dc655fd410af33479cbd26fed02c207049dff`.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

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



## Review log
