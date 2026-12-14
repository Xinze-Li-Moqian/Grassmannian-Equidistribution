# Independent expansion review: currents-cover-minimization-expansion-v1

- Reviewer identity: Dispatch `ctx_26bc048c059e` (Orca Task `task_a4fff6cb59b6`, session `orca_session_id:eda3a929-d6be-4650-8339-935d569d37ab`; `$ORCA_TERMINAL_HANDLE` = `structworker_f18deeae-cdab-405e-a9e9-fe38a6bbc2d8`, not a `term_` handle, so the Dispatch id `ctx_26bc048c059e` is the registered reviewer id).
- Provenance: agent `antigravity`, model `gemini-4-neon-medium`, effort `default`, role `reviewer`, stage `expansion`, pool index `none`. I authored nothing in the `currents` package and made no proof or sketch contribution.
- Source lead: Codex (`gpt-6.2-sol`, high), Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`, assigning lead Run `run:run_9f77944b8d22`. Independent report copy target: intake `dispatch:ctx_6b3063b291d6` (fallback: paper coordinator Run `run:run_cef001381d97`).
- Reviewed candidate: `56dfc3e2002a6dcf5d1ae195ca7ae7b69a0e49c1` (`Expand the proof of minimizing lifted geodesics`) on `formalize-thm11`. `git diff 56dfc3e2002a6dcf5d1ae195ca7ae7b69a0e49c1 -- blueprint/nodes/GE-S4-min.md` was empty before appending this review's verdict line, so the working tree matched the candidate commit byte-for-byte.
- Scope: `expansion` only for `GE-S4-min` (`GrassmannianYangyang.universalCoverMinimization`, v1, status `statement-frozen`, difficulty `hard`, variant `generalized`).

## Summary of verdicts

- `GE-S4-min` (`GrassmannianYangyang.universalCoverMinimization`): **PASS**

## Candidate blob hashes

Pasted from `campaign_ops.py receipt-hashes --commit 56dfc3e2002a6dcf5d1ae195ca7ae7b69a0e49c1 blueprint/nodes/GE-S4-min.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean paper/sections/04-currents.tex`:

```
commit 56dfc3e2002a6dcf5d1ae195ca7ae7b69a0e49c1
sha256 2f783adec4e7d0325bf56504cdb0c23619a123de49696421e10f930e44a2656f  blueprint/nodes/GE-S4-min.md
sha256 4481e3f93c818ef7630e4c48c1d0633f8e07d6265d365713b9ce709249bca596  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean
sha256 7e3d0f3908d6e715fd7d0f581d073c3fde047a5e2959d88977ee70bc10d94c61  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean
sha256 d98e0ef2e526a71f0df5b163c9d95faff99fa2af953d1075aa249a49550505db  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean
sha256 682943044fe421acd71b7d92092cafe8b34bf3b6a5334e27181389ce0f7d3cd5  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
```

## Mechanical checks and files inspected

No Lake build, `lake update`, cache fetch, or proof/sketch implementation was run.

- Proof layout check (`check_blueprint.py --root blueprint --proof-layout GE-S4-min`, exit 0):
  - `ok GE-S4-min: Proof layout as the sketch gate requires`
- Name resolution check (`cd formalization_Yangyang && check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S4-min.md`, exit 0):
  - `OK ../blueprint/nodes/GE-S4-min.md: 6 name(s) resolved, 0 unresolved`
  - `OK check-names: 1 file(s), 6 distinct name(s), 6 found in sources, 0 by Lean probe, 0 unresolved`
- Existing statement-review check-names log (`formalization_Yangyang/.lake/logs/currents-mass-minimization-report-check-names.log`):
  - `OK ../campaign/reviews/currents-mass-minimization-statement-v1.md: 24 name(s) resolved, 0 unresolved`
  - `OK check-names: 1 file(s), 24 distinct name(s), 24 found in sources, 0 by Lean probe, 0 unresolved`
- Read in full:
  - Target node `blueprint/nodes/GE-S4-min.md` and statement-input nodes `blueprint/nodes/GE-D1-metric.md`, `blueprint/nodes/GE-D1-region.md`.
  - Prior statement review `campaign/reviews/currents-mass-minimization-statement-v1.md` and validated print log `formalization_Yangyang/.lake/logs/currents-GE-S4-min-review.log`.
  - Frozen Lean modules `GrassmannianYangyang.Frozen.Paper.UniversalCoverMinimization`, `GrassmannianYangyang.Frozen.Geometry.SmoothMetric`, and `GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints`.
  - Strict library implementations: `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean`, `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean`, `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean`, and `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean`.
  - Upstream TauCeti and Mathlib sources: `TauCeti/Geometry/Manifold/Riemannian/Geodesic/Compact.lean`, `TauCeti/Geometry/Manifold/Riemannian/Covering/Complete.lean`, `TauCeti/Geometry/Manifold/Riemannian/Geodesic/Exponential.lean`, and `Mathlib/AlgebraicTopology/FundamentalGroupoid/SimplyConnected.lean`.
  - Paper source `paper/sections/04-currents.tex:1-100` (specifically lines 60–65).

## Step-by-step findings for `GE-S4-min` — PASS

### Target frozen statement

`GrassmannianYangyang.universalCoverMinimization` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean:19-39` installs `letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩` and assumes `IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q`, `IsCoveringMap q`, `NoConjugatePoints g`, compact Hausdorff connected smooth surface `M`, and simply connected smooth Riemannian manifold `X` with `[MetricSpace X]`, `[IsRiemannianManifold 𝓘(ℝ, B) X]`, `[RiemannianBundle ...]`, and `[IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B ...]`. Its conclusion has four conjuncts:

1. `∀ p : M, IsCoveringMap (riemannianExp 𝓘(ℝ, B) M p)`
2. `∀ x : X, Function.Bijective (riemannianExp 𝓘(ℝ, B) X x)`
3. `∀ x : X, ∀ v : TangentSpace 𝓘(ℝ, B) x, dist x (riemannianExp 𝓘(ℝ, B) X x v) = ‖v‖`
4. `∀ γ : ℝ → X, IsGeodesicCurve 𝓘(ℝ, B) γ → (∀ t : ℝ, ‖curveVelocity 𝓘(ℝ, B) γ t‖ = 1) → ∀ s t : ℝ, dist (γ s) (γ t) = |t - s|`

### Step 1: Every base exponential is a covering — OK

- **No-conjugate-points reduction**: `GrassmannianYangyang.NoConjugatePoints g` is a transparent `abbrev` for `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints g` (`SmoothMetric.lean:118-120`), which with `letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩` is `∀ z : g.Sphere, ¬ HasConjugatePoints 𝓘(ℝ, B) (fun t ↦ g.base (g.flow t z))`. Since `g.Sphere` is `UnitTangent 𝓘(ℝ, B) M`, `g.base` is `UnitTangent.footpoint 𝓘(ℝ, B) M` (`fun z ↦ z.val.proj`, `UnitTangent/Reversal.lean:26-27`), and `g.flow` is `UnitTangent.flow 𝓘(ℝ, B) M`, this matches the exact hypothesis `h : ∀ z : UnitTangent I M, ¬ HasConjugatePoints I (fun t ↦ (UnitTangent.flow I M t z).val.proj)` of `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate` (`Nonconjugate.lean:62-67`).
- **Instances and compactness**: Installing `letI : RiemannianBundle ... := ⟨g.toRiemannianMetric⟩` and the smooth Riemannian bundle instance from `g : SmoothMetric B M` (`ContMDiffRiemannianMetric 𝓘(ℝ, B) ∞ B ...`) supplies `[RiemannianBundle ...]` and `[IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B ...]`, matching the pattern in `SmoothMetric.lean:58-59`. Together with `[FiniteDimensional ℝ B]`, `[I.Boundaryless]` (for `𝓘(ℝ, B)`), `[IsManifold 𝓘(ℝ, B) ∞ M]`, `[T2Space M]`, and `[CompactSpace M]`:
  - `TauCeti.Manifold.isGeodesicallyCompleteAt_of_compactSpace p` (`Compact.lean:75`) gives `IsGeodesicallyCompleteAt 𝓘(ℝ, B) M p` for every `p : M` (needed in Step 2).
  - `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate hg p` yields `IsCoveringMap (riemannianExp 𝓘(ℝ, B) M p)`, proving **Conjunct 1** directly.
- **Source correspondence**: Matches `paper/sections/04-currents.tex:60-65` (the strict proof in `Nonconjugate.lean` uses the exponential differential kernel characterization and completeness of the pulled-back tangent-plane metric).

### Step 2: Every lifted exponential is bijective — OK

- **Completeness lift**: `TauCeti.IsLocalRiemannianIsometry.isGeodesicallyCompleteAt_of_isCoveringMap` (`Covering/Complete.lean:130-135`) requires `[FiniteDimensional ℝ B]`, `[IsManifold 𝓘(ℝ, B) ∞ X]`, `[RiemannianBundle ...]` and `[IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B ...]` on both `X` and `M`, `[BoundarylessManifold 𝓘(ℝ, B) X]` (from `𝓘(ℝ, B)` being boundaryless), `IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q`, `IsCoveringMap q`, and `IsGeodesicallyCompleteAt 𝓘(ℝ, B) M (q x)` (from Step 1). It yields `IsGeodesicallyCompleteAt 𝓘(ℝ, B) X x`.
- **Bijectivity on the universal cover**: `GrassmannianEquidistribution.bijective_exp_on_cover` (`MinimizeLift.lean:32-49`) takes the same smooth Riemannian manifold instances on `M` and `X` (`[T2Space X]` supplied by `[MetricSpace X]`), `[SimplyConnectedSpace X]`, `hq : IsCoveringMap q`, `hi : IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q`, `x : X`, `hx : IsGeodesicallyCompleteAt 𝓘(ℝ, B) X x`, and `hc : IsCoveringMap (riemannianExp 𝓘(ℝ, B) M (q x))` (from Step 1). It yields `Function.Bijective (riemannianExp 𝓘(ℝ, B) X x)`, proving **Conjunct 2** directly.

### Step 3: Radial distance-to-norm identity and minimizing segments — OK

- **Distance-to-norm identity**: `GrassmannianEquidistribution.dist_exp_of_injective` (`MinimizeLift.lean:51-59`) requires `[MetricSpace X]`, `[ChartedSpace B X]`, `[IsManifold 𝓘(ℝ, B) ∞ X]`, `[RiemannianBundle ...]`, `[IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B ...]`, `[IsRiemannianManifold 𝓘(ℝ, B) X]`, `[PreconnectedSpace X]`, `hp : IsGeodesicallyCompleteAt 𝓘(ℝ, B) X x`, and `hinj : Function.Injective (riemannianExp 𝓘(ℝ, B) X x)`.
- **Preconnectedness**: `[SimplyConnectedSpace X]` supplies `PathConnectedSpace X` (`SimplyConnected.lean:73`), hence `ConnectedSpace X` and `PreconnectedSpace X`.
- **Completeness and injectivity**: Both come from Step 2 (`hx` and `(hbij x).1`).
- Applying `dist_exp_of_injective` gives `dist x (riemannianExp 𝓘(ℝ, B) X x v) = ‖v‖` for every `x : X` and `v : TangentSpace 𝓘(ℝ, B) x`, proving **Conjunct 3** directly. The step also accurately explains why the unique radial segment $t \mapsto \exp_x(tv)$ on $[0, 1]$ (including the constant case $v = 0$) minimizes length.

### Step 4: All-times lifted geodesic distance formula — OK

- **Exponential formula at arbitrary base time**: `TauCeti.Manifold.IsGeodesicCurve.eq_riemannianExp_sub_smul` (`Exponential.lean:239-242`) requires `[T2Space X]` (from `[MetricSpace X]`) and the smooth Riemannian manifold instances on `X`, and for `hγ : IsGeodesicCurve 𝓘(ℝ, B) γ` and arbitrary `s t : ℝ` (including `s = t`) yields `γ t = riemannianExp 𝓘(ℝ, B) X (γ s) ((t - s) • curveVelocity 𝓘(ℝ, B) γ s)`.
- **Distance calculation**: Rewriting `γ t` by this identity, applying Step 3 (`dist_exp_of_injective`) at basepoint `γ s` and vector `(t - s) • curveVelocity 𝓘(ℝ, B) γ s`, and using `norm_smul`, `Real.norm_eq_abs`, and the unit-speed assumption `‖curveVelocity 𝓘(ℝ, B) γ s‖ = 1` gives `dist (γ s) (γ t) = ‖(t - s) • curveVelocity 𝓘(ℝ, B) γ s‖ = |t - s| * 1 = |t - s|`. This proves **Conjunct 4** directly.

### Metadata, `proof_inputs`, and `Open issues` — OK

- `proof_inputs: []` is accurate: every theorem cited in Steps 1–4 is already in `TauCeti`, `Mathlib`, or the imported strict library modules `GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.{Nonconjugate,MinimizeLift}` (`UniversalCoverMinimization.lean:3-5`), with exact file paths and line numbers (`Nonconjugate.lean:62`, `MinimizeLift.lean:32`, `MinimizeLift.lean:51`).
- `Open issues` records the expansion's API specialization as `[filled]`.
- A formalization worker can implement `GrassmannianYangyang.universalCoverMinimization` directly from Steps 1–4 without consulting the paper.

## What was not checked

- No Lake build, `lake update`, cache fetch, or Lean compilation of a proof or sketch was run (prohibited by the review assignment).
- No fresh `check_blueprint.py --review` Lean elaboration was executed during this session; statement elaboration relied on the already-validated log `formalization_Yangyang/.lake/logs/currents-GE-S4-min-review.log` and direct inspection of the exact Lean source files in `formalization_Yangyang/`, `formalization/`, `TauCeti`, and `Mathlib`.
