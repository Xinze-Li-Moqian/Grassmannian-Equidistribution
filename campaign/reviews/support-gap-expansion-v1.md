# Support · Gap expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_575e34c0a8ff`, Dispatch `ctx_38d962167b85`, session `orca_session_id:db6278a0-2086-40c5-847b-bfd36d0f5d9a`, terminal `structworker_b5237b45-ce21-4b9b-920d-c566803a05b2` (assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `support`.

## Per-node verdict

- `GE-S3-gap` (`GrassmannianYangyang.gapIdentity`): **FAIL**

## Candidate receipt

```
commit 4464a7ad14852af99b6c9806c20e93b8260cced2
sha256 1edc7cf0ad54267a9d5cbedbc7ca62e6a279a9f71c59540744ed5f8aba21abb7  blueprint/nodes/GE-S3-gap.md
(computed by: campaign_ops.py receipt-hashes --commit 4464a7ad14852af99b6c9806c20e93b8260cced2 blueprint/nodes/GE-S3-gap.md)
```

Prior to appending the `expansion` Review log line, the working-tree blob of `blueprint/nodes/GE-S3-gap.md` matched commit `4464a7ad14852af99b6c9806c20e93b8260cced2` (`sha256 1edc7cf0ad54267a9d5cbedbc7ca62e6a279a9f71c59540744ed5f8aba21abb7`).

## Mechanical checks

- `python3 .../check_blueprint.py --proof-layout GE-S3-gap`: exited 0 (`ok GE-S3-gap: Proof layout as the sketch gate requires`).
- `python3 .../check_blueprint.py --root ../blueprint --review` (run sequentially from `formalization_Yangyang`) on `GE-S3-gap`, `GE-S2-disint`, and `GE-L2.7`: all three exited 0 (`[statement checked]`).
- `python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-gap.md`: `OK ../blueprint/nodes/GE-S3-gap.md: 6 name(s) resolved, 0 unresolved`.

## Finding-by-finding review (`GE-S3-gap`)

Checked `blueprint/nodes/GE-S3-gap.md` at `4464a7ad14852af99b6c9806c20e93b8260cced2` against:
- source passages `paper/sections/03-conjugate-points.tex:22-48` and `overleaf/sections/03-conjugate-points.tex:24-44`;
- elaborated Lean statements from `check_blueprint.py --review` for `GE-S3-gap` (`GrassmannianYangyang.gapIdentity`), `GE-S2-disint` (`GrassmannianYangyang.disintegrationAdmissible`), and `GE-L2.7` (`GrassmannianYangyang.abelMeans`);
- Lean bodies of `GrassmannianYangyang.verticalModes` (`VerticalModes.lean`), `SmoothMetric.modeDensity` (`ModeDensity.lean`), `angularHerglotzDerivative` (`Boundary.lean`), `radialHerglotz` (`Herglotz.lean`), `angleCharacter` (`RelativeAngle.lean`), `RepresentsOn` / `verticalDerivative` (`Transport.lean`), `liouville` (`Liouville.lean`), and `disintegrate_admissible` (`Disintegration/Proof.lean`);
- the three reuse-map citations in `## Lean correspondence` (`Pairing.lean:99`, `BoundaryValue.lean:104`, `FiberIntegration.lean:76`).

### Blocking Finding 1 (FAIL) — Step 2 frozen-input mismatch between `GE-S2-disint` and `GE-L2.7` (`modeDensity` uses `fiberKernel`, not an existential kernel)

Step 2 states:
> Use [GE-S2-disint](GE-S2-disint.md) to express the bundle conditional probabilities. On U they agree almost everywhere with (rₓ)_*νₓ by uniqueness: test against a countable dense set of continuous bundle functions multiplied by arbitrary base Borel indicators, then use uniform approximation. Thus all angular moments agree simultaneously. In the recOn witness move the factor two outside each finite sum. This is exactly the series premise of [GE-L2.7](GE-L2.7.md). Its radial density at rₓ(θ) is therefore the νₓ-integral of (1+z)/(1−z) with z=r exp(i(θ−φ)), and the densities converge distributionally to the witness.

Inspecting the actual frozen Lean statements via `--review` reveals an unbridged interface gap:
1. `GE-S2-disint` (`GrassmannianYangyang.disintegrationAdmissible`) only proves an *existential* disintegration:
   `∃ (κ_b : Kernel M (UnitSphere g)), IsMarkovKernel κ_b ∧ (areaProbability g).bind κ_b = μ ∧ ...`
   It does not mention `fiberKernel g.base μ` and does not assert that `fiberKernel g.base μ` disintegrates `μ` or concentrates on fibers.
2. `GE-L2.7` (`GrassmannianYangyang.abelMeans`) states its distributional limit specifically for `SmoothMetric.modeDensity g o μ (k + 1) z`, whose Lean definition (`ModeDensity.lean:35-37`) is hardcoded to integrate against the specific kernel `fiberKernel g.base μ`:
   `∫ w, angleCharacter o k (w, z) ∂fiberKernel g.base μ (g.base z)`.
3. Consequently, invoking `GE-S2-disint` and proving `κ_b x = (rₓ)_* νₓ` for a.e. `x ∈ U` does **not** prove `fiberKernel g.base μ x = (rₓ)_* νₓ` for a.e. `x ∈ U`, and therefore does not identify `g.modeDensity o μ (k + 1) (rₓ θ)` with `(angularVector θ)^(k+1) * angularMoment νₓ (k+1)` as needed to substitute `GE-L2.7`'s first `Abel` conjunct into its second `Abel` conjunct.

To make Step 2 formalizable without a gap, it must either:
- **(Route A — keeping `GE-L2.7`)** apply disintegration uniqueness directly to `fiberKernel g.base μ` using `SmoothMetric.disintegrate_admissible` and `SmoothMetric.conditional_admissible` (or `fiberKernel_concentrated`) from `GrassmannianEquidistribution.Paper.Section02.Disintegration.Proof` (already transitively imported by `AbelMeans.lean` via `ModeDensity.lean`), and explicitly show the `angleCharacter` pullback calculation (`angleCharacter_turn`, `angleCharacter_from_turn`) identifying `g.modeDensity o μ (k+1) (rₓ θ)` with `(angularVector θ)^(k+1) * angularMoment νₓ (k+1)`; or
- **(Route B — bypassing `modeDensity` and `fiberKernel`)** drop the `GE-S2-disint`/`modeDensity` detour and apply `GrassmannianEquidistribution.Surface.pairing_on_gap` directly to `u - pairing (liouville g)` together with the given local disintegration `κ` on `U`.

### Blocking Finding 2 (FAIL) — Inapt reuse-map citations and Outline/body mismatch

The Outline claims:
> Rewrite `Surface.pairing_on_gap`, `angularIntegral_distribution_eq` and `Surface.derivative_pairing_on_gap` for the stated local disintegration.

And `## Lean correspondence` states:
> Strict library implementation for the indicated claim or its stated specialization.
> - Import `GrassmannianEquidistribution.Surface.pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:99` at `836d63c`.
> - Import `GrassmannianEquidistribution.angularIntegral_distribution_eq` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/BoundaryValue.lean:104` at `836d63c`.
> - Import `GrassmannianEquidistribution.Surface.derivative_pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/FiberIntegration.lean:76` at `836d63c`.

Checking these three declarations shows that none is an `Import` matching the proof written in Steps 1–4:
1. `Surface.pairing_on_gap` (`Pairing.lean:99`) is a global `SM × Θ` pairing identity for `u = 2 ∑_{k≥1} μ_k` (without the `+1` Liouville term or a local disintegration `κ`) and is not used anywhere in Steps 1–4.
2. `angularIntegral_distribution_eq` (`BoundaryValue.lean:104`) is stated for a Euclidean linear equivalence `e : (B × ℝ) ≃L[ℝ] E` with `MeasurePreserving e volume volume`, `Ω : Opens E`, and `Distribution` (`ofFun`), not on `UnitSphere g` with `RepresentsOn` and `liouville g`. It is at most a proof pattern to `Adapt`, not a strict `Import`.
3. `Surface.derivative_pairing_on_gap` (`FiberIntegration.lean:76`) is a global `SM × Θ` distributional integration-by-parts identity `∫ K' · f + u (verticalDerivative o f) = 0` for `u = 2 ∑_{k≥1} μ_k`. Step 4 does not use distributional integration by parts at all; instead it upgrades `F = B` pointwise to all `θ ∈ G` by continuity and differentiates under the integral sign.

The Outline and `## Lean correspondence` should be aligned with the actual proof route chosen (e.g., for Route A: cite `SmoothMetric.disintegrate_admissible`, `SmoothMetric.conditional_admissible`, `SmoothMetric.modeDensity`, `bounded_herglotz_on_gap`, and mark `angularIntegral_distribution_eq` as `Adapt` rather than `Import` / "Strict library implementation").

### Verification of remaining steps and non-blocking notes

- **Step 1 (sound):** Quotient `q : ℝ → AddCircle (2 * π)`, open `G = q '' J`, pushforward `νₓ = q_* κₓ`, continuous trivialization `U × Θ ≃ baseProjection g ⁻¹' U` mapping `U × G` to `W`, equality of finite Borel measures on compact metrizable `S` from equality on `C(S, ℝ)`, `μ(W) = 0` from `Disjoint W μ.toMeasure.support` and second countability, and `areaProbability_ae` to transfer null sets to `area g`. Correctly handles many-to-one `q` on `J` (and vacuously `G = Θ`, which forces `U = ∅`).
- **Step 2 (`recOn` → `Series` matching is sound):** Moving `2` outside the finite sum matches `GE-L2.7`'s `Series (pairing μ.toMeasure) u` premise verbatim via `VerticalModes.lean:34` (`(verticalModes g o u).2.1 k f = u (dualMode o k f)`). Only the `GE-S2-disint` / `fiberKernel` link above is broken.
- **Step 3 (mathematically sound modulo Step 2):** Compactness of `tsupport f` in compact `S` gives compact angular projection `K_f ⊆ G` under the continuous inverse trivialization; uniform convergence of `angularHerglotzDerivative 0 r` on `K_f ×ˢ Gᶜ` from `GE-L2.7` passes to the `νₓ`-integrals and hence to `functionPairing (liouville g) _ f → u f = functionPairing (liouville g) F f`. *Non-blocking note for the sketch:* explicitly note measurability and local boundedness of the boundary integral `B` on `W` (from `Measurable κ` and `ContinuousOn e U`) and that local uniqueness of `L¹_loc` representatives on `W` passes through local `AngularFrame` charts where `liouville g` has a smooth positive density.
- **Step 4 (mathematically sound):** Product form of `liouville g` in the trivialization (via rotation invariance of `UnitTangent.angularLaw`), Fubini, continuity of both sides on `G`, open-positivity of `haarAddCircle` upgrading equality to all `θ ∈ G` on one full-measure base set, differentiation under the integral sign, exact boundary formulas `radialHerglotz 1 (t : Θ) = i cot(t/2)` and `angularHerglotzDerivative 1 1 (t : Θ) = -i / (2 sin²(t/2))` for `t ∉ 2πℤ`, `2π`-periodicity, pullback to `κₓ`, rotation group law for `verticalDerivative o F (turn o θ (e x))`, and restriction to `K ⊆ J`. *Non-blocking note:* `GE-L2.7` states `TendstoUniformlyOn` as `r → 1⁻`, while the `r = 1` uniform bound on `K' ×ˢ Gᶜ` used for continuity and differentiation under the integral sign is directly provided by `bounded_herglotz_on_gap` / `continuousOn_herglotz_on_gap` in `Boundary.lean` (imported by `AbelMeans.lean`).

## What was not checked

- No Lean sketch, proof, or compiler experiment was written or compiled (`scope: expansion`).
- No full Lake build, milestone audit (`--deep`), or axiom-closure check was run.
- No Git commit was created; only `campaign/reviews/support-gap-expansion-v1.md` and the single `expansion` Review log line in `blueprint/nodes/GE-S3-gap.md` were written.
