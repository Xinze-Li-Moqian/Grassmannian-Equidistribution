# Analytic · GE-S3-continue — expansion review (v1)

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_bed43f33bf81`, Dispatch `ctx_78697c83af7a`, session `orca_session_id:3444229f-4e11-41e8-9baf-28cecc3a5904`, terminal `structworker_513e56ed-ad4f-4032-9c4a-5cfadbf10712`. Expansion authored by `codex / gpt-6.3-astra` (math_orchestrator, `ctx_dfc79ede02f1`); package authors recorded in launches are `codex / gpt-6.3-astra`. This reviewer authored nothing in the package.

## Per-node verdict

- `GE-S3-continue` (`GrassmannianYangyang.continuation`): **PASS** (scope: `expansion`)

## Candidate receipt

```
commit 7ddbf7d7b52ed8f67fe040a66182b96765c5484d
sha256 fe410a3415dd3b78fbf271db362b05b3342c9e344f68f0bdc83786bd903ea8ba  blueprint/nodes/GE-S3-continue.md
(computed by: campaign_ops.py receipt-hashes --commit 7ddbf7d7b52ed8f67fe040a66182b96765c5484d blueprint/nodes/GE-S3-continue.md)
```

Prior to appending the `expansion` Review log line, `git diff 7ddbf7d7b52ed8f67fe040a66182b96765c5484d -- blueprint/nodes/GE-S3-continue.md` was empty.

## Mechanical checks

- Proof layout (`python3 .../check_blueprint.py --proof-layout GE-S3-continue`):
  `ok GE-S3-continue: Proof layout as the sketch gate requires` (exit 0).
- Name resolution (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-continue.md`):
  `OK ../blueprint/nodes/GE-S3-continue.md: 3 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved` (exit 0).
- Frozen declaration prints (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review <ID>`):
  Checked `GE-S3-continue`, proof inputs `GE-L2.6` and `GE-T2.10`, and statement inputs `GE-D2-wave`, `GE-D2-mode`, `GE-D1-admissible`, `GE-D1-liouville`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`.

## Source correspondence

- Source passage: `paper/sections/03-conjugate-points.tex:194-198` (end of proof of `prop:analytic`, `overleaf/sections/03-conjugate-points.tex:93`).
- The source argues: $u=c$ in an open flow box; by the one-sided wavefront bound $\mathrm{WF}_A(u)\subset\{\xi(V)>0\}$, $u-c$ satisfies $\mathrm{WF}_A(u-c)\cap(-\mathrm{WF}_A(u-c))=\varnothing$ on the connected analytic manifold $S_gM$, hence $u\equiv c$ by Theorem 2.10; the zeroth mode of $u$ vanishes, so $c=0$; negative modes of $\mu-m_g$ are conjugates of the positive ones and the zeroth mode vanishes, so $\mu=m_g$.
- Every step of the expansion matches the source and supplies the concrete distributional, microlocal, and measure-theoretic reductions needed for the frozen Lean interfaces without leaving unrecorded source gaps.

## Step-by-step audit

### Step 1: Prepare the global law — PASS
- Installs `AngularFrame.chartedSpace o L` and `AngularFrame.isManifold o L` on `S = UnitSphere g` with model `E = WithLp 2 (B × ℝ)` via `L`.
- Compactness, Hausdorffness, second-countability, and connectedness of `S` follow from the base hypotheses on `M` and connected circle fibers.
- Defines `w = u - a * P` (with `P f = ∫ z, f z ∂(liouville g)`) on the `ℂ`-subspace of smooth functions (`SmoothTest o f ↔ ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ f`, linear by `(verticalModes g o u).1 = IsDistribution o u`), and extends by `0` on an algebraic linear complement to obtain `w : (S → ℂ) →ₗ[ℂ] ℂ` as required by `GE-T2.10`.
- `RepresentsOn o (liouville g) u (fun _ ↦ a) V` directly yields `zeroOn w V` (`w f = 0` for every smooth compactly supported `f` with `tsupport f ⊆ V`).

### Step 2: Supply the chart distributions — PASS
- For each `x : S`, `e = chartAt E x = (atPoint o x).chart L` and `U = ⟨e.target, e.open_target⟩ = Ω (atPoint o x)`.
- Extending `ψ ∈ 𝓓(U, ℝ)` by zero outside `e.source` yields a `SmoothTest o` function; convergence to `0` in all derivative seminorms on a fixed compact `K ⊆ e.target` gives `TestNull o` via the chain rule on compact chart overlaps and vanishing outside `e.symm '' K`.
- Sequential continuity on each fixed-support Fréchet space `𝓓_K(U, ℝ)` gives continuity on `𝓓(U, ℝ)` in the inductive-limit topology, yielding `v : 𝓓'(U, ℂ)`. By `ℂ`-linearity of `u` on `SmoothTest o`, `v.complexPairing` recovers `lawOn (atPoint o x) u v`.
- Subtracting the regular coordinate distribution `aρ` (where `ρ` is the positive real-analytic Liouville coordinate density) gives the chart distribution `v' = v - aρ` of `w`.
- *Non-blocking implementation note:* `SmoothMetric.liouville_density` in `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/LiouvilleDensity.lean:36` currently states `ContDiffOn ℝ ∞`; the sketch/proof will upgrade `ρ(w) = A⁻¹ (2π)⁻¹ √det(g_{ij}(baseCoord L w))` to real-analyticity from `g.IsAnalytic` (`ha.bundle`) and positivity of `det(g_{ij})`.

### Step 3: Subtract the analytic density — PASS
- For `p ∈ U`, `ξ ≠ 0`, and `(p, ξ) ∉ analyticWaveFront v` (i.e., `IsAnalyticDirection v p ξ`), takes the uniformly supported witnesses `v_N` agreeing with `v` on `W ∋ p` and builds Ehrenpreis/Hörmander cutoffs `χ_N` (convolving a smooth plateau with `N` unit-mass mollifiers of radius `ε/N` for `N ≥ 1`, `χ₀ = χ₁`) supported in a compact ball `K₁ ⊆ W` and equal to `1` on a smaller ball `W' ∋ p`.
- Assigning each derivative to a distinct mollifier gives `‖D^j χ_N‖_∞ ≤ C(CN)^j` for `j ≤ N`; real-analyticity of `ρ` on `K₁` gives `‖D^j ρ‖_∞ ≤ C^{j+1} j!`; Leibniz and `N` integrations by parts along `η` yield `‖η‖^N ‖\widehat{aρχ_N}(η)‖ ≤ C'(C'(N+1))^N` in every direction.
- Subtracting `aρχ_N` (uniform order 0) from `v_N` preserves uniform support on `K ∪ K₁` and common finite order; choosing a cutoff equal to `1` near `K ∪ K₁` leaves both Fourier transforms unchanged (`cutoffFourier_independent`), establishing `IsAnalyticDirection (v - aρ) p ξ` on `W'` with the original cone `Γ`.
- Contrapositively, `analyticWaveFront (v - aρ) ⊆ analyticWaveFront v`. Every `(p, ξ) ∈ analyticWaveFront (v - aρ)` has `p = c.chart L z` (`z = (c.chart L).symm p ∈ c.source`) and hence `0 < ⟪ξ, L (0, 1)⟫` by hypothesis, excluding `(p, -ξ)`.

### Step 4: Apply continuation and evaluate the constant mode — PASS
- Applies the connected-space clause of `GE-T2.10` (`externalUniqueContinuation.2`) to `ConnectedSpace S`, `w`, `chartLaw w`, and nonempty open `V` with `zeroOn w V`, obtaining `zeroOn w Set.univ`.
- Compactness of `S` gives `HasCompactSupport` for all smooth tests, so `u f = a * P f` for every `SmoothTest o f`.
- At `f = 1`, every positive `dualMode o ((k : ℤ) + 1) 1` vanishes by Haar integration of a nontrivial character on `AddCircle (2 * π)`, so `Part μ u` gives `u 1 = 0`. Since `P 1 = 1`, `a = 0` and `u f = 0` on every `SmoothTest o f`.

### Step 5: Recover μ — PASS
- Applies the admissible clause (`positiveModes.2`) and positive-series clause (`positiveModes.1`) of `GE-L2.6` to `μ ∈ admissible g` to obtain `F : D` with `Series (pairing μ.toMeasure) F` and `(F f + conj (F (conj ∘ f))) / 2 = pairing μ.toMeasure f`.
- By `GE-D2-mode`, `(verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f = ∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure`, matching the summand in `Part μ u`. Uniqueness of limits gives `F f = P f + 2 * u f = P f` on smooth tests.
- Substituting `f` and `conj ∘ f` into the real-part identity and commuting conjugation with `∫ · dm` (`integral_conj`) yields `∫ f dμ = P f` for all smooth tests `f`.
- Smooth partitions of unity subordinate to finite covers of arbitrarily small oscillation uniformly approximate continuous real tests `C(S, ℝ)`; since both `μ` and `liouville g` are probability measures, equality extends to `C(S, ℝ)` and determines `μ = liouville g`.

## Reuse-map citations

All three citations were verified at `836d63c`:
- `GrassmannianEquidistribution.constant_of_one_sided_waveFront` at `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Continuation.lean:24`
- `GrassmannianEquidistribution.probability_eq_of_constant` at `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/MeasureIdentity.lean:28`
- `GrassmannianEquidistribution.SmoothMetric.liouville_of_patch` at `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Patch.lean:42`

The citations are apt and the adaptation notes accurately identify the two interface differences (chart Lebesgue densities + linear extension off smooth tests for `GE-T2.10`, and undoubled `u = (F-1)/2` for `GE-L2.6`).

## What was not checked

- No Lean sketch or proof was written or compiled (out of scope for an expansion review).
- External stub `GE-T2.10` (`Strohmaier–Witten Prop. D.2`) and transitive external stubs of `GE-L2.6` (`GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`) were taken at their frozen statements without re-auditing their proofs or literature status.
