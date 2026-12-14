# Analytic · GE-S3-realize v1 — acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default (role `reviewer`, stage `acceptance`, pool index `none`). Task `task_b810068c0bce`, Dispatch `ctx_2c16be61d49f`, session `orca_session_id:86decc2c-0b80-4403-b5d3-eab7f1bb5db7`, terminal `structworker_8c168818-1b5d-4639-8472-bfbbde98b508`. Authors of package `analytic` recorded in launches: `codex` (`codex/gpt-6.3-astra`); this reviewer authored nothing in it.

## Per-node verdict

- `GE-S3-realize` (`GrassmannianYangyang.positivePart`, interface version 1, fingerprint `n1:000000009cf83d0a`): **PASS** (scope: `acceptance`; **conditional on external stubs** `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-swCriterion`, `GE-X-swOperator` — proved modulo cited results frozen as `by sorry`, never complete or audited while any remains).

## Candidate and manifest receipt

Candidate commit: `aee0e37613775f556244b1560532659b3dde7781` (on `formalize-thm11`). All 17 committed file hashes recorded in `campaign/reviews/lead-3-realize-integration.json` plus the manifest itself were independently verified against `aee0e37613775f556244b1560532659b3dde7781`:

```
commit aee0e37613775f556244b1560532659b3dde7781
sha256 8d2c3c67383e81dd6b464893bb98f5ed082e97e3e3db2141514aef092e35ef5a  campaign/reviews/lead-3-realize-integration.json
sha256 14d1f2c708de2ae67eb5fd3876c172730f7d24494a734978dd2fd7af4d172418  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositivePart.lean
sha256 fb16d46dcb4d5ea356ec737c642acb442a005e632af3f5bc0cb83aecfb8c5187  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositivePart.lean
sha256 70677b7216f4a2aa06d15e703fba41bd019e5c38c347fb61d217d25bf7a5f10c  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/FlowInvariance.lean
sha256 8f331f466e3f649bf84c531dc66e648c835782576047f933d98da6019854a049  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/Density.lean
sha256 7a03a13cabb3f1c323703e46f72f1d6816b293c4cbf5bd79a8cb801b1b227f1b  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/Multiplier.lean
sha256 2ddce1f22532e2ed5afb2aba20264233f4596f89eee3c8c602d061d6fedf2ddf  blueprint/nodes/GE-S3-realize.md
sha256 e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2  formalization_Yangyang/GrassmannianYangyang.lean
sha256 dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
sha256 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3  formalization_Yangyang/lakefile.toml
sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
sha256 75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3  formalization.json
sha256 4f6f71634740e742b1228597f1c765a6ca66661dedb8f8544803e945e57decea  campaign/reviews/analytic-wavefront-statement-v1.md
sha256 d96839619d316fdc66b053f6dfd14d71e9c7e1170939b75bc04d832ece505935  campaign/reviews/analytic-realize-expansion-v1.md
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
sha256 4b6d9871d1e377a5a0d2bc884969ab3df0e95937629413a756e3f9c94e724b43  formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/PositiveSeries.lean
sha256 d0af9191d4fdaac7a3beccb0f54bda5d241a9744450625ead905417bf9cbe0a2  formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Admissible.lean
(computed by: campaign_ops.py receipt-hashes --commit aee0e37613775f556244b1560532659b3dde7781 campaign/reviews/lead-3-realize-integration.json formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositivePart.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositivePart.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/FlowInvariance.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/Density.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/Multiplier.lean blueprint/nodes/GE-S3-realize.md formalization_Yangyang/GrassmannianYangyang.lean formalization_Yangyang/lean-toolchain formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json formalization.json campaign/reviews/analytic-wavefront-statement-v1.md campaign/reviews/analytic-realize-expansion-v1.md paper/sections/02-preliminaries.tex paper/sections/03-conjugate-points.tex formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/PositiveSeries.lean formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Admissible.lean)
```

Working-tree blobs for `blueprint/nodes/GE-S3-realize.md`, `Frozen/Paper/PositivePart.lean`, `Provider/Paper/PositivePart.lean`, and `campaign/reviews/lead-3-realize-integration.json` matched `aee0e37613775f556244b1560532659b3dde7781` (`git diff` empty) prior to appending the Review log verdict line.

## Integration manifest and chronology check

- **Scoped integration manifest** (`campaign/reviews/lead-3-realize-integration.json`, `campaign-integration-manifest/v2`, verdict `PASS`): 15 checks `PASS` (`status`, `node-gates`, `lean`, `fingerprints`, `importers`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`) and 2 `SKIP` (`integration-baseline`, `consumer-uses`). Live fingerprint `n1:000000009cf83d0a` matches the recorded fingerprint, `lean` reports `proved`, and `holes` reports `0` hits outside frozen stubs.
- **Git chronology (`git log --stat aee0e37613775f556244b1560532659b3dde7781`)**:
  - Statement candidate prepared at `9eb5c7b3b`, independent statement review passed at `b63d19f4b`, node frozen at `eb42b1a54df8a0060ffcbd0315c911bce435086c`.
  - Expansion committed at `0dcf06a48`, independent expansion review passed at `fb511ec22`.
  - Provider `Provider/Paper/PositivePart.lean` added at `b5833bd6e` (after freeze and expansion review), and `Frozen/Paper/PositivePart.lean` linked to `Provider.positivePart` at `8aaf4b555`.
  - The three transitive helper modules under `Provider/Paper/StrictPositive/` (`Density.lean`, `FlowInvariance.lean`, `Multiplier.lean`) were added at `44eb44539` (for already-accepted `GE-S3-positive`, also after `eb42b1a54df8a0060ffcbd0315c911bce435086c`) and refined at `b1e841760`.
- **Package-internal children**: None; every statement input and proof input of `GE-S3-realize` is already `audited`, `accepted`, or a statement-reviewed `statement-frozen` external stub.

## Prior review name-resolution check (`check-names`)

Ran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/analytic-wavefront-statement-v1.md ../campaign/reviews/analytic-realize-expansion-v1.md` from `formalization_Yangyang/`:

```
OK ../campaign/reviews/analytic-wavefront-statement-v1.md: 8 name(s) resolved, 0 unresolved
FAIL ../campaign/reviews/analytic-realize-expansion-v1.md: 3 of 21 name(s) unresolved: Polar.direction_add_congr (line 61); Polar.direction_polarAngle (line 62); lawOn (line 66)
FAIL check-names: 2 file(s), 28 distinct name(s), 25 found in sources, 0 by Lean probe, 3 unresolved
```

Accounting for the 3 unresolved entries in `campaign/reviews/analytic-realize-expansion-v1.md` (non-blocking documentation notes; none affect `GE-S3-realize` or its provider):
1. `Polar.direction_add_congr` (line 61) and `Polar.direction_polarAngle` (line 62): imprecise namespace qualification using the filename `Polar.lean`; the actual declarations in `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Polar.lean` live in namespace `GrassmannianEquidistribution.Surface` (`GrassmannianEquidistribution.Surface.direction_add_congr` at line 99 and `GrassmannianEquidistribution.Surface.direction_polarAngle` at line 87). Moreover, `Provider/Paper/PositivePart.lean` does not call either theorem directly — it uses the chart rotation API (`AngularFrame.zeroDirection`, `AngularFrame.from_zeroDirection`, `turn`, `angleCharacter_turn`, `angleCharacter_from_turn`, `dualMode_turn`, `map_turn_haar`).
2. `lawOn` (line 66): refers to the local `let`-binding inside `Frozen/Paper/PositivePart.lean:64` and `Frozen/Paper/AnalyticBound.lean:59`, not a top-level Lean declaration.
3. Also noted from the tool log: the fallback Lean probe exited with an unrelated import error in `ReportNames.lean` (`import TauCeti.Analysis.Calculus.TangentCon`), so the 3 names above were confirmed directly against the candidate sources rather than by Lean probe.

## Finding-by-finding mathematical and code review

### 1. Source fidelity and frozen statement — PASS
- Checked against `paper/sections/02-preliminaries.tex:106-134` (`eq:disintegration`, `eq:positive-modes`, `eq:herglotz`) and `paper/sections/03-conjugate-points.tex:167-170` (`prop:analytic` proof opening).
- `Frozen/Paper/PositivePart.lean` (`GrassmannianYangyang.positivePart`) states that for every `μ ∈ admissible g` on a closed connected oriented real-analytic surface `(M, g, o, ha)`, there exists `u : (UnitSphere g → ℂ) → ℂ` satisfying:
  - `Part μ u`: `IsDistribution o u` and `∑_{k=0}^{n-1} ∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure → u f` for every `SmoothTest o f` (undoubled strictly positive series `u = (F - 1)/2 = ∑_{k≥1} μ_k`, with no constant term and no factor of `2`).
  - `Expansion u (some 1)`: `IsDistribution o u`, `WeakFirstIntegral o u`, and for every `c : AngularFrame o ω`, measurable `a : ℕ → M → ℂ` with `C ≤ 1` and `area g`-a.e. simultaneous bound `‖a n x‖ ≤ C` on every compact `K ⊆ c.U`, converging in the chart pairing against `(liouville g).toMeasure` with positive phase `Complex.exp (Complex.I * ((k + 1 : ℝ) * angleCoord L (c.chart L z)))`.
  - `Pos u`: characteristic inclusion `ξ(X) = 0`, positivity `ξ(V) > 0`, and transported positivity `ξ_t(V) > 0` for all `t : ℝ` and target frames `d : AngularFrame o ω` on true chart distributions.
  - Local analyticity `RegularOn u V f` around every direction `z` admitting a smooth compactly supported `b : ℝ → ℝ` with `normalIndex g z b < 0`.

### 2. Positive-mode normalization and weak transport (`undoubled_part`, lines 229–260) — PASS
- Applies `GrassmannianYangyang.positiveModes g o` (`GE-L2.6`) to `h : μ ∈ admissible g` to obtain `Low (pairing μ.toMeasure)` and then `F : D` with `IsDistribution o F`, `WeakFirstIntegral o F`, and the doubled Herglotz series `pairing m f + 2 * ∑_{k<n} ∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure → F f`.
- Sets `u f := (1 / 2 : ℂ) * (F f - pairing m f)`.
- `IsDistribution o u` follows cleanly from `(hF.sub (pairing_distribution m)).const_mul _`.
- **Half-factor verification**: Subtracting `pairing m f` and multiplying by `(1 / 2 : ℂ)` cancels both the constant term and the factor of `2` in `Series` (`ring` at line 260), yielding the exact undoubled positive series `Part μ u` matching `F = 1 + 2u` (`eq:herglotz`).
- **Weak transport of `liouville g`**: Applies `g.liouville_admissible_oriented (GrassmannianYangyang.externalLiouville B M) o` (`GE-X-liouville`) to obtain flow invariance `hmAdm.flowInvariant t`, then `integral_flowDerivative_zero` (`Generator.lean:72`, which differentiates under the integral on compact `UnitSphere g`) to get `pairing m (flowDerivative f) = 0`. Combining with `hflow f hf` gives `u (flowDerivative f) = (1 / 2) * (0 - 0) = 0`, i.e., `WeakFirstIntegral o u`.

### 3. Complex disintegration pairing and a.e. fibre support (`kernelMode_pairing`, lines 103–164) — PASS
- Applies `GrassmannianYangyang.disintegrationAdmissible g h` (`GE-S2-disint`, with `Nonempty M` witnessed from `μ.nonempty`) to obtain a Markov kernel `κ : Kernel M (UnitSphere g)` with `(areaProbability g : Measure M).bind κ = μ` and `∀ᵐ x ∂(area g), ∀ᵐ z ∂κ x, baseProjection g z = x`.
- Defines `kernelMode g o κ k z := ∫ w, angleCharacter o k (w, z) ∂κ (baseProjection g z)`, proves `‖kernelMode g o κ k z‖ ≤ 1` pointwise (`kernelMode_bound`, lines 70–76) and `Measurable (kernelMode g o κ k)` (`kernelMode_measurable`, lines 79–87).
- Uses `Measure.integral_bind` (`TauCeti.MeasureTheory.Integral.Bind`) on both `areaProb.bind κ` and `areaProb.bind (fun x ↦ (g.angular x : Measure S))` after proving `Integrable` on compact `UnitSphere g` for continuous `f : S → ℂ`, handling complex-valued integrands directly without losing generality.
- Converts the `areaProbability g`-a.e. fibre identity to `area g`-a.e. via `g.areaProbability_ae`.

### 4. Frame-independent Haar rotation calculation and phase sign (`kernelMode_pairing` lines 143–164 & `kernelMode_chart` lines 171–225) — PASS
- Over each base point `x`, fixes an arbitrary reference unit vector `z : S` with `z.val.proj = x` and rewrites `g.angular x` as `(𝕙).map (fun t ↦ turn o t z)` via `map_turn_haar o z`.
- For `κ x`-a.e. `w` with `baseProjection g w = x`, `exists_turn o hw` writes `w = turn o t z`. Then `dualMode_turn` gives `dualMode o k f (turn o t z) = AddCircle.fourier (-k) t * dualMode o k f z` and `angleCharacter_from_turn` gives `angleCharacter o k (turn o t z, z) = AddCircle.fourier (-k) t`. Integrating over `w` against `κ x` yields `kernelMode g o κ k z * dualMode o k f z`.
- Expanding `dualMode o k f z = ∫ t, AddCircle.fourier k t * f (turn o t z) ∂𝕙` and applying `kernelMode_turn` (`kernelMode g o κ k (turn o t z) = AddCircle.fourier k t * kernelMode g o κ k z`, from `angleCharacter_turn`) identifies `∫ w, dualMode o k f w ∂κ x` with `∫ z', kernelMode g o κ k z' * f z' ∂(g.angular x)`.
- **Phase sign verification in charts (`kernelMode_chart`)**: For `c : AngularFrame o ω`, defines `zero := c.U.piecewise (c.zeroDirection L ∘ readBase) (fun _ ↦ c.zeroDirection L 0)` (which handles charts whose angular branch `(c.δ - π/2, c.δ + π/2)` excludes angle `0` by rotating `-c.δ` from the branch center) and `a n := c.U.indicator (kernelMode g o κ ((n : ℤ) + 1) ∘ zero)`. For `x ∈ c.U`, `a n x = ∫ w, exp(-i(n+1)φ(w)) d(κ x)(w)` (exact negative Fourier phase of `eq:disintegration`). For `z ∈ c.source`, `c.from_zeroDirection L` gives `turn o (angleCoord L (c.chart L z)) (zero (baseProjection g z)) = z`, so `kernelMode_turn` recovers `a n (baseProjection g z) * Complex.exp (Complex.I * ((n + 1 : ℝ) * angleCoord L (c.chart L z)))` (exact positive phase `+i(k+1)θ` of `Expansion`). For `z ∉ c.source`, `tsupport f ⊆ c.source` implies `f z = 0` (`PositivePart.lean:324-327`).

### 5. Pointwise coefficient bound `1` and analytic conclusions via `GE-L3.3` (`positivePart`, lines 263–335) — PASS
- `kernelMode_chart` proves `∀ n x, ‖a n x‖ ≤ 1` pointwise everywhere on `M` (from `kernelMode_bound` on `c.U` and `0 ≤ 1` off `c.U`), giving `C = 1` for both `Expansion u (some 1)` and `Expansion u none`.
- Applies `GrassmannianYangyang.analyticBound g o ha u` (`GE-L3.3`) to `Expansion u none` to obtain both `Pos u` and local real-analyticity `RegularOn u V f` near every direction `z` admitting a smooth compactly supported negative-index test `b`.

### 6. External stubs (`conditional_on`) — PASS (conditional)
All five listed external stubs were verified directly in `blueprint/nodes/GE-X-*.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/External*.lean`:
1. `GE-X-blpExpansion` (`GrassmannianYangyang.externalModeExpansion`, `ExternalModeExpansion.lean`): `external: true`, `status: statement-frozen`, `by sorry`; faithfully formalizes BLP §2.1.2 after (2.5) p. 8 (reached via `GE-L2.6`).
2. `GE-X-blpSmoothProjection` (`GrassmannianYangyang.externalSmoothProjection`, `ExternalSmoothProjection.lean`): `external: true`, `status: statement-frozen`, `by sorry`; faithfully formalizes BLP §2.1.2 (2.4)–(2.5) p. 8 (reached via `GE-L2.6`).
3. `GE-X-liouville` (`GrassmannianYangyang.externalLiouville`, `ExternalLiouville.lean`): `external: true`, `status: statement-frozen`, `by sorry`; faithfully formalizes PSU §3.6 pp. 85–87 (directly invoked in `Provider/Paper/PositivePart.lean:248`).
4. `GE-X-swCriterion` (`GrassmannianYangyang.externalWaveCriterion`, `ExternalWaveCriterion.lean`): `external: true`, `status: statement-frozen`, `by sorry`; faithfully formalizes Strohmaier–Witten arXiv 2302.02709v2 Prop. B.1–B.2 pp. 32–33 (reached via `GE-L3.3`).
5. `GE-X-swOperator` (`GrassmannianYangyang.externalWaveOperator`, `ExternalWaveOperator.lean`): `external: true`, `status: statement-frozen`, `by sorry`; faithfully formalizes Strohmaier–Witten Appendix C pp. 34–35 (reached via `GE-L3.3`).

No other `sorry`, `admit`, or custom `axiom` appears in `GE-S3-realize` or its provider.

### 7. Code quality and API — PASS
- `Provider/Paper/PositivePart.lean` is 337 lines, well-structured into `KernelModes`, `FrameModes`, `undoubled_part`, and `positivePart`, with `0` linter findings or warnings in `lead-3-realize-integration.json`.
- The quality notes in `lead-3-realize-integration.json` (`Frozen/Paper/PositivePart.lean:58:1 [linter.style.longLine]` on a frozen file, and `Provider/Paper/StrictPositive/FlowInvariance.lean` at 1367 lines belonging to already-accepted `GE-S3-positive`) do not indicate any defect in `GE-S3-realize`.

## What was not checked

- Mechanical integration checks (`check_blueprint.py --lean`, `quality_report.py`, `joint-import`, `holes`, `config-pins`) were reused from the verified scoped integration manifest `campaign/reviews/lead-3-realize-integration.json` rather than rerun.
- No full Lake build or milestone remote axiom audit (`remote_verify.py`) was run; those belong to milestone verification.
- Proof bodies of already-accepted upstream nodes (`GE-L2.6`, `GE-L3.3`, `GE-S2-disint`, `GE-S3-positive`) were not re-audited.
