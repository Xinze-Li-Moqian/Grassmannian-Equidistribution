# Acceptance review: GE-S5-periodicIndex (geodesics), v1

## Reviewer and provenance

- Reviewer identity: `ctx_2d9ff44d6395` (Dispatch). Orca task `task_b743829322f6`, session `orca_session_id:82aeb44f-eaf8-49d0-b819-b2cf35371eb7`.
- Configuration: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Independence: I authored nothing in geodesics. Package authors on record are codex sessions (ctx_ec6c245163d9, ctx_810214783b06, ctx_d8d7b24a5214, ctx_e7f43c5d0ffd, ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193, ctx_8faa6c2760cb).
- Assigning lead: Lead 6, `run:run_458a0e90ef7b` (provenance task_0ea9d6c105ee / ctx_e7f43c5d0ffd).
- Date: 2026-12-14.

## Reviewed candidate and file hashes

Candidate `ae65e3ecf71692ca2af18c8f5a1725a4d0415b44` on `formalize-thm11`. Coordinator link `ae400e7fb50a16a63f7837f1ef61076e2e2c1452`, provider commit `e19c874dc4b66196a208c4ad458e5794c8cfa3df`, freeze commit `63d4c5618c3065146ccf5acf196d1568d569b82a`.

```
commit ae65e3ecf71692ca2af18c8f5a1725a4d0415b44
sha256 ea1c954d40ee7c7c5d1bbdca3571d1e5ba1b628f3087e5400070ea711d7846b7  blueprint/nodes/GE-S5-periodicIndex.md
sha256 2ff7490ad3aa332e37cfae19e294afd905fe287994e1189e53df39a21f8d80ba  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicIndex.lean
sha256 4a3b5cad2c5f934636c05d2131d03b97254f6a393fe6e27f7f2fe450b82459f8  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PeriodicIndex.lean
sha256 6801e47d9fccb6686114af7a0e7dd9ae9c5e71eec692d8cdd716997582759f1d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MinimizingPeriod.lean
sha256 3ee5def3ed7a257e73aa9a29153ccd5819016ecdffd43a233a69b991fb9cb80b  campaign/reviews/geodesics-periodic-index-integration.json
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 1c74b479d23cafa90c5aed0382068ac31ca3a457bce94e1d797dd08dc094d105  campaign/reviews/geodesics-periodic-statement-v1.md
sha256 286b317b1161ff932a2a7bd4c3321da3777a1d89ad19cb3a50a01afd57527887  campaign/reviews/geodesics-periodic-children-expansion-v1.md
(computed by: campaign_ops.py receipt-hashes --commit ae65e3ecf71692ca2af18c8f5a1725a4d0415b44 <the eight paths above>)
```

The node, frozen and provider files were clean in the working tree, as `git status --short` showed. Their hashes match the `file-hashes` check of the integration manifest.

## Reused mechanical evidence

I reused the scoped integration PASS `campaign/reviews/geodesics-periodic-index-integration.json` (sha256 3ee5def3…cb80b, at commit ae400e7fb). It reports:

- `lean`: proved.
- `fingerprints`: n1:0000000091f2c171, recorded and live.
- `freeze-to-current`: only "imports its provider" and "body links the provider".
- `provider-chronology`: the provider was added at e19c874dc, after the freeze 63d4c5618.
- `holes`: none.
- `conditional_on`: `{}`.

The lead reports that the normal Lake build passed and that the provider's axioms were `propext`, `Classical.choice` and `Quot.sound`. I did not rerun the build or the axiom check. I checked chronology myself: `git merge-base --is-ancestor 63d4c5618 e19c874dc` holds. `git log` on the frozen and provider files lists dfea1a093 (frozen stub), e19c874dc (provider) and ae400e7fb (link), in that order. No external stubs are involved, so the target is accepted unconditionally.

## Finding-by-finding comparison

1. **Source fidelity (paper/sections/05-selection.tex:62–95).** The paper uses "length minimality in the class precludes negative second variation along a periodic normal field". It notes that on a one-sided geodesic the scalar coefficient in a parallel normal frame is antiperiodic. The node generalizes this to every metric without conjugate points, every marked orbit, and σ = ±1. It uses an antiperiodic or periodic parallel unit normal N and a coefficient y with the same sign. That is exactly the paper's periodic normal field, either periodic or written as two antiperiodic factors. The conclusion I = ∫₀ᵀ (y′² − K y²) ≥ 0 is the needed "no negative second variation". PASS.

2. **Frozen statement vs node.** `GrassmannianYangyang.periodicIndex` matches the node's hypotheses one for one:
   - σ = −1 ∨ σ = 1.
   - The total-space map of N is C∞.
   - `alongCurve (leviCivitaConnection) c N t = 0`, ⟨N, c′⟩ = 0 and ⟨N, N⟩ = 1 for every t.
   - `∃ ht : c (t+T) = c t, ht ▸ N (t+T) = σ • N t`. Every `TangentSpace IB x` is the model space `B`, so this transport is the identity in `B`, which is the correct comparison at equal base points.
   - y is C∞ and y(t+T) = σ y(t).
   - The metric throughout is `g.toRiemannianMetric`, put in through `letI`.

   The conclusion is `0 ≤ ∫ t in 0..γ.period, (deriv y t)^2 - g.scalarCurvature (c t) / 2 * y t ^ 2`. The checker's divByZero note concerns `/ 2` with the literal 2, so no division by zero can occur and the Lean meaning is K = Scal/2, as the Conventions intend. Confirmed. PASS, with finding 7 below.

3. **Antiperiodic seam cancellation.** `exp_smul_eq_of_transport` rewrites N(t+T) = σN(t) and y(t+T) = σy(t) and uses σ² = 1. This makes exp_{c(t+T)}(s·y(t+T)N(t+T)) = exp_{c(t)}(s·y(t)N(t)), so every varied curve `F s` is T-periodic (`hperiod`). This matches Step 1, and no seam vanishing is assumed. PASS.

4. **Covering homotopy and normal local minimum.** `HasMonodromy.exists_of_loop` gives δ for the unvaried loop. Since `F 0 = c`, this is `g.represents δ γ`, so δ is chosen to fit γ and is not assumed. `HasMonodromy.eventually_of_continuous` then lifts the jointly continuous variation, so `HasMonodromy p δ (F s ∘ (·*T))` holds for every s near 0 with the same δ. This is Step 4's covering-homotopy argument, with the base point free to move. Each competitor is C∞, so it is piecewise C¹ on [0,1]. `minimizingPeriod` then gives `ofReal T ≤ loopLength`. `pathELength_comp_of_monotoneOn` rescales [0,1] to [0,T], and the unit-speed curve has length `ofReal T`. Together these give `IsLocalMin (s ↦ pathELength (F s) 0 T) 0` in ℝ≥0∞. TauCeti's `indexForm_sub_starProjection_nonneg_of_isLocalMin_pathELength_exponentialVariation` turns this into I(J⊥, J⊥) ≥ 0. Its hypotheses are a geodesic on (0,T), constant speed C = 1 > 0, and a C³ field on [0,T]. It has no endpoint hypothesis, which is correct for exponential variations, where D_s∂_s = 0. Since ⟨J, c′⟩ = 0 and |c′| = 1, the projection vanishes (`hproj`). PASS.

5. **Scalar curvature convention.** `indexFormIntegrand` is ⟨D_tV, D_tW⟩ − ⟨R(V, γ′)γ′, W⟩. `curvatureTensor_eq_scalarCurvature_div_two_smul` gives R(w,u)v = (Scal/2)(⟨u,v⟩w − ⟨w,v⟩u). For w = N and u = v = c′ this is (Scal/2)N, so ⟨R(N,c′)c′, N⟩ = Scal/2 = K. Combined with `indexFormIntegrand_smul_of_parallel`, which uses D_tN = 0 and |N| = 1, the integrand is y′² − (Scal/2)y². The sign is internally consistent, because the second-variation theorem, the index form and the scalar curvature all come from the same TauCeti curvature tensor. `g.scalarCurvature_def` identifies the frozen `g.scalarCurvature` with the Levi-Civita scalar curvature of h. This matches Step 2's ⟨R(V,W)W, V⟩ = K(…). PASS.

6. **Exact frozen proof inputs.** The proof cites GE-L5.1 (`GrassmannianYangyang.minimizingPeriod`). The node states it for any deck transformation δ, any γ representing δ, and any piecewise C¹ loop on [0,1] with monodromy δ, with the conclusion T ≤ length. The frozen statement is `minimizingPeriod (hg) (γ) (hγ : g.represents δ γ) (c) (hc : IsPiecewiseContMDiffOn … 1 c 0 1 ∧ HasMonodromy (UniversalCover.proj (x₀ := o)) δ …) : ENNReal.ofReal γ.period ≤ g.loopLength c`, for an arbitrary base point o. The provider uses exactly this case, with o = c 0. `g.loopLength c` unfolds to `pathELength IB c 0 1`. `HasMonodromy` unfolds to the existence of a lift l with q ∘ l = γ and l 1 = δ • l 0, as Step 4 requires. The other frozen statement inputs (D1-metric/orbit/flow/sphere/base/region, D5-class) are used only as types, and all are audited or accepted. PASS.

7. **Non-blocking: the node Statement says more than the frozen export.** The node Statement's second paragraph claims the length expansion T + s²I/2 + o(s²). The frozen theorem exports only I ≥ 0, and the provider never states the expansion: it uses the second-derivative theorem from TauCeti internally. This scope decision is recorded in the statement review (geodesics-periodic-statement-v1.md, "Scope decision on length expansion"). The node's Lean correspondence also says "The frozen conclusion is the nonnegativity of the real interval integral". The source and the consumer GE-S5-periodic need only the inequality, so this does not affect correctness or consumers. I recommend that a later edit mark the expansion sentence in the Statement as an internal proof fact, or move it to the Proof, so the Statement and the Lean target coincide. Not a FAIL.

8. **Route and API.** The informal Steps 1–5 are a correct proof. The Lean route skips Step 3's hand-made Taylor estimate in favour of TauCeti's moving-endpoint second-variation theorem, and the Lean correspondence discloses this. The private helpers (`exp_smul_eq_of_transport`, `indexForm_eq_scalar`) are small and well scoped. The API is sensible. PASS.

## Verdict

- **GE-S5-periodicIndex: PASS** (unconditional; no external stubs). Finding 7 is a non-blocking recommendation.

## Not checked

- I did not run a Lake build, the axiom check (`--deep`) or `check_blueprint.py --lean`. These come from the integration PASS and the lead's report.
- `check_blueprint.py --review GE-S5-periodicIndex`, run from the project root with `--root blueprint`, could not resolve the frozen modules ("module file(s) not found"; the Lake directory is formalization_Yangyang). I read the frozen statement directly from the committed file instead.
- I did not reverify the TauCeti library lemmas' proofs; they are covered by the build.
- I did not reread the other geodesics nodes, which this assignment does not cover.

## Name check

From the project root, `check_blueprint.py --root blueprint --check-names` left 16 of 19 names unresolved, because it does not look in the nested Lake directory formalization_Yangyang. Rerun from inside that directory with `--root ../blueprint --check-names ../campaign/reviews/geodesics-periodic-index-acceptance-v1.md`, it printed:

`OK check-names: 1 file(s), 19 distinct name(s), 19 found in sources, 0 by Lean probe, 0 unresolved`

This section names no Lean declarations.
