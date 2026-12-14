# Analytic · GE-S3-positive acceptance v1 — acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: claude / claude-opus-5-5 / medium, role `reviewer`, stage `acceptance`. Task `task_1a65832f02e1`, Dispatch `ctx_bdba771b57f1`, Orca session `orca_session_id:b5a6e504-7c22-4921-a1a9-d85d069c86bb`, terminal `structworker_d7219f5a-2e23-4dbc-b9dd-bfaacf4b1934`. Package authors recorded in launches: codex / gpt-6.3-astra (ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193, ctx_8faa6c2760cb); contributors codex, antigravity. This reviewer authored nothing in the package and wrote no proof material.

## Per-node verdict

- `GE-S3-positive` (`GrassmannianYangyang.strictPositive`, fingerprint `n1:000000001871d692`): **PASS (conditional)**, proved modulo exactly the external stubs **GE-X-swCriterion** (`GrassmannianYangyang.externalWaveCriterion`) and **GE-X-swOperator** (`GrassmannianYangyang.externalWaveOperator`), inherited through GE-L2.9. Not complete; not eligible for audit while either stub remains.

## Candidate receipt

```
commit 3a9c94c45f172474e84b5bd96fd3979758691af0
sha256 0bd9c26bef122329078a924ab1a36fd95c4e2b2bd4934bf07c638cc8d8d51525  blueprint/nodes/GE-S3-positive.md
sha256 a2246c5a39d879004f179d2e4cac6848567a4ccf087ea9d751bc1f6f8ae6d12c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StrictPositive.lean
sha256 cb6992b2c53c3d808a338486341127a3a6d83fd7e7e25b65ac24e96c96307a8a  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive.lean
sha256 8f331f466e3f649bf84c531dc66e648c835782576047f933d98da6019854a049  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/Density.lean
sha256 7a03a13cabb3f1c323703e46f72f1d6816b293c4cbf5bd79a8cb801b1b227f1b  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/Multiplier.lean
sha256 70677b7216f4a2aa06d15e703fba41bd019e5c38c347fb61d217d25bf7a5f10c  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StrictPositive/FlowInvariance.lean
sha256 e7f7c45fdbb30a873e8bff2814dd171aa933e0adc3a3df83e4bea9544b93d223  campaign/evidence/analytic-positive-integration.json
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
(computed by: campaign_ops.py receipt-hashes --commit 3a9c94c45f172474e84b5bd96fd3979758691af0 <the paths above>)
```

`git diff --stat 3a9c94c45 --` on the node, frozen and provider files was empty in the main checkout before the Review log line was appended. Main HEAD at review time: 34a49797c905 (contains the candidate).

## Mechanical checks (rerun, not repeated beyond these)

- `check_blueprint.py --root ../blueprint --lean GE-S3-positive` (from `formalization_Yangyang/`, log `formalization_Yangyang/.lake/logs/accept-positive-lean.log`), exit 0:
  `OK   GE-S3-positive: proved, conditional on external stub(s) GE-X-swCriterion, GE-X-swOperator (proved modulo cited results frozen as `by sorry`; not complete)`
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-positive.md`:
  `OK check-names: 1 file(s), 18 distinct name(s), 18 found in sources, 0 by Lean probe, 0 unresolved`
- Integration manifest `campaign/evidence/analytic-positive-integration.json` (schema `campaign-integration-manifest/v2`, verdict PASS at commit 5f1abc124, `conditional_on` = the same two stubs) read; not re-executed.
- `grep` over the four provider files for `sorry|axiom|admit|native_decide|implemented_by|opaque`: no hits.

## Conditional stubs

Both are `external: true`, `status: statement-frozen`, `package: literature`, and are reached only through GE-L2.9's `proof_inputs: [GE-S2-WF-local, GE-S2-WF-map, GE-X-swCriterion, GE-X-swOperator]`; GE-S3-cone, GE-S2-WF-X and GE-L2.5 carry no external proof inputs of their own. Each stub's node quotes Strohmaier–Witten (arXiv 2302.02709v2) verbatim — Prop. B.2 p. 33 for the criterion, the App. C differential-operator rule p. 35 for the operator — with hypotheses (Hilbert-valued distribution, open cone, bounded E′ sequence; analytic-coefficient P, char(P) = zero set of principal symbol) and both passed statement review (`campaign/reviews/literature-seven-statement-v2.md`, ctx_29d951274ecd). I read the node statements; I did not re-audit their frozen Lean statements against the PDF.

## Freeze history

- Node frozen: `ae8700c2b` 2026-12-13 22:06 (after statement review `b63d19f4b`); expansion `3cbcda5a0` 02:06 and its review `518c3f0d2` 02:12 on 2026-12-14.
- Provider Lean first appears in `44eb44539` 2026-12-14 04:32, linter fixes `b1e841760` 04:55 — both after the freeze and after the expansion review. No provider/helper predates the freeze.
- Frozen file changed after freeze only in `4b8780cd0`: added `import GrassmannianYangyang.Provider.Paper.StrictPositive` and replaced `by sorry` with `Provider.strictPositive g o ha u`. The statement text is unchanged.

## Source fidelity

Source: `paper/sections/03-conjugate-points.tex:88-103` (lemma statement) and `:144-151` (the part of the proof formalized here); `overleaf/sections/03-conjugate-points.tex:74` has the same lemma statement.

- Hypotheses. `Expansion u none` = `IsDistribution` (`(verticalModes g o u).1`) ∧ `WeakFirstIntegral` (weak `Xu = 0`) ∧ in every `AngularFrame o ω` measurable coefficients `a k` with an a.e. bound on each compact `K ⊆ c.U` uniformly in `k` (with `bound = none` the side condition `∀ b, none = some b → …` is vacuous, so this is exactly `sup_k ‖a_k‖_{L∞(K)} < ∞`), and the partial sums `∑_{k<n} ∫ a_k e^{i(k+1)θ} f dLiouville → u f` (modes k ≥ 1). This matches the source hypotheses with "Liouville probability" as reference measure (node Conventions). The real-analytic metric (`ha`), orientation `o`, and closed connected surface hypotheses match the source.
- Conclusion. For every chart, every chart distribution `v` satisfying the pairing law, and `(c z, ξ) ∈ WF_A(v)`: `ξ(X_z) = 0`, `ξ(V) > 0`, and for all real `t` and every destination frame `d` containing `φ_t z`, `⟨ξ, D(c∘φ_{−t}∘d⁻¹)(V)⟩ > 0`. The last expression is `ξ_t(V)` for `ξ_t = (De⁻¹)ᵀξ`, `e = d∘φ_t∘c⁻¹`, i.e. inverse-transpose transport as the node says. The first two clauses are the source's eq:wavefront; the third is the source's `j > 0` (line 150), which the node states explicitly. Faithful. The "Moreover" clause of lem:analytic (negative index variation) is outside this node (GE-S3-clear / later nodes) and is correctly not claimed.

## Proof route against the node (Steps 1–5) and inputs used

Provider `GrassmannianYangyang.Provider.strictPositive` (`Provider/Paper/StrictPositive.lean`):

1. **Step 1** — `chartDist` (FlowInvariance.lean:566) builds `v_c` from `u` via `u (c.source.indicator (φ ∘ c.chart L))`; `chartDist_eq_of_lawOn` identifies any lawful `v` with it; `scalarDist` = `(frameDensity)⁻¹ • chartDist`. Matches.
2. **Step 2** — `analyticWaveFront_smulLeft_eq` (Multiplier.lean:275): WF_A invariant under a nowhere-zero real-analytic multiplier, proved from `analyticRules`' criterion part plus the inverse multiplier. Matches; used both at `c` and at `d`.
3. **Step 3** — `solvesAnalyticTransport_scalarDist` gives `SolvesAnalyticTransport w_c (c.X L)` using `div_frameDensity_mul_X`; then `GrassmannianYangyang.characteristic` (GE-S2-WF-X) yields `⟪c.X L (c z), ξ⟫ = 0`, and `c.hasDerivAt_orbit` turns `c.X L` into `deriv (t ↦ c(φ_t z)) 0`. Exact case of the input used. Matches.
4. **Step 4** — `analytic_and_pullback_timeMap` (FlowInvariance.lean:1317) gives analyticity of `e`, `e.symm` and the local identity `restrict w_c = e^* w_d` (via `global_flow_invariance` and `frameDensity_change`); `GrassmannianYangyang.analyticRules ….2.1` (GE-L2.9 covariance) moves `ξ` to `(De⁻¹)ᵀξ` in `WF_A(w_d)`, hence `WF_A(v_d)`; `GrassmannianYangyang.cone` (GE-S3-cone) applied to `(d, chartDist d)` with the same `hexp` gives `0 ≤ ⟪η, L(0,1)⟫`, rewritten by `adjoint_inner_left` to the frozen expression. Matches.
5. **Step 5** — `strictPos_from_nonneg`: reduces to the frame family `t ↦ AngularFrame.atPoint o (φ_t z)` (with `frame_independent_vertical_eval` via `d.change_V`, so the value is independent of the oriented destination frame), converts to GE-L2.5's `refl (B×ℝ)` / `AngularFrame o ∞` / dual-covector form (`jacobi_vertical_eq_chart_eval`, `ξ' = innerSL ξ ∘ L`), and uses `jacobiCotangentTransport …`.2.2.2 (`j t = 0 → deriv j t ≠ 0` for nonzero characteristic ξ′) against `IsLocalMin.deriv_eq_zero` at a zero of the nonnegative `j`. `ξ ≠ 0` comes from `hwf.2.1` (WF_A excludes zero covectors). `t = 0, d = c` gives `0 < ⟪ξ, L(0,1)⟫`. This is exactly the paper's "a zero would be a minimum, so j > 0" and the reduction the expansion reviewer flagged as mechanical.

All four registered proof inputs are consumed; no other frozen paper result is used. The provider and helpers import only `Frozen.*`, `GrassmannianEquidistribution.{Analysis,Dynamics,Geometry,Paper.Definitions}.*`, TauCeti and Mathlib modules; no `Paper.ConjugatePoints.*` or `Paper.Section03.*` import (direct imports inspected; the transitive closure is covered by the checker's conditional-stub report).

## Findings

- **F1 (nit, non-blocking, clarity).** Node Step 1 writes the density as `ρ_c = √det(gᵢⱼ)/(2π area_g(M))`; the Lean `frameDensity` (Density.lean:308) is `|det[v₀,v₁]|⁻¹` with no `2π·area` normalization. With an orthonormal frame these agree up to a fixed positive constant, which is immaterial to every use (WF_A under a nonzero analytic multiplier, `div(ρX) = 0`, the overlap Jacobian law `frameDensity_change`). A one-line note in the node, or in the `frameDensity` docstring, that the Lean density is the unnormalized one would help readers.
- **F2 (nit, non-blocking, API).** `toSmoothFrame` (FlowInvariance.lean:345) is a public def in a provider helper module whose role (downgrading `AngularFrame o ω` to `AngularFrame o ∞`) is generic; if other packages need the same bridge it belongs in the shared library rather than in this provider namespace. No action needed for this node.

No blocking findings.

## What I did not check

- No compilation beyond the checker run above; no full build, no `remote_verify.py` axiom audit.
- Frozen Lean statements of GE-X-swCriterion and GE-X-swOperator were not re-compared with the Strohmaier–Witten PDF (relied on their statement review); nor were the frozen statements of GE-S3-cone, GE-L2.9, GE-S2-WF-X, GE-L2.5 re-reviewed beyond confirming that the exact clauses used match the provider's calls (which the compiler enforces).
- Helper proofs in Density.lean / FlowInvariance.lean / Multiplier.lean were read at the statement level and spot-checked (definitions of `frameDensity`, `chartDist`, `scalarDist`, statements of `analytic_and_pullback_timeMap`, `analyticWaveFront_smulLeft_eq`), not line by line; their correctness rests on the checker's `proved` report.
- Other analytic nodes (GE-L3.3, GE-S3-clear, …) are out of scope.
