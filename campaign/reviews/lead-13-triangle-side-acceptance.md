# Acceptance review: GE-X-morse-TriangleSide

- Verdict: **PASS** (unconditional; no external stubs)
- Scope: acceptance of `GE-X-morse-TriangleSide` only
- Reviewer: Dispatch `ctx_53b23515bcff`, Task `task_b90be6aeef61`, claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. Orca session `orca_session_id:3001e9db-4819-4546-9433-cb66f3cd42e4`. I wrote none of the package's nodes or Lean.
- Assigning lead: Lead 13, Task `task_a3df8383106e` / Dispatch `ctx_47fb5ead893f`, Run `run_e276dd9be5cb`
- Date: 2026-12-14
- Candidate: `80f8a1ce2650f44e6c79db87a3f680e5ce1bfc35` ("Integration check for GE-X-morse-TriangleSide"). Its only changes from its parent `87cc074e02cb013f1beed85288a7a0bf20b10d27` are `campaign/events.jsonl` and the integration manifest (`git diff --stat 87cc074e02cb 80f8a1ce2650`). The manifest's `commit` field names the parent, and every module, node and pin is unchanged between the two.

## Hashes

From `campaign_ops.py receipt-hashes --commit 80f8a1ce2650f44e6c79db87a3f680e5ce1bfc35 ...`:

| File | sha256 |
| --- | --- |
| `blueprint/nodes/GE-X-morse-TriangleSide.md` | `16848ca1cd1d7d91d1954c8e86404f3c726174cb9666016b64a44b6008bf0466` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/TriangleSide.lean` | `72c44e817f90e15fbf1bf711c2826f8f5936a1322f313ea5238ec62b23b3aeff` |
| `formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/TriangleSide.lean` | `812daf35d810fb89d131646267a1aa46aedfa65935a8a3f506f991c9e8883fe1` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Hyperbolic.lean` | `558265c8ba9623eb513b272a11d73aede63a91385aa9cc4fde16b45806191743` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentMap.lean` | `705e42b8bb62debc1886717ee7a27c09e96950723369cd57e7780d27c980f9e2` |
| `blueprint/nodes/GE-X-morse-Hyperbolic.md` | `6777bcd46b34d81ab07be432692aea90ebd789847ccf7106426a306898e6e48d` |
| `blueprint/nodes/GE-X-morse-SegmentMap.md` | `e08bd59bc8f0427229e27d1b2af43e8827ddca62418624c78b86c241dcd1a68b` |
| `campaign/reviews/literature-integration-GE-X-morse-TriangleSide.json` | `bd247b7ae6e6d3ce6741ef44ddc10de75e807f4abf03e257bf15ef26c022a04c` |

The local AFP copy `.lake/logs/lead8-Gromov_Hyperbolicity.thy` is an untracked file, sha256 `a8474fd1d3b2cd82163203bccb252b5b623c20b6b9582f6c931a428602d9dbd2` (`shasum -a 256`).

## Mechanical evidence reused (not repeated)

The integration manifest `literature-integration-GE-X-morse-TriangleSide.json` gives verdict `PASS` at commit `87cc074e02cb`, with `failed: []`. Its checks report:

- `lean`: `GE-X-morse-TriangleSide: proved`.
- `fingerprints`: recorded and live fingerprints both `n1:0000000000f470f7`.
- `freeze-to-current`: freeze commit `ab267020d1dd`. The frozen module changed only by "imports its provider" and "body links the provider".
- `provider-chronology`: the provider was added at `c6194cc58ea3`, after the freeze.
- `holes`, `quality`, `joint-import`, `import-closure`, `config-pins` and `source-provenance`: PASS.
- `conditional_on`: `{}`.

I ran no Lean invocation and no build.

## Findings

### 1. Frozen type matches the AFP sources: PASS

I read the frozen declaration in the candidate blob and the input definitions at the candidate:

- In Mathlib, `Metric.gromovProduct x y z := (dist x y + dist x z - dist y z) / 2` (`Mathlib/Topology/MetricSpace/GromovProduct.lean:42`), so the base point comes first. `Metric.gromovProduct z x y` is AFP's *Gromov_product_at z x y*, and `Metric.gromovProduct x z y` is AFP's *Gromov_product_at x z y*.
- `ProductBound X δ` is `0 ≤ δ ∧ ∀ x y z w, min ((x,y)_w) ((y,z)_w) - δ ≤ (x,z)_w`. This is the same Gromov-product form of δ-hyperbolicity as AFP's *deltaG*. AFP's *hyperb_quad_ineq* with `2 * deltaG` follows from it, so the constants `2δ` and `δ` correspond.
- `SegmentMap c x y` is a unit-speed parametrisation on `[0, dist x y]` from `x` to `y`. Its image `G = c '' Icc 0 (dist x y)` plays the role of AFP's `G` with *geodesic_segment_between G x y*, and `c t` plays the role of *geodesic_segment_param G x t* for `t ∈ [0, dist x y]`. That range is the only one the statement uses: `(z,y)_x ∈ [0, d(x,y)]`.

Each conjunct against the AFP copy:

- **Conjunct 1** is *dist_triangle_side_middle* (lines 377–398) verbatim: `dist z (param (Gromov_product_at x z y)) ≤ Gromov_product_at z x y + 2δ`.
- **Conjunct 2a** is *Gromov_product_le_infdist* (lines 100–115) with `e := z`.
- **Conjunct 2b** is *infdist_triangle_side* (lines 400–408).
- **Conjunct 3** is `dist_le_max_dist_triangle` (lines 413–463): `m ∈ G → dist m z ≤ max (dist x z) (dist y z) + δ`.

No hypothesis is missing or added. AFP states these lemmas inside the locale *Gromov_hyperbolic_space*, which does not assume geodesicity; the Lean statement likewise assumes none. The Conventions paragraph matches the statement. The statement review `ctx_14a975911418` (wave 2) passed before the freeze, as the manifest's `review-chronology` check confirms.

### 2. Frozen module unchanged since the freeze: PASS

`git diff ab267020d1 87cc074e02` on the frozen module shows only two changes: the added `import GrassmannianYangyang.Library.Hyperbolic.TriangleSide`, and `by sorry` replaced by `GrassmannianYangyang.Library.Hyperbolic.triangleSideBounds hδ hc`. The type is byte-identical.

### 3. Provider is closed and came after the freeze: PASS

`git log` on the provider file shows one commit, `c6194cc58e` (2026-12-14 22:05:50 -0500). The freeze `ab267020d1` (21:55:49) is its ancestor (`git merge-base --is-ancestor` succeeded). The provider imports only the two frozen inputs, `Mathlib.Topology.MetricSpace.HausdorffDistance` and `Mathlib.Tactic.Linarith`. It contains no `sorry`, `admit` or axiom (also confirmed by the manifest's `holes` check).

### 4. Mathematical route and the expanded Proof section: PASS

I checked each step by hand against the Lean code:

- **Step 1.** `d(x, c t) = t` and `d(c t, y) = d(x,y) − t` follow directly from the `SegmentMap` clauses, which gives additivity on `G`.
- **Step 2.** With `t = (z,y)_x` I computed:
  - `d(m,x) − d(x,z) = (d(x,y) − d(x,z) − d(z,y))/2 = −(x,y)_z`, so `(x,z)_m = (d(z,m) − (x,y)_z)/2`;
  - `d(m,y) − d(z,y) = −(x,y)_z`, so `(z,y)_m` takes the same value;
  - `(x,y)_m = 0`.

  The step instantiates `hδ.2 x z y m`, which is `min((x,z)_m, (z,y)_m) − δ ≤ (x,y)_m`. Rearranged, this gives `d(z,m) ≤ (x,y)_z + 2δ`. This is a valid shortcut around AFP's route through *hyperb_quad_ineq*, and the node discloses it.
- **Step 3.** This is AFP's own argument: add two triangle inequalities and use additivity. The infDist upper bound comes from membership of `m` in `G`.
- **Step 4.** `hδ.2 x m y z` is `min((x,m)_z, (m,y)_z) − δ ≤ (x,y)_z`. In case `(x,m)_z ≤ (m,y)_z` it expands to `d(z,m) ≤ d(z,y) + d(x,m) − d(x,y) + 2δ = d(z,y) − d(m,y) + 2δ ≤ d(z,y) + δ`, because `d(m,y) > δ`. The other case is symmetric. This matches AFP cases 1–4 exactly.

Each frozen input the proof cites, `ProductBound` (`.2` at the named argument order) and `SegmentMap` (`.1`, `.2.1`, `.2.2`), states exactly the case used. The Mathlib lemmas cited (`gromovProduct_nonneg`, `gromovProduct_le_dist_right`, `gromovProduct_eq`, `le_infDist`, `infDist_le_dist_of_mem`) are used for what they say. The node's Open issues note that the previously planned dependencies on FourPoint and SegmentGeometry were dropped, and `proof_inputs: []` is consistent with that.

### 5. API quality and attribution: PASS, with two minor notes

The provider exports four component lemmas under descriptive names: `dist_triangleSide_middle`, `gromovProduct_le_infDist_segment`, `infDist_segment_le_gromovProduct_add` and `dist_le_max_dist_triangle`. It also exports the bundled `triangleSideBounds`. All are stated over a general `MetricSpace` with `ProductBound`, so they are reusable. The segment-distance helpers are `private`, which is appropriate.

Attribution is correct:

- The module docstring credits Gouëzel's AFP *Morse_Gromov_Theorem* / *Gromov_Hyperbolicity.thy* and names all four AFP lemmas.
- It also cites Gouëzel–Shchur, arXiv:1810.04579.
- Each lemma's docstring names its AFP counterpart.

The two notes do not block acceptance:

- **(nit)** The node's `source:` field and Statement prose list three AFP lemmas. They omit *Gromov_product_le_infdist*, which conjunct 2a reproduces. The provider docstrings and the node's Proof Step 3 do cite it. This could be added to the `source:` field at the next permitted edit.
- **(nit)** The frozen theorem's docstring, "The center lies at product distance from the segment's initial endpoint.", is the Conventions sentence rather than a description of the theorem. The frozen module may no longer be edited here, and the provider's docstring is descriptive.

## Not checked

- I did not compare against Gouëzel–Shchur arXiv:1810.04579 itself; I used only the local AFP copy cited in the Task.
- I ran no Lean compile or axiom check. I relied on the integration manifest, and the full build and axiom check remain with `remote_verify.py`.
- I did not run `check_blueprint.py --lean` myself; the fingerprint is the one the manifest reports.
- I appended no Review log line: the Task reserves the node file for the coordinator.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-X-morse-TriangleSide | PASS (unconditional) |

Proposed Review log line for the coordinator to publish:
`- 2026-12-14 | reviewer: ctx_53b23515bcff | scope: acceptance | verdict: pass | campaign/reviews/lead-13-triangle-side-acceptance.md`

## Name check

Run from the Lake directory formalization_Yangyang/ `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-13-triangle-side-acceptance.md`. Result: `OK check-names: 1 file(s), 15 distinct name(s), 15 found in sources, 0 by Lean probe, 0 unresolved`. All names resolved from source text, so no Lean probe ran. Isabelle identifiers appear in italics, not backticks, because they are not Lean declarations. `pgrep -x lean` could not list processes inside the sandbox ("Cannot get process list"); no Lean process was started by this review.
