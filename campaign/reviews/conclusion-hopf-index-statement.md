# Statement review: GE-S6-hopfIndex (package conclusion)

- Reviewer: Dispatch `ctx_c7b20d610662`, Task `task_096ebae5c2cd`, session `orca_session_id:96735a81-610e-48f5-89ee-d94c73a60263`, terminal handle `structworker_ef1f9155-4f23-4323-a917-e2462b9822c4`; agent `antigravity`, model Gemini 4 Neon (Medium) (`gemini-4-neon-medium`), effort `default`, role `reviewer`, stage `statement`. I authored nothing in the `conclusion` package.
- Assigning lead Run: `run_e20c634ce13c`.
- Source lead Task / Dispatch: `task_fe941e125b86` / `ctx_58bf1285d338` (paper Run `run_cef001381d97`).
- Candidate commit: `8e147bae1346b59262ea713080e803ae77378601` (`Prepare the averaged-index statement for Hopf`). Prior to appending the review-log verdict line, both `blueprint/nodes/GE-S6-hopfIndex.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfAveragedIndex.lean` had no diff against `8e147bae1346b59262ea713080e803ae77378601`.
- Target: `GE-S6-hopfIndex` (interface version 1), declaration `GrassmannianYangyang.hopfAveragedIndexNonnegative` in `GrassmannianYangyang.Frozen.Paper.HopfAveragedIndex`.
- Date: `2026-12-13`.

## Verdict

- **GE-S6-hopfIndex: PASS (statement).** The elaborated Lean statement matches the node's Statement and Conventions, `audit/CLOSING_LEMMA.md` III.H (lines 234–238), and the passed `GE-S6-Hopf` expansion (`campaign/reviews/conclusion-hopf-expansion.md`), and is binder-compatible with its sole consumer `GE-S6-Hopf` (`GrassmannianYangyang.hopfCurvature`). No FAIL findings.

## Committed file hashes

Computed by `campaign_ops.py receipt-hashes --commit 8e147bae1346b59262ea713080e803ae77378601 blueprint/nodes/GE-S6-hopfIndex.md blueprint/nodes/GE-S6-Hopf.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfAveragedIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfCurvature.lean audit/CLOSING_LEMMA.md paper/sections/06-conclusion.tex campaign/reviews/conclusion-hopf-expansion.md blueprint/nodes/GE-D1-metric.md blueprint/nodes/GE-D1-region.md blueprint/nodes/GE-D1-liouville.md blueprint/nodes/GE-D1-sphere.md blueprint/nodes/GE-D1-base.md`:

```text
commit 8e147bae1346b59262ea713080e803ae77378601
sha256 b597deb59db8a91e23e36598bf32ed8ae20a0131ccf0f26bca51550b4bbbe395  blueprint/nodes/GE-S6-hopfIndex.md
sha256 7007cf48d52cf59463375f67e61469350c30310ddd6b9db6b6d2f4c88e58c76b  blueprint/nodes/GE-S6-Hopf.md
sha256 ffa366346bdc9c337c0c02cacb1d7a96b8990ae2cbaeaed6476576a9fb16d091  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfAveragedIndex.lean
sha256 9bb30521f762ebcb9e6be117a9ea23216d167eae31670c556aae7f91b6a12222  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfCurvature.lean
sha256 22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734  audit/CLOSING_LEMMA.md
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 c036efbe442eb0362a344930b706d8f33ca81b40188533d44ed181d8a50cf74d  campaign/reviews/conclusion-hopf-expansion.md
sha256 afac38d3c98f76fc0e76cc547a56df06d4e097dc8b821c97fc27e6a480c2ee86  blueprint/nodes/GE-D1-metric.md
sha256 2f12858e40cf3b5e0f6cc2330ea0be575cd93c70e9ed700b8322b9163f3b5178  blueprint/nodes/GE-D1-region.md
sha256 bbd1a2f092186506149c7243b8dc283b02b063b6049bc1b644eb2ff31008dcd0  blueprint/nodes/GE-D1-liouville.md
sha256 4dc5b9ae9427cbb8afebb739cd2390f74a5c82e4119da1a7a6f76a9002eb5d09  blueprint/nodes/GE-D1-sphere.md
sha256 b450df8c4f1c8c04e230a0c9886eb4fed08924cde8991115656816f078ff5b0c  blueprint/nodes/GE-D1-base.md
```

## Mechanical checks

1. **Elaborated statement print (`--review --no-build`):**
   Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S6-hopfIndex --no-build`.
   - Exit code: `0`.
   - Header: `# GE-S6-hopfIndex: GrassmannianYangyang.hopfAveragedIndexNonnegative  [statement checked]`.
   - Print completeness: complete, zero elisions (`⋯`), no printer failure or fallback marker.
   - Statement inputs reported: `GE-D1-metric accepted, GE-D1-region accepted, GE-D1-liouville accepted, GE-D1-sphere accepted, GE-D1-base accepted`.
   - Conditional note: conditional on external stubs `GE-X-liouville`, `GE-X-morseIndex` (as recorded on the node).
   - Operation notice: `divByZero: x / 0 = 0` — inspected below; the only division is by the nonzero real literal `(2 : ℝ)`.
2. **Cited evidence name check (`--check-names`):**
   Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/conclusion-hopf-expansion.md`.
   - Exit code: `0`.
   - Output: `OK ../campaign/reviews/conclusion-hopf-expansion.md: 14 name(s) resolved, 0 unresolved` and `OK check-names: 1 file(s), 14 distinct name(s), 14 found in sources, 0 by Lean probe, 0 unresolved`.

## Finding-by-finding comparison

### 1. Binders and hypotheses

Comparing the elaborated print against `GE-S6-hopfIndex` Statement/Conventions, the five accepted `GE-D1-*` inputs, and the sole consumer `GE-S6-Hopf` (`GrassmannianYangyang.hopfCurvature`):

- **Model space `B`:** `{B : Type u} [NormedAddCommGroup.{u} B] [InnerProductSpace.{0, u} ℝ B] [FiniteDimensional.{0, u} ℝ B] [Fact (Module.finrank.{0, u} ℝ B = (2 : ℕ))]`. Matches the 2-dimensional real inner product model space of `GE-D1-metric` and `hopfCurvature`.
- **Surface `M`:** `{M : Type v} [TopologicalSpace.{v} M] [ChartedSpace.{u, v} B M] [IsManifold (modelWithCornersSelf ℝ B) (↑Top.top : WithTop ℕ∞) M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]`.
  - Smooth (`∞`) and boundaryless (`modelWithCornersSelf ℝ B`).
  - Closed (`CompactSpace` + boundaryless), Hausdorff (`T2Space`), second-countable, Borel σ-algebra, connected (`ConnectedSpace`, which also provides the `Nonempty M` instance required by `liouville g`).
  - No orientability assumption is imposed, matching "Allow nonorientable M".
  - Exact binder match with `GrassmannianYangyang.hopfCurvature`.
- **Metric and no-conjugate-points hypothesis:** `(g : GrassmannianYangyang.SmoothMetric.{u, v} B M)` and `GrassmannianYangyang.NoConjugatePoints.{u, v} g`. Uses the accepted frozen definitions of `GE-D1-metric` and `GE-D1-region`.
- **Base test function `f`:** `∀ (f : M → ℝ), ContMDiff (modelWithCornersSelf ℝ B) (modelWithCornersSelf ℝ ℝ) (↑Top.top : WithTop ℕ∞) f → ...`. Confirmed that `f` lives on the base manifold `M` (not on `UnitSphere g`) and is smooth (`C^∞`) into `ℝ`.

### 2. Differential `df` and real-valued squaring

In the elaborated print:
```lean
have df :=
  (mfderiv% f
        ((GrassmannianYangyang.baseProjection.{u, v} g : GrassmannianYangyang.UnitSphere.{u, v} g → M) z) :
      TangentSpace.{u, 0, u, v} (modelWithCornersSelf.{0, u} ℝ B)
          ((GrassmannianYangyang.baseProjection.{u, v} g : GrassmannianYangyang.UnitSphere.{u, v} g → M) z) →
        TangentSpace.{0, 0, 0, 0} (modelWithCornersSelf.{0, 0} ℝ ℝ)
          (f ((GrassmannianYangyang.baseProjection.{u, v} g : GrassmannianYangyang.UnitSphere.{u, v} g → M) z)))
    (Bundle.TotalSpace.snd.{v, u, u} (↑z : TangentBundle.{0, u, u, v} (modelWithCornersSelf.{0, u} ℝ B) M));
```
- **Footpoint:** `baseProjection g z` (from `GE-D1-base`, definitionally `z.val.proj`).
- **Tangent vector:** `Bundle.TotalSpace.snd (↑z : TangentBundle 𝓘(ℝ, B) M)` (`z.val.snd`), which is the actual unit tangent vector at `baseProjection g z` in `TangentSpace 𝓘(ℝ, B) (baseProjection g z)`.
- **One-dimensional target taken as a real before squaring:** In the source file (`HopfAveragedIndex.lean:31`), `let df : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g z) z.val.snd`. In Mathlib `TangentSpace 𝓘(ℝ, ℝ) y` is definitionally `ℝ`, and the elaborated term applies `HPow.hPow.{0, 0, 0} df (2 : ℕ)` in `ℝ` before `HSub.hSub.{0, 0, 0}` in `ℝ`. There is no accidental squaring of a linear map or non-real tangent-space coercion mismatch.

### 3. Curvature `K`, integrand, domain, and measure

- **Gaussian curvature `K`:** `HDiv.hDiv.{0, 0, 0} (Bundle.ContMDiffRiemannianMetric.scalarCurvature.{u, u, v} g (baseProjection g z)) (2 : ℝ)`. This is `g.scalarCurvature (π z) / 2` with the real numeral `(2 : ℝ)` (so the `divByZero` checker warning is vacuous — the denominator is the nonzero real `2`), matching the 2D convention `K = Scal_g / 2` used in `NormalIndex.lean` and `HopfCurvature.lean`.
- **Integrand and inequality sign:**
  `LE.le.{0} (0 : ℝ) (∫ (z : UnitSphere g), df ^ (2 : ℕ) - (g.scalarCurvature (π z) / (2 : ℝ)) * (f (π z)) ^ (2 : ℕ) ∂(↑(liouville g) : Measure (UnitSphere g)))`.
  Matches $0 \le \int_{S_g M} (D_f(z)^2 - K(\pi z) F(z)^2)\, dm_g(z)$ exactly.
- **Domain and measure:** `z : GrassmannianYangyang.UnitSphere.{u, v} g` (`GE-D1-sphere`, the actual unit sphere bundle of this fixed metric `g`) integrated against `(↑(GrassmannianYangyang.liouville.{u, v} g) : Measure (UnitSphere g))` (`GE-D1-liouville`, Liouville probability for the same fixed metric `g`). On the compact bundle `UnitSphere g`, `df`, `scalarCurvature ∘ baseProjection g`, and `f ∘ baseProjection g` are continuous and bounded, so the Bochner integral is genuinely finite and does not degenerate to Mathlib's `0` default for non-integrable functions.

### 4. Source and expansion alignment

- `paper/sections/06-conclusion.tex` (lines 3–7) cites E. Hopf (p. 47) directly for `GE-S6-Hopf` and does not state this averaged-index inequality separately. `GE-S6-hopfIndex` is accurately labelled `variant: project`.
- `audit/CLOSING_LEMMA.md` III.H (lines 234–238) derives $\int_{S_g M}((Xf)^2 - Kf^2)\,dm_g \ge 0$ for smooth $f$ on $S_g M$.
- The passed expansion of `GE-S6-Hopf` (`campaign/reviews/conclusion-hopf-expansion.md`) restricts to base-lifted tests $F = f \circ \pi$ with $f : M \to \mathbb{R}$ smooth, where $XF(z) = D_f(z) = (df)_{\pi z}(z)$, and applies it to $f = 1$ and $f_s = 1 + sK$. `GE-S6-hopfIndex` captures this exact step cleanly as an internal child with sole consumer `GE-S6-Hopf`.

## Findings

No FAIL findings and no blocking or non-blocking advisories.

## Not checked

- No proof review or proof verification (`--lean`, `--deep`, axiom closure) was performed; the candidate body is `by sorry` as expected before statement freezing.
- No Lean proof was written and no full or parallel Lake build was run.
- External stubs `GE-X-liouville` and `GE-X-morseIndex` (on which any future proof is conditional) were not reviewed.
- Hopf (1948), p. 47 itself was not consulted.
