# Acceptance review: GE-X-morse-TightMetric v1 (Lead 19)

## Verdict

- GE-X-morse-TightMetric v1: **PASS** (unconditional; `conditional_on` is empty in the integration manifest, and no external stub is involved).

## Reviewer provenance

- Agent / model / effort: claude / claude-opus-5-5 / medium; role reviewer, stage acceptance, pool index none.
- Orca Task `task_9a833bfde77d`, Dispatch `ctx_ba8e909d9d7a`, worker session `orca_session_id:d11a93ad-e82c-4732-a516-69c9c5054641`; `$ORCA_TERMINAL_HANDLE` is `structworker_1397c95a-0ed2-43d9-abd3-670e988f0998` (not a `term_…` handle), so the Dispatch id `ctx_ba8e909d9d7a` is the registered identity used in the verdict line.
- Independence: I authored nothing in the literature package (none of the recorded author launches is this Dispatch). I wrote no proof, proof scratch or compiler experiment.
- Source Lead 19: Task `task_f7b5a55952ed`, Dispatch `ctx_5111f8ccdecb`, lead Run `run_34fe464a0ff3`.

## Reviewed objects

- Candidate commit `7391691b22c7386023d8c75fde6f25f2fdf7ea95` (Integration check for GE-X-morse-TightMetric), on `formalize-thm11`, ancestor of the reviewed checkout HEAD `d08cc6e5e6dc4b7fff4bb1e5f78f9d63375aa0db`. Its own changes are `campaign/events.jsonl` and the integration manifest only.
- Link commit `ff6613b96ebc9176a7c7daf914a8cf2e3ce29962` (Link GE-X-morse-TightMetric to its provider; sketched, formalized).
- Hashes, pasted from `campaign_ops.py receipt-hashes --commit 7391691b22c7386023d8c75fde6f25f2fdf7ea95 ...`:

| sha256 | path |
| --- | --- |
| fe1416a0de12d2dd22ab1c418167801df7f5bfef5460336779fd780227eb8760 | blueprint/nodes/GE-X-morse-TightMetric.md |
| d4ef18ecec0d805da5d678301e8095ad0b352de2c073f2b521cc7b6106f32d17 | blueprint/nodes/GE-X-morse-TightFunction.md |
| 0eab009e8098614b9b47c7a9f5e5f34cb6e354b0f847f7084e64927ed76b5add | formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightMetric.lean |
| 054c81e67545efc82ecb7b6bf853bc60f03925dd6efc8ff0b7792ac5eeb3e924 | formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/TightMetric.lean |
| 72808953360cf52ad1dedf8f87d0478201fa53f594a18709faa84649ca2cb583 | formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TightFunction.lean |
| c1d28126552312ef0f6cb4cc7f172e2cd64e5acc7c4b1729e01e2c4b1d6ce9ef | campaign/reviews/literature-integration-GE-X-morse-TightMetric.json |

- The node and both TightMetric module hashes equal the `file-hashes` entries of the integration manifest (manifest commit `e20346c05e77221c61418027e01d5d31534fa0a4`, which contains `ff6613b96e`). `git diff 7391691b22 d08cc6e5e6` and `git status` show no change to the node, the frozen/provider TightMetric modules or the frozen TightFunction module.
- Sources read: Lang, arXiv:1107.5971v2 (downloaded PDF, sha256 16182eee9f66186ff3a71df1aef15211bdc349a44e7b41fa98986acc96a68663 by `shasum -a 256`; text extracted with Ghostscript `txtwrite` to `$TMPDIR`, not kept in the repo), pp. 9–10 (§3, (3.1)–(3.2)) and pp. 31–32 (proof of Proposition 1.3). AFP `.lake/logs/lead8-Bonk_Schramm_Extension.thy` (sha256 1a0baf6a0a30fd5436e24e2134634c6ca11375ef6a2e7fee4d839a04977c2ea0 by `shasum -a 256`), lemma to_Bonk_Schramm_extension_isometry (Isabelle lemma) at lines 1000–1007.

## Mechanical evidence reused

Integration manifest `campaign/reviews/literature-integration-GE-X-morse-TightMetric.json`: schema `campaign-integration-manifest/v2`, verdict `PASS`, `failed: []`, `conditional_on: {}`; checks `lean` (GE-X-morse-TightMetric: `proved`), `fingerprints` (recorded = live `n1:0000000080595fc3`), `freeze-to-current` (module changes only "imports its provider", "body links the provider"), `review-chronology`, `import-closure`, `provider-chronology` (freeze `ab267020d1`, provider added `f096a3fa70`), `quality` (linters on), `joint-import`, `holes` all PASS. I did not rerun the build or `--lean`.

Name check of this report, run from `formalization_Yangyang/` with `timeout 1800`: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-19-tight-metric-acceptance.md --import GrassmannianYangyang.Frozen.Hyperbolic.TightMetric GrassmannianYangyang.Library.Hyperbolic.TightMetric`. It exited 0 with `OK check-names: 1 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved`. Log: `formalization_Yangyang/.lake/logs/lead19-tight-metric-acceptance-checknames.log`. The first run reported 3 unresolved non-Lean names: an Isabelle lemma, a real-supremum constant and a hypothetical definition name. I reworded them as plain text and reran. The Lean process count was below 3 before each run.

The Task reserves the Review log verdict line and status changes for the coordinator. The intended verdict line is: `- 2026-12-14 | reviewer: ctx_ba8e909d9d7a | scope: acceptance | verdict: pass | campaign/reviews/lead-19-tight-metric-acceptance.md`

## Findings, item by item

1. **Exact linked type.** The frozen theorem at the candidate is the node's Lean block verbatim. `git diff ab267020d1 ff6613b96e` on the frozen module changes exactly two things: `import GrassmannianYangyang.Library.Hyperbolic.TightMetric` is added and `:= by sorry` becomes `:= GrassmannianYangyang.Library.Hyperbolic.tightMetricBounds`. The provider theorem has the identical binder list and statement text, so the term link is the same type and no coercion or restatement sits in between. PASS.

2. **IsTightFunction usage and fidelity of the input definition.** The frozen definition (GE-X-morse-TightFunction, statement-reviewed by ctx_d7389f80c139) is `(∀ x y, dist x y ≤ f x + f y) ∧ ∀ x, (⨆ y, dist x y - f y) = f x`. Lang p. 10: f ∈ R^X is extremal iff f(x) = sup_y (d(x,y) − f(y)) for all x (3.1), with Δ(X) given by f(x)+f(y) ≥ d(x,y). The Lean definition is Δ(X) ∩ (3.1). The explicit Δ conjunct matters in Lean: it bounds `y ↦ dist x y - f y` above by `f x`, so the `⨆` is a true supremum and never the junk value that the real supremum takes on an unbounded set. The provider uses only `hf.1` (admissibility) and `hf.2` (the fixed-dual equality), in the cases the node's proof cites. PASS.

3. **Source correspondence, conjunct by conjunct** (Lang §3 and proof of Proposition 1.3):
   - `∀ x, IsTightFunction (dist x)` is Lang's "Each d_z is extremal" (p. 10). Lean `dist x` is y ↦ d(x,y), as the Conventions say.
   - `D f (dist x) = f x` is (3.2), ‖f − d_y‖∞ = f(y), restricted to E(X) ⊂ Δ1(X). Lang uses 1-Lipschitz, obtained by "applying (3.1) twice". The provider's `isTightFunction_le_dist_add` is that derivation.
   - `BddAbove (range |f − g|)` is Lang's finiteness remark ‖f − g‖∞ ≤ inf(f + g). The provider's witness `f o + g o` at a chosen basepoint is that bound at one point.
   - `D f g ≤ r ↔ ∀ x, |f x − g x| ≤ r` is the definition of the sup metric once BddAbove and nonemptiness hold.
   - `D f g ≤ r ↔ ∀ x y, dist x y − f x − g y ≤ r` says ‖f − g‖∞ = sup_{x,y}(d(x,y) − f(x) − g(y)). This is the identity the proof of Proposition 1.3 (p. 31) uses as "‖e − f‖∞ ≤ d(w,x) − e(w) − f(x) + 2ε". There the ≤ direction comes from (3.1) with ε-maximizers; the ≥ direction from Δ. The Lean statement takes the non-strict, ε-free form, which is equivalent. Its proof avoids approximate maximizers by using `ciSup_le` on the fixed-dual equality, which is legitimate.
   - The AFP analogue to_Bonk_Schramm_extension_isometry (Isabelle lemma) says dist(e x, e y) = dist x y. In the tight-span setting this is Lang's "‖d_y − d_z‖∞ = d(y,z)", which follows at once from conjuncts 1 and 2 (take f = dist y, evaluate at z). The node calls this an analogue, not a restatement, and the claim is accurate. PASS.

4. **Nonempty X and BddAbove handling.** `[Nonempty X]` matches Lang's standing hypothesis "Let X be a (non-empty) metric space" (p. 9). It is needed: on empty X the `⨆` is 0 and nothing breaks, but `ciSup_le` needs nonemptiness. BddAbove is an explicit conjunct of the statement, supplied by the private lemma `isTightFunction_bddAbove_abs_sub`. Every `le_ciSup` in the provider gets an explicit witness (`hbdd`): `isTightFunction_dist`, `iSup_abs_sub_dist_eq`, and the main theorem's `hsup`. One minor redundancy, not a defect: `isTightFunction_dist` carries `[Nonempty X]`, which it needs only through `ciSup_le`. PASS.

5. **Mathematical correctness of the route.** I checked each provider step by hand against the node's Steps 1–3:
   - Diagonal nonnegativity: d(x,x) ≤ 2f(x).
   - Tightness of d_x: triangle inequality, with the supremum attained at y = x.
   - One-sided Lipschitz bound: d(x,y) − f(y) ≤ d(x,z) + d(z,y) − f(y) ≤ d(x,z) + f(z), then `ciSup_le` and `hf.2 x`.
   - Basepoint bound: f(x) − g(x) ≤ d(x,o) + f(o) − g(x) ≤ f(o) + g(o).
   - Evaluation: |f(y) − d(x,y)| ≤ f(x), with equality at y = x by nonnegativity.
   - Cross-coordinate equivalence: forward via |f y − g y| ≤ r and admissibility of f at (x,y); backward via the two fixed-dual suprema, with `dist_comm` for the swapped order.
   
   All are correct and match the blueprint proof. The node's Lean correspondence section describes the helpers accurately. PASS.

6. **Closed library provider.** `GrassmannianYangyang.Library.Hyperbolic.tightMetricBounds` is a public theorem in `GrassmannianYangyang.Library.Hyperbolic.TightMetric`. That module imports only the frozen TightFunction module and `Mathlib.Tactic.Linarith`, and it contains no `sorry`, `admit` or `axiom`; manifest `holes` and `import-closure` agree. The frozen module imports its provider non-publicly, as allowed (`freeze-to-current`). PASS.

7. **Provider-after-freeze chronology.** `git log --diff-filter=A` puts the first commit of the provider at `f096a3fa70` (2026-12-14 22:26:00 −0500). `git merge-base --is-ancestor ab267020d1 f096a3fa70` succeeds, and the freeze is at 21:55:49 −0500. The statement review `ede21867f3` (ctx_14a975911418, wave-2, PASS) precedes the freeze. Node history in order: `291ce04837` specify, `e813b66ab1` prepare, `ede21867f3` review, `ab267020d1` freeze, `3b9e16a9b3` expand, `f096a3fa70` provider, `ff6613b96e` link. The frozen module was first added at `e813b66ab1` as a stub. PASS.

8. **Integration manifest.** Verdict PASS, no failures, empty `conditional_on`. Its module and node hashes equal the candidate blobs (table above). Two notes, neither a finding against this package:
   - (a) `import-closure` says neither TightMetric module is reached from the root `GrassmannianYangyang` (the root file is empty, sha256 e3b0c442…). The milestone full build and axiom check therefore has to reach these modules by other means.
   - (b) `source-provenance` says no inventory item maps this node. That is expected for a literature (non-paper) node.

9. **Quality and API.** The statement is a single conjunction theorem with a `let D`. Consumers have to destructure it, and `D` is not a named definition. It is usable for the stated purpose ("cross-coordinate characterization used twice in the four-point transfer"), but a named sup-distance definition with separate lemmas would be cleaner. This is an advisory note only, not a blocking finding: the interface is frozen and reviewed. The docstrings name the sources correctly.

## Not checked

- I did not run a build, `--lean`, an axiom check or `remote_verify.py`. I relied on the integration manifest for compilation, fingerprints, holes and linters.
- I did not check other pages of Lang beyond those cited, or the AFP file beyond lines ~985–1007.
- I did not re-review GE-X-morse-TightFunction's own statement review, beyond checking that the definition matches Lang (3.1) ∧ Δ(X).
- I did not check downstream consumers (the node declares none).
