---
id: GE-X-primeReturnPerturbation
kind: theorem
status: scaffold
source: "Contreras-Barandiarán–Paternain §4 Cor. 4.2, proof of Thm. 4.1 pp. 14–25 (24)–(26),(31) · paper/sections/05-selection.tex:62-95"
package: literature
statement_inputs: [GE-D2-return, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
---

# GE-X-primeReturnPerturbation: Contreras-Barandiarán–Paternain §4 Cor. 4.2, proof of Thm. 4.1 pp. 14–25 (24)–(26),(31)

## Statement

[Contreras-Barandiarán–Paternain, author PDF, §4, Corollary 4.2 p. 16, proof of Theorem 4.1 pp. 16–25](https://www.dpmms.cam.ac.uk/~gpp24/gpe_jdg.pdf#page=16)

For $g_0\in\mathcal G^r$, $r\ge4$, and any $\mathcal G^2$ neighborhood $U$ of $g_0$, there is $\delta(g_0,U)>0$ such that for every prime orbit $\gamma$ and tube $W$ around its projection the segment map on $U\cap\mathcal G^r(\gamma,g_0,W)$ covers the product of radius-$\delta$ balls around $S_k(g_0)$ in $\mathrm{Sp}(1)$.

Fixed-prime trace perturbation in every smooth neighborhood by sufficiently small left rotations. The fixed-orbit argument uses the local submersion in the proof. The uniform C² statement alone does not give this.

## Conventions

**Normalization.** Project variant from the proof, not a stated smooth-topology theorem. Fix the orbit, a disjoint embedded subarc, its tube and cutoffs. Use (24)–(26) and the finite parameter family after (31). Joint smoothness gives continuity in each smooth seminorm and the full-rank derivative gives local openness. Multiply by the unchanged segment maps and allow the possible sign of the normal frame. Restrict to nearby left rotations $R(u,v)$, giving trace $u\tau+v(A_{12}-A_{21})$. No uniform radius is asserted. The family and topology argument must be checked independently before adoption.

Checked PDF SHA-256 `448a040142fe44d0b9b42c9c7f3e24c91d21ad0866c24cb6f12bb55c5f5f732d`.

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

See [GE-D2-return](GE-D2-return.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Owner-approved project route at `2341bde`. The Green line and fixed-orbit perturbation are non-paper inputs. This argument replaces paper 5:62–95. The alternative via GE-S5-Fermi, GE-S5-periodic and GE-L5.1 stays outside the chosen nondegeneracy proof.

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution
open scoped ContDiff Manifold
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [ConnectedSpace M] [Fact (Module.finrank ℝ B = 2)]
variable (B M) in
theorem primeReturnPerturbation : External.PrimeReturnPerturbation B M
```

Predicate body in its original local context.

```lean
def PrimeReturnPerturbation : Prop :=
  ∀ (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory),
    γ.period = g.flow.minimalPeriod γ.point →
    ∀ U ∈ 𝓝 g, ∃ τ κ : ℝ, g.HasReturnTrace γ τ ∧
      ∀ᶠ r : P in 𝓝 (1,0), r.1 ^ 2 + r.2 ^ 2 = 1 →
        ∃ h ∈ U, ∃ β : h.flow.PeriodicTrajectory, h.HasReturnTrace β (r.1 * τ + r.2 * κ)
```

- Adapt `ExternalInputs.primeReturnPerturbation` from `formalization/ExternalInputs/GeodesicReturn.lean:50` at `2341bde`.
- Import `GrassmannianEquidistribution.External.PrimeReturnPerturbation` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:43` at `2341bde`.

## Open issues



## Review log
