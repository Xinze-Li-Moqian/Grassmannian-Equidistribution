# Analytic · GE-P3.4 — expansion review v1

2026-12-14. Independent noncontributing expansion reviewer: `antigravity / Gemini 4 Neon (Medium) / default`. Task `task_b57c0c735444`, Dispatch `ctx_7879e92611a3`, session `orca_session_id:c628f016-2d8e-481f-aecf-cc03b884c633`, terminal `structworker_0b295dbf-1355-4b7f-bc72-efc4ce6f6228`. Expansion author: math orchestrator (`codex`, dispatch `ctx_dfc79ede02f1`); package `analytic` authors recorded in launches: `codex / gpt-6.3-astra`. This reviewer authored nothing in `analytic`.

## Per-node verdict

| Node | Lean Declaration | Fingerprint | Scope | Verdict |
| --- | --- | --- | --- | --- |
| `GE-P3.4` | `GrassmannianYangyang.analyticRigidity` | `n1:00000000a2eb2ea0` | `expansion` | **PASS** |

## Candidate receipt

```
commit cbb02cab4df0022f43e7505962c6616ea63b7bd5
sha256 9b0fb5700a7a733e3bdcdf3a8f1cfa07481bafba377d0701c4235d689b22cc41  blueprint/nodes/GE-P3.4.md
(computed by: campaign_ops.py receipt-hashes --commit cbb02cab4df0022f43e7505962c6616ea63b7bd5 blueprint/nodes/GE-P3.4.md)
```

Prior to appending the `expansion` Review log line, `shasum -a 256 blueprint/nodes/GE-P3.4.md` matched `9b0fb5700a7a733e3bdcdf3a8f1cfa07481bafba377d0701c4235d689b22cc41` verbatim.

## Mechanical checks

- `check_blueprint.py --proof-layout GE-P3.4`:
  `ok GE-P3.4: Proof layout as the sketch gate requires` (exit 0).
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-P3.4.md ../campaign/reviews/analytic-bridges-statement-v1.md` (run from `formalization_Yangyang/`):
  `OK ../blueprint/nodes/GE-P3.4.md: 9 name(s) resolved, 0 unresolved`
  `OK ../campaign/reviews/analytic-bridges-statement-v1.md: 26 name(s) resolved, 0 unresolved`
  `OK check-names: 2 file(s), 35 distinct name(s), 35 found in sources, 0 by Lean probe, 0 unresolved` (exit 0).
- Inspected the elaborated Lean statements via `check_blueprint.py --root ../blueprint --review` (run from `formalization_Yangyang/`) for `GE-P3.4`, `GE-S3-realize`, `GE-S3-saturate`, `GE-S3-stable`, `GE-S3-transverse`, `GE-S3-factor`, `GE-S3-continue`, and `GE-S2-liouville` (all 8 exited with code 0 and reported `[statement checked]`), plus the frozen definitions in `NormalIndex.lean`, `AnalyticWaveFront.lean`, `VerticalModes.lean`, `MarkedOrbit.lean`, `Admissible.lean`, `GeodesicFlow.lean`, and underlying library definitions in `Transport.lean`, `Saddle.lean`, `TransverseSection.lean`, `Asymptotic.lean`, and `AngularChart.lean`.

## Source correspondence

- Primary source: `paper/sections/03-conjugate-points.tex:159-199` and `overleaf/sections/03-conjugate-points.tex:93-98` (`prop:analytic`, Proposition 3.4).
- The source proof constructs the positive-mode part $u$ of $\mu - m_g$, invokes Lemma 3.3 for analyticity near $\Gamma$, saturates by the flow to obtain constancy $u = c$ on $W^s(\Gamma)$ and $W^u(\Gamma)$, passes to an analytic transverse section $\Sigma$ with straightened local stable curve $y = 0$, applies analytic division along accumulating transverse unstable arcs to force $u|_\Sigma \equiv c$ near $p$, deduces $u \equiv c$ on an open flow box, and applies one-sided analytic unique continuation together with the zeroth-mode/conjugation identities to conclude $\mu = m_g$.
- The expanded proof in `GE-P3.4.md` faithfully realizes every step of the source argument against the exact frozen Lean statements of the seven proof inputs, explicitly filling the glue/translation step near $\Gamma$ (Step 1), the ambient-to-angular-chart analyticity bridge and 1D identity step before `zeroGerm` (Step 3), and the pointwise flow-invariance derivation on $W$ needed because `saturation` does not export pointwise invariance directly (Step 4). No source gaps or unresolved doubts remain.

## Step-by-step review

### Step 1: Realize the positive part near the full marked orbit — PASS
- **Frozen inputs checked (`GE-S3-realize`, `GE-D2-index`):** `GrassmannianYangyang.positivePart` (`PositivePart.lean:44`) takes the exact same surface, orientation, and analyticity hypotheses as `analyticRigidity` together with `μ : ProbabilityMeasure S` and `h : μ ∈ admissible g`, and returns `u : D` with `Part μ u`, `Expansion u (some 1)` (which includes `(verticalModes g o u).1`, i.e., `IsDistribution o u`, and `WeakFirstIntegral o u`), `Pos u`, and local `RegularOn u V_z f_z` at every `z : S` admitting a smooth compactly supported negative `normalIndex` test.
- **Argument:** At `φ_t p` (`p = a.point`), translating `b_t(s) = b(s + t)` preserves `ContDiff ℝ ∞` and `HasCompactSupport`; by `geodesicFlow g s (geodesicFlow g t p) = geodesicFlow g (s + t) p` and translation invariance of the Bochner integral in `NormalIndex.lean:24`, `normalIndex g (φ_t p) b_t = normalIndex g p b < 0`. Taking `V = ⋃ t, V_t` gives an open neighborhood of `(geodesicFlow g).orbit p`. Overlap agreement `f_s = f_t` on `V_s ∩ V_t` follows by rotating a nonzero difference to positive real part on an open patch and pairing with a nonzero nonnegative smooth bump against the strictly positive Liouville measure. Gluing to `f` (zero outside `V`) preserves local analyticity and `SmoothAtDirection`, and a smooth partition of unity over the compact `tsupport` of any test supported in `V` yields `RegularOn u V f`.
- **Detail level:** Sufficient for a Lean sketch without consulting the paper.

### Step 2: Evaluate on the two weak manifolds — PASS
- **Frozen inputs checked (`GE-S3-saturate`, `GE-S3-stable`, `GE-S3-transverse`):**
  - `GrassmannianYangyang.saturation` (`Saturation.lean:41`) matches Step 1's outputs (`(verticalModes g o u).1`, `WeakFirstIntegral o u`, `IsOpen V`, `(geodesicFlow g).orbit a.point ⊆ V`, `RegularOn u V f`) verbatim, yielding `F : S → ℂ` with `RegularOn u W F` on `W = ⋃ t, geodesicFlow g t '' V` and `z ∈ W ∧ F z = f a.point` for every `z` with `Approaches (geodesicFlow g) a.point z atTop ∨ Approaches (geodesicFlow g) a.point z atBot` (in particular `p ∈ W` and `F p = c := f p`).
  - `GrassmannianYangyang.stableChart` (`StableChart.lean:30`) takes `ha`, `a`, `hm.1 : g.HyperbolicReturn a.point a.period` and produces `e : FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)` together with the exact four-conjunct witness `he` (`ReturnChart`, `AnalyticAt` of `poincare`, `ContMDiffAt ... ω` of `val ∘ e.slice`, and the `trappedStable ↔ x.2 = 0` germ).
  - `GrassmannianYangyang.crossings` (`Crossings.lean:30`) takes `ha`, `a`, `hm.1`, `hm.2.2 : g.HasTransverseHomoclinic a.point`, `e`, and the exact same `he` conjuncts, returning injective `x : ℕ → ℝ` with `x → 0`, `x n ≠ 0`, and `ContDiffAt ℝ 1` arcs `d_n` through `(x n, 0)` with `(deriv d_n 0).2 ≠ 0` and `∀ᶠ t in 𝓝 0, Approaches (geodesicFlow g) a.point (e.slice (d_n t)) atBot`.
- **Detail level:** Exact hypothesis-to-conclusion wiring; ready for Lean sketch.

### Step 3: Verify both hypotheses of analytic division — PASS
- **Frozen inputs checked (`GE-S3-factor`, `AngularChart.lean`):** `GrassmannianYangyang.zeroGerm` (`ZeroGerm.lean:14`) requires `AnalyticAt ℝ H 0`, `∀ᶠ x in 𝓝 (0 : ℝ), H (x, 0) = 0`, and `∃ᶠ x in 𝓝[≠] (0 : ℝ), (x, 0) ∈ closure {p : ℝ × ℝ | p.2 ≠ 0 ∧ H p = 0}` for `H : ℝ × ℝ → ℂ`.
- **Argument:** For `H(y) = F(e.slice y) - c`: since `p = e.slice 0 ∈ W`, pick an `AngularFrame o ω` chart `c_chart` with `p ∈ c_chart.source`. By `AngularChart.lean:70,91`, `c_chart.chart L z = c_chart.read L z.val` where `c_chart.read L` is real-analytic on the ambient tangent bundle near `p.val`; composing with `ContMDiffAt ... ω (fun y ↦ (e.slice y).val) 0` and `AnalyticAt ℝ (F ∘ (c_chart.chart L).symm) (c_chart.chart L p)` gives `AnalyticAt ℝ H 0`. Evaluating `d_n` at `0` gives `Approaches ... (e.slice (x n, 0)) atBot`, hence `H(x n, 0) = 0` by Step 2; since `x n ≠ 0` and `x n → 0`, the one-variable real-analytic identity theorem for `x ↦ H(x, 0)` yields `∀ᶠ x in 𝓝 (0 : ℝ), H (x, 0) = 0`. Since `(d_n 0).2 = 0` and `(deriv d_n 0).2 ≠ 0`, `(d_n t).2 ≠ 0` for all sufficiently small `t ≠ 0`, while backward approach gives `H(d_n t) = 0` for small `t`; continuity of `d_n` at `0` places `(x n, 0)` in `closure {p | p.2 ≠ 0 ∧ H p = 0}`. As `x n → 0` in `𝓝[≠] 0`, the `frequently` hypothesis of `zeroGerm` holds, yielding `∀ᶠ y in 𝓝 (0 : ℝ × ℝ), H y = 0`.
- **Detail level:** Sufficient for a Lean sketch.

### Step 4: Pass from the slice to an open box — PASS
- **Frozen inputs checked (`GE-S2-liouville`, `TransverseSection.lean`, `Saturation.lean`):**
  - `FlowCoordinates` (`TransverseSection.lean:20-24`) gives an `OpenPartialHomeomorph S (ℝ × (ℝ × ℝ))` with `e.symm 0 = p ∈ W` and `e.time : ∀ᶠ w in 𝓝 0, e.symm w = φ w.1 (e.slice w.2)`. Shrinking an open product `I ×ˢ J ⊆ e.target` around `0` gives an open box `U = e.symm '' (I ×ˢ J) ⊆ W` containing `p` whose points are `φ_t (e.slice y)` with `F (e.slice y) = c` (from Step 3) and `e.slice y = e.symm (0, y) ∈ W`.
  - Because `GE-S3-saturate` does not directly export pointwise invariance of `F` on `W`, Step 4 correctly derives it from `IsDistribution o u`, `WeakFirstIntegral o u`, `RegularOn u W F`, and `GE-S2-liouville` (`liouvilleMemAdmissible g`, giving flow invariance of `liouville g`): differentiating `t ↦ u (ψ ∘ φ_t)` in the smooth test topology gives `u (ψ ∘ φ_t) = u ψ`; change of variables under `φ_t` on the flow-invariant open set `W` shows `F ∘ φ_{-t}` represents `u` on `W`; uniqueness on overlaps (as in Step 1) gives `F (φ_t z) = F z` for all `z ∈ W` and `t : ℝ`. Thus `F = c` on the open box `U`.
- **Detail level:** Sufficient for a Lean sketch.

### Step 5: Apply continuation in the given normalization — PASS
- **Frozen inputs checked (`GE-S3-continue`, `GE-S2-liouville`):**
  - Restricting `RegularOn u W F` to `U ⊆ W` and replacing `F` by `fun _ ↦ c` yields `RegularOn u U (fun _ ↦ c)` (for any `SmoothTest o φ` with `tsupport φ ⊆ U`, `F z * φ z = c * φ z` everywhere since `F = c` on `U` and `φ = 0` outside `U`; constant functions are smooth and analytic).
  - `GrassmannianYangyang.continuation` (`Continuation.lean:40`) takes the exact `Part μ u` predicate from `PositivePart.lean:47`, the strict vertical wavefront inequality `0 < ⟪ξ, L (0, 1)⟫` projected directly from `Pos u` in Step 1, `IsOpen U`, `U.Nonempty` (`p ∈ U`), and `RegularOn u U (fun _ ↦ c)`, and concludes `μ = liouville g`.
  - Thus `admissible g ⊆ {liouville g}`. Conversely, `liouvilleMemAdmissible g` (`GE-S2-liouville`) supplies `liouville g ∈ admissible g`, giving `admissible g = {liouville g}`.
- **Detail level:** Exact match; ready for Lean sketch.

## Reuse-map citations

- `GrassmannianEquidistribution.SmoothMetric.proposition34` (`formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Proof.lean:40` at `836d63c`): **Apt.** Verified exact line 40 at `836d63c`. Correctly marked as "Rewrite" in the Outline and "Import" in the reuse-map entry as the strict-library prototype of Proposition 3.4, rewritten here against the frozen `GrassmannianYangyang` step interfaces (`positivePart`, `saturation`, `stableChart`, `crossings`, `zeroGerm`, `continuation`, `liouvilleMemAdmissible`).
- `ExternalInputs.proposition34` (`formalization/ExternalInputs/AnalyticApplications.lean:117` at `836d63c`): **Apt.** Verified exact line 117 at `836d63c`. Correctly marked "Adapt" for wiring the registered external inputs through the frozen step interfaces.

## What was not checked

- No Lean sketch, provider proof, `lake build`, or axiom audit was written or run (out of scope for `expansion` review).
- No statement re-freeze, fingerprint recording, status change, or Git commit was performed.
- Conditional dependency on the eight external stubs (`GE-T2.10`, `GE-X-abbondandoloMajer`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-swCriterion`, `GE-X-swOperator`, `GE-X-symplecticReturn`) is unchanged and remains the coordinator's tracking responsibility.
