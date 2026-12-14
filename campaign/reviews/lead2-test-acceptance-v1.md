# Lead 2: GE-S4-test acceptance review (v1)

- Reviewer: Dispatch `ctx_8fbbae43af2f` (Task `task_6ecd350e45fc`, Orca session `73246dbc-249a-446d-b556-f7c94a1e2613`), agent claude / model claude-opus-5-5 / effort medium, role reviewer, stage acceptance. I wrote nothing in the currents package.
- Date: 2026-12-14
- Candidate: `0214d56ddfcdab970ad6852b080ddf22a48c98e9` on formalize-thm11. It is contained in main HEAD `612d3b5545d9`. `git diff 0214d56dd HEAD` is empty for the node, frozen and provider files, and the working tree is clean for them.
- Integration manifest: `campaign/reviews/lead2-test-integration-v1.json`, verdict PASS at `ff9213e36494`, conditional_on `{GE-S4-test: [GE-X-morseTracking]}`.

## Verdict

**GE-S4-test: PASS, conditional on the external stub GE-X-morseTracking.** It is not complete and must not be audited while that stub remains `by sorry`.

## Hashes

Computed with `campaign_ops.py receipt-hashes --commit 0214d56ddfcdab970ad6852b080ddf22a48c98e9 ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S4-test.md | dbce2d08702099d8eda1eae09995896aabeeba794ef798d6411ef7df3e9be6b2 |
| campaign/reviews/lead2-test-integration-v1.json | 44cf3a2c6d94e6fc58bc3b8149a8bfc50f7ae1cb982c713b67f9e0912d3fc20b |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentTestRepresentation.lean | 23bd47b9c8420c897d7cf99ff55889a4bf699e31fabb59562d46f2f7e46653c0 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CurrentTestRepresentation.lean | abce416013f8e45ec5220039cd7f60aee04da5125a37cac7384eddcae7a941b2 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean | 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4 |
| blueprint/nodes/GE-X-morseTracking.md | 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55 |
| paper/sections/04-currents.tex | d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8 |

## Commands I ran

- From `formalization_Yangyang`: `check_blueprint.py --root ../blueprint --lean GE-S4-test` exited 0. Log: `formalization_Yangyang/.lake/logs/accept-s4test-lean.log`. Relevant lines:
  - `OK   GE-S4-test: proved, conditional on external stub(s) GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete); unused proof_inputs ['GE-S4-radon']`
  - `WARN GE-S4-test: reviewer confirms intended Lean meaning of divByZero, Real.sqrt (see --review GE-S4-test)`
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead2-test-integration-v1.json` returned `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
- `check_blueprint.py --review GE-S4-test` printed no statement when run from the repository root, because it could not find the modules. I read the frozen module source directly instead.

## Conditional stub

- **GE-X-morseTracking**, frozen as `GrassmannianYangyang.externalMorseTracking` with `by sorry` and marked `external: true`. It is the only stub the checker reports, and it matches the manifest's `conditional_on`.
  - It states Gouëzel–Shchur, arXiv 1810.04579, Thm 1.1 faithfully:
    - the four-point Gromov-product δ-hyperbolicity condition;
    - a (λ,C)-quasi-geodesic on `[a,b]`, with no continuity assumed;
    - a geodesic segment parametrized isometrically on `[0, d(f a, f b)]`;
    - the conclusion `hausdorffDist ≤ 92 λ²(C+δ)`.
  - Both images are bounded and nonempty, so Mathlib's `hausdorffDist` is the true Hausdorff distance here.
  - It had a statement review: ctx_5a844ccc4a16, PASS.
- The stub reaches GE-S4-test only through `uniformHyperbolicTracking` (GE-S4-track), which supplies the `92·scale²·δ_hyp` constant. The provider never calls the stub directly. The integration `holes` check reports no other sorry, admit or axiom in the package's modules.

## Source fidelity of the frozen statement

The source is paper/sections/04-currents.tex:174-201, the proof of lem:current-continuity, and eq:current-test at line 190.

1. **Common cutoff.** The paper takes χ ∈ C_c^∞(M̃), nonnegative and equal to 1 on a ball. Lean takes `χ : ℂ → ℝ` in disk coordinates with:
   - `ContDiff ℝ ∞`, `HasCompactSupport`, `tsupport χ ⊆ disk` and `0 ≤ χ`;
   - `χ = 1` on `closedBall 0 r` with `0 < r < 1`.
   
   The paper chooses one χ for the whole sequence and its limit. In Lean, χ is quantified before `Formula` and used for every `gSeq j` and for `g`. Faithful.
2. **T_h and its lower bound.** The paper defines T_h(v) = ∫_ℝ χ(γ_v^h(t)) dt and says it is uniformly bounded below on the relevant lines. Lean states that `t ↦ χ (c t)` is integrable, and that `ψ x ≠ 0 → δ ≤ ∫ χ (c t)` with one δ > 0 for all metrics in the family. This is a sound reading of "relevant lines" as lines whose endpoint pair lies in supp ψ. Faithful.
3. **The linewise quotient.** The value `f (c 0, radial k g v) = χ(c 0)·ψ x / ∫ χ(c t)` holds for every continuous lift `c` of the k-geodesic through `v` whose unordered endpoint pair is `x`. This is the integrand of eq:current-test evaluated at the lifted unit vector.
   - The `divByZero` flag is intended. The paper sets the quotient to 0 where T_h = 0. In Lean, ψ x ≠ 0 forces the denominator to be at least δ > 0, and ψ x = 0 makes the numerator 0. So Lean's x/0 = 0 occurs only where the paper's convention already gives 0.
   - The `Real.sqrt` flag is intended. It appears only in the Poincaré distance hypothesis, where (1−|z|²)(1−|w|²) > 0 on the open disk.
4. **The integral identity, eq:current-test.** For every `ν`, every `lift` satisfying `(endpointCurrent k p hp).1` (the local lift) and every `α` that is the endpoint current `(endpointCurrent k p hp).2.2` of ν, Lean states `∫ ψ dα = ∫ f(z.1, radial k g z.2) d lift`.
   - This is eq:current-test for each (h, ρ) in the sequence and for its limit.
   - The `.2.2` relation already contains NoConjugatePoints, reversal invariance and flow invariance, matching the paper's hypotheses on ν.
5. **Uniform convergence.** The paper says joint continuity and a common compact support give uniform convergence of the integrands under radial identification. Lean gives continuous ambient functions `FSeq j` and `F` on `X = disk × UnitSphere g`, all with `tsupport ⊆ K` for one compact `K`, and `TendstoUniformly FSeq F atTop`. Faithful. The lifted integrands are restrictions of these functions to the incidence pairs.
6. **The auxiliary metric `h`.** Its universal-cover Riemannian distance is assumed to equal the Poincaré disk distance through `e`, and `p ∘ e = proj`. This encodes the conventions' "fixed auxiliary hyperbolic metric" and its disk model. These hypotheses are satisfiable because χ(M) < 0, so the statement is not vacuous.

The statement also matches the node prose (both paragraphs of the Statement) and the Conventions. The independent statement review (ctx_1fb1504e6d65) passed before the freeze at 9743151e5.

## Proof route and API

I read the provider `GrassmannianYangyang.Provider.currentTestRepresentation` (1378 lines) against Steps 1–4.

- **Step 1.** `build_cutoff_data` gets `scale` and `δ_hyp` from `uniformHyperbolicTracking` for the whole family `insert g (range gSeq)`. It gets a minimum endpoint separation `c₀` of supp ψ from `endpoint_min_sep`. It then builds a `ContDiffBump` with inner radius `r = max(1/2, tanh(R₁/2))` and outer radius `rOut`. Two bounds hold uniformly over the family:
  - the integral restricted to a common time window `Icc (-B_time) B_time` for starts with `|c 0| ≤ rOut`;
  - the lower bound `1 ≤ ∫ χ` when ψ x ≠ 0.
  
  This matches Step 1, with δ = 1.
- **Step 2.** `joint_lift_path` builds jointly continuous lifted paths over a compact parameter space: a sequence of isolated points plus its limit point. It uses Mathlib's `IsCoveringMap.liftHomotopy`, together with the joint flow continuity in clause 4 of `weakContinuityMeasures` (GE-S2-cont). I checked that this clause is in that frozen statement. `build_inc_endpoints` takes unordered endpoints from `jointEndpointContinuity` (GE-S4-end).
- **Step 3.** `build_ambient_family` applies Tietze extension (`exists_extension_forall_mem_of_isClosedEmbedding`) from the closed incidence subspace and multiplies by a disk cutoff. `tendstoUniformly_of_compact_support` then gives uniform convergence. This matches Step 3.
- **Step 4.** `integral_formula_of_linewise` takes the transverse representation (τ, ends) out of `endpointCurrent.2.2`.
  - It uses the uniqueness clause of `transverseDisintegration` (GE-S4-lift) to identify the given `lift` with the pushforward of τ × Lebesgue.
  - It then applies Fubini (`integral_prod`, with integrability from `lift_compact_lt_top`) and translation invariance (`integral_add_left_eq_self`), and splits on whether ψ(ends c) = 0.
  
  This is exactly Step 4 and the paper's "χ/T_h integrates to one along each relevant line".
- **Frozen inputs.** Each frozen input is used in the case its statement covers, and the compiler checks the instantiations. The properties the node attributes to `endpointCurrent` (local lift, transverse law, endpoint pushforward) follow from its Lean body in `Frozen/Paper/EndpointCurrent.lean`.
- **Chronology.** The freeze commit 9743151e5 (2026-12-13 22:56) is an ancestor of the commit that first adds the provider, 51d489015 (2026-12-14 05:37). After the freeze, the node changed only in its proof, proof_inputs and Lean-correspondence text, and the frozen module changed only in the permitted ways (it imports and links the provider). No provider or helper Lean predates the freeze.

## Findings (none blocks acceptance)

1. **(nit, metadata) GE-S4-radon is listed in proof_inputs but not used.** The checker says so, and neither the proof Steps nor the provider use it.
   - The provider proves the finiteness it needs (`lift_compact_lt_top`) directly from the local-lift clause.
   - Several modules the provider imports transitively (CoverComparison, DiskGeometry, TrackLimits, UniversalCoverMinimization) come in through other providers and are not direct uses.
   - Suggestion: drop GE-S4-radon from proof_inputs, or cite it where it is used.
2. **(nit, prose) Step 2 credits the jointly continuous lifted paths to GE-S4-end's "covering homotopy lifting argument".** In the provider they come from Mathlib's `liftHomotopy` plus the joint flow continuity of GE-S2-cont. GE-S4-end supplies only the endpoints. The Lean-correspondence paragraph states this correctly. The Step 2 sentence could be aligned with it.
3. **(nit, prose) Step 1 shows the lines meet the ball via Klein chord midpoints (|(a+b)/2|² = 1 − |a−b|²/4, which I checked).** The provider instead bounds the distance from 0 to the line by `log(4/c₀) + 2δ_hyp` using Gromov products (`line_hits_ball_of_ends`), then adds the `92·scale²·δ_hyp + scale` tracking slack. Both routes are correct. The prose route is not the one formalized.
4. **(observation) The integral clause is an equality of Bochner integrals and does not state that ψ is α-integrable.**
   - This is not a defect. The right side is integrable: f is continuous with compact support and the lift is finite on compact sets. The equality is proved through `integral_map` and `integral_prod`, not by both sides defaulting to 0.
   - Consumers that need α to be Radon should take that from GE-S4-radon.

## What I did not check

- I did not compile anything myself. The `proved` status comes from `check_blueprint.py --lean`, which I reran. The build, linters, fingerprints and import closure come from the integration manifest.
- I did not run the full axiom audit (`remote_verify.py`).
- I did not reread the source PDF of Gouëzel–Shchur. For the stub's fidelity I relied on the quotation in the node and on its statement review.
- I did not re-review the proofs of the accepted inputs GE-S4-track, GE-S4-end, GE-S4-lift and GE-S2-cont.
- I read the provider in full only at its main lemmas: Steps 1, 2 and 4 and the final assembly. The remaining analytic lemmas (Poincaré distance estimates, `linewise_cutoff_bounds`, `eval_ambient_on_line`) are covered by the compiler, and I did not reread them line by line.
