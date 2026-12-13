---
id: GE-X-liouville
kind: theorem
status: scaffold
source: "PSU §3.6 pp. 85–87 before Lemma 3.6.4 · paper/sections/02-preliminaries.tex:11-13 · paper/sections/02-preliminaries.tex:113-115"
package: literature
statement_inputs: [GE-D1-flow, GE-D1-angle, GE-D1-area]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
---

# GE-X-liouville: PSU §3.6 pp. 85–87 before Lemma 3.6.4

## Statement

[Paternain–Salo–Uhlmann, 2022 author edition, §3.6, pp. 85–87 before Lemma 3.6.4](https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf#page=102)

For $d\Sigma^{2n-1}=dV^n\wedge dS_x$, “the geodesic flow preserves $d\Sigma^{2n-1}$.” Equivalently $\mathcal L_Xd\Sigma^{2n-1}=0$.

Invariance of the unnormalized Liouville density in the oriented case.

## Conventions

**Normalization.** Use the oriented closed case and real continuous tests. Integrate with Riemannian area and fibre arclength. Dividing by the total mass 2π times area gives the probability used later.

Checked PDF SHA-256 `58a266e9668ef2268ff14044c30f1975a029a76c8ca3e7479ef59ebebffd80e6`.

Project substitute. The manuscript uses this standard fact without citing PSU. The author PDF supplies the independent reference.

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] [Fact (finrank ℝ B = 2)]
variable (B M) in
theorem liouville : External.Liouville B M
```

Predicate body in its original local context.

```lean
def Liouville : Prop :=
  Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) →
    ∀ (g : SmoothMetric B M) (t : ℝ) (F : C(g.Sphere, ℝ)),
      liouvilleIntegral g (F.comp ⟨g.flow t, g.flow.continuous_toFun t⟩) = liouvilleIntegral g F
```

- Adapt `ExternalInputs.liouville` from `formalization/ExternalInputs/Liouville.lean:29` at `836d63c`.
- Import `GrassmannianEquidistribution.External.Liouville` from `formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean:41` at `836d63c`.

## Open issues



## Review log
