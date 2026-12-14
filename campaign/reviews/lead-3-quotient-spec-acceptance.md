# Acceptance review: GE-S6-spec v1 (periodic specification approximates the quotient law)

## Provenance

- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Task `task_3b3029624753`, Dispatch `ctx_a95d46fc5ff9`, session `orca_session_id:2e1a64f3-1338-49c2-a612-ff420ecdebc2`, terminal `structworker_405a3216-bd9c-4371-8536-c2b1bb0ad044`.
- Assigning lead: Lead 3 (`task_80c9e7134526`, `ctx_f4d29d705b5e`, `run:run_6736d41a99ff`).
- Independence: this is a fresh session. I authored nothing in package `special` and supplied no proof contribution. I wrote no Lean and ran no compiler experiments.
- Reviewed candidate: `0c4705e6ba3f794ebeb6f471d394ce106855d431` on `formalize-thm11`. It is contained in main HEAD `cebaf2f333dd88a6497fffe70489175e85d18209`. `git diff 0c4705e6b HEAD` is empty for every file below.

## Verdict

| Node | Interface v | Scope | Candidate | Verdict |
| --- | --- | --- | --- | --- |
| GE-S6-spec | 1 | acceptance | `0c4705e6ba3f794ebeb6f471d394ce106855d431` | **PASS, conditional on external stubs GE-X-GR-spec, GE-X-GR-strip and GE-X-liouville** (not complete; not to be audited while any of them remains) |

## Receipts (committed blobs at the candidate)

These values were computed by `campaign_ops.py receipt-hashes --commit 0c4705e6ba3f794ebeb6f471d394ce106855d431 ...`:

| Path | SHA-256 |
| --- | --- |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/QuotientSpecification.lean` | `d5d08f558acab4b24043d03915800d570a2b2a2a9d5dab3966f90759a04e0687` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/QuotientSpecification.lean` | `c1a290ffedd30aaeaa15fd9d847be4f6d4e855aee2f43409d38d7614cd921038` |
| `formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/StableLeafRelation.lean` | `eb083677dfc2ee35bfb3f69479b86e14e75668cac6f9fc4747079de78168e747` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StripQuotient/HyperbolicDeck.lean` | `ea33d0ab441b01db41ddfbc4ffe688b2b76aae5d1f334de3fd9d7878ea97ad74` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StripQuotient/BusemannGradient.lean` | `5ce0cb3a225ce9e93f37d6894f1221ea6f5277e8cc1a01d88e1a0d34b51e0843` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StripQuotient/Busemann.lean` | `5fb807d5cf24d7fe5cfae4f9014edecc1573d3a20ab1eaefec040cd21fda18e0` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/StripQuotient/CoverMetric.lean` | `da8508b4debc7f034221bbb229418efdf7fc7137dccbeffbcde17c3b1318ed11` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRSpec.lean` | `853ad504468569f63deec95e11d16796835cebc16bf2976a02c6125b058037f9` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRStrip.lean` | `8ebe20129bb16d7de48be3f84fe27b5d17e8a6b65e65c60574ac5c396bd1388f` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitBlocks.lean` | `fb042dcc15fac7ae07f6ed7580a4c23b00a6eb5e0cf999158dbc235eff5cd573` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean` | `1fd7af2ab40dbed6f8c47101a2f29c016a0f51954264f8eaced6818060932a5c` |
| `blueprint/nodes/GE-S6-spec.md` | `63cdacb5f26b4b25a5564c783498abf86d721383cfc0fdfde004946f639429a1` |
| `blueprint/nodes/GE-X-GR-spec.md` | `331721b3bacae013adc1571bec05e312d4d3d4499b6faf34830606a58a17948f` |
| `blueprint/nodes/GE-X-GR-strip.md` | `a803d5c87300e301d481e216278d52f8bee40fd511a488fdddc242093dfe6e66` |
| `campaign/reviews/lead-3-quotient-spec-integration.json` | `6869690b0fe060b77abf9432afb8ee43cb6121b046440101ac8a0a5e4575a5c9` |
| `campaign/reviews/lead-3-quotient-spec-expansion-v2.md` | `ac946ee300377142d3ac0b5a8b53e64bdd95abc2c142066f182795f63bcb64a0` |
| `campaign/reviews/lead2-s6-quotient-acceptance-v1.md` | `53e2005ac76748b6b19911d5ca98d1fd75329224a0996d47d373a4cb0e4ad477` |
| `campaign/reviews/special-fibres-statement-v1.md` | `33dce9b1f8d07feb05af7d971c5e017c2f22724ee6c24e7b3eaadb304d9cac48` |
| `paper/sections/06-conclusion.tex` | `97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75` |

Working-tree observation, separate from the committed hashes: `git status --short` shows none of these paths modified at review time. The only untracked Lean paths in the tree belong to other nodes (`LoweringInjective`, `SphereUniqueness`).

## Findings

### F1. Manifest receipts (pass, with one non-blocking note)

The manifest's `file-hashes` values for the seven modules, the node file, the two evidence files and `06-conclusion.tex` equal my committed-blob hashes above. It records verdict PASS, `lean` `proved`, fingerprint recorded = live = `n1:00000000fd222cca`, `holes` PASS with no hits, and `conditional_on` = {GE-X-GR-spec, GE-X-GR-strip, GE-X-liouville}. Its log `blueprint.err` contains `OK GE-S6-spec: proved, conditional on external stub(s) GE-X-GR-spec, GE-X-GR-strip, GE-X-liouville` and `blueprint.out` shows `"axioms": []` and `"junk": ["divByZero"]`.

The note: the manifest's top-level `commit` is `fbfc64258060…`, but its `file-hashes.details.commit` is `267f80df0847…`, an ancestor. The diff between those two commits touches none of the GE-S6-spec files, and the hashes hold at the candidate. This is a metadata inconsistency in the generator output, not a defect of the node.

### F2. Chronology (pass)

- Statement freeze: `6e8fc8092` (2026-12-14 10:27). The statement review `ctx_3995c7dc4255` (verdict commit `f9e555efb`) and the expansion review `ctx_fcf997937050` (`a4481d255`) both precede the provider.
- `StableLeafRelation.lean` and the `StripQuotient/*` helpers were first committed at `ef7f5cb65` (13:08). The provider was first committed at `86a929f23` (13:42). Its link to the frozen statement is `9601996c1` (13:45). `git merge-base --is-ancestor` confirms freeze → `ef7f5cb65`, freeze → `86a929f23` and `86a929f23` → `9601996c1` → candidate. No provider or helper predates the freeze.
- No commit after `86a929f23` and up to the candidate touches the provider, `StableLeafRelation.lean` or `StripQuotient/`.

### F3. Elaborated theorem unchanged; import substitution (pass)

`git diff 6e8fc8092 0c4705e6b` on the frozen module shows exactly three changes:
1. `GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass` → `GrassmannianPorted.Paper.Definitions.Geometry.FreeClass` (the `GrassmannianPorted` migration, `25297d554` and `349e67026`);
2. the added `import GrassmannianYangyang.Provider.Paper.QuotientSpecification`;
3. `by sorry` → `Provider.quotientSpecification g p hp hs ψ hχ ho hf q`.

The ported `FreeClass.lean` header records source sha256 `253cb7de3ce7…`. I recomputed the original `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean` at the candidate as `253cb7de3ce73e4a54d8452b66c67d24a47b38bc661507ee1a21ff82a655490c`, which matches. The manifest's `freeze-to-current` records the same accepted substitution. The fingerprint is unchanged. The provider's statement is character-for-character the frozen statement, apart from the line break in `hf`. Between the expansion candidate `9ca790dbe` and this candidate, `ExternalGRSpec.lean` and `ExternalGRStrip.lean` changed only by the same import rename. That explains why their hashes differ from those in the expansion review.

### F4. Source fidelity (pass)

`paper/sections/06-conclusion.tex:79–98` claims that, by GR Cor. 6.4, the quotient has periodic specification, and that this gives approximation of the image of m_g by single periodic probabilities. The frozen conclusion is

`∀ {n} (f : Fin n → C(X,ℝ)) ε, 0 < ε → ∃ x, ∃ T > 0, ψ T x = x ∧ ∀ i, |(∫ t in 0..T, f i (ψ t x))/T − ∫ z, f i (q z) ∂m₀| < ε`.

This is the node statement and its conventions: one phase and period for all tests, the periodic law's integral P⁻¹∫₀ᴾ f(ψ_t x)dt, the target ∫ f∘q dm_g, and no reversal average. The hypotheses are χ<0, orientability, the normal-Jacobi no-focal-points condition, a disk covering p, and q a continuous surjection that commutes with the flow and whose fibres are the project's bi-asymptotic stable relation. They are the §6 setting, which statement review `ctx_3995c7dc4255` already passed. I see no strengthening or weakening relative to the source.

### F5. Fibre-equivalence orientation and shared interface (pass)

`Library.Dynamics.grRelated_iff_related g p hp hs hχ ho hf : ∀ v w, grRelated v w ↔ related v w`. It takes exactly the frozen ambient hypotheses and no others. Its local `d`, `lifts`, `stable` and `grRelated` are verbatim those of `ExternalGRSpec.lean`, and its `related` is verbatim that of `QuotientSpecification.lean`. The provider builds `fun v w ↦ (hq.2.2 v w).trans (hrel v w).symm : q v = q w ↔ grRelated v w`, which is the orientation `externalGRSpec` requires. The mathematical content of the equivalence was examined as F2 of `lead2-s6-quotient-acceptance-v1.md` (pass). That review checks both directions: witnesses at u=0 for ⇒, and the strip formula plus `unique_stable_lift`/GE-S4-hyp for ⇐. The interface used here is the one it accepted.

### F6. Application of the frozen GR Cor. 6.4 form (pass)

`externalGRSpec g p hp hs hχ ho hf ψ q ⟨hq.1, hq.2.1, fibres⟩` is applied to the given `(X, ψ, q)` with all its hypotheses discharged literally. No transfer to an arbitrary expansive system occurs. The result is passed unchanged as `hSpec` to `approximation_of_specification`, whose `hSpec` binder is the stub's conclusion verbatim. GE-X-GR-spec is statement-frozen and external, with statement reviews `ctx_57fa6171612a` and the owner citation check. The stub was not re-reviewed here.

### F7. Invariant pushed-forward law and integral map identity (pass)

- `ν := (liouville g).map q`, with the Borel σ-algebra placed locally on X.
- `map_invariant_of_intertwines` proves `(ν.map q).map (ψ t) = ν.map q` from `ψ t ∘ q = q ∘ Φ t` (from `hq.2.1`) and `(liouvilleMemAdmissible g).flowInvariant`, using `Measure.map_map` twice with continuous, hence measurable, maps. This is correct.
- `hmap` turns `∫ f i ∂ν` into `∫ f i (q z) ∂m₀` by `ProbabilityMeasure.toMeasure_map` and `integral_map` (q measurable, f i continuous). This is correct.
- The Liouville invariance comes from GE-S2-liouville, which is accepted and conditional on GE-X-liouville. That is the source of the third stub.

### F8. Quantifier order (pass)

The proof chooses its constants in this order:
1. ε > 0.
2. δ, from uniform continuity at ε/3 of the vector-valued test map on compact X.
3. T₀, from `hSpec δ`. T₀ is uniform in the number of blocks n.
4. T := max T₀ δ + 1, so T > max(T₀, δ) and T₀ ≤ T.
5. B := 1 + Σ‖f i‖.
6. L := 12B(T+δ)/ε + 1 > 0, so 4B(T+δ)/L < ε/3.
7. k ≥ 3 and a : Fin k → X, from `orbitBlocks ψ ν hinv f L (ε/3)`.
8. t_j = j(L+T), with gaps L+T ≥ T₀.
9. Specification at n = k−1 ≥ 2.

k depends on L, but T₀ does not depend on n, so the order is sound. It matches the paper's "δ small, then L large" and the node's adaptation T > max(T₀, δ).

### F9. Final-prefix use and error bounds (pass)

The proof uses the prefix k−1 of `hprefix` (the final one). Its bound |τ − (t_k − t_0)| ≤ k·δ becomes |τ − k(L+T)| ≤ kδ, using (k−1)+1 = k. Shifts |r_{j+1} − r_j| < δ hold for j < k because j ≤ k−1. Shadowing holds for j ≤ k−1 and u ∈ [t_j, t_{j+1} − T₀] ⊇ [t_j, t_j + L], since T ≥ T₀. Substituting u = t_j + u′ gives dist(ψ(s_j + u′)y, ψ(u′)x_j) < δ with s_j = t_j + r_j. Then `htrace` gives |f_i(ψ(s_j+u′)y) − f_i(ψ(u′)x_j)| ≤ ε/3 by the sup-norm modulus.

`shifted_schedule_bounds` proves:
- s_0 = 0;
- the gap bound |s_{j+1} − s_j − L| = |T + (r_{j+1}−r_j)| ≤ T+δ;
- |r_j| ≤ jδ by induction;
- the endpoint bound |τ − s_k| ≤ kδ + kδ = 2kδ;
- the period bound |τ − kL| ≤ k(T+δ).

`average_error_bound` then gives:
- each block: |∫_{s_j}^{s_{j+1}} F − ∫_0^L G_j| ≤ B(T+δ) + ηL, from the endpoint difference plus the trace;
- summing over j < k: |E − A| ≤ k(B(T+δ) + ηL);
- tail: |I − E| ≤ 2kBδ;
- together: |I − A| ≤ k(3B(T+δ) + ηL);
- normalization: |I/τ − I/(kL)| ≤ |I/τ|·|kL−τ|/(kL) ≤ B(T+δ)/L;
- total: η + 4B(T+δ)/L.

With η = ε/3 and the `orbitBlocks` error < ε/3, the bound is < ε, independent of k as the source claims. Signed interval integrals make the per-block identities valid without needing disjointness. T > δ is kept only to match the source. I checked every inequality by hand, and all are correct. The conversion of the `orbitBlocks` form (Σ_j (∫/L))/k to (Σ_j ∫)/(kL) (`Finset.sum_div`, `div_div`) is exact.

The source's "final endpoint differs from the period by at most T+2kδ" refers to the end of the last shadowing interval. The provider measures from s_k, the start of the would-be block k, and accounts for the extra T within the per-block gap term. The bookkeeping is equivalent.

### F10. `divByZero` advisory (pass)

The frozen signature has two divisions. `/T` in the conclusion has T > 0 asserted in the same existential. `g.scalarCurvature (…)/2` divides by a literal. Junk value 0 therefore affects neither. In the provider:
- τ > 0 comes from the stub;
- L > 0 (`hL`);
- k ≥ 3, so kL > 0 (`hden`);
- ε > 0 makes ε/3 and 12B(T+δ)/ε meaningful;
- `orbitBlocks` divides by L > 0 and by k ≥ 3.

Every division in the proof has a proven positive divisor, so the advisory is immaterial.

### F11. Conditional footprint (pass)

The checker reports exactly {GE-X-GR-spec, GE-X-GR-strip, GE-X-liouville}. Each is `external: true` and statement-frozen with a statement review on record. They enter as follows:
- GE-X-GR-spec directly, through `externalGRSpec`;
- GE-X-GR-strip through `StableLeafRelation.lean`, which imports `ExternalGRStrip`;
- GE-X-liouville through GE-S2-liouville.

GE-S6-convex is accepted with no proof inputs. GE-S4-hyp is accepted and not external. The manifest's `holes` check found no `sorry`, `admit` or axiom outside frozen stubs, and `"axioms": []`.

### F12. Proof inputs and API (pass)

The node's `proof_inputs` are [GE-S2-liouville, GE-S6-convex, GE-X-GR-spec, GE-X-GR-strip, GE-S4-hyp]. They equal the modules the provider actually uses, with GE-S4-hyp and GE-X-GR-strip used through the shared library lemma. The a315 removal of GE-S6-quotient and GE-S6-lift is reflected in both the node and the imports. The provider's private lemmas are small and generic, and the main lemma `approximation_of_specification` states the abstract fact cleanly. The quality warnings flag `file_long` only on the shared StripQuotient helpers (1097–1267 lines), which belong to the GE-S6-quotient acceptance scope. They are not a blocker here.

### F13. Name resolution in cited evidence (tooling note, non-blocking)

`check_blueprint.py --root $PWD/blueprint --check-names` on the two cited files returned `OK` for the manifest. For `lead-3-quotient-spec-expansion-v2.md` it returned `FAIL … 13 unresolved` with "0 found in sources". In this session the checker also could not locate any frozen module file (`--review GE-S6-spec` printed "module file(s) not found"), so its source lookup is not working here. That is an environmental failure, not a missing declaration. I resolved every name by hand at the candidate with `git grep`:
- `externalGRSpec`, `externalGRStrip`, `quotientSpecification`, `auxiliaryHyperbolicModel`, `orbitBlocks`, `liouvilleMemAdmissible`, `stripQuotient` and `periodicFibreLift` each appear as `theorem` in their `Frozen/Paper/*.lean` module;
- `grRelated_iff_related` is at line 555 of `StableLeafRelation.lean`, in `namespace GrassmannianYangyang.Library.Dynamics`.

All names resolve.

## Not checked

- No `lake build`, no single-module compile and no axiom audit (`--deep`/remote_verify). I relied on the manifest's `lean` `proved` and `holes` results.
- I did not repeat the content of `grRelated_iff_related` or the StripQuotient helpers (accepted as F2/F4 of `lead2-s6-quotient-acceptance-v1.md`), or the internal proofs of the inputs GE-S6-convex, GE-S2-liouville and GE-S4-hyp.
- I did not re-review the source fidelity of the external stubs against GR arXiv 1703.07455v2 or re-hash that PDF. Their statement reviews stand.
- `check_blueprint.py --review GE-S6-spec` and the `--check-names` source lookup could not run here (F13).
