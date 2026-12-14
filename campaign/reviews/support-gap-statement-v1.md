# Support · Gap statement v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_b9c7e69d01bf`, Dispatch `ctx_ea8b13a4ec25`, session `orca_session_id:b125e757-3c6c-48e5-a275-ddfdc4aaa073`, terminal `structworker_61ee3802-726f-4610-8024-17309f416b20` (assigning lead coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`). Authored nothing in `support`.

## Per-node verdicts

- `GE-S3-gap` (`GrassmannianYangyang.gapIdentity`): **PASS**
- `GE-S3-sign` (`GrassmannianYangyang.derivativeSign`): **PASS**
- `GE-S3-J` (`GrassmannianYangyang.positiveJacobi`): **PASS**
- `GE-S3-regular` (`GrassmannianYangyang.regular`): **PASS**

## Candidate receipt

```
commit bf8634a6e6d34afa3b0d23ff2e9e64e00da0ec12
sha256 2bf17230266f4dea8a227610c44f324efa5542bae0bc2cdd5bd939f05f2eb533  blueprint/nodes/GE-S3-gap.md
sha256 2a52da15b38c46e074bad8cc15c91da4686b08a69202555185c3e36adcc62cd8  blueprint/nodes/GE-S3-sign.md
sha256 aeafe2d7ccdf4f4c57bf7df55e651261de688b90097c745055c67695c5e31bbb  blueprint/nodes/GE-S3-J.md
sha256 ef20b283e575479ef74083fe2119f298c5d788e75a198905ad2b42dd5b7c6be0  blueprint/nodes/GE-S3-regular.md
sha256 fb543bba158fc9f5a561d8973a2b9b435f7253d0ad17b3a05e1ce8393600b40a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GapIdentity.lean
sha256 3e5ca9c8f05a49f77a60ad1b46503d49d3c2c13369919485cc4c864d27b6f9a3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DerivativeSign.lean
sha256 fa98427874ff25bd9678091dfe5545d2894b18095aa391ed30d7d47f6ab1b10c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobi.lean
sha256 d3de6df90eb486cab4807b44ec4e9edc6c70dc8e14b7513c5cc8a8cbdad7043e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean
(computed by: campaign_ops.py receipt-hashes --commit bf8634a6e6d34afa3b0d23ff2e9e64e00da0ec12 blueprint/nodes/GE-S3-gap.md blueprint/nodes/GE-S3-sign.md blueprint/nodes/GE-S3-J.md blueprint/nodes/GE-S3-regular.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GapIdentity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DerivativeSign.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobi.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean)
```

Working-tree blobs of all eight candidate files matched `bf8634a6e6d34afa3b0d23ff2e9e64e00da0ec12` (`git diff bf8634a6e6d34afa3b0d23ff2e9e64e00da0ec12 -- ...` was empty prior to appending the four Review log lines).

Validated print logs (generated sequentially via `check_blueprint.py --root ../blueprint --review <ID>` from `formalization_Yangyang`, one Lean process at a time, and validated via `check_blueprint.py --root blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/support-GE-S3-gap-review.log: 8596 bytes uncompressed, sha256 d6f75df07e91b74b9ee25a84ec38a2d217d040c88bfddf7313b225fa7122af34; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/support-GE-S3-sign-review.log: 6836 bytes uncompressed, sha256 10edd8d3ca0002fac6615f1d4a3eaf1c5854ed89b9dd3e03bb9ddc99726fcfb2; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/support-GE-S3-J-review.log: 6253 bytes uncompressed, sha256 593487951ab752f42dfc555a915acc0ffdb8ca645b9b2dcdcad5ea0f7f78e997; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/support-GE-S3-regular-review.log: 5245 bytes uncompressed, sha256 4a333fa7608fe57dc40c2e37f1691bc0aeb83b40c66c1ec18de26378e0018002; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-S3-gap (`GrassmannianYangyang.gapIdentity`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-S3-gap-review.log` (0 elisions) against `blueprint/nodes/GE-S3-gap.md`, source passages (`overleaf/sections/03-conjugate-points.tex:3, 24-44`, `paper/sections/03-conjugate-points.tex:22-48`), statement inputs (`GE-D2-mode`, `GE-D1-admissible`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-liouville`, `GE-D1-base`, `GE-D1-area`, `GE-D1-normal`), library definitions (`Transport.lean`, `Functional.lean`, `Projection.lean`, `Vertical.lean`), and consumer `GE-S3-sign` (`DerivativeSign.lean`).

- **Surface, orientation, and reconstruction `recOn`.** Quantifies over a closed connected smooth oriented surface `(M, g, o)` (`Fact (finrank ℝ B = 2)`, `IsManifold 𝓘(ℝ, B) ∞ M`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, `ConnectedSpace M`, `o : Orientation 𝓘(ℝ, B) M (Fin 2)`), matching the oriented branch of Lemma 3.1. The distribution reconstruction `recOn F W` asserts `∃ u : D, IsDistribution o u`, convergence of `pairing (liouville g) f + ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f)` to `u f` on every `SmoothTest o f` (matching $F = 1 + 2\sum_{k\ge 1}\mu_k$ under the transposed bilinear pairing `dualMode` with $e^{+i(k+1)\theta}$), and `RepresentsOn o (liouville g) u F W` (smoothness on `W` and pairing equality on tests with `tsupport f ⊆ W`).
- **Product gap, finite vs. normalized area, and support gap excluding cotangent poles.** Takes open `U ⊆ M`, open `J ⊆ ℝ`, compact `K ⊆ J`, continuous local unit section `e : M → S` on `U` (`(e x).val.proj = x`), `r x t := turn o (t : Θ) (e x)`, open `W := r '' (U ×ˢ J)` disjoint from closed `μ.toMeasure.support`, `recOn F W`, and measurable `κ : M → ProbabilityMeasure ℝ` disintegrating `μ` over `U` against normalized area `(areaProbability g).toMeasure` on all `f : C(S, ℝ)` (which determines the Borel disintegration on compact metrizable `S`). Because `area g` and `areaProbability g` are mutually absolutely continuous (nonempty connected compact surface has positive finite area), the `∀ᵐ x ∂(area g).toMeasure` quantifier has the same null sets as normalized area. Since `r x φ` is $2\pi$-periodic in `φ`, disjointness of `W` from `μ.toMeasure.support` forces `(κ x).toMeasure (⋃ k : ℤ, (· + 2*π*k) '' J) = 0` for a.e. `x ∈ U`; thus for every `θ ∈ K ⊆ J`, `(θ - φ)/2` stays uniformly bounded away from `πℤ` for `(κ x)`-a.e. `φ`, excluding the poles of `Real.cot ((θ - φ)/2)` and the zeros of `Real.sin ((θ - φ)/2)^2` off a `(κ x)`-null set.
- **Common exceptional base set and sign/constant check.** A single `∀ᵐ x ∂(area g).toMeasure` binds `x ∈ U → (κ x).toMeasure J = 0 ∧ ∀ θ ∈ K, ...`, discarding one common exceptional base set for the gap mass and both identities simultaneously across all `θ ∈ K`. Using positive rotation `rotate o t` (`Vertical.lean:48`), $\frac{d}{d\theta}(i\cot\frac{\theta-\phi}{2}) = -\frac{i}{2}\csc^2\frac{\theta-\phi}{2}$, matching both `F (turn o θ (e x)) = Complex.I * (↑(∫ φ, Real.cot ((θ-φ)/2) ∂(κ x).toMeasure) : ℂ)` and `verticalDerivative o F (turn o θ (e x)) = -Complex.I/2 * (↑(∫ φ, (Real.sin ((θ-φ)/2)^2)⁻¹ ∂(κ x).toMeasure) : ℂ)`.
- **Totalization warnings (`invZero`, `divByZero`).** `divByZero` occurs only for division by the nonzero constant `2`; `invZero` occurs only for `(Real.sin ((θ - φ)/2)^2)⁻¹`, whose denominator is uniformly bounded away from `0` on the complement of `J + 2πℤ`, hence on a full `(κ x)`-measure set. Both are intended.
- **Consumer fit.** Shares the exact `recOn`, `r`, `W`, and disintegration hypotheses with consumer `GE-S3-sign` (`DerivativeSign.lean`).

No defects found.

### GE-S3-sign (`GrassmannianYangyang.derivativeSign`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-S3-sign-review.log` (0 elisions) against `blueprint/nodes/GE-S3-sign.md`, source passages (`overleaf/sections/03-conjugate-points.tex:3`, `paper/sections/03-conjugate-points.tex:40-50`), statement inputs (`GE-D2-mode`, `GE-D1-admissible`, `GE-D2-index`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-liouville`, `GE-D1-base`, `GE-D1-area`, `GE-D1-normal`), and consumer `GE-S3-J` (`PositiveJacobi.lean`).

- **Hypotheses and conclusion.** Takes the exact same closed connected oriented surface, `μ ∈ admissible g`, product gap `U ×ˢ J`, `W`, `Disjoint W μ.toMeasure.support`, `recOn F W`, and normalized-area disintegration hypotheses as `GE-S3-gap`, and concludes pointwise for every `x ∈ U` and every `θ ∈ J` (with no exceptional set) that `(verticalDerivative o F (turn o θ (e x))).im ≤ -1/2`. This follows from `GE-S3-gap` (since $\csc^2 \ge 1$ and `κ x` is a probability measure) together with continuity of `verticalDerivative o F` on open `W`, continuity of `e` on `U`, and open-positivity of `area g`. Matches `eq:gap` and `paper/sections/03-conjugate-points.tex:40-50`.
- **Totalization warning (`divByZero`).** Occurs only for `-1 / 2` (division by nonzero constant `2`); intended.
- **Minor non-blocking observation.** `NormalIndex` (`GE-D2-index`) is imported and listed in `statement_inputs` without appearing in the elaborated type; this is benign and passes `--review`.
- **Consumer fit.** Supplies the pointwise bound `1/2 ≤ -(verticalDerivative o F (geodesicFlow g t z)).im` along any orbit covered by smooth product gaps disjoint from `supp μ` in `GE-S3-J`.

No defects found.

### GE-S3-J (`GrassmannianYangyang.positiveJacobi`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-S3-J-review.log` (0 elisions) against `blueprint/nodes/GE-S3-J.md`, source passages (`overleaf/sections/03-conjugate-points.tex:3`, `paper/sections/03-conjugate-points.tex:52-61`), statement inputs (`GE-D2-index`, `GE-D1-admissible`, `GE-D2-mode`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-liouville`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-jacobi`), proof inputs (`GE-S3-sign`, `GE-L2.5`, `GE-L2.4`), and frozen consumer `GE-L3.1` (`SupportInclusion.lean`).

- **Hypotheses and shared witness.** On a closed connected oriented smooth surface `(M, g, o)`, assumes `μ ∈ admissible g`, `z : S` with `HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))` and `z ∉ μ.toMeasure.support`, an open neighborhood `W` containing the full orbit `∀ t : ℝ, geodesicFlow g t z ∈ W`, and `recOn F W` (identical to `GE-S3-regular`, `GE-S3-gap`, `GE-S3-sign`). Flow-invariance of `μ` ensures the full orbit avoids `μ.toMeasure.support`, and `recOn F W` together with `μ ∈ admissible g` ensures `flowDerivative F = 0` on `W`.
- **Global Jacobi solution for all real times.** Sets `j : ℝ → ℝ := fun t ↦ -(verticalDerivative o F (geodesicFlow g t z)).im` (matching $j(t) = -dh_{\varphi_t^g z}(V)$ with $h = \operatorname{Im} F$) and concludes `ContDiff ℝ ∞ j` (true since `F` is $C^\infty$ on `W` and the geodesic flow is $C^\infty$) and `∀ t : ℝ, 1/2 ≤ j t ∧ deriv (deriv j) t + g.scalarCurvature (baseProjection g (geodesicFlow g t z))/2 * j t = 0`. Since $K_g = \mathrm{scalarCurvature}/2$ on a 2-dimensional surface, this matches $j''(t) + K_g(\gamma_z(t)) j(t) = 0$ and $j(t) \ge 1/2$ for all $t \in \mathbb{R}$, and feeds directly into `GE-L2.4` (`positiveJacobiSolutions`) to contradict `HasConjugatePoints` in `GE-L3.1`.
- **Totalization warning (`divByZero`).** Occurs only for `1 / 2` and `scalarCurvature (...) / 2` (division by nonzero constant `2`); intended.
- **Minor non-blocking observations.** (1) `GE-S3-J`'s prose mentions the final contradiction ("an impossibility"), while `positiveJacobi` exposes the explicit global smooth Jacobi solution $j(t) \ge 1/2$ for all $t \in \mathbb{R}$ and leaves the 2-line contradiction via `GE-L2.4` (`positiveJacobiSolutions`) to consumer `GE-L3.1` (together with `GE-S3-regular` to supply `(W, F)`). (2) `NormalIndex` (`GE-D2-index`) is imported and listed in `statement_inputs` without appearing in the elaborated type; benign and passes `--review`.

No defects found.

### GE-S3-regular (`GrassmannianYangyang.regular`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-S3-regular-review.log` (0 elisions) against `blueprint/nodes/GE-S3-regular.md`, source passages (`overleaf/sections/03-conjugate-points.tex:3, 10-62`, `paper/sections/03-conjugate-points.tex:14-20`), statement inputs (`GE-D1-admissible`, `GE-D2-mode`, `GE-D2-index`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-liouville`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-jacobi`), and consumers `GE-S3-sign` and `GE-S3-J`.

- **Hypotheses and invariant representative.** On a closed connected oriented smooth surface `(M, g, o)`, assumes `μ ∈ admissible g`, `z : S` with `HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))`, and `z ∉ μ.toMeasure.support`. Concludes `∃ (W : Set S) (F : S → ℂ), IsOpen W ∧ (∀ t : ℝ, geodesicFlow g t z ∈ W) ∧ Disjoint W μ.toMeasure.support ∧ recOn F W ∧ ∀ w : S, w ∈ W → flowDerivative F w = 0`.
- **Faithfulness and consumer fit.** Matches `paper/sections/03-conjugate-points.tex:15-20` and `GE-S3-regular.md` verbatim: the open neighborhood `W` contains the entire orbit for all $t \in \mathbb{R}$, is disjoint from closed `μ.toMeasure.support`, carries a smooth representative `F` of $1 + 2\sum_{k \ge 1} \mu_k$ (`recOn F W`), and satisfies $XF = 0$ pointwise on `W` (`flowDerivative F w = 0`). Directly supplies `(W, F)` to `GE-S3-J` and local product gaps to `GE-S3-sign`.
- **Totalization warnings.** None reported by `--review`.
- **Minor non-blocking observation.** `NormalIndex` (`GE-D2-index`) is imported and listed in `statement_inputs` without appearing in the elaborated type; benign and passes `--review`.

No defects found.

## What was not checked

- Proofs, provider implementations, and axiom closures were not checked (scope is `statement` before the freeze; all four frozen targets currently hold `by sorry`).
- No full Lake build, parallel build, `lake update`, `cache get`, or edits under `formalization/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
