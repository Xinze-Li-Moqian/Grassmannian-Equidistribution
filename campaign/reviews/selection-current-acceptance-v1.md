# selection: GE-S5-current acceptance review v1

## Reviewer and scope

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Dispatch: ctx_6765fd8341f9. Task: task_3998d37f39e8. Orca session: ea9d3646-c2f7-407b-bd4e-89c37f6e1d38. Terminal handle in the environment: structworker_2844d8ab-a7cf-4933-983e-b0fc2c591d08.
- Review Run: run:run_e20c634ce13c. Source assignment: Lead 4, Task task_fe941e125b86, Dispatch ctx_58bf1285d338, paper Run run:run_cef001381d97.
- Independence: I authored nothing in the selection package, the currents package or the Klein library modules. I wrote no proof material.
- Target: GE-S5-current (interface version 1). Scope: acceptance, conditional on exactly GE-S4-Bonahon and GE-X-morseTracking.

## Reviewed versions

Candidate commit:

3fd1804ca352c13c0ba830909bbf32ff5a86fa7e

Hashes from `campaign_ops.py receipt-hashes --commit 3fd1804ca352c13c0ba830909bbf32ff5a86fa7e ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-S5-current.md | 68a5d06261e921395a7ce1b7174d6dc7b745765a07455e093a258a337f8e30a7 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FixedCurveCurrentSequence.lean | 463c4a01994345bd3c813f03c722ffa3c868b7649197934143c68cab848d772b |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/FixedCurveCurrentSequence.lean | 222b8f6c328ca06916ceefc96cda45be3eb6ef9738df13a01b67c32fe07d228a |
| campaign/reviews/selection-current-integration.json | 6153cbb739b3c2808061dc6fc1dce16826fdd6882eda816942371db18bae54cc |
| campaign/reviews/selection-current-sketch.md | 1e287310674a3a4b48a2560c514ccd223f5e80d176268faede1b0b61e2bd6641 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalBonahon.lean | f0aac951fc90ac73d98ebd8b64af63166684871aee51ec1d728c9e6b95e70307 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean | 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4 |
| paper/sections/05-selection.tex | e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123 |

Main checkout HEAD at review time was 17b8cf6af. The candidate is its ancestor. Between them only two Crofton provider files changed, and none of the 15 manifest files.

## Integration manifest

`campaign/reviews/selection-current-integration.json` (schema campaign-integration-manifest/v2) has verdict PASS and an empty `failed` list. The manifest commit is

db6a5ab559d620d85e5b8fe027ed612c894d1819

and the file-hashes commit is

7a83227333f43d02e058ab66c9173d71e9b0df6f

I hashed all 15 recorded files (2 modules, 1 node, 1 root, 3 pins, formalization.json, 6 evidence files, 1 mentioned source). All 15 blobs match the recorded sha256 both at the candidate and at HEAD 17b8cf6af. The importer check keeps the fingerprints of GE-P5.3 (n1:00000000fa227152), GE-S5-residual (n1:00000000f8b0a8de), GE-S6-O (n1:00000000c803fc51), GE-T1.1 (n1:000000003c2782d0) and GE-T1.4 (n1:0000000035db2f95). The node fingerprint n1:00000000a721c9cf is unchanged. The quality check has one non-blocking warning: the provider is 1202 lines, above 1000. The import-closure note says the root does not import the two modules, so only the full build covers them. Both are non-blocking.

## Mechanical receipts I ran

- `lake build GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence` with one Lean process: exit 0, "Build completed successfully (13470 jobs)". The log is `formalization_Yangyang/.lake/logs/review-selection-current-acceptance-v1/build.log`. The closure gives exactly two `declaration uses 'sorry'` warnings: `ExternalBonahon.lean:20:8` and `ExternalMorseTracking.lean:13:8`.
- `#print axioms GrassmannianYangyang.fixedCurveCurrentSequence` (exit 0, log `.../axioms.log`) gives `[propext, sorryAx, Classical.choice, Quot.sound]`. Given the build warnings, the only sources of `sorryAx` are the two external stubs.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-current.md ../campaign/reviews/selection-current-sketch.md`, run from `formalization_Yangyang`: the sketch gives `OK ... 4 name(s) resolved`. The node gives `FAIL ... 1 of 19 name(s) unresolved: closedLeaf (line 71)`. The Lean probe failed on an unrelated import (`TauCeti.Analysis.Calculus.TangentCon...`), so it resolved nothing. See finding N1.

## Conditional label

GE-S5-current is accepted only as **conditional on GE-S4-Bonahon and GE-X-morseTracking**, not as complete. Both are `external: true`, statement-frozen and in the transitive closure. GE-S4-Bonahon enters directly through `externalBonahon` in `bonahon_density_and_pairing`. GE-X-morseTracking enters transitively through `Provider/Paper/UniformHyperbolicTracking.lean`, under the class-minimizer and orbital-current inputs. No other `sorry` occurs. I read both frozen statements.

- `externalBonahon` states Bonahon's Propositions 4.4–4.5 for a countable group acting on the Klein disk. The action preserves `coshSq` and positive area and is free and proper. The statement also assumes chord incidence equivariance, a core with nonempty interior and a compact set meeting every orbit. Its conclusions are relative density of weighted closed-leaf counting measures, and a pairing that is finite, symmetric, `ContinuousOn` C×C and bilinear and counts closed leaves. This is the closed or convex-cocompact oriented case cited at `paper/sections/04-currents.tex:24-29`.
- `externalMorseTracking` is Gouëzel–Shchur Thm. 1.1 with the Gromov-product δ condition, (λ,C) two-sided bounds on [a,b] and an isometric segment c. The bound is `hausdorffDist ≤ 92 L²(C+δ)`.

The packages that own these stubs reviewed their statements. Here I checked only that the cases GE-S5-current uses are those the frozen statements give (below).

## Findings by check

1. **Source fidelity of the frozen statement.** Source: `paper/sections/05-selection.tex:127-141`. There, eq:approx-current chooses individual closed-curve currents c_n with w_nc_n→C_g, w_n>0, and keeps them fixed as the metric varies. Then eq:length-limit gives F_n(h)=w_nℓ_h(c_n)→ℓ_h(C_g) for every h∈N. The frozen theorem fixes g in the interior of N, the disk model (e, p, deck, boundary, action), D and C_g. It then produces w, δ, c with w_n>0, δ_n≠1, `(closedCurveCurrent g o boundary).1 (δ n) (c n).val` and `ENNReal.ofReal (w n) • (c n).val → Cg.val`. All of these come **before** the quantifier `∀ h, NoConjugatePoints h → ∀ Ch hCh`, which carries the limit of `w n * currentLength h … (c n) Ch hCh` to `currentLength h … Cg Ch hCh`. So the sequence does not depend on h, and the limit holds for every comparison metric in N. ℓ_h is the current length (π/2 times intersection with the Liouville current). The identification with closed-geodesic periods (Crofton) stays documentary, as the Task says. PASS.
2. **Unchanged frozen signature and chronology.** The signature was frozen at f3c59cda4 (2026-12-13 22:31), after the statement review ctx_9443b6a176cf (verdict commit bab606965, 22:14). From the freeze to the candidate, `git diff` of the frozen module shows only the added `import …Provider…` and `by sorry` replaced by `Provider.fixedCurveCurrentSequence g hAux o hg`. The provider was first committed at 498f3dace (2026-12-14 07:28), and the freeze is its ancestor. The passing expansion reviews (v6, 8730286fb; v7, da4ecbb3c) came before the provider. The package-used library helpers LinkedDeckFreeness (9024d5bfe), KleinCover/KleinCoverDisk (86cb2a2b6), KleinCoverSection (8f9503c02) and KleinStabilizer/KleinVagueExtract (1e2be6e03) were all added after the freeze. PASS.
3. **Connected-cover weighting and doubled transversal.** `orientation_cover_index` proves that the image of π₁ upstairs has index 2, from the fiber cardinality 2 and `card_fiber_eq_index`. `exists_index_two_coset` supplies b∉H with G=H∪bH. `index_two_transversal` proves that D∪bD is measurable, lies in the linked locus, and is a unique H-transversal. It uses linked-pair freeness (`LinkedDeck.action_free_on_linked`) and `preserves_linked` for stability. `orientationCoverCurveDensity` is applied with weights w_n/2 and δ_n=j(γ_n), and its `down` measures carry the class predicate at g. `orientationCoverIntersection` with (D, D̂) gives finiteness and joint continuity, which compose with `ENNReal.continuousAt_toReal`. This matches node Step 1. PASS.
4. **Full-group Bonahon hypotheses and transport (orientable branch).** If the orientation cover is disconnected, then M is orientable (`orientable_iff_not_connectedSpace`). The group is the full FundamentalGroup M o, countable by `LinkedDeck.countable_fundamentalGroup`. The disk action is conjugated to Klein coordinates by `toKleinEquiv`, and `coshSq` preservation comes from `diskRatio` preservation (`coshSq_toKlein`). Positive area is proved differently from the node's prose: orientation-preserving deck isometries are holomorphic Möbius maps (`orientable_deck_holomorphic`, then `klein_preserves_area_of_holomorphic`). The prose instead uses triangle boundaries. Both routes are valid, and the hypothesis is discharged for the right group (note N2). Freeness, properness, the Borel section W and the compact set K come from `coordinate_deck_free_proper` and `coordinate_deck_section`. The chord-incidence equivalence uses `preserves_chord` and the inverse element. The core equals the whole disk because the limit set is the whole circle (`limitSet_eq_circle`). With the transport Ψ = `lineEquiv`, the pushforward of a current lies in C (regularity, invariance through the conjugation identity, core condition automatic). Continuity transfers through `continuous_vague_map`. The pairing is identified through `crossing_transversal`, `pairing_in_klein_coordinates` and the domain independence of GE-S4-domain (`intersectionFundamentalDomain …).2`). Every hypothesis of the frozen `externalBonahon` is discharged in the form the stub states. PASS.
5. **From leaf counting to primitive classes.** `closed_leaf_class` takes a leaf with nontrivial stabilizer, gets a primitive generator γ≠1 fixing both ends (`exists_primitive_stabilizer_gen`, using the Möbius extension of `deck` to the closed disk and freeness and properness), and applies `primitive_leaf_class`. This shows that the pulled-back counting measure satisfies `(closedCurveCurrent g o boundary).1 γ`. `extract_class_sequence` takes the neighborhood density to a sequence (`sequential_vague_extract`), pulls it back by Ψ⁻¹ with scalar `ENNReal.ofReal (w:ℝ)`, and transports the limit by `continuous_vague_map lineEquiv.symm`. PASS.
6. **Radon and invariance certification.** `class_ne_one` derives δ_n≠1 from the primitive clause. `class_current_mem` applies `classMinimizer g δ`, `orbitalCurrent` (getting the endpoint-current graph for the given measure) and the second clause of `endpointCurrentRadon` at that same measure. So membership in `(geodesicCurrents action).1` is proved for the measure d_n itself, not for some other current. This matches node Step 2. PASS.
7. **Fixed sequence and currentLength limit for all comparison metrics.** `finish_curve_approximation` packages c_n=⟨d_n,·⟩ before introducing h. `weighted_intersection_limit` uses `weightedCurrent` (regularity and invariance under ofReal scaling), `Measure.prod_smul_left` and `ENNReal.toReal_ofReal`, then joint continuity at (C_g, C_h). Multiplying by π/2 gives the stated limit for every h with no conjugate points and every Liouville current C_h. This matches node Steps 3–4. PASS.
8. **API and decomposition.** The two orientation cases meet at one interface: an approximation triple plus a continuous real pairing. The common finish is then shared. Private helpers stay in the provider, and reusable Klein facts are in `Library/Measures`. The hypotheses `_hCg` (Liouville property of C_g) and `hCh` are not used in the proof. The theorem holds for any current C_g, so the frozen statement is only weakened by them, and this is harmless. Acceptable.

## Non-blocking findings

- **N1 (check-names).** Node line 71 cites `closedLeaf`, which check-names cannot resolve. It is the local `let closedLeaf` binder in the frozen `externalBonahon` statement (`ExternalBonahon.lean`), not a declaration. The meaning is clear in context. A later editorial pass could write "the `closedLeaf` clause of `externalBonahon`" or name `GrassmannianYangyang.externalBonahon`. It does not affect the formal content.
- **N2 (prose and Lean route).** In the orientable branch, the node proves area positivity through Φ and triangle boundaries. The provider instead proves that deck maps are holomorphic Möbius maps. The node's Lean correspondence paragraph does not mention this. Clarity only.
- **N3 (documentary Crofton citation).** Step 4's first paragraph still links GE-S4-crofton for the closed-curve interpretation. Commit 96444ad17 correctly removed it from `proof_inputs` as an interpretive citation. This is consistent with the Task ("Crofton … remains documentary"). The formal statement is about `currentLength` only.
- **N4.** The provider is 1202 lines, which triggers the file_long warning. The root `GrassmannianYangyang` does not import the frozen or provider module, so only the full build covers them.

## Verdict

- **GE-S5-current: PASS**, conditional on exactly GE-S4-Bonahon and GE-X-morseTracking. Not complete. Must not be audited while either stub remains.

## Not checked

- The source fidelity of the two external stubs against the cited papers (Bonahon/IPT translation PDF, Gouëzel–Shchur). Their own reviews cover that. I checked only that the frozen Lean matches the node statements and that GE-S5-current uses each stub in the form it states.
- The internal correctness of the imported library lemmas and of the other providers (density, pair, domain, orbit, radon, exist). They compile without `sorry`, and I relied on their frozen statements.
- A full project build and the axiom audit (`remote_verify.py`).
- The other selection nodes (GE-P5.3, GE-S5-residual and the rest), which are outside this target.
