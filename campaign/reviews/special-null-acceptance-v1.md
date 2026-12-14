# Acceptance Review: `special` (`GE-S6-null` v1)

## Provenance

- **Reviewer identity (Review log):** `ctx_dcfa206c2c1a`
- **Agent / model / effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Role / stage:** `reviewer` / `acceptance`
- **Package:** `special`
- **Target node:** `GE-S6-null` (`GrassmannianYangyang.nullFibres`)
- **Review Task / Dispatch:** `task_bdf48fb7b121` / `ctx_dcfa206c2c1a`
- **Lead 6 source Task / Dispatch:** `task_0ea9d6c105ee` / `ctx_e7f43c5d0ffd`
- **Terminal handle:** `structworker_4942117d-b615-47e3-a232-9edff0f4cf05`
- **Orca session:** `orca_session_id:0e9c57f9-30dd-4e25-a89d-8f4fffd89593`
- **Date:** `2026-12-14`
- **Independence:** Authored nothing in `special` (recorded authors/contributors: `codex`).

## Reviewed Candidate and Committed File Hashes

- **Candidate commit:** `c0a0ff62575a5c62109c612e475ee53c3388d8e4` (`Record linked integration for GE-S6-null`)
- **Canonical link commit:** `eb271bdd8e7e114fd008948379755748128d159c` (`Link GE-S6-null to Provider.nullFibres and mark it formalized (e73863d42, a316)`)
- **Provider commit:** `e73863d42e86a74282f17162734eb2f5bf0fd7db` (`Prove Liouville nullity of nonsingleton strip quotient fibres`)
- **Freeze commit:** `a52eb8919493e1a8c99f6b4cec39747d1a6bd841` (`Freeze GE-S6-null after its independent statement review (ctx_3995c7dc4255, campaign/reviews/special-fibres-statement-v1.md)`)
- **Frozen fingerprint:** `n1:00000000f734e81c` (confirmed live = recorded in `campaign/reviews/special-null-integration-v1.json`)

Hashes computed via `campaign_ops.py receipt-hashes --commit c0a0ff62575a5c62109c612e475ee53c3388d8e4 blueprint/nodes/GE-S6-null.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NullFibres.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NullFibres.lean campaign/reviews/special-null-integration-v1.json paper/sections/06-conclusion.tex`:

```text
commit c0a0ff62575a5c62109c612e475ee53c3388d8e4
sha256 41341aa031066d5fd9789db6965dae526e1e393dfab04ca2d3bde94f0e0c51ef  blueprint/nodes/GE-S6-null.md
sha256 00deb16e5f3fdf47d4f48d11d742467b7f8ca7bc924451511dae9493a99e87da  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NullFibres.lean
sha256 8d4a4efb384647b5cd034aab3b990f3419e7710050ab397622cbd991c2f7d74b  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NullFibres.lean
sha256 2209ac2e37b25b9259fe74011d95247043092002e2af075dee105d873d8d4b61  campaign/reviews/special-null-integration-v1.json
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
```

## Conditional on External Stubs

`GE-S6-null` is proved **conditional on** exactly three registered external stubs (`external: true`, frozen as `by sorry`, never complete or audited while any remains):

1. `GE-X-GR-countable` (`GrassmannianYangyang.externalGRCountable`, direct proof input): Gelfert–Ruggiero Lemma 3.7 and Corollary 3.8, p. 10 (countability of nontrivial maximal strips upstairs, indexed by sets of bi-asymptotic geodesic ranges).
2. `GE-X-GR-strip` (`GrassmannianYangyang.externalGRStrip`, direct proof input): Gelfert–Ruggiero Theorem 3.2, Definition 3.3, and Lemmas 3.4–3.5, p. 9 (bounded flat strip parametrization of `sectionLines` with Euclidean two-time distance formula).
3. `GE-X-GR-model` (`GrassmannianYangyang.externalGRModel`, transitive via `GE-S6-quotient`): Gelfert–Ruggiero Theorem A, Definition 4.1, Proposition 4.2, Theorem 4.3, Theorem 5.1(i),(iv),(vii), Definition 1.1, Remark 4.9, and Lemma 5.9.

All three stubs are marked `external: true`, carry passing owner and independent statement reviews (`owner-citation-check-v1.md`, `literature-cleared-statement-v1.md`, `literature-quotientflow-statement-v1.md`), and match `conditional_on["GE-S6-null"]` in `campaign/reviews/special-null-integration-v1.json`. No other `sorry`, `admit`, or `axiom` exists in the checked package modules (`holes`: PASS).

## Mechanical Evidence Reuse & Chronology

- **Scoped integration manifest:** `campaign/reviews/special-null-integration-v1.json` (SHA-256 `2209ac2e37b25b9259fe74011d95247043092002e2af075dee105d873d8d4b61`) reports `verdict: "PASS"` with `linters: true`, `build: false`, `lean: PASS` (`GE-S6-null: "proved"`), `fingerprints: PASS` (`n1:00000000f734e81c`), `freeze-to-current: PASS` (frozen module changed only to import and call `Provider.nullFibres` plus the configured ported-library import substitution for `FreeClass`), `import-closure: PASS`, `quality: PASS`, `joint-import: PASS`, and `holes: PASS`.
- **Provider chronology (`git log --stat`):**
  - Statement review published at `99ab2bd5cf8d11261a24ce14f1e65f2b0f042377` (`ctx_3995c7dc4255`, PASS).
  - Node frozen at `a52eb8919493e1a8c99f6b4cec39747d1a6bd841`.
  - `Provider/Paper/NullFibres.lean` first added at `e73863d42e86a74282f17162734eb2f5bf0fd7db` (strictly after the freeze).
  - Linked in `Frozen/Paper/NullFibres.lean` at `eb271bdd8e7e114fd008948379755748128d159c`.
  - No helper Lean file for `GE-S6-null` predates its freeze (`provider-chronology`: PASS).

## Finding-by-Finding Mathematical & Lean Audit

### 1. Source fidelity (`paper/sections/06-conclusion.tex:73-77`) and frozen statement
- **Source:** `paper/sections/06-conclusion.tex:73-77` asserts that the set of quotient points whose fibres have positive diameter is Borel (since diameter $\ge 1/n$ is closed for each $n$), and that by Gelfert–Ruggiero Lemma 3.7 and Corollary 3.8 its preimage lies in countably many periodic flat strips whose parallel vectors have $m_g$-measure zero.
- **Frozen statement:** `GrassmannianYangyang.nullFibres` (`Frozen/Paper/NullFibres.lean:42-60`) takes the closed connected smooth oriented 2-manifold `M` with `surfaceEuler B M < 0`, smooth metric `g` without focal points (scalar Jacobi predicate `hf`), disk covering `(p, hp, hs)`, compact metric Borel quotient `(X, ψ, q)` intertwining `Φ` and `ψ` with fibre equivalence `q v = q w ↔ related v w`, and concludes `MeasurableSet N ∧ (m₀).map q N = 0` for `N := {y : X | ¬(q ⁻¹' {y}).Subsingleton}`.
- **Verdict:** Faithful. On compact metric `S`, failure of `Subsingleton` is equivalent to positive fibre diameter, and `MeasurableSet N` under `[BorelSpace X]` is Borel measurability.

### 2. Transfer between quotient fibre relations
- `Provider.nullFibres` (`Provider/Paper/NullFibres.lean:547-556`) instantiates `stripQuotient g p hp hs hχ ho hf` to obtain `(X₀, ψ₀, q₀)` with fibre equivalence `hrel₀` and fibre dichotomy `hfib`.
- For every `z : S`, `hqfib : q₀ ⁻¹' {q₀ z} = q ⁻¹' {q z}` follows immediately from `(hrel₀ w z).trans (hq.2.2 w z).symm`.
- Thus `z ∈ q ⁻¹' N` implies `¬(q₀ ⁻¹' {q₀ z}).Subsingleton`, forcing the positive-width strip branch of `hfib (q₀ z)` with `z = v s` for some `s ∈ Icc 0 L`. Direct and exact.

### 3. Borel detection by separated pairs
- `measurableSet_nontrivialFibres` (`Provider/Paper/NullFibres.lean:38-62`) equips `S` with a compatible metric (`TopologicalSpace.metrizableSpaceMetric S`), defines the closed (hence compact) sets `A n := {z : S × S | q z.1 = q z.2 ∧ 1 / (n + 1 : ℝ) ≤ dist z.1 z.2}`, projects them to compact (hence closed, hence Borel) sets `K n := (fun z ↦ q z.1) '' A n` in T2 `X`, proves `N = ⋃ n, K n`, and concludes `MeasurableSet N` via `MeasurableSet.iUnion`. Exact match to the paper.

### 4. Equality of the lifted path metric with the cover distance
- `projectedPathDistance_eq_dist` (`Provider/Paper/NullFibres.lean:100-147`), instantiated at lines 511–529 with `UniversalCover (p 0)` and the covering homeomorphism `e : D ≃ₜ UniversalCover (p 0)` (via contractibility of the open disk `D`), proves `d x.val y.val = dist (e x) (e y)`.
- Upper bound uses `exists_lt_locally_constant_of_riemannianEDist_lt` and `IsLocalRiemannianIsometry.pathELength_comp`; lower bound lifts each piecewise-`C^1` competitor `c` via `e` and applies `GrassmannianEquidistribution.lift_edist_le_length`. Rigorous and avoids duplicating Cartan–Hadamard machinery.

### 5. Busemann normalization and isometric lines from strip formulas
- `parallelRanges_of_positive_strip` (`Provider/Paper/NullFibres.lean:438-476`) derives directly from the two-time distance formula `d (c s t) (c r u) = √((s - r)^2 + (t - u)^2)` of `stripQuotient` both that `onCover e (c s) _` is an `Isometry` (taking `r = s`) and that `parallelRanges g p d (c s)` is nonsingleton (comparing `s` with `if s = 0 then L else 0` for `L > 0`).
- `Families` (`Provider/Paper/NullFibres.lean:530-535`) carries the `Isometry` witness on its representative `c` and is countable by monotonicity from `externalGRCountable`.
- `exists_busemann_zero` (`Provider/Paper/NullFibres.lean:150-202`) proves existence of `s : ℝ` with `Tendsto (fun t ↦ dist (b s) (c t) - t) atTop (𝓝 0)` for any continuous `b` synchronously bounded from an isometric `c` via `tendsto_atTop_ciInf`, 1-Lipschitzness of `β`, `β (c t) = -t`, bounds `-t - C ≤ β (b t) ≤ -t + C`, and `intermediate_value_Icc'` on `[-(C + 1), C + 1]`.
- Shifting `b'` by `s` puts it in `sectionLines g p d c = a '' Icc 0 L` (`externalGRStrip`); the strip two-time distance formula makes `t ↦ A (⟨r, hrT⟩, t)` an `Isometry`; `exists_line_phase` (`Provider/Paper/NullFibres.lean:285-308`) recovers `b u = a r (t ± u)` algebraically without constructing a global exponential inverse. Clean and completely sound.

### 6. Countable projected strip families and countable fibre sections
- `stripParam_properties` (`Provider/Paper/NullFibres.lean:311-339`) deduces `Continuous` (2-Lipschitz) and `Function.Injective` for `A : Icc 0 L × ℝ → Y` from the Euclidean two-time distance formula.
- `measurableSet_stripDirections` (`Provider/Paper/NullFibres.lean:228-262`) proves `stripDirections g pc ac` is `F_σ` (hence Borel measurable) by intersecting the closed graph `E` with compact time windows `B n` (`Icc (-n) n` times compact `S`, `Icc 0 L`, `Bool`) and projecting onto `S`.
- `countable_stripDirections` (`Provider/Paper/NullFibres.lean:267-282`) proves each fibre section `stripDirections g pc ac ∩ (baseProjection g) ⁻¹' {x}` is countable: `hp.countable_fiber x` (covering fibre countability) and injectivity of `ac` make the index set `J = (ac ⁻¹' (pc ⁻¹' {x})) ×ˢ univ` countable, and `unitVector_eq_of_baseCurve_eq` (via `Library.Jacobi.flow_is_velocity g z 0`) shows each index determines at most one unit vector in `S`.

### 7. Liouville mixture and pushforward steps
- `liouville_null_of_countable_sections` (`Provider/Paper/NullFibres.lean:79-95`) unfolds `m₀ = (liouville g : Measure S)` definitionally to `Measure.bind (g.areaProbability : Measure M) (fun x ↦ (g.angular x : Measure S))` (verified against `Frozen/Geometry/Liouville.lean`, `GrassmannianPorted/Paper/Definitions/Measures/Liouville.lean`, and `GrassmannianPorted/MeasureTheory/Measure/Mixture.lean`).
- On each fibre `x : M`, `(g.angular x : Measure S) A = AddCircle.haarAddCircle (v ⁻¹' A)` where `v = UnitTangent.framedDirection e` is continuous, injective (`UnitTangent.framedDirection_injective e`), and lands in `(baseProjection g) ⁻¹' {x}`; countability of the fibre section and atomlessness of `AddCircle.haarAddCircle` (`Countable.measure_zero`) yield `(g.angular x : Measure S) A = 0`.
- `Measure.bind_apply` integrates `0` to give `m₀ A = 0`.
- In `nullFibres` (lines 510, 546), `Measure.map_apply q.continuous.measurable hN` and `measure_mono_null` over the countable union `⋃ F : Families, A F` yield `(m₀).map q N = 0`. Exact match to the declared `liouville g` measure.

### 8. Exact uses of frozen inputs & Lean correspondence
- All 6 statement inputs (`GE-D1-liouville`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-base`, `GE-D4-chi`) and all 3 direct proof inputs (`GE-S6-quotient`, `GE-X-GR-countable`, `GE-X-GR-strip`) are used with exact hypothesis matching and no strengthened or weakened premises.
- `## Lean correspondence` in `blueprint/nodes/GE-S6-null.md` accurately describes the implemented proof route (including `lift_edist_le_length`, strip-formula isometry without global exponential inverse, closed-graph compact time windows, and the `Measure.bind` mixture argument adapted from `GrassmannianEquidistribution.SmoothMetric.integral_liouville`).
- *Minor non-blocking note:* `## Proof` Steps 2–3 in `blueprint/nodes/GE-S6-null.md` retain the earlier sketch prose mentioning exponential diffeomorphism / inverse exponential, whereas the implemented proof uses the shorter strip-formula isometry and closed-graph route accurately summarized in `## Lean correspondence`. No mathematical defect and no action required for acceptance.

## Per-Node Verdict

| Node | Declaration | Verdict | Conditional On |
| --- | --- | --- | --- |
| `GE-S6-null` | `GrassmannianYangyang.nullFibres` | **PASS** (conditional) | `GE-X-GR-countable`, `GE-X-GR-model`, `GE-X-GR-strip` |

## What Was Not Checked

- No Lake build was run and no recursive grep of Mathlib or TauCeti was performed; mechanical Lean, fingerprint, linter, joint-import, and `sorry`-hole checks were reused from `campaign/reviews/special-null-integration-v1.json`.
- The external GR source PDF (`arXiv:1703.07455v2`) was not re-read beyond the owner- and peer-verified quotations in the frozen literature nodes `GE-X-GR-countable`, `GE-X-GR-model`, and `GE-X-GR-strip`.
- The proof body of `GE-S6-quotient` (`Provider/Paper/StripQuotient.lean` and its submodules) was not re-audited here, as it is outside the assigned target `GE-S6-null`.
