# Acceptance review: GE-S5-variation v1 (Lead 1)

- Reviewer: Dispatch `ctx_fb39f42fff76`, Task `task_e7c9713f6b49`, Orca session `orca_session_id:321a6a45-4f2e-4936-87d8-3554ee315cb7` (terminal handle `structworker_b24361cf-34d6-4c74-bd62-eba7ee7e322f`). Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the selection package. I wrote no Lean, no proof scratch and ran no compiler experiments.
- Date: 2026-12-14.
- Scope: the single node GE-S5-variation, under the ordered acceptance chain msg_61646581086b.
- Verdict: **PASS, conditional on external stubs GE-X-liouville, GE-X-morseTracking and GE-X-symplecticReturn.** The node is not complete and cannot be audited while any of these stubs remains.

## Reviewed versions

Candidate commit `9d3ce1589f7bd61a2e51a154ae3834a96e0a6ced`. Hashes were computed by `campaign_ops.py receipt-hashes --commit 9d3ce1589f7bd61a2e51a154ae3834a96e0a6ced ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S5-variation.md | 5aa02c5bac073029ab52127b74b4a5bef623080323bcaebb264e343be3d97731 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalLengthVariation.lean | b6e6f26477bcb854f8e56c01787c7c076e87b6099b37b10f85d484738931cfa7 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConformalLengthVariation.lean | e734e1b98e5662e671c30a6cc237976e8d9139ebc907df4205866519b7328fdd |
| campaign/reviews/lead1-variation-integration.json | 9599a1f591a2f178b50254a2d36ecf43ff935b883d8ce867e99cd196c6e3bafb |
| paper/sections/05-selection.tex | e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123 |
| campaign/reviews/selection-final8-statement-v1.md | 92b515453fbabb27d886f8a70325dd1d209848d3773b304b614103602317e830 |
| campaign/reviews/selection-expansion-v3.md | da267dc375db481fc91f9ed627f4349ff512d7957c5fbe7d13cdf8b9e5653c29 |

- The node, frozen and provider files are byte-identical between the candidate and the checkout HEAD at review time (`9601996c16f50b8c73aa8afcc301398c40e3a17b`), checked with `git diff --quiet`.
- Module, node and evidence hashes match the `file-hashes` section of the integration manifest.
- `shasum -a 256` of `formalization_Yangyang/.lake/logs/lead1-variation-post-switch-axioms.log` (uncommitted log) gives 6ba60de07c34b48e4fd71ef1b2aa8d92b19ecd7af3cfc4edcd4802c952d14a37. Its content is: `'GrassmannianYangyang.conformalLengthVariation' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`.

## Mechanical receipts reused or rerun (no Lake build)

- I reran `check_blueprint.py --root ../blueprint --lean GE-S5-variation` from `formalization_Yangyang` (exit 0; log `formalization_Yangyang/.lake/logs/lead1-variation-acceptance/lean.out`). It reports: `OK   GE-S5-variation: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseTracking, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete)`. It also prints `WARN ... reviewer confirms intended Lean meaning of divByZero, Real.sqrt`, which I address under S4 below.
- Integration manifest `campaign/reviews/lead1-variation-integration.json` (schema `campaign-integration-manifest/v2`, run at commit `bbfc20897`, 2026-12-14T18:38:24Z): verdict PASS, `failed: []`. It covers the status, node gates, lean, fingerprints (`n1:000000000fce1db2` recorded and live), 8 importer fingerprints unchanged, freeze-to-current (only "imports its provider" and "body links the provider"), review chronology, import closure, provider chronology, file hashes, source provenance and quality checks. `conditional_on` lists exactly the three stubs.
- I reran `check_blueprint.py --check-names` on the two cited reviews (log `formalization_Yangyang/.lake/logs/lead1-variation-acceptance/names.out`). Results: `OK ../campaign/reviews/selection-final8-statement-v1.md: 6 name(s) resolved` and `FAIL ../campaign/reviews/selection-expansion-v3.md: 8 of 51 name(s) unresolved`. Finding E1 below covers the failure.

## Source fidelity (paper/sections/05-selection.tex:105-116)

The source states eq:length-variation, ∂_{t_i} ℓ_{g_t}(c) = ∫_{γ_c(g_t)} f_i ds_{g_t}, for g_t = e^{2Σ t_i f_i} g ∈ O. γ_c(h) includes multiplicity. The continuation is used one class at a time.

- **S1 Family and coordinate ray.** `conformalFamily g f (Function.update t i (t i + s))` is the i-th coordinate ray through t. The provider lemma `conformalFamily_update_eq` proves it equals `(conformalFamily g f t).conformal (s • f i)`. Faithful.
- **S2 Two-sided derivative.** The conclusion is `HasDerivAt L _ 0`, a two-sided derivative. L is any real function that, eventually near 0, equals `currentLength` at g_{t+s e_i} for every Liouville current. A second hypothesis says such a current exists eventually, so the first hypothesis is not vacuous. With GE-S4-crofton, this is the marked length ℓ_{g_{t+s e_i}}(c). Faithful to ∂_{t_i}.
- **S3 Right-hand side.** The right-hand side is `∫ u in 0..γ.period, f i (baseProjection g_t (geodesicFlow g_t u γ.point))`. This is the unit-speed arclength integral over the full marked period, with powers retained (the period of a power is the full period) and no normalization by length. It matches "no normalization" in the node statement and the source's γ_c including multiplicity.
- **S4 Oriented unit tangent data and fixed class.** γ is a `MarkedOrbit`, so it carries an oriented unit tangent point. `Represents g_t δ γ` is unoriented (δ or δ⁻¹), which matches "classes are unoriented". The integral of a function on M does not depend on orientation, so the oriented choice of γ is harmless. The class predicate `(closedCurveCurrent g o boundary).1` does not depend on the metric (it is the let-bound `classCurrent`). Stating it at the base metric g, with δ and α fixed, therefore fixes one marked class along the family, as the source requires. The checker's divByZero/Real.sqrt warning is about the hyperbolic model distance `2 arsinh(‖z−w‖ / √((1−‖z‖²)(1−‖w‖²)))` with z and w in the open unit disk. There the radicand is positive, so neither the zero-division convention nor `Real.sqrt` of a negative number is ever used. This auxiliary model signature is shared verbatim with GE-S4-crofton and passed statement review.
- **S5 Openness.** The hypothesis is only `g_t ∈ interior {NoConjugatePoints}`. The source's "conformal ball in O" is recovered inside the proof, because the neighborhood U from `orbitContinuation` lies in that interior. No extra hypothesis is smuggled in.

The statement review (ctx_9443b6a176cf, PASS) and the expansion review (ctx_808f85e254ba, PASS) are consistent with what I read.

## Proof route and frozen-input use

Provider: `GrassmannianYangyang.Provider.conformalLengthVariation`, 642 lines, no local `sorry`.

- **P1 Continuation (GE-S5-continue).** `orbitContinuation gt hgt δ hδ γ hγ` gives U open with g_t ∈ U ⊆ interior O. It also gives a branch b representing δ, the base-point identity `e ▸ b k = γ`, a continuous period and a continuous radial transport. All of these are used exactly as the frozen statement gives them (`hb_eq`, `hb_per`, `hb_pt`). The ray `gt.continuous_conformal_ray` puts g_s ∈ U eventually.
- **P2 Period identification (GE-S4-crofton).** Crofton's third conjunct, at g_s with `NoConjugatePoints` coming from `hUO`, gives `currentLength = (b ⟨g_s,_⟩).period`. Its hypothesis `(closedCurveCurrent g_s o boundary).2 (b _) α` is discharged by `⟨δ, hb_rep _, hα⟩`, which is valid because `.1` does not depend on the metric (S4). The exact case used is the one stated.
- **P3 Minimality (GE-S5-exist).** For ε ∈ {δ, δ⁻¹}, `classMinimizer h ε` gives a minimizer β with `h.represents ε β`, minimizing `loopLength` over piecewise-C¹ loops with monodromy ε. Crofton forces β.period = currentLength. So currentLength ≤ loopLength of every competitor in either orientation. classMinimizer carries no hypothesis on h, so the use is within its statement.
- **P4 Two-sided envelope.** Upper bound: γ (traversed at g_t) is a competitor at g_s = g_t.conformal(s f_i). Lower bound: γ_s is a competitor at g_t = g_s.conformal(−s f_i). The rcases on `Represents` (`hγ` and `hγs`) selects the correct orientation ε in each case. Both use `conformal_traversal_length_eq`, which the provider proves directly: unit-speed geodesic of speed `γ.period`, conformal factor e^{2u}, so the speed scales by e^{u}.
- **P5 Squeeze.** `tendsto_exp_quotient_sub` gives a uniform Taylor bound |e^x − 1 − x| ≤ x² for |x| ≤ 1. `tendsto_intervalIntegral_at_zero` gives uniform convergence of the integrand over [0,1] by a compactness argument. `continuousAt_phi_of_continuation` uses `Library.Measures.continuous_geodesic_from_reference` with `hb_per` and `hb_pt` to get joint continuity of (s,u) ↦ f_i(traversal γ_s u). The inequalities are reversed correctly for s < 0. The two one-sided limits are combined through `nhdsLT_sup_nhdsGT`, and `hasDerivAt_iff_tendsto_slope_zero` gives the two-sided derivative.
- **P6 Change of variables.** `intervalIntegral.integral_comp_mul_right` with c = γ.period ≠ 0 turns L(0)·∫₀¹ into ∫₀^{period}. Correct.
- **Geodesic first-variation argument.** The source says "the curve variation vanishes by stationarity". The formalization replaces stationarity with an envelope-theorem argument from two-sided minimality. In the no-conjugate-points interior, Crofton says every closed geodesic in the class has period equal to the class length, so the continued geodesic minimizes at every nearby metric. The upper and lower comparisons then cancel the curve variation to first order. This is a valid, slightly stronger route that uses only the hypotheses in force, and it is the route the expansion recorded (Steps 2–3). The metric-variation term "f_i per unit arclength" appears as the derivative of e^{s f_i} at s = 0.
- **Proof inputs.** GE-S5-continue, GE-S4-crofton, GE-S5-exist and GE-D2-radial (`radial`, `radialMap_inverse`) are used. GE-D1-area is used only implicitly: it appears in Crofton's first two conjuncts, which the proof skips with `.2.2`. Declaring it is harmless (a superset), not a defect.

## Chronology and migration

- The node history shows the freeze `c9be2cdb1` (after statement review `bab606965`), the expansion `34fe0af3e`, the expansion PASS `10e253f32`, then the provider's first commit `c98c4fbf1` (Lead 2 Antigravity selection sketch). `git merge-base --is-ancestor c9be2cdb1 c98c4fbf1` holds. The only later change to the provider is `d0134dd58` (removal of the self-import cycle and the rename to `nhdsLT_sup_nhdsGT`). The provider does not predate the freeze.
- `git diff c9be2cdb1 9d3ce1589` of the frozen module shows only the added provider import and the body change from `by sorry` to `Provider.conformalLengthVariation g hAux o f t ht i`. The statement text is unchanged, and the fingerprint is equal before and after.
- The GrassmannianPorted import substitution appears only in the transitive provider imports (manifest `provider_project_imports`). It does not touch this node's frozen or provider file. This is consistent with the approved migration and an unchanged statement.

## External stub attribution

- The checker reports exactly GE-X-liouville, GE-X-morseTracking and GE-X-symplecticReturn. The axioms log shows `sorryAx` together with the three standard axioms only.
- The stub modules enter through the transitive provider closure listed in the manifest:
  - `Frozen.Paper.ExternalLiouville` is imported by `Provider.Paper.LiouvilleAdmissible`.
  - `Frozen.Paper.ExternalMorseTracking` is imported by `Provider.Paper.UniformHyperbolicTracking`.
  - `Frozen.Paper.ExternalSymplecticReturn` is imported by `Provider.Paper.PeriodicJacobi.NormalSliceFixed`.
  - All three providers are in the manifest's import list and are reached through the Crofton and OrbitContinuation providers.
- All three stubs are `external: true` and `statement-frozen`, each with a PASS statement review: ctx_9fbe9b5a20d1 (Liouville, PSU §3.6); ctx_5a844ccc4a16 (Gouëzel–Shchur Thm 1.1); ctx_3541524a39d7 (Contreras §2, v3, after two FAILs).
- I spot-read the three frozen statement paragraphs against their quoted sources. The Liouville specialization, the 92λ²(C+δ) Morse bound with the Gromov-product hyperbolicity hypothesis, and the symplectic linearized return with the Jacobi-field identity all match their citations. I did not redo those statement reviews.

## Findings

- **E1 (non-blocking, evidence hygiene; not against this node).** `check-names` on `campaign/reviews/selection-expansion-v3.md` fails with 8 distinct unresolved names, and the Lean probe failed on an environment import error (`import TauCeti.Analysis.Calculus.TangentCon`). By grep, five of the names exist in project sources: the scoped namespace `TauCeti.MetricCInfty`, `isOpen_of_smooth_families`, `smooth_metric_interpolation`, `conformal_traversal_length` (in `formalization/` and in other providers) and `classCurrent` (a let-binding in `ClosedCurveCurrent`). `MarkedOrbit.period_pos` resolves through dot notation, since the provider compiles with `γ.period_pos`. `nhdsWithin_Iio_sup_nhdsWithin_Ioi` is an old Mathlib name; the provider uses `nhdsLT_sup_nhdsGT`, which compiles. `Measure.smul_prod` belongs to another node's section of that review. None of these names affects the GE-S5-variation proof or statement. I record this so the coordinator can decide whether the expansion review needs a name-hygiene erratum.
- No finding against the statement, the proof route, the use of frozen inputs, the chronology or the stub list.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-S5-variation | PASS (conditional on GE-X-liouville, GE-X-morseTracking, GE-X-symplecticReturn; not complete) |

## Not checked

- No Lake build or axiom run by me. I relied on the post-switch axioms log and the integration manifest, as instructed.
- No full re-review of the three external stub statements beyond the spot-read, and no review of the proofs of GE-S5-continue, GE-S4-crofton or GE-S5-exist (all accepted).
- The Lean probe in `check-names` did not run because of the environment import error, so Mathlib-only names were not machine-resolved.
