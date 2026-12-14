# Support · Sign expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_cfe526f1da7a`, Dispatch `ctx_1656ba615c7b`, session `orca_session_id:a0933d8c-c5ec-4404-a54f-7ab645c7be81`, terminal `structworker_c5859b97-fecf-41b8-b9cb-5e17641a7ef0` (assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `support`.

## Per-node verdict

- `GE-S3-sign` (`GrassmannianYangyang.derivativeSign`): **PASS**

## Candidate receipt

```
commit 72bb65d9f64f0f6fa5986cece1fc27bf4261fe41
sha256 c50cd3aee89e63433500d166848890a6537f3110ac6bd8babd54017c2700eb7a  blueprint/nodes/GE-S3-sign.md
(computed by: campaign_ops.py receipt-hashes --commit 72bb65d9f64f0f6fa5986cece1fc27bf4261fe41 blueprint/nodes/GE-S3-sign.md)
```

Prior to appending the `expansion` Review log line, the working-tree blob of `blueprint/nodes/GE-S3-sign.md` matched commit `72bb65d9f64f0f6fa5986cece1fc27bf4261fe41` (`sha256 c50cd3aee89e63433500d166848890a6537f3110ac6bd8babd54017c2700eb7a`).

## Mechanical checks

- `python3 .../check_blueprint.py --proof-layout GE-S3-sign`: exited 0 (`ok GE-S3-sign: Proof layout as the sketch gate requires`).
- `python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-sign.md` (run from `formalization_Yangyang`): exited 0 (`OK ../blueprint/nodes/GE-S3-sign.md: 4 name(s) resolved, 0 unresolved`).
- `python3 .../check_blueprint.py --root ../blueprint --review` (run from `formalization_Yangyang`) inspected for `GE-S3-sign`, `GE-S3-gap`, `GE-D2-mode`, `GE-D1-admissible`, `GE-D1-area`, and `GE-D1-normal`: all `[statement checked]`.

## Finding-by-finding review (`GE-S3-sign`)

Checked `blueprint/nodes/GE-S3-sign.md` at `72bb65d9f64f0f6fa5986cece1fc27bf4261fe41` against:
- source passages `paper/sections/03-conjugate-points.tex:40-50` and `overleaf/sections/03-conjugate-points.tex:3`;
- elaborated Lean statements from `check_blueprint.py --review` for `GE-S3-sign` (`GrassmannianYangyang.derivativeSign`), `GE-S3-gap` (`GrassmannianYangyang.gapIdentity`), `GE-D1-area` (`GrassmannianYangyang.area`), and `GE-D1-normal` (`GrassmannianYangyang.areaProbability`);
- Lean definitions of `RepresentsOn` and `verticalDerivative` (`Paper/Definitions/Fourier/Transport.lean`), `SmoothAtDirection` (`Paper/Definitions/Fourier/Tests.lean`), `rotate` and `AngularFrame.hasDerivAt_rotate` (`Geometry/Manifold/Riemannian/Surface/Vertical.lean`), `turn` and `continuous_turn` (`Geometry/Manifold/Riemannian/Surface/CircleAction.lean`), `turnGraph_injective` (`Geometry/Manifold/Riemannian/Surface/RelativeAngle.lean`), and `SmoothMetric.area_open_pos` / `SmoothMetric.area_ne_zero` / `SmoothMetric.sphereSecondCountable` / `SmoothMetric.sphereMetrizable` (`Paper/Definitions/Measures/Borel.lean`);
- the two reuse-map citations in `## Lean correspondence` at commit `836d63c`.

### Step-by-step verification

- **Step 1 (sound — Exclude every periodic copy of a pole):** Fixes `θ ∈ J` first, sets `q : ℝ → AddCircle (2 * π)` and `G = q '' J` (open because `q` is an open map and `J` is open). On compact metrizable `S`, the disintegration hypothesis on all `f : C(S, ℝ)` identifies the two finite Borel measures on `S` (`μ.toMeasure.restrict (baseProjection g ⁻¹' U)` and the bound kernel pushforward over `U`), so it holds on the Borel (open) set `W ⊆ baseProjection g ⁻¹' U`. Disjointness `Disjoint W μ.toMeasure.support` with `IsOpen W` and second countability gives `μ.toMeasure W = 0`. For `x ∈ U`, `turn o (q φ) (e x) ∈ W` iff `φ ∈ q ⁻¹' G`, using `(e x).val.proj = x` and injectivity of `turn o · (e x)` (`turnGraph_injective`). Hence `(κ x).toMeasure (q ⁻¹' G) = 0` for `(areaProbability g).toMeasure`-a.e. `x ∈ U`, equivalently for `(area g).toMeasure`-a.e. `x ∈ U` (`SmoothMetric.area_ne_zero`, with `[ConnectedSpace M]` providing `[Nonempty M]`). Correctly notes why this stronger periodic null set is needed beyond `GE-S3-gap`'s `(κ x).toMeasure J = 0`.
- **Step 2 (sound — Apply the gap formula at the singleton):** Applies `GE-S3-gap` (`GrassmannianYangyang.gapIdentity`) with `K = {θ}` (`isCompact_singleton`, `singleton_subset_iff.mpr hθ`) and the exact identical hypotheses (including `recOn`). Taking imaginary parts of `-Complex.I / 2 * (↑(∫ φ, (Real.sin ((θ - φ) / 2) ^ 2)⁻¹ ∂(κ x).toMeasure) : ℂ)` yields `-1 / 2 * ∫ φ, (Real.sin ((θ - φ) / 2) ^ 2)⁻¹ ∂(κ x).toMeasure`. Since `sin²((θ - φ) / 2)` is `2π`-periodic in `φ` and vanishes iff `q φ = q θ ∈ G`, it is strictly positive on compact `Gᶜ`. If `Gᶜ = ∅`, then `q ⁻¹' G = ℝ`, contradicting `IsProbabilityMeasure (κ x)` and `(κ x).toMeasure (q ⁻¹' G) = 0` (so the a.e. assertion holds by contradiction). Otherwise `(sin²((θ - φ) / 2))⁻¹` is continuous and bounded above on compact `Gᶜ`, hence bounded and integrable on `(q ⁻¹' G)ᶜ` against `(κ x).toMeasure`, and bounded below by `1` there. Integrating against the probability measure `(κ x).toMeasure` gives integral `≥ 1`, and multiplying by `-1 / 2` gives `(verticalDerivative o F (turn o θ (e x))).im ≤ -1 / 2` for `(area g).toMeasure`-a.e. `x ∈ U`.
- **Step 3 (sound — Remove the exceptional base set):** `recOn F W` supplies `RepresentsOn o (liouville g) u F W`, hence `∀ z ∈ W, SmoothAtDirection o F z`. In any `AngularFrame o ∞` centered at `z ∈ W`, `AngularFrame.hasDerivAt_rotate` expresses `verticalDerivative o F` as `fderiv ℝ (F ∘ (c.chart ι).symm) (c.chart ι z) (ι (0, 1))`, so `z ↦ (verticalDerivative o F z).im` is continuous on `W`. Composing with `x ↦ turn o (θ : Θ) (e x)` (continuous on `U` via `ContinuousOn e U` and `continuous_turn o`, without requiring smoothness of `e`) yields a continuous function on open `U`. Any strict violation at `x₀ ∈ U` persists on a nonempty open subset of `U`, which has positive `area g` measure by `SmoothMetric.area_open_pos`, contradicting Step 2's a.e. bound for the fixed `θ`. Quantifying over arbitrary `θ ∈ J` avoids intersecting uncountably many null sets and yields the pointwise bound for all `x ∈ U` and `θ ∈ J`.

### Reuse-map citations (`## Lean correspondence`)

Both `Adapt` citations were verified at commit `836d63c` at their exact paths and line numbers and are apt:
- `GrassmannianEquidistribution.vertical_im_le_on_gap` (`formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Vertical.lean:76` at `836d63c`) — directly matches Step 3's fixed-angle continuity + open-positivity argument removing the exceptional base set.
- `GrassmannianEquidistribution.im_herglotz_derivative_le` (`formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/GapDerivative.lean:95` at `836d63c`) — directly matches Step 2's `integral_mono_ae` comparison on a probability measure.

No blocking findings; the expansion is mathematically sound, faithful to the source and frozen Lean interfaces, and detailed enough for a Lean sketch without consulting the paper.

## What was not checked

- No Lean sketch, proof, or compiler experiment was written or compiled (`scope: expansion`).
- No full Lake build, milestone audit (`--deep`), or axiom-closure check was run.
- `--review` was not run to completion on the remaining audited geometry/jacobi statement inputs (`GE-D1-sphere`, `GE-D1-metric`, `GE-D1-base`, `GE-D1-liouville`, `GE-D2-index`); `BaseProjection.lean` and `SmoothMetric.lean` were read directly instead.
- No Git commit was created; only `campaign/reviews/support-sign-expansion-v1.md` and the single `expansion` Review log line in `blueprint/nodes/GE-S3-sign.md` were written.
