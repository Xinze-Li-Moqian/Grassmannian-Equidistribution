# Review: lead-18-replacement-lower-acceptance

- Scope: acceptance
- Target: GE-X-morse-ReplacementLower (interface version 1)
- Verdict: **PASS** (unconditional; no external stubs)
- Date: 2026-12-14
- Reviewer: Dispatch ctx_a159ad579b74 (Task task_bf6b21f7a22f); agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance. Orca session orca_session_id:41a19440-b797-4e0b-bde2-e9d4a2fed925. `$ORCA_TERMINAL_HANDLE` is `structworker_62d3fce2-…`, not a `term_…` handle, so the Dispatch id is the registered identity.
- Independence: I authored nothing in the literature package and appear in none of its recorded launches.
- Source lead: Task task_a41de4e8e9eb / Dispatch ctx_eb9f6d3749a4, lead Run run:run_75d2d69f8c17.

## Reviewed bytes

Candidate b09b531bd2f3537aee2681c6b8defe53bc295083 (its only own change is the integration manifest). The frozen declaration was linked at 02842a3dc85d38959dbd503bce2750fceaa67a58. `git diff b09b531bd -- <node> <frozen> <provider>` against the working tree printed nothing. Between b09b531bd and HEAD 7bb5245f4 only `Frozen/Hyperbolic/TightRetraction.lean` changed under `formalization_Yangyang/GrassmannianYangyang`, so the reviewed files are the live files.

```
commit b09b531bd2f3537aee2681c6b8defe53bc295083
sha256 3f30d9bdd271284a7b073ffaad665d989c4e972144c8fc11fc55e03759880fa4  blueprint/nodes/GE-X-morse-ReplacementLower.md
sha256 263923e10611da8fd739464256fe39998357e98b36e35a61fc640203b4503f0d  blueprint/nodes/GE-X-morse-Quasi.md
sha256 c262fabb7031b4c4ad3f8dc4c428695a8ff160133074caa9e2ef15dc6ddeb8f8  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementLower.lean
sha256 330644a7184182c336c04ee7421dff448cabaf5368a870836f821ea2b12429fc  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ReplacementLower.lean
sha256 edb42153136320f98c4822856d55015ee66cc89e76dfa38f3e6a0a5d9c756007  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Quasi.lean
sha256 0a80f5c409618f097524ffc606d9fb2b217380f8783565315462278333589a71  campaign/reviews/literature-integration-GE-X-morse-ReplacementLower.json
(computed by: campaign_ops.py receipt-hashes --commit b09b531bd2f3537aee2681c6b8defe53bc295083 blueprint/nodes/GE-X-morse-ReplacementLower.md blueprint/nodes/GE-X-morse-Quasi.md formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementLower.lean formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ReplacementLower.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Quasi.lean campaign/reviews/literature-integration-GE-X-morse-ReplacementLower.json)
```

The module and node hashes equal those in the manifest's `file-hashes` check (manifest commit a10479d19).

Source snapshot `.lake/logs/lead8-Isometries.thy` (untracked, repository root): `shasum -a 256` gives f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952, the same value the expansion review recorded. I read lines 2880–3150 (the upper-bound wrap-up, the lower bound J with its three cases and four sub-cases, and the final symmetry step) and lines 2539–2720 (mesh construction, the exact-width property for all cells but the last two, the gap property, the interpolant and its per-cell 2λ Lipschitz bound).

## Mechanical evidence reused (not repeated)

The integration manifest `campaign/reviews/literature-integration-GE-X-morse-ReplacementLower.json` (schema `campaign-integration-manifest/v2`, verdict PASS, `conditional_on` empty) reports: `lean` PASS with the node `proved`; `fingerprints` PASS, recorded = live = `n1:00000000a0616828`; `freeze-to-current` PASS (freeze commit ab267020d, module changes only "imports its provider" and "body links the provider"); `provider-chronology` PASS (provider first added at e20346c05, after the freeze); `holes` PASS; `quality` PASS; `joint-import` PASS. I ran no Lean compile.

Commands I executed:

- `check_blueprint.py --root ../blueprint --review GE-X-morse-ReplacementLower` (from the Lake project directory formalization_Yangyang) exited 0, printed the elaborated statement and the statement input "GE-X-morse-Quasi statement-frozen", and asked to confirm the division-by-zero convention (x / 0 = 0) is intended. See Finding 2.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-X-morse-ReplacementLower.md ../campaign/reviews/literature-integration-GE-X-morse-ReplacementLower.json ../campaign/reviews/lead-18-replacement-lower-expansion.md` printed `FAIL check-names: 3 file(s), 7 distinct name(s), 4 found in sources, 1 by Lean probe, 2 unresolved`. The node and the manifest pass; the two unresolved names are in the expansion review (line 37). See Finding 5.

## History

`git log` of the node, frozen and provider files: statement prepared at e813b66ab, statement review published at ede21867f (ctx_14a975911418), freeze at ab267020d, proof expansion at a9e160250 and 4cdba297e, expansion review published at b9072c455 (ctx_6571476a1c3f), provider first committed at e20346c05 ("Prove the Morse replacement lower bound"), frozen stub linked at 02842a3dc. The provider postdates the freeze. The frozen statement at 02842a3dc matches the node's Lean block token for token; the link changed only the imports and the body.

## Findings

**1. Source fidelity of the statement: OK.**
AFP J (lines 2921–3133) proves `dist (d x) (d y) ≥ (1/lambda) * dist x y - 4 * C` for x, y in [a, b], and lines 3134–3150 extend it to all orders. The Lean conclusion `|s-t|/L - 4*C ≤ dist (g s) (g t)` over `Icc a b`, in either order and including knots, is the same.
The hypotheses abstract the AFP construction faithfully:
- `hwidth` is the AFP gap property (line 2632): each width lies in [C/λ, 3/2·C/λ].
- `hearly` is the AFP property that every cell except the last two ([p N, b'] and [b', b]) has width exactly C/λ (lines 2577 and 2616–2630). Cells with i + 2 < n are exactly those cells.
- `hknots` is d = c on the mesh (definition at line 2644).
- `hcells` is the geodesic interpolation at constant speed d(c u, c u')/(u' − u) on each cell.
- `hlip` is the 2λ Lipschitz bound. The AFP proves it per cell (line 2709) and on [a, b] (statement at 2330). The per-cell bounds with the same constant on consecutive closed intervals of ℝ give the global bound through the triangle inequality at the knots. So a consumer that builds the interpolant can discharge `hlip`.
The statement inputs are just `QuasiGeodesicOn`, whose frozen body is `a ≤ b ∧ 1 ≤ L ∧ 0 ≤ C ∧ ∀ s t ∈ Icc a b, |s - t| / L - C ≤ dist (f s) (f t) ∧ dist (f s) (f t) ≤ L * |s - t| + C`. The proof uses only `1 ≤ L` and the lower half on two knots, which is the AFP `quasi_isometry_onD(2)` use.
The added `0 < C` matches the AFP case split at line 2333: the mesh construction is the fourth case, C > 0 and a + 2C/λ < b, and the C = 0 and short-interval cases are handled separately. `0 < n` with positive widths forces a < b. The Lean statement does not require b − a > 2C/λ; it does not need to, since the mesh hypotheses carry everything the argument uses.

**2. Division domains: OK; the x / 0 = 0 convention is never reached.**
- `/ L`: `hf.2.1` gives L ≥ 1 > 0.
- `C / L`: C > 0 and L > 0, so the cell width h = C/L is positive.
- `/ (p (i+1) - p i)` in `hcells`: `hwidth` gives p(i+1) − p(i) ≥ C/L > 0 for every i < n, so the divisor is positive wherever `hcells` applies.
No hypothesis or conclusion therefore depends on the convention x / 0 = 0.

**3. Cell-speed hypothesis retained but unused: acceptable API.**
The provider names it `_hcells` and never uses it. The node records this in Open issues as a note: the lower bound uses the supplied Lipschitz bound, as the AFP proof also does (in J it applies the per-cell Lipschitz lemma of line 2709, never the interpolation formula). Keeping `hcells` costs nothing: it does not restrict any consumer, since the interpolant satisfies it. The frozen interface is acceptable as is. A future interface version could drop it; that is not required.

**4. Both 3h/5 endpoint choices traced to AFP lines 2910–3148: OK.**
The AFP splits the separated case (case 3, line 2967) into four sub-cases (lines 3004, 3038, 3072, 3098) by the tests `x ≤ u + (3/5)·C/λ` and `y ≤ v + (3/5)·C/λ` (line 2997). The provider's `separatedCellLower` makes the same two tests independently: `hnear : x - p i ≤ 3 * (C / L) / 5` and `hnear : y - p j ≤ 3 * (C / L) / 5`. On equality it takes the left endpoint; the AFP's overlapping cases allow either choice, so this is sound. I rechecked each branch of the provider:
- First test true (A = u = p i): `travel i … (3/5)` gives distance ≤ 6C/5; the offset (p i − x)/L ≤ 0. This is the x-half of AFP sub-cases 1 and 3 (bound 2λ·(3/5)·C/λ).
- First test false (A = p(i+1)): `hearly` gives p(i+1) − p(i) = h, so p(i+1) − x ≤ 2h/5. `travel` gives ≤ 4C/5, and the offset is ≤ 2h/5 ≤ 2C/5 via L ≥ 1 and h ≤ C. Total 6C/5. This is the x-half of AFP sub-cases 2 and 4 (2/5·C/λ, from the exact first-cell width).
- Second test true (B = p j): distance ≤ 6C/5; offset (y − p j)/L ≤ 3h/5 ≤ 3C/5. Total 9C/5. AFP sub-cases 1 and 2.
- Second test false (B = p(j+1)): width ≤ 3h/2 gives p(j+1) − y ≤ 9h/10. Distance ≤ 9C/5; offset ≤ 0. AFP sub-cases 3 and 4 (9/10·C/λ, from the gap bound at line 2988).
The costs add to ≤ 3C. With −C from `hcompare` on the knots p k ≤ p l (k ≤ i+1 ≤ j ≤ l), the identity (y−x)/L = (p l − p k)/L + (p k − x)/L + (y − p l)/L and two triangle inequalities, this gives (y − x)/L − 4C ≤ d(g x, g y). The AFP totals are 17/5+3/5, 3+1, 4+0 and 18/5+2/5, all equal to 4 (times C). The provider's grouping gets the same constant in every case. The precondition i + 2 < n for `hearly i` comes from the separated case (j ≥ i + 2, j < n), and it matches the AFP's proof (line 2970, the exact-width fact for the first cell) that u ≠ b' and u ≠ p N (lines 2970–2987).
- Same and adjacent cells (AFP cases 1 and 2, lines 2937–2966): the provider shows y − x ≤ 3h ≤ 3C, so the left side is ≤ −C ≤ 0 ≤ dist. This is the AFP argument with (1/λ) used directly.
- Mesh location: `existsMeshCell` (induction on n) and `meshMonotone` (via `Fin.monotone_iff_le_succ`) replace the AFP's interval decomposition of the finite set; the order of the cell indices follows from monotonicity, as the AFP derives u ≤ v (line 2932).
- The x = y and x > y cases match AFP lines 3134–3150 (`dist_self` and C > 0, and symmetry).

**5. Unresolved names in cited evidence: non-blocking.**
`check-names` cannot resolve two names in `campaign/reviews/lead-18-replacement-lower-expansion.md` line 37. Both are Isabelle identifiers of the AFP proof: the interval-decomposition lemma and the successor-in-finite-set function. Both occur in `.lake/logs/lead8-Isometries.thy` (the former 8 times, e.g. lines 2924 and 2928; the latter throughout lines 2577–3100), defined in another AFP theory. They are not Lean names. This affects only the wording of an earlier review, not the node, the frozen statement or the provider. It does not change the verdict. I mention them in prose only here.

**6. Lean correspondence section: accurate.**
It names `Fin.monotone_iff_le_succ`, `LipschitzOnWith.dist_le_mul` and `Real.coe_toNNReal`, which the provider uses as described. The node's proof Steps 1–4 match the provider's structure.

## Per-node verdict

| Node | Verdict | Conditional on |
| --- | --- | --- |
| GE-X-morse-ReplacementLower | PASS | nothing (manifest `conditional_on` is empty) |

## Not checked

- No Lean compile, full build or axiom audit; I rely on the integration manifest for proof status, fingerprint, holes and linters. The milestone `remote_verify.py` axiom check is still outstanding.
- I did not open the AFP GitHub mirror. I compared against the local snapshot only, whose hash matches the expansion review's.
- I did not check the definitions in other AFP theories (the finite-set successor function and the interval decomposition) beyond how this proof uses them.
- No consumer currently declares a use of this node, so I did not check how a consumer discharges `hlip` and `hcells`. Finding 1 argues only that they can.
