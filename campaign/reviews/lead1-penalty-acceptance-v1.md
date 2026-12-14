# Acceptance review: GE-S5-penalty v1 (selection), first gate of the msg_61646581086b chain

## Verdict

**GE-S5-penalty: PASS (acceptance), conditional on exactly the external stubs GE-X-liouville and GE-X-morseTracking.** It is not complete, and it cannot be audited while either stub remains.

## Provenance

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance. Dispatch `ctx_fbd9d7ed40bc`, Task `task_55821c19358f`, Orca session `8c0e1cea-afb6-4b6c-b59b-a0ed9659797b`.
- Independence: I authored nothing in the selection package. The node authors were Codex (statement and expansion) and Lead 2 Antigravity (provider, c98c4fbf1 and 3d5bacce1).
- Candidate: `52897fd4000cc10d48134b37828e8313fbe7c631`. Its own change is `campaign/reviews/lead1-penalty-integration.json`. Main HEAD at the time of review was `efb8044a494c51d710b1f529a38c03eb9f43ff37`.
- `git diff --stat e928ceb4b HEAD` over the node, its proof-input nodes, `Frozen/` and `Provider/` is empty. The integration manifest was taken at e928ceb4b, and the relevant files have not changed since. The working-tree node, frozen file and provider are byte-identical to the candidate (`git diff --quiet 52897fd40` succeeded).

## Hashes

These were computed by `campaign_ops.py receipt-hashes --commit 52897fd4000cc10d48134b37828e8313fbe7c631 …`:

```
sha256 5f45a9e5f74170c1a03fe4e11fbc22deeb7d7dfbf7d6f69d4b72d308ca6b9e03  blueprint/nodes/GE-S5-penalty.md
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 4ae09366b70781590a168ed0b4555c5899255d3fbbf2648c15c2a77389b5def8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PenaltyMaximizers.lean
sha256 336dd0fb125f5aae9ae832f3dbebcf39e52ed9d557d2adfe569824695477e930  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PenaltyMaximizers.lean
sha256 abac184a7ec4221d76873f26be2ce73faf5aac0a07162dcf2e83bc824e1a12fe  campaign/reviews/lead1-penalty-integration.json
sha256 92b515453fbabb27d886f8a70325dd1d209848d3773b304b614103602317e830  campaign/reviews/selection-final8-statement-v1.md
sha256 da267dc375db481fc91f9ed627f4349ff512d7957c5fbe7d13cdf8b9e5653c29  campaign/reviews/selection-expansion-v3.md
sha256 7d8d6960cccf21e08d281e837ed623cc8cff076dabc63974d0f339d22f974ba5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformLengthConvergence.lean
sha256 8ad025211a4a24d0613aaf9fdb582a0fc1e0895effd8105e369577aa8036527e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentLengthBound.lean
sha256 1d88027f2a38144e52d22cb8560fd092cf43870a85c125978b6ecaf879c44a9b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean
sha256 9e601af09bc149c94e4a12e03776ad5d5a96dea4411efab2f3e03f90ea55d335  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalFamily.lean
sha256 a34c60e4bb364309aac89c1a11451fe8160e1e761e83c8564a2bb3d705819fae  blueprint/nodes/GE-X-liouville.md
sha256 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55  blueprint/nodes/GE-X-morseTracking.md
```

## Mechanical evidence reused (not repeated)

- The scoped integration manifest `campaign/reviews/lead1-penalty-integration.json` was run at e928ceb4b with `verdict: PASS`. Its checks were status, node-gates, lean ("proved"), fingerprints (recorded = live `n1:0000000066987d79`), importers (8 consumer fingerprints unchanged), freeze-to-current, review-chronology and import-closure. It did not run a Lake build.
- The checker line in that run's log (`.lake/logs/integration-selection/20261214T171436Z/`) reads: `OK   GE-S5-penalty: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete)`.
- I tried to rerun `check_blueprint.py --root blueprint --lean GE-S5-penalty` from the project root. It exited 1 with "module file(s) not found" because the Lake directory is `formalization_Yangyang/`. I did not retry it with a build, as the brief says to avoid Lake builds. The dependency closure therefore rests on the integration log above, plus the empty diff since e928ceb4b.

## Source comparison (paper/sections/05-selection.tex:106–170)

| Source | Frozen `penaltyMaximizers` | Judgement |
| --- | --- | --- |
| `g_t = e^{2Σ t_i f_i} g` (eq:conformal-family) | `conformalFamily g f t = g.conformal (∑ t i • f i)`. `SmoothMetric.conformal u` rescales the inner product by `Real.exp (2 * u x)` (Ported/…/Geometry/Conformal.lean:32). | Exact |
| `F_n(h)=w_n ℓ_h(c_n)`, with `w_n>0` and fixed classes | `F n t = w n * currentLength g_t … (c n) Ct hCt` for every Liouville current `Ct` of `g_t` on `K`, with `0 < w n` and `δ n ≠ 1`. | Exact |
| eq:penalty `Q_n(t)=F_n(g_t) − ∫ e^{Σ t_i f_i} dA_g − |t|²` | `Q n t = F n t − ∫ exp(∑ t i * f i x) ∂(area g) − ‖t‖^2` | Exact; the exponent has no factor 2, consistent with eq:conformal-bound |
| eq:length-limit for every `h ∈ N` | `hLim`: for every `h` with `NoConjugatePoints` and every Liouville current. | Faithful |
| `f_1 = 1`, closed ball `B_r` with r>0 whose open neighbourhood lies in O | `h1 : ∃ i, f i ≡ 1`, `R > 0`, and `hBall`: the closed ball maps into `interior {NoConjugatePoints}`. | These hypotheses are weaker than the source's (no open neighbourhood is required), so the statement is more general. Acceptable. |
| "any maximizers t_n of Q_n on B_r tend to zero … interior for large n" | (i) `∀ n, ∃ x ∈ K, IsMaxOn (Q n) K x`; (ii) for **every** sequence with `t n ∈ K ∧ IsMaxOn (Q n) K (t n)`, `t → 0` and `∀ᶠ n, ‖t n‖ < R`. | Exact. Existence is stated explicitly, and the quantification covers every choice of maximizers. |

The checker warning about `divByZero, Real.sqrt` refers to the inherited hyperbolic-distance hypothesis. For `z, w` in the open disk, `(1-|z|²)(1-|w|²) > 0`, so the square root is positive and the Lean junk values never occur. The intended meaning holds.

## Route and API check (provider at the candidate)

1. **The limit L is well defined and independent of the Liouville current.** `L` is defined by `choose` on `K`. `hL` shows that `L t` equals `currentLength g_t … Cg Ct hCt` for every `Ct`, using `hLim` at `g_t` (`interior_subset (hBall t ht)`), rewriting by `hF`, and `tendsto_nhds_unique`. This is correct.
2. **Continuity and uniform convergence.** `uniformLengthConvergence` (GE-S5-uniform, accepted) is applied with the same `R/hR/hBall/F/L` and gives `ContinuousOn (F n) K` and `TendstoUniformlyOn F L atTop K`. This resolves the advisory in the statement review (selection-final8-statement-v1, line 106), which asked for continuity of each F_n: GE-S5-uniform's frozen conclusion now carries it.
3. **Existence of finite-stage maximizers.** `continuous_exp_area_integral` proves continuity of `t ↦ ∫ exp(Σ t_i f_i) dA_g` directly. It uses a Lipschitz bound `|Σ(t_i−a_i)f_i| ≤ Mf·dist`, a mean-value bound on exp and `norm_integral_le_of_norm_le_const` against the finite mass. Then `ContinuousOn (Q n) K` holds, `K` is compact and contains 0, and `IsCompact.exists_isMaxOn` gives a maximizer. This is correct.
4. **Crofton inequality at nonzero parameters.** For each `t ∈ K` the proof uses the conformal clause of `currentLengthBound` (GE-L4.2), `h = g.conformal f → currentLength h … C K hK ≤ ∫ exp(f x) d(area g)`. It is applied with `f := ∑ t i • f i` and `rfl`, and `sum_smul_apply` converts the integrand. That is the exact case used: `g` and `g_t` have no conjugate points, `Cg` is a Liouville current of g, and `Ct` one of g_t. The result is `L t ≤ E t`, hence `Q_lim(t) ≤ −‖t‖²`, which is eq:conformal-bound.
5. **Normalization at zero.** `conformalFamily g f 0 = g` holds by `simp` (`conformal_zero`). The area clause of `crofton` (GE-S4-crofton), `currentLength g … C C hC = (area g).mass`, gives `L 0 = mass`. `integral_one_area` gives `E 0 = mass`, so `Q_lim(0) = 0`. This matches the source's `F_n(g) → A_g` and `Q(0)=0`.
6. **Convergence of every chosen sequence, and interiority.** `penaltyMaximizers_aux` turns uniform convergence of `F` into uniform convergence of `Q` (the difference is `L − F`). With ε²/2 it obtains `0 = Q_lim 0 < Q_n 0 + ε²/2 ≤ Q_n(t_n) + ε²/2 < Q_lim(t_n) + ε² ≤ −‖t_n‖² + ε²`, so `‖t_n‖ < ε`. Interiority follows from `Metric.tendsto_nhds` with radius `R`. This is correct, and it is a quantitative form of the source's "every limit point maximizes Q".

GE-D4-mass is a declared proof input but is not used directly. This was already true at the expansion stage, and the checker does not flag it.

## Dependency closure and stubs

- The conditional list is exactly **GE-X-liouville** and **GE-X-morseTracking**. The integration log shows it, and it matches the brief and the manifest `conditional_on`. Nothing changed after e928ceb4b.
- Both stubs have `external: true`, status statement-frozen, and an independent statement PASS (GE-X-liouville: ctx_9fbe9b5a20d1, `campaign/reviews/GE-X-liouville-statement.md`; GE-X-morseTracking: ctx_5a844ccc4a16, `campaign/reviews/geodesics-tracking-statement-v1.md`). Their statements cite Paternain–Salo–Uhlmann §3.6 (Liouville invariance) and Gouëzel–Shchur Thm 1.1 (Morse tracking, 92λ²(C+δ)). I did not re-audit their Lean bodies against those sources.
- The provider contains no `sorry`, and neither does its first version at c98c4fbf1 (`grep -c sorry` = 0).

## Chronology

- The frozen statement candidate is 32d87e5dd (2026-12-13 22:03). The statement PASS is bab606965 (22:14), the freeze is 17f5ac03f (22:33), the expansion is 77ea8b287 (22:34), and the expansion PASS is 10e253f32 (22:49).
- The provider first appears in c98c4fbf1 (23:20), after both the freeze and the expansion PASS. No provider existed at 32d87e5dd (`git show` reports the path absent). Later changes were 3d5bacce1, which removed a Frozen self-import cycle, and ecb1af2ef, which linked the frozen body to the provider. freeze-to-current reports only "imports its provider; body links the provider". Nothing predates the freeze.
- One note: c98c4fbf1 calls `uniformLengthConvergence` one minute before the proof_inputs batch 85b767abf (23:21) recorded the inputs. This is a metadata ordering detail, not a provider-before-freeze violation, and the current proof inputs match the actual uses.

## Findings

- **No blocking findings for GE-S5-penalty.**
- **N1 (non-blocking, cited evidence).** I reran `check_blueprint.py --root ../blueprint --check-names` from `formalization_Yangyang/`; the log is at `formalization_Yangyang/.lake/logs/review-penalty/checknames.out`.
  - It returned OK for `selection-final8-statement-v1.md` (6/6 resolved) and for `lead1-penalty-integration.json`.
  - It returned FAIL for `selection-expansion-v3.md`, with 5 names unresolved: `TauCeti.MetricCInfty`, `MarkedOrbit.period_pos`, `nhdsWithin_Iio_sup_nhdsWithin_Ioi`, `Measure.smul_prod` and `classCurrent`.
  - The Lean probe failed on an environment import clash (`TauCeti.Analysis.Calculus.TangentCone.Basic` against Mathlib). So these names were checked against sources only.
  - None of these names occurs in the GE-S5-penalty section (lines 117–122). There, `penaltyMaximizers`, `tendsto_nhds_unique`, `uniformLengthConvergence` and `currentLengthBound` all resolve. The only one in the penalty-adjacent "Not checked" text (line 129) is `TauCeti.MetricCInfty`, a scoped-notation namespace that the frozen file opens. The rest belong to other nodes' sections.
  - The expansion report's own owners should resolve this. It does not affect this verdict.

## Not checked

- I did not run a Lake build, compiler or axiom check, and I made no proof experiments or proof contributions. Mechanical status comes from the scoped integration at e928ceb4b.
- I did not judge the internal proofs of GE-S5-uniform, GE-L4.2 or GE-S4-crofton (all accepted) beyond reading their frozen statements for the exact case used.
- I did not check the Lean bodies of the two external stubs against their cited sources.
- I did not check the `overleaf/` source lines.
