---
id: GE-X-morse-TightGeodesic
kind: lemma
status: statement-frozen
source: "Lang Prop"
package: literature
statement_inputs: [GE-X-morse-TightFunction]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.tightGeodesic
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.TightGeodesic
lean_fingerprint: n1:00000000d602922c
---

# GE-X-morse-TightGeodesic: Geodesic parametrizations in the tight span

## Statement

Any two tight functions admit an isometric parametrization on the full interval from zero to their sup distance, as in the geodesic-space instance of the AFP extension. [Lang, Propositions 3.1 and 3.8](https://arxiv.org/pdf/1107.5971v2), [AFP Bonk_Schramm_Extension.thy, geodesic_space instance using complete_with_middles_imp_geodesic](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Bonk_Schramm_Extension.thy#L963).

```lean
theorem tightGeodesic {X : Type*} [MetricSpace X] [Nonempty X]
    {f g : X → ℝ} (hf : IsTightFunction f) (hg : IsTightFunction g) :
    let D : (X → ℝ) → (X → ℝ) → ℝ := fun u v => ⨆ x : X, |u x - v x|
    ∃ c : ℝ → X → ℝ, c 0 = f ∧ c (D f g) = g ∧ (∀ t : ℝ, IsTightFunction (c t)) ∧
      ∀ s t : ℝ, s ∈ Icc 0 (D f g) → t ∈ Icc 0 (D f g) →
        D (c s) (c t) = |s-t|
```

## Conventions

D is the real sup distance between tight functions. The conclusion includes D(f,g)=0 and gives tight values also outside the parameter interval by a totalized map.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 125 Lean lines. Planned dependencies are [TightRetraction](GE-X-morse-TightRetraction.md), [TightMetric](GE-X-morse-TightMetric.md), [SegmentMap](GE-X-morse-SegmentMap.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
