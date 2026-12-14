# Acceptance review: GE-S5-moments v1 (selection)

## Identity and scope

- Reviewer: Dispatch `ctx_c4b5bac26284`, Task `task_e376d89c0369`, Orca session `orca_session_id:047ba2cb-1bd5-4e9c-8541-dffe20afe554`; claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the selection package, including the statement, the expansion and the provider.
- Scope: `acceptance` for GE-S5-moments only. This is the third node in the acceptance chain ordered by msg_61646581086b.
- Candidate: `ba02f80d7d603342d1f63b6a8268795a92f87e4e` (Record scoped acceptance checks for GE-S5-moments), contained in main HEAD `cebaf2f333dd88a6497fffe70489175e85d18209`. `git diff ba02f80d7 HEAD` is empty for `formalization_Yangyang/GrassmannianYangyang/` and for the node files of GE-S5-moments, GE-S5-penalty and GE-S5-variation.
- I ran no Lake build. As the brief instructed, I reused the scoped integration manifest and its saved evidence.

## Hashes (candidate blobs)

Computed by `campaign_ops.py receipt-hashes --commit ba02f80d7d603342d1f63b6a8268795a92f87e4e ...`:

```
sha256 f33830625ba8b6fe5c4b3443541bae53b7d1fc3172cc05a4a36212b438db4b4f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SimultaneousMoments.lean
sha256 cacb104467628cb6b22a557359929d9b981613d1178c460478dbba25af0bb354  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SimultaneousMoments.lean
sha256 82f1921273199658a13adbd778f89cd12933bf219bd4adf994c6b40817557466  blueprint/nodes/GE-S5-moments.md
sha256 d113bec78a50117bf166db457cb4d9633d5a8565b1c037b58b783c30e4602489  campaign/reviews/lead1-moments-integration.json
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 4ae09366b70781590a168ed0b4555c5899255d3fbbf2648c15c2a77389b5def8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PenaltyMaximizers.lean
sha256 b6e6f26477bcb854f8e56c01787c7c076e87b6099b37b10f85d484738931cfa7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalLengthVariation.lean
```

The first three values equal the `file-hashes` entries of `campaign/reviews/lead1-moments-integration.json`. The fingerprint `n1:00000000373e23df` is the manifest's recorded and live value, and it equals the node front matter.

## Mechanical evidence reused

- `lead1-moments-integration.json`: schema campaign-integration-manifest/v2, verdict PASS, failed `[]`, build false, linters true.
  - Checks that pass: status, node-gates, lean (`GE-S5-moments: proved`), fingerprints, importers (7 external importers keep their fingerprints), freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes (no hits) and config-pins.
  - `conditional_on` lists GE-X-liouville, GE-X-morseTracking and GE-X-symplecticReturn.
- `check_blueprint.py --root blueprint --check-names campaign/reviews/lead1-moments-integration.json` (rerun): `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
- `check_blueprint.py --root blueprint --review GE-S5-moments` (rerun) prints: `Conditional: conditional on external stub(s) GE-X-liouville, GE-X-morseTracking, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete)`.
- Minor observation (not a finding): the manifest's top-level `commit` is `0c4705e6b`, but its `file-hashes` check names `fbfc64258`. Both are ancestors of the candidate. I recomputed the three module and node hashes at the candidate, and they are unchanged.

## Findings, check by check

### A1. Source fidelity (paper/sections/05-selection.tex:171-177, eq:moments): PASS

The paper says that the maximizers t_n of Q_n on B_r tend to 0 and are interior for large n. Differentiating eq:penalty with eq:length-variation then gives, for 1 ≤ i ≤ m, `w_n ∫_{γ_{c_n}(g_{t_n})} f_i ds_{g_{t_n}} = ∫ f_i e^{Σ(t_n)_j f_j} dA_g + 2(t_n)_i → ∫ f_i dA_g`.

Each part of the frozen `GrassmannianYangyang.simultaneousMoments` maps to the paper as follows:
- **Penalty.** `Q n t = F n t − ∫ exp(Σ t_i f_i) dA_g − ‖t‖²` on `K = closedBall 0 R` is eq:penalty.
- **Length functional.** `F n t = w n * currentLength(g_t, c n, …)` on K is F_n(g_t) = w_n ℓ_{g_t}(c_n).
- **Orbit integral.** `I n i = w n * ∫_0^{period} f_i(base(flow_u(point)))` along a marked orbit `a n` of `g_{t_n}` that represents `δ n` is `w_n ∫_γ f_i ds_{g_{t_n}}`, using unit-speed parametrization over one period.
- **Conclusion.** "Eventually, for all i, I n i = ∫ f_i exp(Σ t_n j f_j) dA_g + 2 t_n i", together with "for every i, I n i → ∫ f_i dA_g". This is exactly eq:moments, including "for large n", "for every i" and the shared t_n.

The extra hypotheses are the shared selection setup already reviewed for GE-S5-penalty:
- h1, a constant test, which the source also uses;
- hBall, interiority of the ball in O;
- existence of the Liouville current on K;
- the current convergence hypotheses.

These do not weaken the conclusion relative to the source. The statement quantifies over every maximizer sequence and every representing marked orbit, which is the source's "any maximizers". The `--review` warning about `divByZero` and `Real.sqrt` concerns only the inherited hyperbolic-distance hypothesis. There ‖z‖, ‖w‖ < 1, so the radicand is positive and no degenerate value is used. This matches the previous selection acceptances.

### A2. The two frozen inputs are accepted and apply to the same maximizing parameters: PASS

GE-S5-penalty (`penaltyMaximizers`) and GE-S5-variation (`conformalLengthVariation`) are both in status accepted. Each has an acceptance PASS in its review log:
- GE-S5-penalty: ctx_fbd9d7ed40bc, `campaign/reviews/lead1-penalty-acceptance-v1.md`;
- GE-S5-variation: ctx_fb39f42fff76, `campaign/reviews/lead1-variation-acceptance-v1.md`.

The provider uses the inputs as follows:
- It applies clause 2 of `penaltyMaximizers` with exactly the same `g hAux o hg f h1 R hR hBall e p hp … F hEx hF` and then to the same sequence `t` with `ht`. That clause states `∀ t, (∀ n, t n ∈ K ∧ IsMaxOn (Q n) K (t n)) → Tendsto t atTop (𝓝 0) ∧ ∀ᶠ n, ‖t n‖ < R`. Its `K` and `Q` are syntactically the same as the target's.
- It applies `conformalLengthVariation` at the following arguments:
  - `t := fun j ↦ t n j` and `hBall (t n) (ht n).1`;
  - coordinate `i`, with `δ n`, `(hδ n).1 : δ n ≠ 1`, `c n` and `(hδ n).2`;
  - `a n`, `ha n`;
  - `L := fun s ↦ (w n)⁻¹ * F n (u s)`.

  The two eventual hypotheses of `conformalLengthVariation` are discharged near s = 0:
  - the L-identity holds because `u s ∈ K`, by `hF` and `inv_mul_cancel_left₀`;
  - Liouville currents exist, by `hEx`.

  The derivative it returns is the period integral for the same `a n` that occurs in `I`. Both inputs therefore apply to the same t_n, the same classes δ n / c n and the same orbits a n. Each frozen input states the exact case used, with no rescaling or reparametrization gap.

### A3. Eventual interiority gives simultaneous identities for every coordinate: PASS

In `simultaneousMoments_core`, the code runs `filter_upwards [ht_int] with n hn i`. So one eventual set of n, where ‖t n‖ < R, serves all i ∈ Fin m at once. The quantifier order `∀ᶠ n, ∀ i` matches the frozen statement.

The proof for each n and i goes as follows:
- **Staying in K.** The coordinate ray u(s) = toLp(update(t n, i, t n i + s)) is continuous with u 0 = t n. Openness of the ball gives `u s ∈ closedBall 0 R` near 0.
- **Local maximum.** `IsMaxOn (Q n) K (t n)` then gives `IsLocalMax (Q n ∘ u) 0`.
- **Fermat.** `IsLocalMax.hasDerivAt_eq_zero` applied to the combined derivative gives the identity by `linarith`.

### A4. The derivative of the quadratic penalty gives the recorded error 2(t_n)_i: PASS

`hasDerivAt_norm_sq_update` rewrites ‖u(s)‖² with `EuclideanSpace.norm_sq_eq` as Σ_j update(...)_j². It differentiates termwise with `HasDerivAt.fun_sum`:
- coordinate i gives (t_i + s)², with derivative 2 t_i at 0;
- every other coordinate is constant.

The result is 2 · t n i. The exponential-area term is handled by `hasDerivAt_exp_area_integral`:
- `sum_update_mul` gives Σ update·f = Σ t_j f_j + s f_i;
- a direct slope estimate bounds |e^{A+sf} − e^A − s f e^A| ≤ e^{max A} · My'² · s², using `Real.abs_exp_sub_one_sub_id_le`;
- the finite mass of `area g` then gives derivative ∫ f_i e^{Σ t_j f_j} dA_g.

Subtracting both terms from the length derivative w n · (period integral) = I n i gives exactly the recorded error ∫ f_i e^{Σ(t_n)_j f_j} dA_g + 2(t_n)_i. The provider does not use `hasDerivAt_integral_of_dominated_loc_of_deriv_le` as the expansion suggested; it uses an equivalent elementary estimate. This deviation is harmless.

### A5. Limits of the area moments and of the error: PASS

- **Area moments.** `tendsto_exp_mul_area_integral` uses dominated convergence with the constant bound sup|f_i| · e^{R · Σ_j sup|f_j|}. The bound is valid because |t n j| ≤ ‖t n‖ ≤ R, and constants are integrable for the finite measure. The pointwise limit is f_i x · e^0 = f_i x, using t → 0 coordinatewise via `EuclideanSpace.proj`. So ∫ f_i e^{Σ t_n f} dA_g → ∫ f_i dA_g.
- **Error term.** 2 t n i → 0 by the same coordinate projection.
- **Conclusion.** The sum tends to ∫ f_i dA_g. `Tendsto.congr'` transfers this to I n i along the eventual identity from A3.

### A6. Freeze chronology and provider history: PASS

From `git log --stat` on the node, frozen and provider files:
- Frozen module first committed at 32d87e5dd (2026-12-13 22:03).
- Independent statement review published at bab606965 (22:14).
- Freeze at f77ec917b (22:35).
- Expansion at ea4320fd2, with its review PASS at f2a806bd1 (22:48).
- Provider first committed at c98c4fbf1 (23:20). This is after the freeze, so the provider does not predate it.
- Provider then changed only at f16726b8c, which replaced the Frozen-module imports with upstream imports to break an import cycle. The theorem was unchanged.

`git diff f77ec917b HEAD` on the frozen module shows only two changes: `+ import GrassmannianYangyang.Provider.Paper.SimultaneousMoments` and `by sorry` replaced by `Provider.simultaneousMoments g hAux o hg f h1 R hR hBall`. These are the permitted changes, and they match the manifest's freeze-to-current note. The statement text is unchanged since its statement review.

The approved ported-library import substitution (pins `lakefile.toml` and `lake-manifest.json` changed since the freeze; TauCeti imports) left the frozen module's imports and the declaration names `GrassmannianYangyang.simultaneousMoments` and `GrassmannianYangyang.Provider.simultaneousMoments` unchanged. The recorded fingerprint equals the live one at the current pins.

### A7. Exact inherited closure of cited stubs: PASS

- **Checker report.** `--review` and the manifest report the conditional list as exactly GE-X-liouville, GE-X-morseTracking and GE-X-symplecticReturn.
- **Where the stubs come from.** The provider's only project proof inputs are the two frozen theorems:
  - GE-S5-penalty is accepted as conditional on exactly GE-X-liouville and GE-X-morseTracking;
  - GE-S5-variation is accepted as conditional on exactly GE-X-liouville, GE-X-morseTracking and GE-X-symplecticReturn.

  The union is exactly the three stubs above.
- **No other holes.** The manifest's holes check reports no `sorry`, `admit` or `axiom` in the package modules outside frozen stubs. The provider source I read contains no `sorry`.
- **Stub nodes.** Each of the three stub nodes has `external: true` and status statement-frozen:
  - GE-X-liouville cites PSU §3.6;
  - GE-X-morseTracking cites Gouëzel–Shchur Thm 1.1;
  - GE-X-symplecticReturn cites Contreras §2.

  I did not re-audit the fidelity of the stub statements to their sources. Their independent statement reviews are recorded on those nodes and were relied on by the penalty and variation acceptances.

### A8. API and clarity: PASS

The provider is short and readable. It factors the analysis into three private lemmas (exp-area derivative, norm-square derivative, dominated convergence) and an abstract core (`simultaneousMoments_core`) that is independent of the geometric data. The frozen statement repeats the shared selection hypotheses verbatim from GE-S5-penalty. That is verbose, but consumers use it consistently, and the manifest's importers check shows that 7 downstream nodes keep their fingerprints.

## Verdict

**GE-S5-moments: PASS (acceptance), conditional on exactly the external stubs GE-X-liouville, GE-X-morseTracking and GE-X-symplecticReturn.** It is proved modulo these cited results. It is not complete and cannot be audited while any of them remains.

No findings require a change to proof code.

## Not checked

- I ran no Lake build or `--lean` rerun (per the brief); I relied on the manifest's `lean: proved`, holes, quality and joint-import checks and their logs.
- I did not run a full axiom audit (`remote_verify.py`).
- I did not re-audit the source fidelity of the three external stubs, or of the statements and proofs of GE-S5-penalty and GE-S5-variation beyond the exact case this proof uses. Those were accepted by their own reviewers.
- I did not check the definitions `conformalFamily`, `currentLength`, `liouvilleCurrent` and `area` beyond how this node uses them. They belong to audited or accepted upstream nodes.
