# Source re-check: Theorem 1.1 blueprint (stage `source`)

- Task `task_0d3f6cf59c89`, dispatch `ctx_9328bd6bea25`. Reviewer: Claude (Opus 5.5), independent of the draft author.
- First review: `formalization_Yangyang/campaign/reviews/source-review-thm11-blueprint-ctx_3a175dae2004.md`, SHA-256 `28561628df18931b592e90ca54938a7e6fcd3e7c4711b0fb68b866d2fc06f533`. That review gave REVISE with 12 findings.
- Revisions reviewed: commits 5d6cf15b2, bb4d87e6d and 11406e4d1 on `formalize-thm11`.
- Checked state: HEAD `da1795017`. Since 11406e4d1 the only blueprint change is the owner-approved pilot. That change adds `lean_target`/`lean_module` to GE-S6-average and rewrites its Lean section. Its Statement and source are unchanged. The blueprint working tree is clean.
  - nodes tree `b9b4fb52f251c20d833d8cc2b05aaced0b0178e8` (236 nodes);
  - `inventory.json` SHA-256 `9a316af73d8573ffa4bef13c2d75a0ef7ae41641254aae2cc0220a17ecc05f1b` (536 items, 78 excluded);
  - `DRAFT.md` SHA-256 `d80c1162c5f5d85cca879a9ee1c9ef21bd22d4baa79ac8731aa2dfcde08cf05b`.
- Owner decisions applied (`campaign/events.jsonl`, 2026-12-13T20:21:28):
  - Finding 1: prove where a proof is at hand, otherwise use an external stub with a verbatim statement.
  - Finding 2: take the easier route for Lemma 5.2. greenLine and primeReturnPerturbation are kept as owner-approved non-paper inputs. The paper Fermi/periodic route stays as a labelled alternative outside the DAG.
- Findings 1 and 2 are judged against these decisions.

## Verdict: PASS

All 12 findings are resolved or implemented as the owner decided. The mechanical checks show no new coverage gaps, broken locators, dangling inputs, cycles or orphans. Every external quotation I could check against its PDF matches the cited page. The Burrin input is labelled as a substitute source and is acceptable. The non-blocking notes below are for later stages.

## Findings re-checked

1. **Unregistered cited results modelled as leaf steps: resolved as the owner decided.**
   - **GE-S6-Hopf** now proves the result from `audit/CLOSING_LEMMA.md:234-238`, using GE-S2-segment and GE-S2-liouville. I read lines 234–238; they are the "Euler characteristic check" paragraph. A note records that the audit proof replaces Hopf p. 47.
   - **GE-S4-diverge** now proves the result from `audit/CLOSING_LEMMA.md:198-199` (shared-endpoint bullet and "Independent divergence check"). The locator lines match. A note records that it replaces Green and Mamani–Ruggiero.
   - **GE-S4-track** now cites the new external **GE-X-morseTracking** (Gouëzel–Shchur Thm 1.1). It derives rays by exhaustion, an open [doubt] kept for the proof stage.
   - **GE-S4-hyp** now uses Tau Ceti `Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale` together with GE-S6-GB. A [doubt] keeps the universal-cover and ideal-boundary identifications open.
   - **GE-S2-WF-local, GE-S2-WF-map, GE-S2-WF-X** now each import strict declarations from `formalization/` at 836d63c. I checked all five at the given lines (`ChangeOfVariables.lean:41,74`, `SingularSupport.lean:39`, `VectorField.lean:159,181`). The three files contain no `sorry`.
   - The general SW clauses are now the externals **GE-X-swCriterion** (Prop. B.2) and **GE-X-swOperator** (App. C), consumed by GE-L2.9.
   - **GE-S4-Bonahon** and **GE-S6-GB** are now `external: true` with quoted statements.
   - After this, every non-definition, non-external leaf on the 1.1 path either imports a Lean declaration or is a paper-internal argument with an "expansion pending" outline. These are S2-gap, S2-generator, S3-scale, S4-frame, S4-jac, S4-local and S6-flat. None of them stands in for an external citation.

2. **L5.2 route through non-paper inputs: implemented as the owner decided.**
   - GE-S5-prime and GE-S5-iterate are `variant: project`. Their source fields say "replaces paper 5:62–95".
   - GE-X-greenLine and GE-X-primeReturnPerturbation both state: "Owner-approved project route at 2341bde … non-paper inputs. This argument replaces paper 5:62–95."
   - primeReturnPerturbation is labelled a project variant taken from the proof of CBP Thm 4.1. It notes that "the family and topology argument must be checked independently before adoption".
   - GE-S5-Fermi and GE-S5-periodic carry "alternative manuscript route only" notes. They are off the 1.1 closure, with S5-periodic having no consumer, as the decision requires.
   - The DRAFT issue register (lines 144–156) records both decisions.

3. **Substitutes without labels: resolved.**
   - GE-X-liouville and GE-X-morseIndex are `variant: project`, labelled "Project substitute. The manuscript uses this standard fact without citing PSU."
   - GE-X-blpSzego is labelled an optional project substitute and is now off-path: GE-S2-Szego uses GE-S2-Fourier.

4. **External statements were paraphrases: resolved.**
   - Every external node now leads with a page-linked quotation or close restatement, followed by a separate normalization.
   - GE-X-contrerasOliveira now derives the asymptotic phases from the authors' own definition of W^{s,u}(A) as a union over the orbit (CO p. 2, line 13 of the page text). The derivation is correct: membership of an off-orbit homoclinic in both unions gives the two phases.
   - The Li–Staffa scope is confirmed: "closed 2-manifold", no orientability restriction, smooth tests (LS pp. 1–2).

5. **Generalized scope and wrong anchor in S5: resolved.**
   - GE-S5-move, GE-S5-continue and GE-L5.2 are `variant: generalized`. Their text says the χ<0 standing assumption is dropped, which is vacuous by GE-S6-empty.
   - The GE-S5-move anchor is now `thm:individual (overleaf/sections/01-introduction.tex:113)` with `paper/sections/05-selection.tex:211-214`.

6. **L5.1 competitor class: resolved.** It is `variant: project` with an explicit "Project scope" sentence (piecewise C¹, common monodromy), and the [doubt] names the approximation bridge.

7. **S6-lower: resolved.** The locator is now only `paper/sections/06-conclusion.tex:27-29`. The node is `variant: project` and says the source uses injectivity radius while this is an alternative proof.

8. **DRAFT range: resolved.** DRAFT.md:22 now reads `paper/sections/01-introduction.tex:142–170`.

9. **Bare labels: resolved.**
   - GE-L2.7 writes out F = 1 + 2Σu_k and the Herglotz kernel, stating the edition difference.
   - GE-T1.3 writes out the limit display.
   - GE-L2.1 writes out flow invariance.
   - The only remaining label mention is inside an L2.7 [doubt] about editions, which is appropriate.

10. **D1-lines per-metric model: resolved.** The Statement says "the parameter g fixes a model while the line stays unoriented". The Lean section is headed "Project representation" and gives the identification with the metric-independent bundle.

11. **G1_INDEPENDENT unrecorded: resolved.** `source_files_sha256["audit/G1_INDEPENDENT.md"]` = `1a05daaf…40811f`, which matches the file. All 21 recorded source hashes match the files on disk.

12. **Orphans and duplicates: resolved.** GE-L2.1, L2.7, L2.9, S2-gap, S2-generator and S3-C2 are all in the 1.1 closure now. Their consumers are GE-L2.7, GE-S2-low, GE-S3-open, GE-S3-positive and others.

## External statements against the cited pages

- **PDFs:** the 13 local PDFs in `/private/tmp/yanglit` match the `Checked PDF SHA-256` recorded in every external node: AM, B, BLP, C, CM, CO, CP, GB, GS, LS, PSU, SW, W.
- **Quotation checks:** I checked each quotation against the page text. For Burrin I extracted page 11 with PDFKit, because that PDF has no text file. These match:
  - Bonahon Props 4.4 (p. 5) and 4.5 (p. 7);
  - SW Prop D.2 (p. 36), Prop B.2 including the cutoff clause (p. 33), App. C characteristic rule (p. 35) and §2.3 (p. 9);
  - Contreras Thm C(i) (p. 764 = PDF p. 11);
  - BLP Cor 4.2 (p. 17), (2.8) (p. 9) and (4.1) (p. 16);
  - Contreras–Mazzucchelli Green bundles "well defined even if γ is a closed geodesic" (p. 15);
  - Contreras–Oliveira Thm A and the W^{s,u} definitions (p. 2);
  - Li–Staffa Thm 1.1 (pp. 1–2);
  - PSU "the geodesic flow preserves dΣ^{2n−1}" (PDF p. 102) and Morse index theorem 3.7.18 (PDF p. 115);
  - Gouëzel–Shchur Thm 1.1 with 92λ²(C+δ) (p. 1);
  - CBP Corollary 4.2 (p. 16; the node restates it closely and accurately);
  - Abbondandolo–Majer Thm 3.1 graph clause (p. 10);
  - Burrin Theorem 6 (p. 11), word for word.
- **Not checked from text:**
  - Whitney (scanned PDF). Both Whitney nodes changed since efb613f only by 8 metadata lines each; their statements were reviewed in the first pass.
  - The Hopf p. 47 image and Constantine / Mamani–Ruggiero. These are no longer dependencies.
  - The registered Lean predicates of the new externals were not compared with their statements. Those externals have no declarations yet.

## Burrin (GE-S6-GB)

Acceptable as a non-reference source. It is labelled in three places:
- source field: "substitute Claire Burrin, Spectral theory of hyperbolic surfaces, ETH Spring 2021, §1.5 Theorem 6 p. 11";
- `variant: project`;
- DRAFT issue register line 151: "substitutes for the unnumbered invocation at paper 6:7–9".

The paper uses Gauss–Bonnet at 6:7–9 with no bibliography entry, so any citation is a substitute. The quoted statement matches the PDF exactly.

## Mechanical checks at HEAD (all pass)

- Every line with `\cite` in both editions has a `Cite-{P|O}{sec}-{line}` row: 0 missing.
- Every `\label` in both editions appears in the inventory: 0 missing.
- Every item has exactly one of `node`/`exclude`. Every referenced node exists, and every node has an inventory row, including GE-X-morseTracking, GE-X-swCriterion and GE-X-swOperator.
- Every `overleaf|paper|audit` locator in the inventory, nodes and DRAFT resolves within its file. Every `label (file:line)` anchor matches within ±1 line.
- No dangling statement/proof inputs.
- The GE-T1.1 closure has 211 nodes and no cycles. It includes exactly 20 external nodes, which matches the orchestrator's count.
- The off-path set is the first review's off-path set minus the six fixed orphans and GE-S2-Fourier, plus GE-X-blpSzego. GE-S2-Fourier moved onto the path through GE-S2-Szego, and blpSzego is the labelled optional substitute. No new orphans.

## Non-blocking notes

- **GE-S6-GB:** the restatement extends Gauss–Bonnet to nonorientable surfaces ("orientation cover or an unoriented form"). Burrin's wording does not address orientability. Record the reduction step when the node is proved; the existing [doubt] covers only the CW model and the K/scalar curvature convention.
- **Unregistered externals:** GE-S4-Bonahon, GE-S6-GB, GE-X-morseTracking, GE-X-swCriterion and GE-X-swOperator have no `ExternalInputs` declaration yet. The Bonahon [doubt] says so. Register them before the constitutional freeze.
- **GE-X-blpSzego:** an external with no consumer. Do not register it unless the optional route is adopted.
- **Open proof-stage doubts:** S4-track (rays by exhaustion), S4-hyp (cover and boundary), S3-C2 (C² persistence), L2.9 (general operator), L5.1 (competitor bridge), S5-move and S5-continue (marking), and primeReturnPerturbation (independent check before adoption). These are correctly recorded and do not block the source stage.

## Inventory review field

```json
{"reviewer": "claude-opus-5-5 ctx_9328bd6bea25 (source re-check of ctx_3a175dae2004)", "verdict": "pass", "report": "formalization_Yangyang/campaign/reviews/source-recheck-thm11-blueprint-ctx_9328bd6bea25.md"}
```

The report path is repository-relative, because `campaign_ops.py` resolves it against the main checkout root. `blueprint-complete` also requires the report to be committed.
