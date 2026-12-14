# lead1-theorem11-acceptance-v1: acceptance review of GE-T1.1

## Identity and scope

- Reviewer: Dispatch `ctx_22338e2da3ee`, Task `task_738988e74bc7`, terminal `structworker_2a30fbaf-f8f0-43b3-9648-826129fe131c`.
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance, package main.
- Independence: I authored nothing in package main or in any input node. Recorded authors are codex/gpt-6.3-astra, codex/gpt-6.2-sol and antigravity/gemini-4-neon-high.
- Target: GE-T1.1 (constitutional, interface v1, frozen `GrassmannianYangyang.theorem11`, fingerprint `n1:000000003c2782d0`, provider `GrassmannianYangyang.Provider.theorem11`).
- Candidate: `54e77c5f66ab41dc2cb3af895c37e719d29b98b0` on `formalize-thm11`. `git diff --quiet 54e77c5f6 -- <node, frozen, provider, paper, overleaf>` was empty, so the worktree matched the candidate for these paths when I read them.
- No Lake build and no compiler experiments. I wrote no proof content.

## File receipts at the candidate

These are the current files at the candidate commit. Commit hashes and historical file hashes in the prose below are a separate claim and are checked separately (see "Chronology").

Computed by `campaign_ops.py receipt-hashes --commit 54e77c5f66ab41dc2cb3af895c37e719d29b98b0 ...` (command output pasted):

```
sha256 1907c20205084fff9b6bd49adb0fb37e6419ac5dcde06f55af8c2b8663da8d2d  blueprint/nodes/GE-T1.1.md
sha256 51ee7f134646ab70aee99a979526f995b7d77b3ed6e9b9530f036c44352b15b0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem11.lean
sha256 e270b13f0a8e67d2a14fb35ad61f9a8947a5ac4e44c18bca84434f4263ada5cb  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Theorem11.lean
sha256 f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex
sha256 87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 91678095733fef9613bbed01658b0c12acb4f2a2e82c8f829726abae819c3b7c  campaign/reviews/lead1-theorem11-integration.json
sha256 fb6e7a566c9349dcf58eae714fb536822d753b47f6f2a8880370a75194ba0dd0  campaign/reviews/main-theorem11-expansion-v1.md
sha256 ae828d99cdf6a239f121a070e66ffe509e9501a4f87cd026cd7590d2c77e0a88  campaign/reviews/constitutional-statement-A.md
sha256 066e5032b5e864e5bc58c024245bb1be61a9f7a533f7e3ee927d8a4099309656  campaign/reviews/constitutional-statement-B.md
sha256 c2dc91d5a88388e544b2228eb329609303aac8bb7abff32bfc72e6be6359cad0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean
sha256 377f8d004d69da30d310181f5b9338d7abb355b3638a2290af826b03a9746d8e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualLineEquidistributedOnComplement.lean
sha256 bdeec82036f74213657b961a79d48974d391a6270e61f05f2b7a244ce86ab85d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualLineEquidistributedOnInterior.lean
sha256 21ea2fd0cdd8f640ebb8a808189a5688b57e54b8e0261791fc33d4861d821fa5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualOfComplAndInterior.lean
sha256 1a70dede9b226d92d5d956b2ab0db3be38885367df61fab72cb799d40b9bb660  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DenseLineLifts.lean
sha256 01937f52fe8ad634ff6fa956a663dfffb62f6d3cc751392c6e5999e2ba4a247e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean
sha256 18e3cf62bc6ec4073945b2d125317bce945bffe38acd67e429bb8493327660b2  formalization_Yangyang/GrassmannianPorted/Paper/Definitions/Measures/Projected.lean
```

The node, frozen, provider and three review hashes equal the `file-hashes` row of `lead1-theorem11-integration.json` (manifest commit `2c704afb9`). The candidate's own changes are only `campaign/checkpoints/lead-currents.md` and the integration JSON, so the manifest's rows carry to the candidate.

## Verdict

**GE-T1.1: PASS, conditional on exactly these 17 external stubs:** GE-S4-Bonahon, GE-T2.10, GE-T2.11, GE-T2.8, GE-X-abbondandoloMajer, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-contrerasOliveira, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-swCriterion, GE-X-swOperator, GE-X-symplecticReturn, GE-X-whitneyApproximation, GE-X-whitneyEmbedding. It is not complete and must not be audited while any of these remain.

Gate disposition: the integration manifest has one failed row, `provider-chronology`. I examined it below. My judgment is that it has no mathematical consequence: the expansion reviewer passed exactly the provider bytes that are live now. This PASS is the "later acceptance PASS" the row requires. Canonical acceptance still needs the owner's `expansion_chronology_waiver`, which is not yet in `campaign/events.jsonl` (grep for `expansion_chronology_waiver` returned nothing at review time). I cannot grant that waiver.

## Source correspondence of the frozen statement

Source read: overleaf/sections/01-introduction.tex:25–43, paper/sections/01-introduction.tex:3–45 and 170–177, paper/sections/06-conclusion.tex:15–48. The two theorem texts match each other except for the `\GrassmannianProbability{g}` macro versus `\Lambda_g`. Paper 01:12–20 defines `G_1(M)`, `m_g` and `Λ_g` as the image of `m_g` under `(x,v) ↦ (x,[v])`. Overleaf 01:25–26 says ℓ_g counts each traversal and allows repetition and self-intersection.

Frozen statement: `∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → MarkedOrbit g, ProjectedEquidistributed γ (lineProjection g) (lineProbability g) ∧ Dense (⋃ j, lineProjection g '' (geodesicFlow g).orbit (γ j).point)`.

| Source element | Lean | Finding |
| --- | --- | --- |
| closed connected smooth surface, possibly nonorientable | `finrank B = 2`, `IsManifold 𝓘(ℝ,B) ∞`, `CompactSpace`, `T2Space`, `ConnectedSpace`, `SecondCountableTopology`; no orientation hypothesis | match |
| residual `R ⊂ Met^∞(M)` | `∀ᶠ … in residual (SmoothMetric B M)` (C^∞ topology per GE-D1-metric; reviewed in both constitutional reviews) | match (eventually in the residual filter means it holds on a set with meagre complement) |
| one sequence for each g, valid for every H | `∃ γ, ProjectedEquidistributed …`, whose body (`Projected.lean:25–28`) is `∀ H : C(Z, ℝ), Tendsto …` | quantifier order ∃γ ∀H is correct |
| numerator Σ_{j≤N} ∫_0^{ℓ(γ_j)} H(γ_j(s),[γ̇_j(s)]) ds; denominator Σ ℓ(γ_j) | `∑ j ∈ range (n+1), ∫ t in 0..(γ j).period, H (q (φ t (γ j).point))` over `∑ j ∈ range (n+1), (γ j).period` | match under N = n+1. Prefixes are nonempty, so the denominator is ≥ `period_pos` > 0 |
| `ℓ_g(γ_j)` counts each traversal | `period` is any positive return time (`PeriodicTrajectory.apply_period`, `period_pos`), not necessarily minimal | full positive marked periods with multiplicity; match |
| nonconstant closed geodesic | `exists_apply_ne` (not a rest point) plus unit speed via GE-S1-curves | match |
| limit ∫ H dΛ_g on C(G_1(M)) | target `lineProbability g = g.liouville.map g.line`; tests `C(TangentLines g, ℝ)` | match after the fixed-metric identification below |
| "in particular … dense in G_1(M)" | `Dense (⋃ j, line '' orbit (γ j).point)` | strengthening: the same witnessing sequence. Its lifts are a subset of all closed-geodesic lifts, so the paper clause follows. Recorded as a project strengthening in the node and by both statement reviews |

Fixed-metric projective line-space identification. `TangentLines g` is `UnitTangent.Lines I M B`, the TauCeti `ProjectiveBundle`, an associated bundle of the g-orthonormal frame bundle with fibre `ℙ ℝ B`. `ProjectiveBundle.fiberHomeomorph b : ProjectiveBundle … b ≃ₜ ℙ ℝ (T_bM)` identifies each fibre with the actual lines of `T_bM`. `lineOf` sends `v` to `(fiberHomeomorph _).symm (Projectivization.mk v)`, which is the span of v. So `lineProjection g` is `(x,v) ↦ (x,[v])` under this identification. The metric enters only through the frame model, and the fibrewise homeomorphisms transport the tests and the pushforward law. This agrees with the node's "Project representation" paragraph. I checked the definitions (`Lines.lean:31–42`, TauCeti `Projectivization/Basic.lean:98–112`, `NonzeroVector.lean:89–91`). I did not re-prove continuity of the global identification across frame changes; both constitutional statement reviews accepted it.

## Proof route (provider at the candidate)

The provider (`Provider/Paper/Theorem11.lean`, hash above) instantiates `residualOfComplAndInterior` with `s = {g | NoConjugatePoints g}` and `P g := ∃ γ : ℕ → MarkedOrbit g, ProjectedEquidistributed γ (lineProjection g) (lineProbability g)`. It uses `closedNoConjugate` for closedness, the GE-S6-C event for `hc` and the GE-S6-O event for `ho`. It then uses `filter_upwards`, `obtain ⟨γ, hγ⟩` and returns `⟨γ, hγ, denseLineLifts hγ⟩`.

1. **Same predicate on both regions.** The GE-S6-C conclusion is `∀ᶠ g : ↥{…}ᶜ in residual _, ∃ γ : ℕ → MarkedOrbit g.val, ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val)`. GE-S6-O states the same body over `interior {…}`. Both are syntactically `P g.val`, as the glue hypotheses `hc`/`ho` require, so the predicate is identical and the metric in P is the ambient `g.val`. The set is the same `{g | NoConjugatePoints g}` (GE-D1-region) in GE-S2-closed, GE-S6-C, GE-S6-O and the provider.
2. **Closedness and gluing.** `residualOfComplAndInterior (hs : IsClosed s) hc ho : ∀ᶠ x in residual X, P x` is the general topology fact in paper 06:36–41: `sᶜ ∪ int s = X ∖ ∂s`, ∂s is nowhere dense for closed s, and relatively meagre sets of open subspaces are meagre. GE-S2-closed provides exactly `IsClosed {g | NoConjugatePoints g}`. Correct.
3. **Density for the very sequence.** `denseLineLifts` takes `h : ProjectedEquidistributed γ (lineProjection g) (lineProbability g)` for an implicit `γ` and concludes density of `⋃ j, lineProjection g '' orbit (γ j).point` for the same γ. The provider passes the `hγ` it just destructured, so density is about the sequence whose cumulative law converges, and the pairing happens before the witness is returned. The quantifier order is preserved, and the choice of γ does not depend on H. The math in paper 06:42–45 is full support of Λ_g plus a bump test. That proof belongs to GE-S6-dense (audited) and was not re-judged here.
4. **Arclength interpretation (paper-level edge, GE-S1-curves).** The frozen statement is in trajectory form, and the provider does not use GE-S1-curves. The checker reports `unused proof_inputs ['GE-S1-curves']` in `integration-main/20261214T200505Z/blueprint.err`. This is the intended paper-only edge. By the forward clause of `closedGeodesicOrbits`, each `γ : MarkedOrbit g` gives `c t = baseProjection g (geodesicFlow g t γ.point)` with `IsClosedGeodesic g c γ.period`, meaning positive period, `Function.Periodic c ℓ`, geodesic and unit speed. It also gives `(geodesicFlow g t γ.point).val = (c t, ċ t)` for all t. Then `lineProjection g (φ_t γ.point) = (c t, [ċ t])` pointwise, so each Lean numerator term equals `∫_0^{T_j} H(c_j(s),[ċ_j(s)]) ds` with `T_j = ℓ_g(c_j)` (unit speed). The denominators agree as well. Because c is T-periodic, `orbit = {φ_t p | t ∈ ℝ}` has the same line image as the lift of c_j over [0,T_j]. So the dense set is exactly the union of the tangent-line lifts of these curves. The node's Step 3 says the same, and the Lean correspondence states that "Step 3 interprets the frozen trajectory statement in the paper's notation". The edge is properly paper-level and correctly sourced. The reverse clause of GE-S1-curves is not needed.

Source correspondence of the two regional conclusions. Paper 06:18–23 (on 𝒞: Li–Staffa ∩ rigidity gives base-equidistributed sequences satisfying eq:grassmannian) is GE-S6-C, which is accepted (`conclusion-c-acceptance-v1.md`). Paper 06:25–34 (on 𝒪: individual convergence, then averaging with total length → ∞) is GE-S6-O, which is accepted at `67c6990e2` (`lead1-interior-lines-acceptance-v1.md`). GE-S6-O already gives the cumulative projected statement on `interior N`, so the paper's averaging argument sits inside GE-S6-O, not in GE-T1.1. The use of `interior N` for 𝒪 and `Nᶜ` for 𝒞 matches the paper's `𝒞 ∪ 𝒪 = Met ∖ ∂𝒩`.

Exact roles of the inputs: GE-S2-closed gives closedness. GE-S6-C and GE-S6-O give the two relative events. GE-S6-glue gives ambient residuality. GE-S6-dense gives density for the same γ. GE-D1-region defines N. GE-S1-curves is the paper-only arclength interpretation and has no Lean use. The statement inputs GE-D1-* supply the frozen vocabulary. No input is used beyond the exact case it states.

API: a minimal composition with no helpers. It does not reprove anything an input states. The `Adapt …` bullets name historical declarations (`surface_main_reduction`, `arclength_conclusion`, `main_of_individual` at `836d63c`) as inspiration. The live provider does not import them, which is acceptable.

## Conditional closure

The checker line (`integration-main/20261214T200505Z/blueprint.err`) reads: `OK GE-T1.1: proved, conditional on external stub(s) GE-S4-Bonahon, GE-T2.10, GE-T2.11, GE-T2.8, GE-X-abbondandoloMajer, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-contrerasOliveira, GE-X-liStaffa, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-swCriterion, GE-X-swOperator, GE-X-symplecticReturn, GE-X-whitneyApproximation, GE-X-whitneyEmbedding …`. This matches the manifest's `conditional_on` and the brief, which list the same 17 nodes. Each of the 17 node files has `external: true`, status `statement-frozen`, and exactly one `scope: statement | verdict: pass` log line. GE-T2.8, GE-T2.10 and GE-T2.11 are paper-numbered restatements of cited results (BLP Cor. 4.2, Strohmaier–Witten Prop. D.2, Contreras Thm C(i)), so they are correctly treated as external. I did not re-judge the citation fidelity of the 17 stubs; their own statement reviews own that. The `holes` row passed (no sorry/admit/axiom outside frozen stubs). Note: the node frontmatter commit `0945383b8` says "conditional on 18 cited stubs", but the checker now reports 17. The checker is authoritative, and the label shrank as intended.

## Chronology

Commit times are from `git show -s --format='%H %cI'`, and launch times from the manifest's `review-chronology` row and `campaign/events.jsonl`:

| Event | Time (UTC) | Ref |
| --- | --- | --- |
| Frozen statement first added | 2026-12-13 20:20:00 | `58be8bcaa` |
| Constitutional statement reviews launched (A, B) | 2026-12-13 20:56:14 / 20:56:23 | ctx_848429e196ad, ctx_9b788ceac6d7 |
| Verdicts committed | 2026-12-13 21:13:58 | `cb92b1094` |
| Freeze | 2026-12-13 21:21:44 | `4d31009c1` |
| Owner decision: sketch GE-T1.1 top-down "so the end-to-end skeleton of Theorem 1.1 compiles early" | 2026-12-14 02:56:54 | msg_04393c89db27, events.jsonl line 3195 |
| `proof_inputs += GE-D1-region` | 2026-12-14 03:21:20 | `9054b6f6e` |
| Node sketch and provider added | 2026-12-14 03:21:36 | `00ba50ae4` |
| Expansion review launched | 2026-12-14 03:30:18 | ctx_efad070460ee |
| Expansion PASS published | 2026-12-14 03:36:45 | `98ebe88f0` |
| Frozen body linked to provider | 2026-12-14 12:30:59 | `c54de1257` |
| `layer: paper`; status formalized | 2026-12-14 12:47:35 | `0945383b8` |
| Candidate | 2026-12-14 20:08:31 | `54e77c5f6` |

Findings:
- The provider does **not** predate the freeze (03:21:36 > 21:21:44 the previous day). The fail condition in this brief ("provider or helper Lean predates its node's freeze") is not met.
- The provider predates the expansion launch by 8m42s. That is the single failed manifest row. The expansion review (`main-theorem11-expansion-v1.md` lines 13–22) recorded provider sha256 `e270b13f…` at `00ba50ae4`. This equals the candidate receipt above. `git log` shows no commit to `Provider/Paper/Theorem11.lean` after `00ba50ae4`. The expansion reviewer therefore reviewed the live provider and expansion together, and no proof content was added after its PASS. The only later changes are the frozen body's `import` and `:= Provider.theorem11` link (`c54de1257`) and frontmatter/review-log lines (`git diff 00ba50ae4 54e77c5f6` on node, frozen and provider).
- The deviation follows from the owner's step 3 in msg_04393c89db27 (top-down skeleton from frozen inputs). The inputs' Frozen modules existed at `00ba50ae4` (they were added between `4d31009c1` and `00ba50ae4`). Their proofs were not yet complete then, which is what "before completion of the frozen inputs" means. That matches the order the owner directed.
- Assessment: the failed row is procedural. It does not change what was reviewed. I recommend the waiver, but granting it is the owner's decision.

## Stale or open issues

- **N1 (nit, GE-T1.1 node, `Open issues`).** The `[note]` "The existing reduction still assumes individual convergence on O…" describes the historical `surface_main_reduction` (verified: its `ha` hypothesis is individual convergence on `interior N`). The live provider consumes GE-S6-O's cumulative statement instead. The note is not false, but it is stale for the current route, and the expansion review raised it as N1. It does not block. Rewording it as historical context, or deleting it, would avoid misleading readers.
- **N2 (nit, out of scope).** GE-S6-C's `[note]` says the proofs of GE-S1-generic and GE-T1.3 "remain open", but both are now accepted per the brief. Stale in GE-S6-C, not in this package.
- **N3 (evidence tooling).** `check_blueprint.py --check-names` on the four cited evidence files returned `OK` for the integration JSON and `FAIL` for the three review markdowns (12/13, 18/18 and 46/50 names unresolved). It also reported `NOTE no build output, so the Lean probe does not import …`. This is a missing build-probe environment, not a defect in the reviews: I confirmed by grep that the proof-relevant names exist in source (`theorem11`, `closedNoConjugate`, `residualLineEquidistributedOnComplement`, `residualLineEquidistributedOnInterior`, `residualOfComplAndInterior`, `denseLineLifts`, `closedGeodesicOrbits`, `IsClosedGeodesic`, `grassmannian_open_pos`, `velocity_lift`, `ProjectedEquidistributed`, `UnitTangent.line`, `surface_main_reduction`). I did not resolve every name in the constitutional reviews. Labelled unchecked.
- No `[open]` or `[doubt]` items are on GE-T1.1, and none are recorded as open doubts.

## Evidence reused, not repeated

From `campaign/reviews/lead1-theorem11-integration.json` (commit `2c704afb9`, verdict FAIL with `failed: ["provider-chronology"]`): status, node-gates, lean (`proved`), fingerprints (`n1:000000003c2782d0` recorded = live), importers (GE-C1.2 `n1:00000000495c6e5f` unchanged), freeze-to-current (only "imports its provider" and "body links the provider"), review-chronology, import-closure, file-hashes, source-provenance, quality, joint-import, holes and config-pins all PASS. integration-baseline and consumer-uses are SKIP. Oleans for `Frozen/Paper/Theorem11` and `Provider/Paper/Theorem11` exist under `formalization_Yangyang/.lake/build/lib/lean/` (listed, not rebuilt). `build: false` in the manifest. The full build and axiom check (`remote_verify.py`) is not part of this review.

## Not checked

- No Lake build, axiom print or `--lean` re-run. I relied on the manifest and its logs.
- The proofs of GE-S6-C, GE-S6-O, GE-S6-glue, GE-S6-dense, GE-S2-closed and GE-S1-curves, which have their own acceptances or audits. I checked only that their frozen statements give the exact cases used.
- The citation fidelity of the 17 external stubs.
- Global continuity of the metric-dependent frame model versus a metric-independent `G_1(M)` across frame changes, beyond reading the definitions.
- The text of owner messages msg_04393c89db27, msg_c289dacc9c9a and msg_61646581086b beyond their events.jsonl records (the decision quote at line 3195; the msg_c289dacc9c9a and msg_61646581086b references in lifecycle lines 8316 and 8718–8719).
