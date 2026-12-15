# Acceptance review: GE-X-morse-ReverseTracking v1

- Reviewer identity: Dispatch `ctx_0c125b11515e` (Task `task_1d7e2e76c59b`), Orca session `orca_session_id:b327c4c7-bec2-4280-a1ad-a3d686e1d623`; agent claude / model claude-opus-5-5 / effort medium; role reviewer, stage acceptance. I authored nothing in this package and made no proof contribution.
- Assigning lead: Lead 15 (Task `task_3510a96689ec`, Dispatch `ctx_14531c0a203d`), paper Run `run:run_cef001381d97`.
- Date: 2026-12-14.
- Candidate: `7da6436d4ec14e85c561afb46bea6a6159cedcfa` (Integration check for GE-X-morse-ReverseTracking). It was linked and formalized at `94d7ce26e7ffac3cd3d4c2cb2e2acfeb72f0ace4`. Main HEAD at review is `07c12d9a695c908c86fc33b220899ea501962d39`. `git diff --stat 7da6436d4 HEAD` on the node, frozen and provider files is empty.

## Verdict

**GE-X-morse-ReverseTracking: PASS** (unconditional; the integration manifest's `conditional_on` is `{}`). There are no blocking findings. Two non-blocking API nits are listed below.

## Receipts

Computed by `campaign_ops.py receipt-hashes --commit 7da6436d4ec14e85c561afb46bea6a6159cedcfa ...`:

| File | sha256 |
| --- | --- |
| blueprint/nodes/GE-X-morse-ReverseTracking.md | ceb23224ccaaddb1de07679cbdfa6a06b1424f8121691a14a6809477638846ca |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReverseTracking.lean | 60dbab531fbf4b43096109e3fde081232ae7b67b724eedf2c131f31385422819 |
| formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ReverseTracking.lean | 63215d4e095218e215f9f9053ae5b37f2403049c6b8dd4ec956be1f1764d0e04 |
| campaign/reviews/literature-integration-GE-X-morse-ReverseTracking.json | 0091777866429809ee10a12b0eceb41890f6fe79d536faa2382bbb2ae953dbdf |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Hyperbolic.lean | 558265c8ba9623eb513b272a11d73aede63a91385aa9cc4fde16b45806191743 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentMap.lean | 705e42b8bb62debc1886717ee7a27c09e96950723369cd57e7780d27c980f9e2 |

The local AFP copy `.lake/logs/lead8-Morse_Gromov_Theorem.thy` is untracked. `shasum -a 256` gives 318c52552b25021df035697b392374a5062ddce34e0f40057e49322f3dc09975.

The node, frozen and provider hashes match the `file-hashes` section of the integration manifest at 94d7ce26e.

## Mechanical state (reused, not repeated)

- From formalization_Yangyang, `check_blueprint.py --root ../blueprint --lean GE-X-morse-ReverseTracking` exited 0 with `OK   GE-X-morse-ReverseTracking: proved`. The log is `formalization_Yangyang/.lake/logs/acc-reverse-tracking-lean.log`.
- The integration manifest (verdict PASS, commit 94d7ce26e) records the following checks:
  - holes PASS: no sorry, admit or axiom.
  - fingerprints PASS: n1:00000000d814d7c7 is both recorded and live.
  - freeze-to-current PASS: the only changes are "imports its provider" and "body links the provider".
  - provider-chronology PASS.
  - quality and linters PASS.
  - joint-import PASS.
- I ran no Lean compile. The custom-axiom check relies on the manifest's `holes` check and the "proved" state. A full `#print axioms` or remote_verify run was not part of this review.

## History (freeze before provider)

`git log` on the node, frozen and provider files gives this order:

1. The freeze `ab267020d1` (2026-12-14 21:55:49 -0500) follows the statement review `ede21867f3` (21:53:04, ctx_14a975911418).
2. The provider `Library/Hyperbolic/ReverseTracking.lean` was first committed at `d43d924221` (22:07:24), after the freeze.
3. The frozen file changed only at `94d7ce26e`. I read that diff: it adds `import GrassmannianYangyang.Library.Hyperbolic.ReverseTracking` and replaces `by sorry` with the provider term. The signature is byte-identical.

## Source fidelity of the statement

The source is AFP Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2 (Isabelle). The lemma starts at line 2345 of the local copy, and the reverse branch runs from about line 2374 (`have "infdist x (f`{a..b}) \<le> D + 1 * deltaG TYPE('a)"`) to line 2449.

- **Hypotheses.** AFP's reverse branch uses:
  - `continuous_on {a..b} f`;
  - case `a ≤ b`;
  - `geodesic_segment_between G (f a) (f b)`, parametrized as `p = geodesic_segment_param G (f a)` with `p 0 = f a` and `p (dist (f a) (f b)) = f b`;
  - `D ≥ 0`;
  - `I: infdist (f z) G ≤ D` for z ∈ {a..b}.

  These correspond to `hf`, `hab`, `hc : SegmentMap c (f a) (f b)` with `G = c '' Icc 0 (dist (f a) (f b))`, `hD` and `hnear`. The quasi-isometry hypothesis is used only to produce `D` (in aux1), and the reverse branch does not use it, so leaving it out is a faithful extraction.
- **Constant.** AFP proves `D + 1 * deltaG`, which is exactly `D + δ`. The AFP prose before the lemma (lines ≈2340–2343) says `D + 4δ` via thin triangles, but the formal proof gets the sharper `D + δ` via `dist_le_max_dist_triangle`. The frozen statement uses the sharper formal constant. The node's Open issues section records this discrepancy correctly.
- **Hyperbolicity convention.** `ProductBound X δ` is `0 ≤ δ ∧ ∀ x y z w, min ((x|y)_w) ((y|z)_w) - δ ≤ (x|z)_w`. This is AFP's Gromov_hyperbolic_space (Isabelle locale) inequality with deltaG replaced by any admissible δ ≥ 0, so the statement is the same up to the usual choice of constant.
- **SegmentMap.** `SegmentMap c x y` is `c 0 = x ∧ c (dist x y) = y ∧` an isometry on `Icc 0 (dist x y)`. This is exactly AFP's geodesic_segment_param (Isabelle) with properties (1), (2) and (4)/(5).

The statement says what the source says.

## Proof correctness (Lean provider and blueprint Steps 1–5)

I read the provider line by line against AFP and the blueprint.

1. **`continuousOn_of_segmentMap` (Step 1).** The isometry gives a δ = ε modulus. This is correct.
2. **`exists_bridge_of_near_segment` (Steps 2–3).**
   - The sets are `Am`/`AM = Icc a b ∩ (infDist (f ·) G± )⁻¹' Iic D`. They are closed by `ContinuousOn.preimage_isClosed_of_isClosed`.
   - `a ∈ Am` because `f a = c 0 ∈ c '' Icc 0 t`. `b ∈ AM` because `f b = c L`.
   - The cover holds because `hnear` and the attained `infDist` on the compact image give `c u` with `u ≤ t` or `t ≤ u`.
   - `isPreconnected_closed_iff` on `Icc a b` then gives the common point.

   This matches AFP. AFP applies connected_as_closed_union (Isabelle) to `f`{a..b}` with closed D-thickenings `Km`/`KM`. The Lean version pulls the cover back to the parameter interval, which is equivalent and cleaner.
3. **`dist_le_max_dist_of_segmentMap` (Step 4).**
   - With `tm ≤ t ≤ tM`, the isometry gives `(c tm | c tM)_{c t} = 0`.
   - `hδ.2 (c tm) y (c tM) (c t)` then forces `(c tm|y)_{c t} ≤ δ` or `(y|c tM)_{c t} ≤ δ`.
   - Each case plus the triangle inequality gives `dist (c t) y ≤ dist (c t±) y + δ`.

   This is the subsegment instance of AFP's `dist_le_max_dist_triangle` applied to `H = p`{tm..tM}`, with the same constant δ. The algebra checks: (u|y)_x ≤ δ means d(x,u)+d(x,y)−d(u,y) ≤ 2δ, and adding d(x,y)−d(x,u) ≤ d(u,y) gives 2d(x,y) ≤ 2d(u,y)+2δ.
4. **Main theorem (Step 5).** It takes the attained nearest points `c tm ∈ c '' Icc 0 t` and `c tM ∈ c '' Icc t L` of `f s`, uses `hdm`, `hdM ≤ D`, and concludes with `infDist_le_dist_of_mem`. This is correct.

The blueprint Steps 1–5 state exactly these arguments, and each frozen input is used in the case it states:
- `SegmentMap` is used for the endpoint equalities and the isometry on `Icc 0 L`.
- `ProductBound` is used through its second component, with basepoint `c t`.

No property is attributed to a frozen definition beyond its Lean body.

## API and quality

- The exported interface is a single public theorem, `GrassmannianYangyang.Library.Hyperbolic.continuousReverseTracking`. It has a docstring that matches the node, and its helpers are private. The module docstring credits Gouëzel's AFP entry and Gouëzel–Shchur (arXiv:1810.04579), and so does the node.
- Mathlib API is reused: `IsCompact.exists_infDist_eq_dist`, `Metric.continuous_infDist_pt`, `isPreconnected_closed_iff` and `Metric.gromovProduct_eq`. The Lean correspondence section flags an upstream candidate.

**Nit A1 (non-blocking, follow-up).** The private `dist_le_max_dist_of_segmentMap` duplicates `GrassmannianYangyang.Library.Hyperbolic.dist_le_max_dist_triangle` in `Library/Hyperbolic/TriangleSide.lean`.
- The duplicate is the subsegment specialization; applying the public lemma would need a reparametrized `SegmentMap` for `c` on `[tm, tM]`.
- The private `continuousOn_of_segmentMap` similarly overlaps the private `segmentMap_*` helpers in TriangleSide.
- The two providers were committed two minutes apart (c6194cc58e at 22:05, d43d924221 at 22:07) in parallel, so the node's "edge not taken" note is reasonable.
- Later consolidation would help: a small public `SegmentMap` API covering continuity, compactness of subsegment images and restriction to a subsegment.

**Nit A2 (non-blocking).** In the frozen signature `hab` is logically redundant once `hD` and `ProductBound` (δ ≥ 0) hold. If `a > b`, the image is empty and `infDist x ∅ = 0 ≤ D + δ`. It mirrors AFP's case split and does no harm.

## check-names

From formalization_Yangyang, I ran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/literature-morse-reverse-tracking-acceptance-v1.md`. The result is recorded in the delivery messages that carry this report's SHA256. The report body cannot quote its own post-write output without changing its hash.

## Not checked

- No Lean compilation or `#print axioms` by me; I relied on the manifest's `holes` check and the checker's `proved` state.
- The Gouëzel–Shchur arXiv text was not re-read. I compared against the AFP formal proof only, which is the cited formal source.
- I did not fetch the GitHub mirror line anchor (#L2345). It is consistent with the local copy, where the lemma starts at line 2345.
- I did not check inventory mapping. The manifest notes that the node is source-facing and no paper inventory item maps it; that is expected for a literature child.
