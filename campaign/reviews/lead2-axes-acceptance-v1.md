# Acceptance review: GE-S4-axes (`GrassmannianYangyang.orientationCoverAxisCounting`) v1

## Reviewer and provenance

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance, independent of the currents package (authored nothing in it).
- Dispatch: ctx_b95d5aa56ac8; Task: task_a1844c02b04d; Orca session orca_session_id:1a191fd8-4d2e-4b1f-bca3-a924d669790e.
- Date: 2026-12-14.
- Candidate: 997c27cb6df6dc9f223996c5e85b5c37d765d296 (contained in main HEAD f9fe7c431). `git diff --quiet 997c27cb6 HEAD` over the node, frozen, provider and helper files: no change. None of these paths has uncommitted changes in the main checkout.

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S4-axes | **PASS, conditional on exactly external stub GE-S6-GB** (`GrassmannianYangyang.gaussBonnet`, frozen `by sorry`). Not complete, and not auditable while that stub remains. |

## Hashes

`campaign_ops.py receipt-hashes --commit 997c27cb6df6dc9f223996c5e85b5c37d765d296 ...` (output pasted):

```
sha256 1e45418be4aa7deb1a280596cbfcaddc2601750f4a8f13c1f1c4bffa42711814  blueprint/nodes/GE-S4-axes.md
sha256 9c16953cade7955410ea865e00d9bb5b7ef62f1eb4b203ff91c2dd9d3c65ba44  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverAxisCounting.lean
sha256 eee90a8b7b437a13314b511530ce51ace5bd0826330a956bf6eafd95ea07ee3c  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientationCoverAxisCounting.lean
sha256 a4bc62f9174dfe3547c02b7da75e2b70a718ba365558d80b4955b022f34f26c9  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientationCoverAxisCounting/DiskAlgebra.lean
sha256 c207a18c2a2c5c0782c9d0f3b66d04b7551539e0443b279480870d88210f6f4b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedCurveCurrent.lean
sha256 fdd995854c574a87a9f28e6bd46495cfdfca6b547960afa84a63d50b545216e5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
sha256 59eba9d0207c1eb4dc495a17f048a6df6e5199ee0cc86b35a9dc486a703dd257  campaign/reviews/lead2-axes-integration-v1.json
```

The node hash matches the brief (1e45418be4aa7deb…) and the manifest hash matches the brief (59eba9d0…).

## Mechanical evidence reused (not repeated)

- Integration manifest `campaign/reviews/lead2-axes-integration-v1.json` (schema campaign-integration-manifest/v2, commit a9904cc4c, verdict PASS, `failed: []`). The candidate commit 997c27cb6 adds only this manifest.
- Its blueprint log `formalization_Yangyang/.lake/logs/integration-currents/20261214T064505Z/blueprint.err` line 3: `OK   GE-S4-axes: proved, conditional on external stub(s) GE-S6-GB (proved modulo cited results frozen as `by sorry`; not complete); unused proof_inputs ['GE-S4-hyp']`.
- No Lake build was run, per the Task.
- `check_blueprint.py --root blueprint --check-names campaign/reviews/lead2-axes-integration-v1.json`: `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
- `check_blueprint.py --root blueprint --review GE-S4-axes` printed no statement in this session. It reported `module file(s) not found`, apparently because it was invoked without the lake_dir context. I therefore read the frozen statement directly from the committed file (hash above). I count this as an unavailable tool print, not a finding against the package.

## Conditional on external stubs

- The list is exactly GE-S6-GB. That is what `--lean` (manifest log) and the brief report.
- The path is GE-S4-axes → proof_inputs GE-S4-hyp (accepted, conditional) → proof_inputs GE-S6-GB (`external: true`, statement-frozen). The faithfulness of the GE-S6-GB statement was judged in the earlier GE-S4-hyp reviews (`currents-hyperbolic-model-expansion-v1.md`, `currents-hyperbolic-model-disk-acceptance-v1.md`). I did not re-review it.
- **Observation (non-blocking, F1):** the provider does not use GE-S4-hyp; the checker reports it as an unused proof input. The provider's only frozen proof dependency is `GrassmannianYangyang.diskGeometry` (GE-S4-diskGeometry, accepted, unconditional).
  - This is mathematically consistent. The frozen statement takes the hyperbolic model as a hypothesis: the homeomorphism `e` to the disk together with the arsinh distance identity. So the existence of the auxiliary hyperbolic metric (GE-S4-hyp, via Gauss–Bonnet) is not needed for this step.
  - The conditional label therefore comes only from the proof_inputs graph. If the lead drops GE-S4-hyp from `proof_inputs`, the node becomes unconditional. That is the coordinator's decision. Until then, this PASS is conditional on GE-S6-GB.

## Source fidelity (paper/sections/04-currents.tex:31-51)

The source claims: for the projected parametrized curve, Jc = ĉ + τ_*ĉ. The axis stabilizer acts faithfully by translations, is discrete and hence cyclic. A two-sided primitive has its stabilizer in the index-two subgroup, so the axes split into two orbits. A one-sided primitive gives a single orbit with even downstairs traversal, so the two terms agree.

Here is how the frozen statement renders each claim:

1. **J and τ.**
   - `j = FundamentalGroup.map projection x` is the index-two subgroup inclusion.
   - The upstairs current uses `boundary.comp j` on the same pair space E. This is J: restricting invariance, with "the same boundary-pair space" as in the source.
   - τ_* is `up.map (action b)` for a coset representative `b ∉ range j`, where every element lies in `range j` or in `b * range j`.
   - The source's remark that this does not depend on the lift of τ is handled by quantifying over every such `b`.
   - Faithful.
2. **Jc = ĉ + τ_*ĉ.**
   - Lean gives `∃ down, (closedCurveCurrent h o boundary).1 (j γ) down ∧ down = up + up.map (action b)`, for every `up` in the upstairs graph of γ.
   - `j γ` is the class of the projected curve, and the graph is the frozen GE-D4-curve class law: multiplicity m on the orbit of the primitive axis.
   - Faithful.
3. **Discrete cyclic translation stabilizer.** The Lean form is `∀ δ, action δ z = z ↔ ∃ n : ℤ, root ^ n = δ` with `root ≠ 1`. This states the conclusion (a cyclic stabilizer) rather than the intermediate "translation/discrete" facts, which become proof steps. Acceptable; the statement review agreed.
4. **Two-sided case.** `root ∈ range j → Disjoint orbit (action b '' orbit)`: two disjoint upstairs orbits. Faithful.
5. **One-sided case.** `root ∉ range j → Even m ∧ up.map (action b) = up`, where `root ^ m = j γ` (or its inverse) and `root` generates the stabilizer. This gives even downstairs multiplicity and the agreement of the two summands. Faithful.
6. **Node conventions.**
   - The surface is closed, connected, smooth and 2-dimensional (`finrank B = 2`, compact, connected).
   - The auxiliary hyperbolic metric is encoded by the `e`/arsinh distance hypothesis. The node and statement review read h as the auxiliary hyperbolic metric.
   - The hypothesis χ<0 is not needed by this step and is absent, which is harmless.
7. **Division and sqrt (checker note "invZero, divByZero, Real.sqrt").** In the distance hypothesis, z and w lie in the open disk, so `(1-‖z‖²)(1-‖w‖²) > 0`. The square root is positive and the division is genuine. Edge semantics are never used. Confirmed intended.
8. **Non-vacuity.** For a hyperbolic metric h, all the hypotheses are satisfiable: Möbius deck maps extend to the closed disk and act on the circle and on E.

## Proof route vs expansion

The provider's main theorem (`Provider/Paper/OrientationCoverAxisCounting.lean:879-967`) follows the three expansion steps.

- **Step 1.**
  - `IsCoveringMap.map_injective` proves j injective.
  - `GrassmannianYangyang.diskGeometry` supplies the lines and ray limits, used as stated: line isometry, endpoint limits, ray-limit formula.
  - `deck_action_on_disk_props` gives an isometric, free, properly discontinuous deck action on the disk.
  - `exists_cyclic_primitive_stabilizer` produces a nontrivial, primitive `root` generating the stabilizer of the upstairs axis endpoints. It goes through `stab_acts_by_translation`, `stabilizer_cyclic_of_translation` and `stabilizer_commuting_fixes_ends`, which match the expansion's translation, discreteness and root-commutes arguments.
- **Step 2.**
  - `axisCounting_twoSided`: upstairs primitivity forces s = 1. A collision between the orbit and its b-translate gives a stabilizer element, hence an element of range j, hence b ∈ range j, a contradiction.
  - `axisCounting_oneSided`: root² ∈ range j by index two, s is even, primitivity forces s = 2, the downstairs exponent is 2·m_up, and `action b` preserves the orbit.
  - I read both proofs line by line. They are the expansion's arguments.
- **Step 3.** `axisCounting_assemble` rewrites the upstairs and downstairs graph measures as counting restricted to orbits (`haction_mkE`). It splits the full orbit as orbit ∪ b·orbit, then:
  - two-sided: uses `count_restrict_union_disjoint`;
  - one-sided: uses `union_self` and m = 2·m_up;
  - and `map_count_restrict_homeomorph` for the pushforward.
  It returns the downstairs graph witness `root, m, a₀, b₀`. This matches expansion Step 3.
- The frozen inputs are cited in exactly the cases used. `diskGeometry` is used only for its stated line, limit and ray clauses. `closedCurveCurrent` is unfolded by `rcases` to its definitional existential, which is the actual Lean body.
- Provider hygiene:
  - `grep` for `sorry|admit|^axiom|native_decide|implemented_by` in the provider and the DiskAlgebra helper: no hits.
  - The provider imports no `Frozen` module of its own node; it imports only `Frozen.Paper.DiskGeometry` (privately) and the statement-input frozen modules.

## Chronology (git log at the candidate)

| Event | Commit | Time |
| --- | --- | --- |
| Statement written (frozen file first appears) | a862af288 | 2026-12-13T22:54:44-05:00 |
| Statement review published (ctx_cbc90a4da3ad) | efe16f296 | 23:11:52 |
| Freeze | 18c2624c1 | 23:13:09 |
| Expansion written | 00e577e34 | 23:18:46 |
| proof_inputs += GE-S4-diskGeometry | 9fc9e3652 | 23:19:51 |
| Expansion review published (ctx_373ec3301142) | ce307b233 | 23:34:43 |
| Provider + DiskAlgebra helper first commit | 9a35b60a7 | 2026-12-14T01:41:07-05:00 |
| Frozen body `by sorry` → provider call; status formalized | a9904cc4c | 01:44:44 |

- The provider and its helper postdate the freeze and the expansion review.
- Since the freeze, the frozen file changed only in a9904cc4c, which added the provider import and replaced `by sorry` with `GrassmannianYangyang.Provider.orientationCoverAxisCounting h x`. The statement text is unchanged.
- Between the expansion review and the provider commit, the only node change was the added provider frontmatter and the "Provider implementation" paragraph. The Statement and Proof sections are unchanged.

## API and quality

- The helper module `DiskAlgebra.lean` exposes generic lemmas: Möbius disk algebra, `mkE`, counting restricted to a homeomorphic image, disjoint unions, and index-two subgroup facts (`indexTwo_sq_mem`, `indexTwo_conj_mem`, `indexTwo_left_mul_coset`). Their names and scopes are sensible.
- The main-file lemmas are `private`.
- Nit (no action required): `axisCounting_assemble` restates the closed-curve class law inline rather than through the frozen definition. That is fine for a private helper.

## Findings

- F1 (observation, non-blocking): GE-S4-hyp is an unused proof input. It is the sole source of the GE-S6-GB condition. Recommend that the lead consider dropping it from `proof_inputs`; this is a coordinator decision.
- No blocking findings.

## Check-names on this report

- `check_blueprint.py --root blueprint --check-names campaign/reviews/lead2-axes-acceptance-v1.md` returned `FAIL check-names: 1 file(s), 23 distinct name(s), 0 found in sources, 0 by Lean probe, 23 unresolved`.
  - It also finds 0 names in sources for names that are verifiably present, such as the frozen target. So this is the same source-location failure as the `--review` print, not a set of truly unresolved names.
  - I record it here as a tool limitation in this session, and as an open item for the coordinator to rerun in the configured environment.
- Manual resolution with `rg -l -F` under `formalization_Yangyang/GrassmannianYangyang`:
  - Found: `theorem orientationCoverAxisCounting` (frozen + provider), `theorem gaussBonnet`, `theorem diskGeometry` (frozen + provider) and `def closedCurveCurrent`.
  - Found: the lemmas `deck_action_on_disk_props`, `exists_cyclic_primitive_stabilizer`, `stab_acts_by_translation`, `stabilizer_cyclic_of_translation`, `stabilizer_commuting_fixes_ends`, `axisCounting_twoSided`, `axisCounting_oneSided`, `axisCounting_assemble`, `count_restrict_union_disjoint`, `map_count_restrict_homeomorph`, `indexTwo_sq_mem`, `indexTwo_conj_mem` and `indexTwo_left_mul_coset`.
  - Found: `def mkE` and the local `have haction_mkE`.
  - The file `Frozen/Paper/DiskGeometry.lean` exists.
- `IsCoveringMap.map_injective`: found at `.lake/packages/TauCeti/TauCeti/Topology/Homotopy/HomotopyGroup/Covering.lean:100`. `union_self` is Mathlib's `Set.union_self`, used inside the compiled provider.

## Not checked

- No Lake build or axiom audit (`--deep`/remote_verify) was run by me; I relied on the manifest.
- I did not re-review the faithfulness of the frozen GE-S6-GB statement, and I did not re-review GE-S4-diskGeometry's acceptance.
- I did not check the DiskAlgebra Möbius lemmas line by line. They are compiled, contain no sorries, and are generic algebra.
- The `--review` statement print was unavailable (see above).
