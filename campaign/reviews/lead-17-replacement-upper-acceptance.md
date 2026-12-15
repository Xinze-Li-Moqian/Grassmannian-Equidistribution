# Acceptance review: GE-X-morse-ReplacementUpper v1

- Date: 2026-12-14
- Scope: acceptance (package literature)
- Verdict: **PASS** (unconditional; no external stubs)
- Reviewer: Dispatch `ctx_4d2c448d9f38`, Task `task_9287256916f5`, Orca session `d98c3b92-afa9-43d0-9a81-06a6d373481e`; claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance. Authored nothing in the package.
- Assigning lead: Lead 17, Task `task_c709e2f8eef0`, Dispatch `ctx_c8aba1c1bb02`, review Run `run_50b1a0ac1d60`.
- Candidate: `c71d5c85423d6b995ba63d646a94510ee9212ecc` (ancestor of main HEAD `7391691b22c7`; node, frozen and provider files unchanged between candidate and HEAD per `git diff --stat`).

## Reviewed bytes

```text
commit c71d5c85423d6b995ba63d646a94510ee9212ecc
sha256 7414f50fab4927e97b9d4db7ac679e83cb5aa7111e790e2ab427eab122597c93  blueprint/nodes/GE-X-morse-ReplacementUpper.md
sha256 263923e10611da8fd739464256fe39998357e98b36e35a61fc640203b4503f0d  blueprint/nodes/GE-X-morse-Quasi.md
sha256 76ab70f0351ac9a6fad3f2745fc900ce01492f12df5cc7d300f47d1f3daa16ff  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementUpper.lean
sha256 1914fe3d77acd3dd3e37d0ce26209f41e9eef35b64e6964dcab765a6eebd9909  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ReplacementUpper.lean
sha256 edb42153136320f98c4822856d55015ee66cc89e76dfa38f3e6a0a5d9c756007  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Quasi.lean
sha256 11a5ce31ae98fbceef319aabb9825b9c8e22d844ae5bdd007d56dde3d12291a9  campaign/reviews/literature-integration-GE-X-morse-ReplacementUpper.json
(computed by: campaign_ops.py receipt-hashes --commit c71d5c85423d6b995ba63d646a94510ee9212ecc <the six paths above>)
```

Local AFP copy (`shasum -a 256 .lake/logs/lead8-Isometries.thy`):
`f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952`.

## Mechanical evidence reused (not rerun)

Scoped integration manifest `campaign/reviews/literature-integration-GE-X-morse-ReplacementUpper.json` (sha256 above, schema `campaign-integration-manifest/v2`, commit `99c8aadf3fb5…`, verdict PASS). Checks: `lean` PASS with `GE-X-morse-ReplacementUpper: proved`; `fingerprints` recorded = live `n1:00000000c4052d11`; `freeze-to-current` PASS (frozen module changes only "imports its provider", "body links the provider"); `provider-chronology` PASS; `holes` PASS (no sorry/admit/axiom); `quality` PASS with linters; `joint-import` PASS; `conditional_on` is `{}`. The candidate `c71d5c85` differs from `99c8aadf3` only in `campaign/events.jsonl` and the manifest itself (`git diff --stat`), so the manifest covers the candidate's Lean and node bytes. No Lean was invoked by this review.

## Findings

### 1. Source correspondence — PASS

AFP quasi_geodesic_made_lipschitz (local copy lines 2680–2909) builds a finite set `A` of knots with gaps in `[C/λ, 2C/λ]` and a piecewise geodesic interpolant `d`, and proves: lip / Lip — `(2λ)`-Lipschitz on each cell and on `{a..b}` (2709, 2723); QI0 — `dist (d x) (d y) ≤ λ·dist x y + C` within a cell (2730ff); dist_c_d — `dist (c x) (d x) ≤ 4C` (2749); `hausdorff_distance (c`{a..b}) (d`{a..b}) ≤ 2C` (2781); and the global upper bound with additive `4C` (2846–2895).

The frozen statement is the indexed version: knots `p 0 = a < … < p n = b`, widths in `[C/L, 3(C/L)/2]` (matching the mesh output of `existsReplacementMesh` with `h = C/L`), `g = f` at knots, and the cell equation `dist (g s) (g t) = dist(f p_i, f p_{i+1})/(p_{i+1}-p_i)·|s−t|` that a constant-speed geodesic parametrization satisfies. Conclusions: `2L`-Lipschitz on `Icc a b`; upper bound `L|s−t| + 3C`; pointwise `4C`; Hausdorff `2C`. The Lipschitz, pointwise and Hausdorff constants equal the AFP ones. The upper additive constant `3C` is sharper than the AFP's `4C`, and the width ceiling `3C/(2L)` is narrower than the AFP's `2C/L`. Both are legitimate project-variant choices (`variant: project`). The narrower width is what the mesh node supplies, and the `3C` holds (first piece ≤ L·len + C, middle ≤ L·len + C by the quasi-geodesic bound on common knot images, last ≤ L·len + C). Lean checks it. The lower quasi-geodesic bound is in ReplacementLower and the short-interval case in ContinuousReplacement, as the Conventions state. Gouëzel–Shchur arXiv:1810.04579 was not re-read in this session. Correspondence was judged against the AFP text, which the node and the statement review cite as primary.

### 2. Frozen type and inputs — PASS

The frozen declaration `GrassmannianYangyang.Hyperbolic.replacementUpper` at the candidate matches the node's Lean block verbatim, and its body is just the provider application. The only project input is `QuasiGeodesicOn` (GE-X-morse-Quasi). Its Lean body `a ≤ b ∧ 1 ≤ L ∧ 0 ≤ C ∧ ∀ s t ∈ Icc a b, |s−t|/L − C ≤ dist ∧ dist ≤ L|s−t| + C` supplies exactly the properties used: `1 ≤ L` (`hf.2.1`) and the upper bound (`hf.2.2.2 … .2`). The lower bound is not used.

### 3. divByZero safety — PASS

`L ≥ 1` from `hf.2.1` gives `0 < L`, so `C/L > 0` because `hC : 0 < C`. Every cell width `p(i+1) − p i ≥ C/L > 0` from `hwidth`, so the denominator in `hcells` is never 0. The provider derives hw_pos and uses `div_le_iff₀ hw_pos`, and `Real.coe_toNNReal` is applied with `0 ≤ 2L`. Hypotheses are satisfiable (via `existsReplacementMesh` + geodesic interpolation), so the statement is not vacuous.

### 4. Proof route vs. node Proof section — PASS

The Steps in the node match the provider. Step 1 is `knot_mono`, `knot_sep`, `exists_cell_mem` (induction over `Nat.le_induction`) and `cell_dist_bounds`; slope ≤ `L + C/w ≤ 2L` matches AFP lip0/`lip`. Step 2 is `ordered_dist_bounds`, routing through `p(i+1)` and `p j`. The middle piece is handled with Lipschitz `2L` by `knot_sep` (length ≥ C/L) or by length zero. Reversed order and equal parameters are in the main theorem. Step 3 is `exists_nearby_knot`, which picks the nearer cell endpoint within `C/L` (right case: `p(i+1) − t ≤ 3C/(2L) − C/L`), and then the triangle inequality and `Metric.hausdorffDist_le_of_mem_dist` with the common knot. This matches AFP dist_c_d and the Hausdorff block (2749–2841). The argument is correct.

### 5. Chronology — PASS

`git log` at the candidate shows the node freeze `ab267020d` (21:55) and the expansion `a9e160250` (22:02). It then shows the provider first committed at `4155c65d3` (22:26) and the link at `da582af65` (22:28). The provider does not predate the freeze. The statement review `ctx_14a975911418` (wave-2, PASS) precedes the freeze.

### 6. Library API and quality — PASS (nits only)

The provider is `public section`, with helper lemmas `private` and a docstring on every declaration. It imports only `Frozen.Hyperbolic.Quasi` plus Mathlib, and its signature is identical to the frozen one. Nits (non-blocking):
- (a) The node's Open-issues note says the proof uses "its published quantitative constants", but the global upper constant `3C` and width ceiling `3C/(2L)` differ from the AFP's `4C` and `2C/L`. The text could say that the project sharpens them.
- (b) `cell_dist_bounds` takes `hp₀`/`hpn` only to place knots in `[a,b]`. That is fine, but a public knot-membership lemma could be shared with ReplacementLower. This is optional.

### 7. Attribution — PASS

The provider module docstring and the frozen docstring credit Sébastien Gouëzel's AFP entry (Isometries.thy, quasi_geodesic_made_lipschitz, lines 2680–2909) and Gouëzel–Shchur arXiv:1810.04579, and the node Statement and Step 3 carry the same links.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-X-morse-ReplacementUpper v1 | **PASS** (unconditional) |

## Not checked

- No Lean compilation, axiom print, or full build was run. I relied on the PASS integration manifest (`lean: proved`, `holes` PASS). The final axiom audit stays with `remote_verify.py`.
- Gouëzel–Shchur arXiv:1810.04579 was not re-read. The online AFP mirror was not compared against the local copy.
- Other literature nodes were not reviewed. GE-X-morse-Quasi was read only for the properties used.

## Name check

check_blueprint.py run from formalization_Yangyang with "--root ../blueprint --check-names ../campaign/reviews/lead-17-replacement-upper-acceptance.md" on the final bytes of this report: "OK check-names: 1 file(s), 13 distinct name(s), 13 found in sources, 0 by Lean probe, 0 unresolved", exit 0. An earlier run failed on Isabelle identifiers and a local hypothesis written as code (quasi_geodesic_made_lipschitz, dist_c_d, hw_pos, Isometries.thy). Those now appear as plain text.
