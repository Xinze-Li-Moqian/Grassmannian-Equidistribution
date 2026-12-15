---
id: GE-X-morse-PotentialGain
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.2, local A/B/C"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Frame, GE-X-morse-Quasi, GE-X-morse-Potential]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.morsePotentialGain
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.PotentialGain
lean_fingerprint: n1:000000009d4bc2bd
---

# GE-X-morse-PotentialGain: A shorter interval with sufficient potential drop

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.2, local A/B/C. Deduce a shorter interval and sufficient exponential drop. Reflect the parameter for the right-hand case. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1640). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem morsePotentialGain {X : Type*} [MetricSpace X] {δ η L C u l z r v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f p : ℝ → X} {H : Set X} {m : X} (hf : QuasiGeodesicOn u v L C f)
    (hcont : ContinuousOn f (Icc u v)) (hF : MorseFrame η u l z r v f p H m) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v-u) ∨
    ∃ s t : ℝ, s ∈ Icc u z ∧ t ∈ Icc z v ∧
      t-s + η / (4*L) ≤ v-u ∧
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η ∧
      morsePotential η L C (t-s) + 22 * η ≤ morsePotential η L C (v-u)
```

## Conventions

Either the existing product already meets the target or the replacement pair loses at least η/(4λ) in span while the potential drop covers the possible product error. The right-dominant case is the reflection of the left-dominant case.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 210 Lean lines. Planned dependencies are [NearCase](GE-X-morse-NearCase.md), [CylinderSearch](GE-X-morse-CylinderSearch.md), [Quasi](GE-X-morse-Quasi.md), [Potential](GE-X-morse-Potential.md), [Frame](GE-X-morse-Frame.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
