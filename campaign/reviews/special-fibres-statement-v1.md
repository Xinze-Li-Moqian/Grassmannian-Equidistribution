# Statement Review: `special` (fibres batch v1)

## Provenance

- **Reviewer identity (Review log):** `ctx_3995c7dc4255`
- **Agent / model / effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Role / stage:** `reviewer` / `statement`
- **Package:** `special`
- **Task:** `task_176e7a6538bc`
- **Dispatch:** `ctx_3995c7dc4255`
- **Terminal handle:** `structworker_49d97cbe-f656-4f6e-a913-393c44747196`
- **Orca session:** `orca_session_id:bc640d08-619d-446e-8196-b8b99cc9d074`
- **Date:** `2026-12-14`
- **Independence:** Authored nothing in `special` (recorded authors/contributors: `codex`).

## Reviewed Candidate and Receipts

Candidate commit: `e3587720bca797c38a27d70067e56caf04b1e7bf` (`Prepare special statements for review (fibres)`), contained in main checkout `HEAD` (`e80f75a5ef5213b85da839760d6ca5efb695d9c2`). Working tree matches `e3587720bca797c38a27d70067e56caf04b1e7bf` on all 8 candidate files (`git diff` empty before Review log appends).

Hashes verified via `campaign_ops.py receipt-hashes --commit e3587720bca797c38a27d70067e56caf04b1e7bf ...`:

```text
commit e3587720bca797c38a27d70067e56caf04b1e7bf
sha256 d8747b0f9039f5398d0ea7cd46e4f35a45c91684f026a5cb776c43bd1f66c277  blueprint/nodes/GE-S6-null.md
sha256 e0ce6085f38ea49bb3d73ca5bff2814c691654eb6cd5243a1b80f28b8c673180  blueprint/nodes/GE-S6-lift.md
sha256 339c0c52c2157365389828e89d534d4a3cc61b059a2b51f15fb33d63814ef83e  blueprint/nodes/GE-S6-spec.md
sha256 826c1ca8413f064deec9a4cfc0359e2b31cfb8529cf5725cb7597958e49bfb72  blueprint/nodes/GE-S6-nofocal.md
sha256 6198ea05cf922539882457f979389a5b9dc5c46697587d47ab83ba061b189857  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NullFibres.lean
sha256 bceed440ad9ebdb895db6f932a98a0d1d61ca562d08578f167655fac4f0f2df8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicFibreLift.lean
sha256 23aa681a87b86447d023ae2d775f23f3b3c54636429ba82a78774d1f586dc17f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/QuotientSpecification.lean
sha256 602e1d8ffe900c1f54271246d4b71eafce526a68105e4e0cc582554d0f5c4890  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NoFocalApproximation.lean
```

## Mechanical Statement Checks

Executed serially in `formalization_Yangyang/` using `check_blueprint.py --root ../blueprint --review <ID> --no-build`:

- `GE-S6-null` (`GrassmannianYangyang.nullFibres`): exit 0, `[statement checked]`, zero elisions (`⋯`). Caveat `divByZero: x / 0 = 0` inspected: occurs only in `g.scalarCurvature (...) / 2` (constant denominator `2 ≠ 0`).
- `GE-S6-lift` (`GrassmannianYangyang.periodicFibreLift`): exit 0, `[statement checked]`, zero elisions (`⋯`), no caveats.
- `GE-S6-spec` (`GrassmannianYangyang.quotientSpecification`): exit 0, `[statement checked]`, zero elisions (`⋯`). Caveat `divByZero: x / 0 = 0` inspected: occurs only in `g.scalarCurvature (...) / 2` (denominator `2 ≠ 0`) and `(∫ t in (0:ℝ)..T, f i (ψ t x)) / T` under the explicit conjunct `T > 0`.
- `GE-S6-nofocal` (`GrassmannianYangyang.noFocalApproximation`): exit 0, `[statement checked]`, zero elisions (`⋯`). Caveat `divByZero: x / 0 = 0` inspected: occurs only in `g.scalarCurvature (...) / 2` (denominator `2 ≠ 0`).

## Shared Interface & Convention Verification

1. **GR disk covering, lifted distance, and synchronous Busemann fibre equivalence vs `stripQuotient` (`GE-S6-quotient`):**
   - `NullFibres.lean`, `PeriodicFibreLift.lean`, and `QuotientSpecification.lean` match `StripQuotient.lean` character-for-character on:
     - the disk covering `(p : ℂ → M)`, `(hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val))`, `(hs : SurjOn p 𝔻 univ)` with `𝔻 = Metric.ball (0 : ℂ) 1`;
     - the lifted Riemannian distance `d x y = (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧ IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal`;
     - the lifted geodesic predicate `lifts v c ↔ Continuous c ∧ range c ⊆ 𝔻 ∧ ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)`;
     - the synchronous Busemann equivalence `related v w ↔ ∃ c b, lifts v c ∧ lifts w b ∧ (∃ C, ∀ t, d (c t) (b t) ≤ C) ∧ Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)`;
     - the quotient map properties `Function.Surjective q ∧ (∀ t z, q (Φ t z) = ψ t (q z)) ∧ (∀ v w, q v = q w ↔ related v w)`.
   - All three are universe-polymorphic in `{X : Type u_3}`, so they instantiate cleanly against the `X : Type` existential returned by `stripQuotient`.

2. **Scalar Jacobi no-focal predicate:**
   - Identical across `StripQuotient.lean`, `NullFibres.lean`, `QuotientSpecification.lean`, and `NoFocalApproximation.lean`:
     `∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 → (∀ t : ℝ, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z)) / 2 * j t = 0) → ∀ t : ℝ, 0 < t → 0 < j t * deriv j t`.
   - Matches TauCeti's 2D Gaussian curvature convention $K = \mathrm{Scal}_g / 2$ (verified against `GaussBonnet.lean`, `AuxiliaryHyperbolicModel.lean`, `PositiveJacobi.lean`).
   - Equivalent to $\frac{d}{dt}(j(t)^2) > 0$ for $t > 0$ along every unit-speed geodesic (and by quantifying over all `z : S`, covers arbitrary base times via flow shift and negative times via velocity reversal). Requires no orientation hypothesis and lifts directly across the local Riemannian isometry of the orientation double cover.

## Node-by-Node Verdicts

### 1. `GE-S6-null` (`GrassmannianYangyang.nullFibres`) — **PASS**

- **Source & Statement:** Matches `paper/sections/06-conclusion.tex:73-77` and `GE-S6-null.md` (Statement and Conventions).
- **Borel and pushforward nullity:** Uses `[MeasurableSpace X] [BorelSpace X]` and asserts `MeasurableSet N ∧ (m₀).map q N = 0` for `N := {y : X | ¬(q ⁻¹' {y}).Subsingleton}`. For compact `UnitSphere g`, failure of `Subsingleton` is equivalent to positive fibre diameter and matches the disintegration hypothesis needed by `GE-S6-nofocal` (since `q` is surjective, `Subsingleton` is equivalent to singleton).
- **Direct statement inputs & adaptations:** All 6 `statement_inputs` (`GE-D1-liouville`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-base`, `GE-D4-chi`) are `audited` and used directly. `variant: source`; the `¬Subsingleton` formulation of positive diameter is documented and exact.
- **Consumer interface:** `GE-S6-nofocal` equips the `MetricSpace X` from `stripQuotient` with `borel X` and consumes `nullFibres` directly.

### 2. `GE-S6-lift` (`GrassmannianYangyang.periodicFibreLift`) — **PASS**

- **Source & Statement:** Matches `paper/sections/06-conclusion.tex:62-71` and `GE-S6-lift.md` (Statement and Conventions).
- **Interval assumption, same marked period fixed point, nonstationarity:** Takes the exact fibre dichotomy from `stripQuotient` (`∀ y : X, (q ⁻¹' {y}).Subsingleton ∨ Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc (0:ℝ) 1)))`), and concludes both:
  1. `∀ y : X, ∀ T > 0, ψ T y = y → ∃ z : S, q z = y ∧ Φ T z = z` (fixed point at the exact same marked period `T > 0`);
  2. `∀ y : X, ¬∀ t : ℝ, ψ t y = y` (no stationary quotient point).
- **Approved proof edge:** `proof_inputs: [GE-S6-lower]`. `GE-S6-lower` (`existsUniformPeriodLowerBound`, `audited`) supplies the uniform positive lower bound on marked periods of `MarkedOrbit g`, which together with IVT on `[0, 1]` and nonstationarity of unit-speed geodesics suffices to prove both conjuncts from the interval-fibre hypothesis.
- **Direct statement inputs & consumers:** All 5 `statement_inputs` (`GE-D1-orbit`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-base`) are `audited`. Matches consumers `GE-S6-spec` and `GE-S6-nofocal`.

### 3. `GE-S6-spec` (`GrassmannianYangyang.quotientSpecification`) — **PASS**

- **Source & Statement:** Matches `paper/sections/06-conclusion.tex:79-98` and `GE-S6-spec.md` (Statement and Conventions).
- **Finite test list, one common period, no reversal:** Quantifies over `∀ {n : ℕ} (f : Fin n → C(X, ℝ)) (ε : ℝ), 0 < ε` and produces a single phase `x : X` and common period `T > 0` with `ψ T x = x` such that `|(∫ t in (0:ℝ)..T, f i (ψ t x)) / T - ∫ z, f i (q z) ∂m₀| < ε` for all `i : Fin n`. No reversal average enters.
- **Direct statement inputs, conditional status & adaptations:** All 6 `statement_inputs` (`GE-D1-liouville`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-base`, `GE-D4-chi`) are `audited`. Conditional on `GE-X-liouville` via `GE-S2-liouville`; the equal-block specialization of GR §6.1 / Cor. 6.4 is explicitly marked as a project adaptation in Conventions and Open issues.
- **Consumer interface:** Cleanly consumed by `GE-S6-nofocal` over finite prefixes of a countable dense family in `C(X, ℝ)`.

### 4. `GE-S6-nofocal` (`GrassmannianYangyang.noFocalApproximation`) — **PASS**

- **Source & Statement:** Matches `paper/sections/01-introduction.tex:119-123`, `paper/sections/06-conclusion.tex:100-106`, `overleaf/sections/06-conclusion.tex:7-7`, and `GE-S6-nofocal.md`.
- **Scalar Jacobi predicate, arbitrary orientation, single sequence:** Uses the compatible scalar Jacobi no-focal predicate `hn`, makes no orientability assumption (`Orientable IB M` omitted, matching arbitrary orientation), and asserts a single sequence `a : ℕ → MarkedOrbit g` with `Tendsto (fun n ↦ orbitProbability (a n)) atTop (𝓝 (liouville g))` and `Tendsto (fun n ↦ symmetrizedOrbit (reversal g) (a n)) atTop (𝓝 (liouville g))` in the weak topology on `ProbabilityMeasure (UnitSphere g)`.
- **Approved proof edges:** `proof_inputs: [GE-S6-null, GE-S6-spec, GE-S6-lift, GE-L2.2, GE-S4-hyp, GE-S6-quotient]`. Verified all 6 edges: `GE-S4-hyp` (`accepted`) supplies the disk covering `p : ℂ → M`; `GE-S6-quotient`, `GE-S6-spec`, `GE-S6-lift`, `GE-S6-null` supply the oriented case; `GE-L2.2` (`audited`) supplies the orientation double cover and Liouville pushforward for the nonorientable case. Conditional on external stubs `GE-S6-GB` and `GE-X-liouville`.
- **Direct statement inputs:** All 10 `statement_inputs` (`GE-D1-orbitLaw`, `GE-D1-liouville`, `GE-D4-chi`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-orbit`, `GE-D1-reverse`, `GE-D1-sym`) are `audited` and directly used.

## Summary Table

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-S6-null` | `GrassmannianYangyang.nullFibres` | **PASS** |
| `GE-S6-lift` | `GrassmannianYangyang.periodicFibreLift` | **PASS** |
| `GE-S6-spec` | `GrassmannianYangyang.quotientSpecification` | **PASS** |
| `GE-S6-nofocal` | `GrassmannianYangyang.noFocalApproximation` | **PASS** |

## What Was Not Checked

- Proof bodies (`by sorry` frozen statement stubs only; no proof or axiom audit performed).
- External GR source PDF (`arXiv:1703.07455v2`) was not re-read in this statement review (none of the 4 targets is marked `external: true`; GR citations belong to proposed external proof children in Open issues).
- No full Lake builds or edits outside owned review files.
