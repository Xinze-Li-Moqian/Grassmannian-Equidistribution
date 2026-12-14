# Acceptance review: density / GE-S3-selectJets (v1)

- Verdict: **PASS for GE-S3-selectJets, conditional on the external stubs GE-T2.11 and GE-X-symplecticReturn.** The node is proved modulo those two cited results, which are frozen as `by sorry`. It is not complete, and it cannot be audited while either stub remains.
- Reviewer: Dispatch `ctx_a7e0b51890b9`, Orca task `task_1b358144fcc1`, session `orca_session_id:efab4652-2196-4ec5-993c-f33d1f0a9d4a` (`$ORCA_TERMINAL_HANDLE` = `structworker_b0b43c08-2306-45ab-be7b-95729bccb054`). Agent and model: claude / claude-opus-5-5, effort medium, role reviewer, stage acceptance. This session authored nothing in the density package and made no proof contribution.
- Assigning lead: Lead 3 (`run:run_6736d41a99ff`; source lead task `task_80c9e7134526` / `ctx_f4d29d705b5e`).
- Scope: acceptance. This is not a milestone audit.
- Date: 2026-12-14

## Reviewed objects

The candidate commit is `209b3e32ec3e5d18784bff49c28bb4479ed1c361`, which is contained in main checkout HEAD `6c90d5f7de9a`. The integration manifest's input commit is `fbae3f46bd090861169a0936c567454dca51cd7d`.

These hashes are the output of `campaign_ops.py receipt-hashes --commit 209b3e32ec3e5d18784bff49c28bb4479ed1c361 ...`:

| File | sha256 |
| --- | --- |
| campaign/reviews/density-select-jets-integration.json | 4c7323b7e35494d1460c20f1b5686be18c9f19eab8a1e0f6547085709a9c0688 |
| blueprint/nodes/GE-S3-selectJets.md | 0cf3461d5356a6e2f50155ebbe8051d46ddd3b4b4270fd6259bad2a7c94d9f26 |
| …/Frozen/Paper/SelectGenericJets.lean | 782461a861c1e23d52aa9c48a94bcb6d6c41854467b4b5b1441835a255768a5a |
| …/Provider/Paper/SelectGenericJets.lean | f75f38e344b1cde6d4427de507afd4b047f62f34d74b58d8be2ae194d6c66eea |
| …/Library/Dynamics/SelectJetsFlowBox.lean | 72de3dd6f42e2f916d0a1d3452856ecc9f9f54abf49a9da488ea6b8726050e29 |
| …/Library/Dynamics/SelectJetsContact.lean | ac7eb0f50ccdf7c5ee2785bbce51045ebf446b41bc6739641888c6b256233112 |
| …/Library/Dynamics/SelectJetsRealization.lean | f2d106b2dcbec66a4ba777dc10e455dceb4bfd7a798d1fd54d43db996c4bad33 |
| …/Library/Dynamics/SelectJetsTransverse.lean | d192a08c29b8ee60e15216c9037d252e8f46cabc3b4ea276b672a80fa2480395 |
| …/Library/Dynamics/SymplecticFlowBox.lean (transitive) | 37b3d2eb86ab139109684112a3c130914b77a1080c8e0a81b71fe757fb211efa |
| …/Frozen/Paper/ExternalGenericJets.lean (stub) | a6caa5cdcaa223032fc92bf436ca2f301f1a6887a45ece98fe660a30f0d50433 |
| …/Frozen/Paper/ExternalSymplecticReturn.lean (stub) | 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5 |

The `…` prefix stands for `formalization_Yangyang/GrassmannianYangyang`. The manifest sha256 equals the value in the Task. The six module hashes and the node hash equal the manifest's `file-hashes` entries for `fbae3f46bd09`. `git diff --stat fbae3f46bd09 209b3e32ec3e` and `git diff --stat 209b3e32ec3e HEAD` over the node, frozen, provider and helper paths are both empty, and `git status` shows no working-tree change to them. The candidate's only change is therefore the manifest.

## Mechanical evidence reused, not repeated

- Manifest `campaign-integration-manifest/v2` reports verdict PASS with `failed: []`. Its `lean` row reports `GE-S3-selectJets: proved`. Its `status` row reports conditional on GE-T2.11 and GE-X-symplecticReturn. The `freeze-to-current` row reports only "imports its provider" and "body links the provider". The `provider-chronology` row puts the provider and all four helpers first at `ee4f40a5c`, after freeze `edcdba9ce`. The fingerprint row reports `n1:000000005c656553`, with the recorded value equal to the live one.
- I reran `check_blueprint.py --root blueprint --check-names campaign/reviews/density-select-jets-integration.json`. It printed `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`, which matches the quoted line.
- I did not compile anything. I relied on the manifest for build state.

## Package history (`git log` of node, frozen, provider, helpers)

The commits run in this order: `ab5e5c192` (node added), `b4aff14ea` (prepare), `edcdba9ce` (freeze, 21:23), `e70faf075` (expansion), `a0e037048` (expansion review PASS, ctx_aad9ef20ea61), `3799b3fc7` (proof_inputs += GE-D2-return), `ee4f40a5c` (provider and helpers, 00:41), `3a6a0cee6` (link, status formalized).

The provider and all helpers come after the freeze. Since the freeze, the frozen file differs only by the provider import and the `Provider.selectGenericJets` body; I read that diff myself. The node's proof text has not changed since the expansion review: `git diff a0e037048 209b3e32ec3e` shows changes only to the front matter and the Lean correspondence paragraph. The proof input GE-D2-return, added after that review, is genuinely used: `HasMultiplier` appears in `GenericJets`, `SimpleReturns` and `hspec`.

## Findings

### F1. Statement fidelity: pass

The statement says the metrics with `GenericJets g ∧ g.TransverseIntersections` hold `∀ᶠ` in `residual (SmoothMetric B M)`. This is the n=1, k=∞ case of Contreras Theorem C(i) as recorded in GE-T2.11, together with the paper's surface reading of Q:
- simple multipliers for every marked period, including multiples;
- order-four nonresonance at elliptic returns;
- a nonzero twist in a symplectic disk;
- transversality, including equal orbits.

The frozen signature requires compact, T2, second countable and connected M with `finrank B = 2`. It imposes no orientability, as the Conventions require. "Contains a residual set" is the same thing as a `∀ᶠ … in residual`.

The frozen definitions behave as the node says. `GrassmannianYangyang.GenericJets` is the project refinement of `SmoothMetric.GenericJets`: it is SimpleReturns, plus, at every elliptic γ, nonresonance through k ≤ 4 and a SymplecticDiskReturn chart. That chart must also have a C^∞ slice, |dλ-area| = 1, β.det ≠ 0 and the flat twist 3-jet. `TransverseIntersections` quantifies over all ordered pairs γ, δ, so the diagonal is included.

### F2. External stubs: list correct, statements are the cited results

- **GE-T2.11** (`externalGenericJets`) is used directly at `Provider/Paper/SelectGenericJets.lean:1027` with `r := ∞`, `n := 1`. Its frozen predicate matches the node's quotation of Contreras C(i) (pp. 764, 768–770): residual for all k ≥ 4; the 3-jet of every closed geodesic and every period T in Q; and transverse weak manifolds, including when the two orbits coincide. I spot-checked the encoding:
  - `Function.Injective roots` over Fin (2n) gives simple eigenvalues.
  - Unit-circle eigenvalues are covered by the ρᵢ.
  - Nonresonance runs over 1 ≤ Σ|νᵢ| ≤ 4.
  - The twist condition is `det β ≠ 0`.
  - `centerForm` is the pulled-back dα.
  - Weak leaves use the orbit-set neighbourhood filter together with uniform diagonal plots.

  All of these agree with the node text. The stub already has a statement-review PASS (ctx_29d951274ecd); I did not repeat a full statement review.
- **GE-X-symplecticReturn** (`externalSymplecticReturn`) is used transitively. The path is `SelectJetsTransverse.lean:148` → `Library.Dynamics.symplecticReturn_of_external` (SymplecticFlowBox.lean:706–718) → `externalSymplecticReturn B M g γ`. It supplies the symplectic D₀P, which gives det = 1 (`Planar.det_eq_one_of_alternating`) and hence the real-saddle diagonalization at a hyperbolic orbit. The frozen statement is the cited Contreras §2, pp. 766–767 construction (statement-review PASS ctx_3541524a39d7). The Jacobi-field clause is discarded (`_`) and not used.
- I grepped the provider and the four helpers for the keywords axiom, native_decide, implemented_by, extern, unsafe, admit, sorryAx and ofReduceBool. None occur, and `sorry` occurs nowhere in them. This agrees with the checker's "proved, conditional on exactly these stubs".

### F3. Proof route and helpers: pass

I compared each step of the node with the Lean.

- **Step 1** is implemented as the TopologyBridge section. `metricOpen_iff_isOpen` proves that the stub's chart derivative-ball openness coincides with the `SmoothMetric` topology. Density follows from `dense_iff_inter_open`, and the residual from `countable_iInter_mem` plus `residual_of_dense_open`. Because the equivalence is proved, not assumed, the stub's private topology cannot drift from the project's.
- **Step 2** is implemented through `SelectJetsFlowBox`, which gives:
  - `unitLine_of_flow` and `flow_of_unitLine` (spray versus Christoffel uniqueness);
  - `exists_smooth_surface_flowBox` (unit-sphere regular flow box);
  - `sectionReturn_conjugacy`, which conjugates the stub's section return to the flow-box Poincaré map and yields `EigenVec F z ↔ HasMultiplier`.

  `simpleReturns_of_external` then maps the two injective roots to two distinct multipliers at every `PeriodicTrajectory`. Every marked period is a period of the projected curve, so multiples are covered.
- **Step 3** is implemented in three places:
  - `elliptic_q_eq_one_and_nonres`: q ≥ 1 because a unit eigenvalue must be covered, and q ≤ 1 by injectivity of Dj into ℝ²; nonresonance for k ≤ 4 via ν = (k), with the conjugate case handled.
  - `SelectJetsContact`: contact form flow invariance, pullback law and the centre-form-to-area identification.
  - `SelectJetsRealization`: `smooth_darboux_reparam`, and `smooth_symplectic_threeJet_realization`, which realizes a C³ det-1 germ by a C^∞ det-1 germ with the same 3-jet through the order-four generating function.

  The chain `elliptic_darboux_reparam_chain` / `elliptic_flatJet_conj_P` / `elliptic_flatJet_normalForm` builds the final chart `ef`, whose 3-jet agrees with the centre chart's. The actual smooth return in `ef` therefore has the stub's twist 3-jet, and `symplecticDiskReturn_of_darboux_flowBox` gives area preservation on the whole germ. This matches the node's argument.
- **Step 4** is implemented as `transverseIntersections_of_external`. It works as follows:
  1. `exists_branchCoordinates_of_hyperbolic` builds the stable-branch defining function `D.normal`; the on-orbit case uses `local_branch` plus `transport`.
  2. A sphere-tangent arc with derivative 1 is decomposed by the stub's spanning clause.
  3. The stable part is annihilated (`hLF_u = 0`), so the unstable part has derivative 1.
  4. `branchCurve_of_tangentBranch` turns the stub's tangent branch into the project's branch curve.

  γ = δ is not excluded. This matches the node.
- **Step 5**: the filter_upwards assembly at `SelectGenericJets.lean:1018–1047` matches the node.

The API is sensible. The provider is the frozen signature verbatim, and the frozen module only links it.

### F4 (non-blocking, clarity). The node prose puts GE-X-symplecticReturn in the wrong step

The node's Step 2 credits GE-X-symplecticReturn with "the normal plane form of the marked return", and its Step 4 does not mention it. In the Lean, the stub is not used in Step 2: simple returns come only from `sectionReturn_conjugacy`. It is used only in Step 4, to get det D₀P = 1 and so diagonalize the hyperbolic return into a real saddle. Step 3's area preservation comes from the internally proved `contactOneForm_flow_invariant`, not from the stub. The dependency list is correct, so this mismatch does not affect the verdict. A later edit could move the citation to Step 4.

### F5 (non-blocking, nit). The Lean correspondence omits a transitive helper

The Lean correspondence lists four helpers. The stub is reached through the pre-existing `Library/Dynamics/SymplecticFlowBox.lean` (`symplecticReturn_of_external`), which the paragraph does not name. That module predates this node (`d06140799`) and is cited by the accepted dynamics nodes GE-S2-lift and GE-S2-spectrum. I did not check whether its current blob equals the one those acceptances reviewed.

## Per-node verdict

| Node | Verdict | Conditional on |
| --- | --- | --- |
| GE-S3-selectJets | PASS | GE-T2.11, GE-X-symplecticReturn |

## Not checked

- I did no compilation and no axiom check. I relied on the integration manifest, and the full build plus `remote_verify.py` stays with the milestone audit.
- I did not redo the statement reviews of GE-T2.11 and GE-X-symplecticReturn against the Contreras PDF. I only spot-checked the frozen predicates against the nodes' quotations.
- I did not read every line of the roughly 4,700 lines of provider and helper proofs; their correctness is established by the compiler. My reading was limited to statements, the main assembly and the step-to-lemma correspondence.
- I did not review the internals of `SymplecticFlowBox.lean`, which is covered by the dynamics acceptances.
- I did not review the other density nodes.
