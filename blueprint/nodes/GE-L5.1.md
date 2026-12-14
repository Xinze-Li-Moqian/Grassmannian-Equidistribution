---
id: GE-L5.1
kind: lemma
status: audited
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · overleaf/sections/05-selection.tex:6-9 · paper/sections/05-selection.tex:9-25"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: [GE-S5-displacement, GE-S5-axis]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.minimizingPeriod
lean_module: GrassmannianYangyang.Frozen.Paper.MinimizingPeriod
lean_fingerprint: n1:000000002768ee5a
provider_target: GrassmannianYangyang.Provider.minimizingPeriod
provider_module: GrassmannianYangyang.Provider.Paper.MinimizingPeriod
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-L5.1: Lemma 5.1 · Marked minimization

## Statement

Project specialization of Lemma 5.1. Let g have no conjugate points. For every deck transformation δ, every unit-speed closed g-geodesic γ with marked period T>0 representing δ and every piecewise C¹ loop c on [0,1] with monodromy δ, T≤length_g(c). No Euler characteristic bound is required.

## Conventions

After choosing orientations and initial lifts, both lifted traversals must end at δ applied to their respective initial points. The marked traversal includes multiplicity.

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. The comparison uses the chosen representatives of unoriented classes.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reduce to finite competitor length `L := (g.loopLength c).toReal`, lift the marked geodesic `γ` to an axis `α` and the competitor `c` to a path `q` with monodromy `δ` via [GE-S5-axis](GE-S5-axis.md), identify the universal-cover Riemannian extended distance with the projected piecewise-`C¹` length infimum via local isometry, and apply [GE-S5-displacement](GE-S5-displacement.md) to the deck isometry `δ • ·` on `UniversalCover o`. See paper/sections/05-selection.tex:9–25.

### Step 1: Identify universal-cover Riemannian distance with the projected piecewise-`C¹` length infimum

Justification: Equip `UniversalCover o` with the pullback Riemannian bundle `g.universalCover o` and the Riemannian metric `TauCeti.MetricSpace.ofRiemannianMetric`, so `UniversalCover.proj : UniversalCover o → M` is a quotient covering map (`UniversalCover.isQuotientCoveringMap`) and a local Riemannian isometry (`UniversalCover.isLocalRiemannianIsometry_proj`). For any `x, y : UniversalCover o` and any continuous `p : ℝ → UniversalCover o` with `p 0 = x`, `p 1 = y`, and `IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (UniversalCover.proj ∘ p) 0 1`, local isometry along each `C¹` piece (`GrassmannianEquidistribution.lift_edist_le_length`) gives `edist x y ≤ g.loopLength (UniversalCover.proj ∘ p)`, hence `edist x y` is bounded above by the infimum over admissible lifts. Conversely, for any `r > edist x y = Manifold.riemannianEDist 𝓘(ℝ, B) x y` (`IsRiemannianManifold.out`), `Manifold.exists_lt_of_riemannianEDist_lt` provides a `C¹` curve `γ` on `[0, 1]` from `x` to `y` with `pathELength 𝓘(ℝ, B) γ 0 1 < r`. Composing with `projIcc 0 1` produces a globally continuous lift `p` agreeing with `γ` on `[0, 1]`, whose projection is `C¹` (hence piecewise `C¹`) on `[0, 1]` with `g.loopLength (UniversalCover.proj ∘ p) = pathELength 𝓘(ℝ, B) γ 0 1 < r` (`IsLocalRiemannianIsometry.pathELength_comp`). Thus `edist x y` equals the projected piecewise-`C¹` length infimum.

### Step 2: Lift the marked axis and competitor and evaluate the deck isometry bounds

Justification: If `g.loopLength c = ⊤` the inequality holds trivially (`le_top`). Otherwise put `L := (g.loopLength c).toReal`, so `g.loopLength c = ENNReal.ofReal L`. Applying [GE-S5-axis](GE-S5-axis.md) (`GrassmannianYangyang.liftedAxis g δ hg γ`) to `hγ : g.represents δ γ` and `hc` yields a continuous axis lift `α : ℝ → UniversalCover o` whose projected length infimum from `α 0` to `δ ^ n • α 0` equals `ENNReal.ofReal (n * γ.period)` for every `n : ℕ`, together with a continuous competitor lift `q : ℝ → UniversalCover o` satisfying `EqOn (UniversalCover.proj ∘ q) c (Icc 0 1)` and `q 1 = δ • q 0`. Let `dIso : UniversalCover o ≃ᵢ UniversalCover o` be the deck isometry for `δ` (`IsQuotientCoveringMap.deckIsometry`), which satisfies `dIso^[n] z = δ ^ n • z` by induction. Combining Step 1 with the axis infimum gives `edist (α 0) (dIso^[n] (α 0)) = ENNReal.ofReal (n * γ.period)` and hence `dist (α 0) (dIso^[n] (α 0)) = n * γ.period` for every `n : ℕ`. Applying `lift_edist_le_length` to `q` yields `edist (q 0) (dIso (q 0)) = edist (q 0) (q 1) ≤ g.loopLength c`, hence `dist (q 0) (dIso (q 0)) ≤ L`.

### Step 3: Conclude `ENNReal.ofReal γ.period ≤ g.loopLength c` via `GE-S5-displacement`

Justification: Applying [GE-S5-displacement](GE-S5-displacement.md) (`GrassmannianYangyang.displacement dIso (α 0) (q 0) γ.period L`) to the axis distance law and the one-step competitor bound from Step 2 yields `γ.period ≤ L`. Taking `ENNReal.ofReal` on both sides gives `ENNReal.ofReal γ.period ≤ ENNReal.ofReal L = g.loopLength c`.

## Lean correspondence

Frozen target `GrassmannianYangyang.minimizingPeriod` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MinimizingPeriod.lean` (fingerprint `n1:000000002768ee5a`). Provider `GrassmannianYangyang.Provider.minimizingPeriod` is implemented natively in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MinimizingPeriod.lean` (`layer: paper`), assembling `GrassmannianYangyang.liftedAxis` (`GE-S5-axis`) and `GrassmannianYangyang.displacement` (`GE-S5-displacement`) via `IsQuotientCoveringMap.deckIsometry` and `Manifold.exists_lt_of_riemannianEDist_lt` (adapting the idea of `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean` without wrapping or importing `Section05`).

## Open issues

To apply this comparison starting only from a free homotopy, align the monodromies by lifting that homotopy after choosing orientations. Rectifiable competitors beyond the piecewise C¹ class are outside this node.

## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
- 2026-12-14 | reviewer: ctx_bc42a19d58d0 | scope: acceptance | verdict: pass | campaign/reviews/geodesics-l51-acceptance-v1.md
