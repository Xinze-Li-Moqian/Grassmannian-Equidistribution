# Review: lead-18-replacement-lower-expansion

- Scope: expansion
- Target: GE-X-morse-ReplacementLower
- Verdict: **PASS**
- Date: 2026-12-14
- Reviewer: Dispatch ctx_6571476a1c3f (Task task_5b2ad2df15b0); agent claude, model claude-opus-5-5, effort medium, role reviewer. Orca session orca_session_id:beabf957-c753-4e99-81b4-7826d717163a. `$ORCA_TERMINAL_HANDLE` is `structworker_0ebfd318-…`, not a `term_…` handle, so the Dispatch id is the registered identity.
- Independence: I authored nothing in the literature package.
- Source lead: Task task_a41de4e8e9eb / Dispatch ctx_eb9f6d3749a4, lead Run run:run_75d2d69f8c17.

## Reviewed bytes

Candidate commit 4cdba297eda60dd9273b26df9d3ace769d9b6764. The working-tree node is byte-identical to the blob: `git diff --stat 4cdba297e -- <node>` printed nothing and exited 0.

```
commit 4cdba297eda60dd9273b26df9d3ace769d9b6764
sha256 fb5a1a15e3e3fd375e87c31413443e506372653a1a2315aeb8deead0d7505bf7  blueprint/nodes/GE-X-morse-ReplacementLower.md
sha256 263923e10611da8fd739464256fe39998357e98b36e35a61fc640203b4503f0d  blueprint/nodes/GE-X-morse-Quasi.md
(computed by: campaign_ops.py receipt-hashes --commit 4cdba297eda60dd9273b26df9d3ace769d9b6764 blueprint/nodes/GE-X-morse-ReplacementLower.md blueprint/nodes/GE-X-morse-Quasi.md)
```

Source snapshot `.lake/logs/lead8-Isometries.thy` (untracked): `shasum -a 256` gives f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952. I read lines 2905–3150, which cover the lower bound (`have J`, its cases 1–3, sub-cases 1–4, and the final symmetry step).

## Mechanical gates (executed)

- `check_blueprint.py --proof-layout GE-X-morse-ReplacementLower` printed `ok GE-X-morse-ReplacementLower: Proof layout as the sketch gate requires` and exited 0.
- `check_blueprint.py --check-names blueprint/nodes/GE-X-morse-ReplacementLower.md` printed `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved` and exited 0.
- `check_blueprint.py --review GE-X-morse-Quasi` failed with `FAIL GE-X-morse-Quasi: module file(s) not found: ['GrassmannianYangyang.Frozen.Hyperbolic.Quasi']`. The checker looks for the module under the repository root, but the Lean files are under `formalization_Yangyang/`. This is a checker path problem, not a node defect. Instead I read the committed blobs directly with `git show 4cdba297e:formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/{Quasi,ReplacementLower}.lean`. Both match the node's Lean blocks token for token. `QuasiGeodesicOn a b L C f` is `a ≤ b ∧ 1 ≤ L ∧ 0 ≤ C ∧ ∀ s t ∈ Icc a b, |s - t| / L - C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L * |s - t| + C`. `replacementLower` is the stub with `sorry`, carrying exactly the hypotheses quoted in the node.

## Step-by-step check

**Step 1 (ordering and closed-cell coverage).**
- The constant h = C/L > 0 follows from `hC` and `hf.2.1 : 1 ≤ L`.
- `hwidth` gives every width ≥ h > 0, so the knots are strictly increasing on 0..n. With `hp₀` and `hpn` this puts every knot in [a, b].
- The coverage induction is correct: if p(m) ≤ x ≤ p(m+1), the last cell covers x; if x < p(m), the hypothesis covers it. The base case is the first cell. Instantiating m+1 = n covers [a, b], and `hn` makes the first cell exist.
- The ordering argument (j < i gives y ≤ p(j+1) ≤ p(i) ≤ x) is correct, including a parameter at a shared knot.
- This matches AFP `intervals_decomposition` together with `u ≤ v` (lines ~2935–2943). The node rebuilds it from the indexed mesh, so a worker needs no `next_in` API. **OK.**

**Step 2 (same or adjacent cell).**
- If i = j, then y − x ≤ 3h/2. If j = i+1, then y − x ≤ p(i+2) − p(i) ≤ 3h. Here i+1 < n, so `hwidth` applies to both cells.
- Then (y−x)/L ≤ y−x ≤ 3h ≤ 3C, using L ≥ 1 and y−x ≥ 0. So the left side is ≤ −C < 0 ≤ dist.
- The AFP uses λ·dist instead of dist/λ in cases 1–2. The node's version is simpler and equally valid. **OK.**

**Step 3 (two signed endpoint costs).**
- i+2 ≤ j < n gives i+2 < n, so `hearly i` applies and r − u = h. `hwidth j` gives w − v ≤ 3h/2.
- Thresholds: x − u ≤ 3h/5 and y − v ≤ 3h/5, with the left endpoint chosen on equality. These are the AFP's tests `x ≤ u + 3/5·C/λ` and `y ≤ v + 3/5·C/λ`.
- I re-derived all four bounds:
  - A = u: distance ≤ 2L·3h/5 = 6C/5, and the offset (u−x)/L ≤ 0.
  - A = r: 0 ≤ r − x < 2h/5, so distance ≤ 4C/5, and the offset ≤ 2h/5 ≤ 2C/5 (using h ≤ C). Total 6C/5.
  - B = v: distance ≤ 6C/5, and the offset (y−v)/L ≤ 3h/5 ≤ 3C/5. Total 9C/5.
  - B = w: 0 ≤ w − y < 9h/10, so distance ≤ 9C/5, and the offset ≤ 0.
- The sum is ≤ 3C.
- Every Lipschitz use has both points in Icc a b: x, y by hypothesis, the knots by Step 1. So `hlip` on the full interval applies.
- Compared with the AFP's four sub-cases: the AFP reaches the final constant through 17/5 + 3/5, 3 + 1, 4 + 0 and 18/5 + 2/5 (times C), so every case ends at 4C. The node's endpoint costs add to at most 3C in each of the four combinations, plus C from the quasi-geodesic lower bound.
- So the factorization into two independent signed estimates gives the same constant, 3C + C = 4C, in every case. **OK.**

**Step 4 (transfer).**
- A ≤ r ≤ v ≤ B, since i+1 ≤ j. Both are knots p(k) with k ≤ n, so `hknots` applies and both lie in [a, b].
- The lower half of `hf.2.2.2 A B` gives |A−B|/L − C ≤ dist(f A, f B), and |A−B| = B − A.
- Two triangle inequalities, then (y−x) = (B−A) + (A−x) + (y−B), give (y−x)/L ≤ C + 3C + d(gx, gy).
- If x = y, the left side is −4C < 0. If x > y, symmetry of `|·|` and `dist` handles it. This matches AFP lines 3134–3149. **OK.**

**Statement coverage.** The proof covers the conclusion for all s, t ∈ Icc a b in either order, including parameters on cell boundaries, as the Conventions require. `hcells` is unused, which the Open issues note correctly records. Unused hypotheses are harmless for a frozen statement.

**Formalizability without the paper.** Every step names the exact hypothesis it uses (`hwidth`, `hearly`, `hknots`, `hlip`, the components of `hf`) and gives explicit arithmetic. A worker needs neither the AFP nor the paper.

## Findings

No blocking findings.

Non-blocking remarks; none requires a change before the sketch:

1. **N1 (nit).** Step 3 turns `LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b)` into `dist (g s) (g t) ≤ 2L·|s−t|` without saying so. In Lean this is `LipschitzOnWith.dist_le_mul` plus `Real.coe_toNNReal _ (by positivity)`, which needs 2L ≥ 0 from L ≥ 1. A worker will find this routinely.
2. **N2 (nit).** The regrouping of the AFP's four sub-cases into two endpoint estimates, and the replacement of the AFP's per-cell Lipschitz lemma by the frozen full-interval `hlip`, are described inline in Step 3 and in the Open issues note. They are not tagged `rewritten`. Neither fills a gap in the source, whose proof is complete, so I do not count the missing tag as a finding.

## Not checked

- I did not compile anything and did no proof experiments, as the role requires.
- The checker's `--review` statement probe could not run because of the module-root path problem above. My Lean-statement comparison is a manual read of the committed blobs, not a checker receipt.
- The AFP lines are checked against the local snapshot `.lake/logs/lead8-Isometries.thy`, not against the live GitHub mirror.
- Consumers: none are recorded, and I checked none.

## Per-node verdict

| Node | Verdict |
| --- | --- |
| GE-X-morse-ReplacementLower | PASS |
