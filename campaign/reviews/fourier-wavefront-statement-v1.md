# Statement Review: `fourier-wavefront-statement-v1` (`GE-S2-WF-X`, `GE-S2-WF-local`, `GE-S2-WF-map`)

## Provenance & Candidate

- **Reviewer identity:** `ctx_40dcd2d61c14` (Antigravity / Gemini 4 Neon (Medium), effort `default`, role `reviewer`, stage `statement`)
- **Task / Dispatch / Session:** `task_d7ba31688b71` / `ctx_40dcd2d61c14` / `orca_session_id:8381eca4-69ab-4245-bb89-c1f4caf29a3c` (terminal handle `structworker_9b79a722-171f-43a0-a71b-a49b00f858a3`)
- **Date:** 2026-12-13
- **Independence:** Authored no part of `fourier` (recorded authors/contributors: `codex`).
- **Candidate commit:** `e2c58945e8b6c85437450b6c607a4d6a4844eea6` (`Prepare fourier statement candidates for review`)
- **Candidate file hashes** (computed by `campaign_ops.py receipt-hashes --commit e2c58945e8b6c85437450b6c607a4d6a4844eea6 blueprint/nodes/GE-S2-WF-X.md blueprint/nodes/GE-S2-WF-local.md blueprint/nodes/GE-S2-WF-map.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Characteristic.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticLocal.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticMap.lean`):
  - `e836cbd243c8c5f0a9301d0a9ac15a71478e499ffc822dd4e95db38eccb112a4` `blueprint/nodes/GE-S2-WF-X.md`
  - `89b90eba78fbc50618fc1284edcccd5e714d0f38d22dbf71d62cbd7a6fd629d0` `blueprint/nodes/GE-S2-WF-local.md`
  - `9b8dcf34df68df206a73bddd5dd44d8d1923409ce96a2032d778efe51be09133` `blueprint/nodes/GE-S2-WF-map.md`
  - `25d51165f9b62107a35be570c04b846e5e444108137a55ff41bee22726011475` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Characteristic.lean`
  - `dbf0ece58bb0111ff9f402823efa823abe003a5908d834026f49b2197e1f80ae` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticLocal.lean`
  - `dc7214b5d5bc900f20df4c2f1759033b21671a6da25d3aa34984f2c7bc44ed3c` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticMap.lean`
- **Working-tree verification:** `git diff e2c58945e8b6c85437450b6c607a4d6a4844eea6 -- blueprint/nodes/GE-S2-WF-X.md blueprint/nodes/GE-S2-WF-local.md blueprint/nodes/GE-S2-WF-map.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticLocal.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticMap.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Characteristic.lean` returned empty output prior to appending review log entries.

## Verdicts Summary

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-S2-WF-X` | `GrassmannianYangyang.characteristic` | **PASS** |
| `GE-S2-WF-local` | `GrassmannianYangyang.analyticLocal` | **PASS** |
| `GE-S2-WF-map` | `GrassmannianYangyang.analyticMap` | **PASS** |

---

## Node 1: `GE-S2-WF-X` (`GrassmannianYangyang.characteristic`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S2-WF-X` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D2-wave statement-frozen`, `GE-D1-flow audited`.

### Finding-by-finding comparison

1. **Domain and genuine distribution type:**
   - Lean signature: `{E : Type u_1}` with `[NormedAddCommGroup E]`, `[InnerProductSpace ℝ E]`, `[FiniteDimensional ℝ E]`, `{Ω : Opens E}`, `(u : Distribution Ω ℂ ⊤)`, `(X : E → E)`, `(p ξ : E)`.
   - Uses actual complex-valued distributions `u : 𝓓'(Ω, ℂ)` and the frozen `GrassmannianYangyang.analyticWaveFront` (`GE-D2-wave`, fingerprint `n1:00000000efcb4f25:000000007cff90af`).
2. **Analytic transport equation (`SolvesAnalyticTransport u X`):**
   - Checked `formalization/GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean:22-26`:
     `∃ (n : ℕ) (v : Fin n → E) (a : Fin n → E → ℝ) (ha : ∀ i, AnalyticOnNhd ℝ (a i) Ω), (∀ x ∈ Ω, X x = ∑ i, a i x • v i) ∧ (∑ i, Distribution.smulLeftCLMOfContDiffOn ((ha i).contDiffOn_of_completeSpace (n := ∞)) (∂_{v i} u)) = 0`.
   - On a finite-dimensional real chart `Ω ⊆ E`, every real-analytic vector field `X` admits such a finite expansion with real-analytic coefficients `a i` (and conversely `SolvesAnalyticTransport.analyticOnNhd` gives `AnalyticOnNhd ℝ X Ω`).
   - Verified `Distribution.lineDerivOp` (`TauCeti/Analysis/Distribution/LineDeriv.lean:33-35`) and `Distribution.smulLeftCLMOfContDiffOn` (`TauCeti/Analysis/Distribution/SmulLeft.lean:16-25`): `∂_{v i} u` is the standard distributional directional derivative `(∂_{v} u) φ = -u (∂_v φ)`, and `smulLeftCLMOfContDiffOn` multiplies by `a i`, so the sum is the exact distributional equation $X u = \sum_i a_i \partial_{v_i} u = 0$ on $\Omega$.
3. **Covector pairing and characteristic conclusion (`⟪X p, ξ⟫ = 0`):**
   - Source (`overleaf/sections/02-preliminaries.tex:281-284`, `paper/sections/02-preliminaries.tex:253-257`, `paper/sections/03-conjugate-points.tex:144-147`) and Statement: if $X$ is analytic and $X u = 0$ distributionally, every $(z, \xi) \in \mathrm{WF}_A(u)$ satisfies $\xi(X_z) = 0$.
   - Membership `(p, ξ) ∈ analyticWaveFront u` enforces `p ∈ Ω` and `ξ ≠ 0`, and the principal symbol of the real vector field $X$ is $i \langle X(p), \xi \rangle$, whose zero set is `Inner.inner ℝ (X p) ξ = 0`. Under the Euclidean inner product identification $E^* \cong E$, `⟪X p, ξ⟫ = ⟪ξ, X p⟫ = 0` is exact.
4. **Consumer & upstream compatibility:**
   - Matches upstream `GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport.characteristic` (`VectorField.lean:181-183`).
   - Directly serves consumer `GE-S3-positive` (`StrictPositive.lean:59`, where `⟪ξ, X_z⟫ = 0` follows by real inner product symmetry).
5. **Findings:** None.

---

## Node 2: `GE-S2-WF-local` (`GrassmannianYangyang.analyticLocal`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S2-WF-local` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D2-wave statement-frozen`.

### Finding-by-finding comparison

1. **Conjunct 1 (Local bounded-sequence criterion):**
   - Lean statement: `∀ (p ξ : E), p ∈ Ω → ξ ≠ 0 → ((p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ)`.
   - Checked `IsAnalyticDirection` (`Basic.lean:57-64`): requires a common open neighborhood `W ≤ Ω` of `p`, a compact set `K ⊆ Ω`, a sequence `v : ℕ → 𝓓'(Ω, ℂ)` satisfying `UniformlySupported v K` (common support in `K` and single finite order `m` and constant `C ≥ 0`), agreement `(restrictCLM (v n) : 𝓓'(W, ℂ)) = restrictCLM u` for all `n`, a plateau cutoff `χ : 𝓓(Ω, ℂ)` equal to `1` on a neighborhood of `K`, an open cone `Γ` containing `ξ`, and a single constant `C > 0` independent of `N` and `η` such that `‖η‖ ^ N * ‖cutoffFourier (v N) χ η‖ ≤ C * (C * (N + 1)) ^ N` for all `N ≥ 1` and `η ∈ Γ`, with the negative Fourier phase `e^{-i⟨x,η⟩}`.
   - Matches `overleaf/sections/02-preliminaries.tex:260-272`, `paper/sections/02-preliminaries.tex:257-258`, Statement, and `GE-D2-wave` Conventions.
2. **Conjunct 2 (Local existence of an analytic representative):**
   - Lean statement: `∀ (p : E), p ∈ Ω → (∀ (ξ : E), (p, ξ) ∉ analyticWaveFront u) → HasAnalyticRepresentative u p`, with `[MeasurableSpace E] [BorelSpace E]`.
   - Checked `HasAnalyticRepresentative u p` (`SingularSupport.lean:31-33`):
     `∃ V : Set E, IsOpen V ∧ p ∈ V ∧ V ⊆ Ω ∧ ∃ f : E → ℂ, AnalyticOnNhd ℝ f V ∧ ∀ φ : 𝓓(Ω, ℝ), tsupport φ ⊆ V → u φ = ∫ x, φ x • f x`.
   - Pointwise absence of covectors at `p ∈ Ω` implies absence on a neighborhood of `p` (by closedness and conicity of $\mathrm{WF}_A(u)$) and hence representation of `u` on an open neighborhood `V ⊆ Ω` of `p` by a real-analytic function `f : E → ℂ` integrated against Lebesgue measure (`MeasureTheory.volume` on the finite-dimensional real inner product space `E`) on all real test functions supported in `V` (which uniquely determines the complex-linear extension on complex tests).
   - Over an open set `U ⊆ Ω` with no wavefront covectors, these local real-analytic representatives agree on overlaps by uniqueness of continuous distribution representatives and glue to a real-analytic function on `U`. Thus Conjunct 2 implies (and in fact cleanly strengthens for single-point application) `overleaf/sections/02-preliminaries.tex:274-275` and directly matches `paper/sections/03-conjugate-points.tex:153-156`.
3. **Consumer & upstream compatibility:**
   - Matches `GE-L2.9` (`AnalyticRules.lean:19-22`) verbatim and directly serves `GE-S3-clear` (`Clear.lean`) and `GE-S3-cone` (`Cone.lean`).
   - Matches upstream `GrassmannianEquidistribution.Microlocal.hasAnalyticRepresentative_of_no_waveFront` (`SingularSupport.lean:39-40`).
4. **Findings:** None.

---

## Node 3: `GE-S2-WF-map` (`GrassmannianYangyang.analyticMap`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S2-WF-map` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D2-wave statement-frozen`.

### Finding-by-finding comparison

1. **Local diffeomorphism and pullback hypotheses:**
   - Lean statement quantifies over `U Ω' : Opens E`, `w : 𝓓'(Ω', ℂ)`, `e : OpenPartialHomeomorph E E`, `he : ContDiffOn ℝ ⊤ e e.source`, `hi : ContDiffOn ℝ ⊤ e.symm e.target`, `hs : (U : Set E) ⊆ e.source`, `hm : MapsTo e U Ω'`, `U ≤ Ω`, and `(restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he hi hs hm w`, then for `p ξ : E` with `p ∈ U`, `AnalyticAt ℝ e p`, and `AnalyticAt ℝ e.symm (e p)`.
   - Checked `TauCeti/Analysis/Distribution/ChangeOfVariables.lean:28,45`: `compCLMOfOpenPartialHomeomorph e he hi hs hm w` is the distributional pullback $e^* w$ (acting on locally integrable functions by $f \mapsto f \circ e$).
   - Domain membership is guaranteed: `p ∈ U` and `U ≤ Ω` give `p ∈ Ω`; `p ∈ U` and `hm : MapsTo e U Ω'` give `e p ∈ Ω'`.
2. **Transpose of the inverse differential (`((fderiv ℝ e.symm (e p))†) ξ`):**
   - Source (`overleaf/sections/02-preliminaries.tex:275-280`) and Statement:
     $$\mathrm{WF}_A(e^* w) = \{(p, (D_p e)^T \eta) : (e(p), \eta) \in \mathrm{WF}_A(w)\}.$$
   - Let $A = D_p e$ and $B = D_{e(p)}(e^{-1})$. Since $e$ and $e^{-1}$ are mutual local diffeomorphisms at $p$ and $e(p)$, $AB = I$ and $BA = I$, so taking real inner-product adjoints yields $B^\dagger A^\dagger = I$ and $A^\dagger B^\dagger = I$, i.e. $((D_p e)^T)^{-1} = (D_{e(p)} e^{-1})^T$.
   - Solving $\xi = A^\dagger \eta$ gives $\eta = B^\dagger \xi = ((fderiv\ \mathbb{R}\ e.\mathrm{symm}\ (e\ p))^\dagger)\ \xi$.
   - Therefore $(p, \xi) \in \mathrm{WF}_A(u) \iff (e(p), ((fderiv\ \mathbb{R}\ e.\mathrm{symm}\ (e\ p))^\dagger)\ \xi) \in \mathrm{WF}_A(w)$ is algebraically and geometrically identical to the source set equality.
   - When $\xi = 0$, $B^\dagger \xi = 0$ (since $B^\dagger$ is a linear isomorphism), so both sides are `False` and the equivalence holds for all `ξ : E` without an extra `ξ ≠ 0` hypothesis.
3. **Consumer & upstream compatibility:**
   - Matches `GE-L2.9` (`AnalyticRules.lean:23-29`) verbatim and matches upstream `GrassmannianEquidistribution.Microlocal.mem_chartAnalyticWaveFrontSet_iff_of_pullback` (`ChangeOfVariables.lean:74-78`).
4. **Findings:** None.

---

## Scope & What Was Not Checked

- This is a `statement`-stage review only; no proof bodies, axiom closures (`--deep`), or full Lake builds were run or audited.
- Per reviewer role rules, no Git commits were created in the shared checkout; only this report and the three per-node Review log lines were written for coordinator/intake integration.
