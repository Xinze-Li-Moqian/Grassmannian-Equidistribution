# Acceptance review: GE-S6-quotient (special), v1

Verdict: **PASS, conditional on exactly the external stubs GE-X-GR-model and GE-X-GR-strip** (proved modulo cited results frozen as `by sorry`; not complete, not auditable while either stub remains).

## Identity and provenance

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, scope acceptance.
- Terminal handle: structworker_b8299979-175f-4cf5-8e67-dfab2fc7d8a5
- Orca Task: task_6a9e8311a07d; Dispatch: ctx_8e81a72ee521; Orca session orca_session_id:746b9e8c-c6b8-4965-8083-1ec0bc59da97.
- Independence: I authored nothing in package special. Authors per launches: codex (Statement lead, Frozen module and expansion) and antigravity (Lead 2, provider, helper modules and the shared StableLeafRelation library module).
- Reviewed candidate commit: 817c3b679ac2d82fa3000d1cab5983b82582aac4 (branch formalize-thm11). The candidate's own change is only the integration manifest; the Lean and node files are as at the link commit eb271bdd8e7e114fd008948379755748128d159c.

## Hashes

Pasted from `campaign_ops.py receipt-hashes --commit 817c3b679ac2d82fa3000d1cab5983b82582aac4 ...` (committed blobs):

| sha256 | path |
| --- | --- |
| d552d5d50a54f10997ae6cd9fb1ecb88d324138d27f519434e5410a4a13516ae | blueprint/nodes/GE-S6-quotient.md |
| 98c909b47b61d278c67c8d891d8870e6c3beebc5068413d7cd0b4cf114f1187b | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StripQuotient.lean |
| 4e1127065d5f0253741f7d4589924cebd675db62695c1bc23ea4581e595e3f81 | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StripQuotient.lean |
| eb083677dfc2ee35bfb3f69479b86e14e75668cac6f9fc4747079de78168e747 | formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/StableLeafRelation.lean |
| 64d8c4c9934ecd3c3fad26943a43c37c5aa97bc534f7605b83ed4912ec601339 | campaign/reviews/lead2-s6-quotient-integration-v1.json |
| 1f01550c52533b5186f90cd8422463e5af4265fb1f9a89de40281e4cf259526a | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StripQuotient/LocalProduct.lean |
| db9d67d42a2a85d5bb18cb26469466983c189c2d7bea945627fb79725d30f356 | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRModel.lean |
| 8ebe20129bb16d7de48be3f84fe27b5d17e8a6b65e65c60574ac5c396bd1388f | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRStrip.lean |

The first five equal the values in the Task.

## Mechanical evidence reused (not repeated)

- Integration manifest (schema campaign-integration-manifest/v2), verdict PASS, failed []. Checks: status, node-gates, lean, fingerprints, importers, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes, config-pins all PASS; integration-baseline and consumer-uses SKIP. Its status note: "GE-S6-quotient formalized, conditional on external stub(s) GE-X-GR-model, GE-X-GR-strip".
- I ran `check_blueprint.py --root ../blueprint --review GE-S6-quotient` from formalization_Yangyang (log formalization_Yangyang/.lake/logs/accept-s6-quotient-review.log, exit 0). It prints the elaborated statement and "Conditional: conditional on external stub(s) GE-X-GR-model, GE-X-GR-strip". It asks to confirm divByZero and Real.sqrt (see F6).

- `check_blueprint.py --root ../blueprint --check-names` on this report (run from formalization_Yangyang, log formalization_Yangyang/.lake/logs/accept-s6-quotient-names.log): `OK check-names: 1 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved`.

## Findings

**F1. Statement fidelity (pass).** Source paper/sections/06-conclusion.tex:48-61: for a closed oriented surface without focal points and χ<0, GR give a time-preserving quotient, expansive, topologically mixing, with local product structure on a compact metric space; fibres are singletons or compact intervals, each the injective projection of a transverse interval of parallel vectors cut by a horosphere in a maximal flat strip. The frozen `stripQuotient` gives: hypotheses χ<0, `Orientable`, and the scalar-Jacobi no-focal condition (j(0)=0, j'(0)≠0 ⇒ j·j'>0 for t>0); conclusion a compact metric `X`, a `Flow ℝ X`, a continuous surjection `q` with `q (Φ t z) = ψ t (q z)` for all real t, the fibre relation, GR Def. 1.1 expansivity (one ε, continuous surjective ρ fixing 0), local product up to orbit for all small ε, mixing, and fibres that are subsingletons or homeomorphic to [0,1], parametrized by lifts `c s` with the Euclidean flat-strip distance √((s−r)²+(t−u)²). This says what the source says. GR's "X is a 3-manifold diffeomorphic to T₁M" is not asserted; the paper's paragraph only uses a compact metric space, so the omission is correct. The frozen statement is unchanged since the freeze commit 1ec035bc6 apart from the ported-library import path and the replacement of `by sorry` with `Provider.stripQuotient ...` (I read the git diff of the frozen module from the freeze commit to the candidate).

**F2. Relation (pass).** The project relation is: lifts c, b with synchronous bounded distance for all real t and `d (b 0) (c t) − t → 0`. GR Def. 4.1 is the same strong stable leaf plus bi-asymptotic lifts. The stub GE-X-GR-model states Def. 4.1 as `stable c b` (B_c(b(u)) = −u for every u) for some lifts, plus bounded distance for every stable pair of lifts. `grRelated_iff_related` (StableLeafRelation.lean) proves the two equivalent. Direction ⇒ uses witnesses at u=0. Direction ⇐ uses the strip formula (Step 3) and `unique_stable_lift`, which uses GE-S4-hyp via `auxiliaryHyperbolicModel` to exclude a nonidentity deck transformation with B_b ∘ h⁻¹ = B_b and bounded forward displacement. The Lean signatures quantify exactly as in the node's Step 3.

**F3. Local product without shift (pass).** `unshifted_local_product` (LocalProduct.lean, about 100 lines, read in full) proves Step 4 as the node states it. For ε < e/2, choose η ≤ ε/2 below the stub's eventual radius and below a uniform-continuity modulus of ψ on [−1,1]×X. Then the shifted witness z lies in the unshifted W (forward ≤ η+ε/2 ≤ ε, backward ≤ η ≤ ε). Any w ∈ W is within 2ε ≤ e of z at every equal time, so expansivity with ρ = id puts w on z's orbit. The stub's own orbit clause is not needed; only its witness and expansivity are used. This is correct, and it matches the owner-checked reading "unique up to the flow orbit".

**F4. Fibres (pass).** The provider's `fibre_subsingleton_or_strip` takes `externalGRStrip` at a lift of the fibre's trajectory and identifies the fibre with the image of the section lines. Injectivity of s ↦ v_s comes from `unique_stable_lift` and the distance formula at time 0. A continuous bijection from compact Icc 0 L to the Hausdorff fibre is a homeomorphism, rescaled to [0,1]. This is the paper's injectivity argument (lines 61-66), reached through stable-lift uniqueness rather than the strip-preserving deck argument; both are valid.

**F5. External stubs: exactly two, faithful (pass).** The conditional list is exactly {GE-X-GR-model, GE-X-GR-strip}. Both are `external: true`, statement-frozen, and each passed a statement review (ctx_57fa6171612a, literature-quotientflow-statement-v1) plus the owner citation check (msg_30dbb9666cb9). Their frozen bodies are `by sorry`. They state:
(a) `externalGRModel`: GR Theorem A, Prop. 4.2, Def. 4.1, Def. 1.1 and Theorem 5.1(i),(iv),(vii). Local product is in the shifted form |τ| ≤ ε with the intersection inside one orbit, which is the p. 19 predicate without uniqueness of τ, as the stub's Conventions explain.
(b) `externalGRStrip`: GR Theorem 3.2, Lemmas 3.4-3.5. The section lines bounded from c at forward Busemann level 0 are an isometrically parametrized transverse interval of width L ≤ Q, and they also lie on the backward horosphere (H⁺∩H⁻).
Neither stub is stronger than the cited source in any way the consumer exploits. GE-S4-hyp is an accepted, non-external input. A textual scan of all seven provider and library modules finds no sorry, axiom, native-decide or implemented-by. The only match is the word "admit" in a LocalProduct.lean docstring. The manifest's holes check agrees.

**F6. Lean edge meanings (pass).** The only division is `scalarCurvature … / 2`, by a nonzero literal. The only `Real.sqrt` argument is (s−r)²+(t−u)² ≥ 0. Both fallbacks are therefore immaterial.

**F7. History (pass).** The node was frozen on 2026-12-14 at 10:14 (freeze commit 1ec035bc6). The provider, its helpers and the shared relation module were all first committed on 2026-12-14 at 13:08 (commit ef7f5cb65). None predates the freeze, which agrees with the manifest's provider-chronology check. The node body changed after expansion review only in status, provider front matter and the Lean correspondence section (diff from the expansion-review publication commit to the candidate).

**F8. API (non-blocking nit).** `GrassmannianYangyang/Library/Dynamics/StableLeafRelation.lean` is a shared Library module, but it imports `Provider.Paper.StripQuotient.{CoverMetric,Busemann,BusemannGradient,HyperbolicDeck}` and the frozen paper stubs `ExternalGRStrip` and `AuxiliaryHyperbolicModel`. A library layer that depends on one paper provider inverts the usual layering. The manifest's import-closure check passes, and the brief records the module as authorized (a314 / msg_34d0790e2d3e), so this does not block acceptance. A later refactor could move the Busemann and cover-metric helpers into Library, or move the relation module under Provider. Also, `stripQuotient` reproves the stub's `d`/`lifts`/`related` `let`-telescope verbatim in four declarations. Shared named definitions would make consumers (GE-S6-spec, GE-S6-nofocal, GE-S6-null) less brittle, but the frozen interface cannot change now.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-S6-quotient | PASS, conditional on exactly GE-X-GR-model and GE-X-GR-strip (not complete) |

## Not checked

- No recompilation: I relied on the integration manifest's lean/holes/quality checks. No `--deep` axiom audit, which is a milestone item.
- I did not reread the GR PDF (arXiv 1703.07455v2). Stub fidelity rests on the quoted excerpts in the stub nodes, which their statement reviewers and the owner checked, compared against the Lean statements.
- I did not review CoverMetric.lean, Busemann.lean, BusemannGradient.lean and HyperbolicDeck.lean (about 4600 lines) line by line. They are compiler-checked and sorry-free. I checked only that their exported names and roles match Steps 1-3 of the node and that the top-level provider and StableLeafRelation signatures quantify as the node's proof says.
- Other nodes of package special are out of scope.
