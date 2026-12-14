# Analytic · Wavefront & Rigidity statements v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_82ef1200991d`, Dispatch `ctx_ad524123e1b0`, session `orca_session_id:5eaee4e9-66c1-445f-80f9-1552c311b44c`, terminal `structworker_ade565e7-8039-4731-8b66-cca5aacd6de5`. Authors of package `analytic` recorded in launches: `codex / gpt-6.3-astra`; this reviewer authored nothing in it.

## Per-node verdicts

- `GE-S3-cut` (`GrassmannianYangyang.angularCutoffs`): **PASS**
- `GE-S3-cone` (`GrassmannianYangyang.cone`): **PASS**
- `GE-S3-positive` (`GrassmannianYangyang.strictPositive`): **PASS**
- `GE-S3-clear` (`GrassmannianYangyang.clear`): **PASS**
- `GE-L3.3` (`GrassmannianYangyang.analyticBound`): **PASS**
- `GE-S3-realize` (`GrassmannianYangyang.positivePart`): **PASS**
- `GE-S3-saturate` (`GrassmannianYangyang.saturation`): **PASS**
- `GE-S3-continue` (`GrassmannianYangyang.continuation`): **PASS**

## Candidate receipt

```
commit 9eb5c7b3bfacee9c704822819e3acb6a9ad161fc
sha256 9db13b713b7a2a1886b2bcd087bc7ac82bb26c4a7cf169139eb2c0f8421c25f2  blueprint/nodes/GE-S3-cut.md
sha256 6fdba3543f457def8b234bc017f2767dcbf82bf633d3bf8fca6733b82612f6e3  blueprint/nodes/GE-S3-cone.md
sha256 a06dfa7c9ff08e3a53c9508be11013e57b6d961a0c06daaedd067986b5a43236  blueprint/nodes/GE-S3-positive.md
sha256 e59c5b2fbee82122d0170eab76f909628fe40822d9fccd151a4fe7872d18404c  blueprint/nodes/GE-S3-clear.md
sha256 a29b1000e8f4c3367fa7ebba27edcd767b7a549fba43d7850bad4a8de7a233b8  blueprint/nodes/GE-L3.3.md
sha256 0c3e07bc90f51c835d3e5913018d47107b1230100f9fe29d908260f80dba475f  blueprint/nodes/GE-S3-realize.md
sha256 f3f20ab832b3eb46f5d36c17151a9c3150d76075814015ba26c687a6b38d2a74  blueprint/nodes/GE-S3-saturate.md
sha256 074c550bea2b925f418c27024f62b0a8f20ad1211feb929e797369d59902805c  blueprint/nodes/GE-S3-continue.md
sha256 c2300c8fe6bb5cc405200221d005c034c7f3bc4cb9f5cf0dafd64afa539c5c07  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularCutoffs.lean
sha256 6c095d2c2d96ac51ff0435ebc99dbc36d1f5d1faa6184b2e6b0874aeb8541b9e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Cone.lean
sha256 eccfa96aca9ea1598feb3fd92e49198375cf18028897441206c872d94a759832  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StrictPositive.lean
sha256 7bb74d455fe37d331187969e4165b1c7f6e33c316646eaaee2edbeb8b3203e49  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Clear.lean
sha256 fff2e305cd182c1229e157511a0aea439cef798ea0e8e3c35340e340705e2422  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticBound.lean
sha256 4bd3bd18702cb346f892a1502a5b298970a8be2ce09c67eb12169dce091082a6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositivePart.lean
sha256 91e2f7a614daa9d0867f7e9bf28073f9b8950925b344ede3b73768b8f1dd3866  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Saturation.lean
sha256 4d5e133582b0546c3b399cfd11f6165f75a6cdbaa3bbee9e538b51afa7c4907b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Continuation.lean
(computed by: campaign_ops.py receipt-hashes --commit 9eb5c7b3bfacee9c704822819e3acb6a9ad161fc ...)
```

Working-tree blobs of all 16 files matched `9eb5c7b3bfacee9c704822819e3acb6a9ad161fc` (`git diff` empty) prior to appending verdict lines.

## Validated statement-print logs

Generated sequentially (one Lean process at a time) from the Lake directory (`formalization_Yangyang/`) via `check_blueprint.py --root ../blueprint --review <ID>` and validated via `check_blueprint.py --root blueprint --check-print`:

```
OK formalization_Yangyang/.lake/logs/analytic-GE-S3-cut-review.log: 1515 bytes uncompressed, sha256 64a0da384b86bfff8faab0fde1303fc300be725cad0fb852b510e848b464e0a4; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/analytic-GE-S3-cone-review.log: 12526 bytes uncompressed, sha256 e9a785c3f53fa2ea01fff96d29f439ad25465192d27f67eaa04614dcc58e9579; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/analytic-GE-S3-positive-review.log: 13202 bytes uncompressed, sha256 253622ec1dd42bdae7de52b82dd25326f561f3820ffa3c9e644fcc5b3054eaa3; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/analytic-GE-S3-clear-review.log: 8083 bytes uncompressed, sha256 b85c2a3030c9b759066d4ef4f2674147b6e574a7ad41b6935c0e8970525fc22b; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/analytic-GE-L3.3-review.log: 15614 bytes uncompressed, sha256 82be73f0142d82170b2cfe079aabe9015205e2f0fa8ee386361410daaf1c2b07; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/analytic-GE-S3-realize-review.log: 17335 bytes uncompressed, sha256 a4a87cceb47191f33f25626c21236a80debadd6a093aae8bcd59268320c49ed9; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/analytic-GE-S3-saturate-review.log: 5306 bytes uncompressed, sha256 aa63c0c56c4cdec33bb7bbdbe278c44847e8ca4760a5e5c3a0ea14e3e95cd1b4; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/analytic-GE-S3-continue-review.log: 8991 bytes uncompressed, sha256 08acf548a88cace40471e19f14ca3c5043ced8d371824feb1df1844a2f6d7faa; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Source passages

- `paper/sections/03-conjugate-points.tex:88-103` and `overleaf/sections/03-conjugate-points.tex:74-90`: Lemma 3.3 (`lem:analytic`), one-sided analytic wavefront bound (`eq:wavefront`) $\mathrm{WF}_A(u) \subseteq \{(z,\xi) : \xi(X_z)=0, \xi(V_z)>0\}$ and real-analyticity near every direction admitting a negative compactly supported index variation.
- `paper/sections/03-conjugate-points.tex:105-118`: angular cutoffs $\psi_N$ supported in a common compact subinterval, equal to $1$ on a common neighborhood, uniformly bounded through order two, with $\|\psi_N^{(N+2)}\|_\infty \le C(CN)^N$.
- `paper/sections/03-conjugate-points.tex:120-142`: negative cone exclusion (`eq:cutoff`), uniform $C^2$ seminorm bound in $\mathcal{E}'$ and conic Fourier estimate $|\widehat u_N(\xi)| \le C'(C'N)^N(1+|\xi|)^{-N}$ for $\xi_\theta \le -c|\xi|$.
- `paper/sections/03-conjugate-points.tex:144-156`: characteristic inclusion $\xi(X)=0$, inverse-transpose cotangent transport positivity $j(t)=\xi_t(V)>0$, and local analyticity over directions with a negative compactly supported index variation.
- `paper/sections/03-conjugate-points.tex:159-199`, `overleaf/sections/03-conjugate-points.tex:93-98`, and `paper/sections/02-preliminaries.tex:106-134`: Proposition 3.4 (`prop:analytic`) — positive part $u = (F-1)/2 = \sum_{k\ge 1}\mu_k$, analyticity on the flow saturation and constancy on $W^s(\Gamma), W^u(\Gamma)$, global unique continuation via $\mathrm{WF}_A(u-c)\cap(-\mathrm{WF}_A(u-c))=\varnothing$, and recovery $c=0$, $u=0$, $\mu=m_g$.

## Shared conventions verified across the eight statements

- **True chart distributions (`lawOn c u v`).** Every chart-level wavefront clause in `Cone.lean`, `StrictPositive.lean`, `AnalyticBound.lean`, `PositivePart.lean`, and `Continuation.lean` quantifies over true chart distributions `v : 𝓓'(Ω c, ℂ)` on `Ω c := ⟨c.target L, c.open_target L⟩` satisfying `∀ φ : 𝓓(Ω c, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))`, replacing draft extension functionals.
- **Null-set equivalence of finite and normalized area.** `Expansion` states the uniform coefficient bound `∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ n : ℕ, ‖a n x‖ ≤ C`. On a compact connected smooth surface, `(area g).toMeasure` is a positive finite scalar multiple of normalized area `areaProbability g`, so both measures have identical null sets; countable intersection over `n : ℕ` matches $\sup_{k\ge 1}\|a_k\|_{L^\infty(K)} < \infty$.
- **Positive angular expansion and strictly positive series normalization.** In `Expansion`, partial sums run over `k ∈ Finset.range n` with factor `Complex.exp (Complex.I * ((k + 1 : ℝ) * angleCoord L (c.chart L z)))` integrated against `(liouville g).toMeasure`, matching $\sum_{k\ge 1} a_k(x)e^{ik\theta}$ relative to $m_g$. In `Part μ u` (`PositivePart.lean`, `Continuation.lean`), partial sums run over `k ∈ Finset.range n` of `∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure` with no constant term and no factor of `2`, matching $u = (F-1)/2 = \sum_{k\ge 1}\mu_k$ under the bilinear mode convention of `GE-D2-mode`.
- **Real-analytic ambient structure.** All surface statements assume `[Fact (finrank ℝ B = 2)]`, `[CompactSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[ConnectedSpace M]`, `[IsManifold 𝓘(ℝ, B) ω M]`, `o : Orientation 𝓘(ℝ, B) M (Fin 2)`, and `ha : g.IsAnalytic`.

## Finding-by-finding review

### GE-S3-cut (`GrassmannianYangyang.angularCutoffs`) — PASS
- Quantifies over any open `J : Set ℝ` and `x ∈ J`. Produces a common compact subinterval `Icc a b ⊆ J`, a single constant `C > 0`, and `ψ : ℕ → ℝ → ℝ` with `∀ᶠ t in 𝓝 x, ∀ n : ℕ, ψ n t = 1` (common identity neighborhood) and for all `n ≥ 1`: `ContDiff ℝ ∞ (ψ n)`, `tsupport (ψ n) ⊆ Icc a b`, uniform `C²` derivative bound `|iteratedDeriv j (ψ n) t| ≤ C` for `j ≤ 2`, and `|iteratedDeriv (n + 2) (ψ n) t| ≤ C * (C * n) ^ n`.
- Matches `paper/sections/03-conjugate-points.tex:105-118`, `GE-S3-cut.md`, and consumer `GE-S3-cone`. No partial-operation pitfalls.

### GE-S3-cone (`GrassmannianYangyang.cone`) — PASS
- Under `Expansion u none`, for every analytic oriented angular frame `c : AngularFrame o ω`, chart distribution `v : 𝓓'(Ω c, ℂ)` with `lawOn c u v`, and `p ∈ Ω c`, concludes both:
  1. `∀ ξ : E, ⟪ξ, L (0, 1)⟫ < 0 → (p, ξ) ∉ analyticWaveFront v`;
  2. For every `δ > 0`, common compact `K ⊆ Ω c`, common `W ∈ 𝓝 p`, `χ : ℕ → 𝓓(Ω c, ℂ)`, and `C > 0` such that for `n ≥ 1`, `tsupport (χ n) ⊆ K`, `EqOn (χ n) 1 W`, uniform order-2 seminorm bound `‖v.complexPairing ψ‖ ≤ C * b` for `ψ = χ n * f` whenever `‖iteratedFDeriv ℝ j f x‖ ≤ b` on `K` for `j ≤ 2`, and uniform conic Fourier bound `‖cutoffFourier v (χ n) ξ‖ ≤ C * (C * n) ^ n / (1 + ‖ξ‖) ^ n` on `⟪ξ, L (0, 1)⟫ ≤ -δ * ‖ξ‖`.
- Flagged partial operation: division-by-zero (`x / 0 = 0`) applies only to `(1 + ‖ξ‖) ^ n ≥ 1 > 0` and is intended.
- Matches `paper/sections/03-conjugate-points.tex:120-142`, `GE-S3-cone.md`, and consumer `GE-S3-positive`.

### GE-S3-positive (`GrassmannianYangyang.strictPositive`) — PASS
- Under `Expansion u none`, for every `c : AngularFrame o ω`, `v : 𝓓'(Ω c, ℂ)` with `lawOn c u v`, `z ∈ c.source`, and `(c.chart L z, ξ) ∈ analyticWaveFront v`, concludes:
  1. `⟪ξ, deriv (fun t ↦ c.chart L (geodesicFlow g t z)) 0⟫ = 0` ($\xi(X_z) = 0$);
  2. `0 < ⟪ξ, L (0, 1)⟫` ($\xi(V_z) > 0$);
  3. `∀ (t : ℝ) (d : AngularFrame o ω), geodesicFlow g t z ∈ d.source → 0 < ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y))) (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫`, which is $\xi(d(\varphi_{-t})_{\varphi_t z}(V_{\varphi_t z})) = ((d\varphi_t)^{-T}\xi)(V_{\varphi_t z}) = \xi_t(V) > 0$ under inverse-transpose forward cotangent transport.
- Matches `paper/sections/03-conjugate-points.tex:144-151`, `GE-S3-positive.md`, and consumers `GE-L3.3`, `GE-S3-clear`.

### GE-S3-clear (`GrassmannianYangyang.clear`) — PASS
- Under `Expansion u none`, for every `z : UnitSphere g` and smooth compactly supported `b : ℝ → ℝ` with `normalIndex g z b < 0`, gives an open `V ⊆ UnitSphere g` with `z ∈ V` and `f : UnitSphere g → ℂ` satisfying `RegularOn u V f` (`RepresentsOn o (liouville g) u f V` and `AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L w)` for every `c : AngularFrame o ω` and `w ∈ V ∩ c.source`).
- Matches `paper/sections/03-conjugate-points.tex:153-156`, `GE-S3-clear.md`, and consumer `GE-L3.3`.

### GE-L3.3 (`GrassmannianYangyang.analyticBound`) — PASS
- Under `Expansion u none`, yields the exact conjunction of `Pos u` (matching `GE-S3-positive`) and local real-analyticity `RegularOn u V f` near every direction `z` admitting a negative compactly supported index variation (matching `GE-S3-clear`).
- Matches Lemma 3.3 (`paper/sections/03-conjugate-points.tex:88-103`, `overleaf/sections/03-conjugate-points.tex:74-90`), `GE-L3.3.md`, and consumer `GE-S3-realize`.

### GE-S3-realize (`GrassmannianYangyang.positivePart`) — PASS
- For any `μ : ProbabilityMeasure (UnitSphere g)` with `μ ∈ admissible g`, produces `u : (UnitSphere g → ℂ) → ℂ` satisfying `Part μ u` (strictly positive series normalization without constant or doubling), `Expansion u (some 1)` (uniform a.e. coefficient bound `C ≤ 1` w.r.t. `(area g).toMeasure`, and `WeakFirstIntegral o u`), `Pos u`, and local real-analyticity `RegularOn u V f` at every direction `z` admitting a negative compactly supported index variation.
- Matches `paper/sections/03-conjugate-points.tex:167-170`, `paper/sections/02-preliminaries.tex:106-134`, `GE-S3-realize.md`, and consumers `GE-S3-saturate`, `GE-S3-continue`.

### GE-S3-saturate (`GrassmannianYangyang.saturation`) — PASS
- For any distribution `u` with `(verticalModes g o u).1` and `WeakFirstIntegral o u`, `a : MarkedOrbit g`, open `V` containing `(geodesicFlow g).orbit a.point`, and `RegularOn u V f`, produces `F : UnitSphere g → ℂ` with `RegularOn u W F` on the full flow saturation `W = ⋃ t : ℝ, geodesicFlow g t '' V` such that every `z` satisfying `Approaches (geodesicFlow g) a.point z atTop ∨ Approaches (geodesicFlow g) a.point z atBot` (weak stable/unstable manifolds $W^s(\Gamma), W^u(\Gamma)$) satisfies `z ∈ W ∧ F z = f a.point`.
- Matches `paper/sections/03-conjugate-points.tex:168-174`, `GE-S3-saturate.md`, and consumer `GE-P3.4`.

### GE-S3-continue (`GrassmannianYangyang.continuation`) — PASS
- For `μ ∈ admissible g`, `u` satisfying `Part μ u`, constant `a : ℂ`, and nonempty open `V` with `RegularOn u V (fun _ ↦ a)`, requires only angular wavefront positivity `0 < ⟪ξ, L (0, 1)⟫` on true chart distributions `lawOn c u v` (sufficient to exclude opposite covector pairs for `GE-T2.10` without assuming `ξ(X) = 0` or full transport), and concludes `a = 0 ∧ μ = liouville g ∧ ∀ f, SmoothTest o f → u f = 0`.
- Matches `paper/sections/03-conjugate-points.tex:194-198`, `GE-S3-continue.md`, and consumer `GE-P3.4`.

No defects found across the eight statements.

## Evidence, limits, and delivery notes

- Inspected exact candidate blobs at `9eb5c7b3bfacee9c704822819e3acb6a9ad161fc`, source files (`paper/sections/03-conjugate-points.tex`, `overleaf/sections/03-conjugate-points.tex`), frozen statement inputs (`AnalyticWaveFront.lean`, `VerticalModes.lean`, `AnalyticLocal.lean`, `Characteristic.lean`, `AnalyticRules.lean`, `ExternalUniqueContinuation.lean`, `PositiveModes.lean`, `KupkaSmale.lean`, `AnalyticRigidity.lean`), and underlying library definitions (`AngularChart.lean`, `Ambient.lean`, `Transport.lean`, `Projection.lean`, `Basic.lean`, `CutoffTest.lean`, `Homoclinic.lean`).
- Ran `check_blueprint.py --root ../blueprint --review <ID>` sequentially (one Lean process at a time) for all eight nodes; no full builds, parallel builds, `lake update`, `cache get`, or edits to `formalization/` were performed.
- Incremental verdicts were delivered to intake `dispatch:ctx_6b3063b291d6` (`msg_7d9dc59a54a9`, `msg_8cb2b71be887`, `msg_6b88888391bf`, `msg_b7800ca7fd39`, `msg_9a5cfb5e43db`, `msg_ac8fdaff7326`, `msg_97c33001e6c6`, `msg_9ea30e792a01` for `GE-S3-cut`, `GE-S3-cone`, `GE-S3-positive`, `GE-S3-clear`, `GE-L3.3`, `GE-S3-realize`, `GE-S3-saturate`, `GE-S3-continue`; `GE-S3-cut` copy to `run:run_cef001381d97` was refused with `dispatch_run_mismatch: Dispatch ctx_ad524123e1b0 belongs to Run run_539726ab26c3, not run_cef001381d97`).
- Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
