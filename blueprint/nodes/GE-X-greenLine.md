---
id: GE-X-greenLine
kind: theorem
status: statement-specified
source: "Contreras–Mazzucchelli App. A.1 pp. 15–16 before Thm. A.2 · paper/sections/05-selection.tex:62-95"
package: literature
statement_inputs: [GE-D2-return, GE-D1-region]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
---

# GE-X-greenLine: Contreras–Mazzucchelli App. A.1 pp. 15–16 before Thm. A.2

## Statement

[Contreras–Mazzucchelli, 2407.02995v2, Appendix A.1, pp. 15–16 before Theorem A.2](https://arxiv.org/pdf/2407.02995v2#page=15)

> “Pushing forward $G^\pm$ with the linearized geodesic flow $d\phi_t$, we obtain the so-called Green bundles of $\gamma$, which are well defined even if $\gamma$ is a closed geodesic.”

Project consequence. For every smooth surface metric without conjugate points the transverse derivative at any marked closed unit geodesic has a real eigenvalue.

## Conventions

**Normalization.** Use speed one. The horizontal normal space has real dimension one on a surface. At any marked return the Green line is invariant, yielding a real eigenvalue without a choice of normal orientation. This uses the paragraph preceding A.2, independently of its hyperbolicity equivalence.

Checked PDF SHA-256 `41eeed01a457422b746ca19146f16bd5d0ffff7016054bb256df1adb46336093`.

The quotation uses the cited edition with mathematical typography normalized. The specialization in the registered predicate is the external obligation.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md).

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
theorem greenLine : External.GreenLine B M
```

Predicate body in its original local context.

```lean
def GreenLine : Prop :=
  ∀ g : SmoothMetric B M, g.noConjugatePoints → ∀ γ : g.flow.PeriodicTrajectory,
    ∃ a : ℝ, g.HasMultiplier γ.point γ.period a
```

- Adapt `ExternalInputs.greenLine` from `formalization/ExternalInputs/GeodesicReturn.lean:46` at `2341bde`.
- Import `GrassmannianEquidistribution.External.GreenLine` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:35` at `2341bde`.

## Open issues



## Review log
