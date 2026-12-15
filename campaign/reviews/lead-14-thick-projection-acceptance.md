# Acceptance review: GE-X-morse-ThickProjection (Lead 14)

## Reviewer identity and provenance

- **Reviewer:** `ctx_31ae6fe19173` (Dispatch). Terminal handle: `structworker_a14361a8-1a31-42d2-9d82-808b6b5e5cb1`. Orca session: `orca_session_id:8b46e9df-5f6f-443a-85e7-5a8fd684344b`. Orca task: `task_64e0996f52b4`.
- **Agent / model / effort:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / `default`, role `reviewer`, stage `acceptance`.
- **Assigning lead:** Lead 14, source Task `task_71351d6b38b8`, Dispatch `ctx_e80d35c03292`, lead Run `run_ba2438162efb`.
- **Independent copy address:** Paper coordinator Run `run:run_cef001381d97`.
- **Independence:** Fresh review session; I authored nothing in `GE-X-morse-ThickProjection` or the `literature` package (contributors given at launch: `codex`).
- **Scope:** Unconditional acceptance review of `GE-X-morse-ThickProjection` v1 only on the immutable candidate.

## Reviewed candidate and hashes

Candidate commit `3ed1406462a923a637e0608310ad5afd73855965` (`Integration check for GE-X-morse-ThickProjection`) on branch `formalize-thm11`. It is an ancestor of HEAD `07c12d9a695c908c86fc33b220899ea501962d39`, and `git diff 3ed1406462a923a637e0608310ad5afd73855965 HEAD` over `blueprint/nodes/GE-X-morse-ThickProjection.md`, both Lean modules, and the integration manifest is empty.

Computed by `campaign_ops.py receipt-hashes --commit 3ed1406462a923a637e0608310ad5afd73855965 ...`:

```text
commit 3ed1406462a923a637e0608310ad5afd73855965
sha256 cf99cd7d4bbf94ef297aa5cc7c323acc001d32eee428477fa7887121bcc83e29  blueprint/nodes/GE-X-morse-ThickProjection.md
sha256 10e7bf8830a16687cd2a72d897313bf314e1f18050c2cc59e09cd4b877e7f999  blueprint/nodes/GE-X-morse-Projection.md
sha256 e08bd59bc8f0427229e27d1b2af43e8827ddca62418624c78b86c241dcd1a68b  blueprint/nodes/GE-X-morse-SegmentMap.md
sha256 ebfe00b68c2dbeb6373ce970a42793c958427958d426c0269ceb2ee01b625406  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ThickProjection.lean
sha256 544cfe7c92f19a23f48123cbd9cd8e64694cc250198f42d76d21e54ab02b33e5  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ThickProjection.lean
sha256 adb735d5bb334c47419a7e4ab34a3497f9acdc48d0ae9788b463600ab36a2d7c  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Projection.lean
sha256 705e42b8bb62debc1886717ee7a27c09e96950723369cd57e7780d27c980f9e2  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentMap.lean
sha256 47271a1f36762ebeff26ebfcddd7b2a7b54f2f6da45dcaeae28ad9e5c666d33f  campaign/reviews/literature-integration-GE-X-morse-ThickProjection.json
sha256 35daff1e7725db73ea79832f7d97058fbc280dcba8743838162faff184b6b2ec  campaign/reviews/lead-10-morse-statements-wave2-review.md
```

Local AFP source copy (untracked, computed by `shasum -a 256 .lake/logs/lead8-Isometries.thy`):

```text
f6d61acb1ec39f4b0713d9c03639ae2c8c5ce8b675a1ca44af995376c8ae1952  .lake/logs/lead8-Isometries.thy
```

## Mechanical evidence reused (not repeated)

The integration manifest `campaign/reviews/literature-integration-GE-X-morse-ThickProjection.json` (verdict `PASS`, generated against commit `a17e50f260a557386da1f42a1c9b1e5e0305d58a`, committed at candidate `3ed1406462a923a637e0608310ad5afd73855965`) reports:

- `status`: `GE-X-morse-ThickProjection` is `formalized`.
- `lean`: `GE-X-morse-ThickProjection` is `proved` (confirmed in `formalization_Yangyang/.lake/logs/integration-literature/20261215T031606Z/blueprint.err`: `OK   GE-X-morse-ThickProjection: proved`).
- `conditional_on`: `{}` (empty — no external stubs in dependency closure).
- `fingerprints`: recorded `n1:000000000c4ce4c8` equals live `n1:000000000c4ce4c8`.
- `node-gates`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` (with linters, 0 failing files), `joint-import` (0 unnamed instances), `holes` (0 hits), `config-pins`: all `PASS`.
- Every module, node, and evidence SHA-256 recorded in the manifest matches the candidate receipt hashes above.

Cited pre-freeze statement review `campaign/reviews/lead-10-morse-statements-wave2-review.md` was re-verified with `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-10-morse-statements-wave2-review.md` from `formalization_Yangyang/`:

```text
OK ../campaign/reviews/lead-10-morse-statements-wave2-review.md: 34 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 34 distinct name(s), 34 found in sources, 0 by Lean probe, 0 unresolved
```

No Lean compilation or build was invoked.

## Finding-by-finding comparison

### F1. Exact linked type and frozen diff (PASS)

The frozen declaration `GrassmannianYangyang.Hyperbolic.thickProjection` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ThickProjection.lean` (lines 22–27) matches the Lean block in `blueprint/nodes/GE-X-morse-ThickProjection.md` verbatim:

```lean
theorem thickProjection {X : Type*} [MetricSpace X] {G : Set X} {x p : X}
    (hp : IsProjection G x p) {c : ℝ → X} (hc : SegmentMap c p x)
    {D E : ℝ} (hD : 0 ≤ D) (hDE : D ≤ E) (hE : E ≤ dist p x) :
    IsProjection (⋃ g ∈ G, Metric.closedBall g D) (c E) (c D) ∧
      Metric.infDist (c E) (⋃ g ∈ G, Metric.closedBall g D) = E - D :=
  GrassmannianYangyang.Hyperbolic.Provider.thickProjection hp hc hD hDE hE
```

`git diff ab267020d1dd2332181153fd8d78f1d06277f758 3ed1406462a923a637e0608310ad5afd73855965` on the frozen file shows only the two permitted changes since freeze: adding `import GrassmannianYangyang.Library.Hyperbolic.ThickProjection` and replacing `by sorry` with `GrassmannianYangyang.Hyperbolic.Provider.thickProjection hp hc hD hDE hE`. The provider `GrassmannianYangyang.Hyperbolic.Provider.thickProjection` has the identical type signature.

### F2. Definitions of statement inputs (PASS)

- `GrassmannianYangyang.Hyperbolic.IsProjection` (`Frozen/Hyperbolic/Projection.lean:19-20`):
  `IsProjection G x p := p ∈ G ∧ dist x p = Metric.infDist x G`.
  This matches AFP's `proj_set` (`p ∈ proj_set x A` iff `p ∈ A` and `dist x p = infdist x A`). (names-exception: Isabelle/AFP names, not Lean)
- `GrassmannianYangyang.Hyperbolic.SegmentMap` (`Frozen/Hyperbolic/SegmentMap.lean:20-23`):
  `SegmentMap c x y := c 0 = x ∧ c (dist x y) = y ∧ ∀ s t : ℝ, s ∈ Icc 0 (dist x y) → t ∈ Icc 0 (dist x y) → dist (c s) (c t) = |s - t|`.
  With `hc : SegmentMap c p x`, `c 0 = p`, `c (dist p x) = x`, and `c` is a unit-speed isometry on `[0, dist p x]`, matching AFP's `geodesic_segment_param G p t` for `geodesic_segment_between G p x`. (names-exception: Isabelle/AFP names, not Lean)

### F3. AFP Isometries.thy correspondence (PASS)

Lines 796–886 of `.lake/logs/lead8-Isometries.thy` were diffed directly against the official AFP mirror (`https://raw.githubusercontent.com/isabelle-prover/mirror-afp-devel/master/thys/Gromov_Hyperbolicity/Isometries.thy`) and match byte-for-byte.

- `proj_set_geodesic_same_basepoint` (lines 796–814): assumes `p ∈ proj_set x A`, `geodesic_segment_between G p x`, `y ∈ G`; proves `p ∈ proj_set y A` via `dist p y + dist y x = dist p x ≤ dist q x ≤ dist q y + dist y x` for every `q ∈ A`. (names-exception: Isabelle/AFP names, not Lean)
- `proj_set_thickening` (lines 840–866): assumes `p ∈ proj_set x Z`, `0 ≤ D`, `D ≤ dist p x`, `geodesic_segment_between G p x`; proves `geodesic_segment_param G p D ∈ proj_set x (⋃ z ∈ Z. cball z D)` via membership `dist p (geodesic_segment_param G p D) = D` and the triangle bound `dist (geodesic_segment_param G p D) x + D = dist p x ≤ dist z x ≤ dist z y + dist y x ≤ D + dist y x`. (names-exception: Isabelle/AFP names, not Lean)
- `proj_set_thickening'` (lines 868–886): assumes `p ∈ proj_set x Z`, `0 ≤ D`, `D ≤ E`, `E ≤ dist p x`, `geodesic_segment_between G p x`; proves `geodesic_segment_param G p D ∈ proj_set (geodesic_segment_param G p E) (⋃ z ∈ Z. cball z D)` by applying `proj_set_thickening` and `proj_set_geodesic_same_basepoint` to the subsegment from parameter `D` to `dist p x`. (names-exception: Isabelle/AFP names, not Lean)

In Mathlib, `Metric.closedBall g D = {y | dist y g ≤ D}`, which coincides with Isabelle's `cball g D` by symmetry of `dist`. Thus `⋃ g ∈ G, Metric.closedBall g D` matches `⋃ z ∈ Z. cball z D` verbatim. (names-exception: Isabelle/AFP names, not Lean)

### F4. Membership, both triangle comparisons, and extra infimum equality (PASS)

Inspected `GrassmannianYangyang.Hyperbolic.Provider.thickProjection` (`Library/Hyperbolic/ThickProjection.lean`, lines 23–61):

1. **Segment identities:** From `hD : 0 ≤ D`, `hDE : D ≤ E`, `hE : E ≤ dist p x`, both `D` and `E` lie in `Icc 0 (dist p x)`. `hc.2.2` together with `hc.1` and `hc.2.1` yields `dist (c D) p = D`, `dist x (c E) = dist p x - E`, and `dist (c E) (c D) = E - D`.
2. **Membership in the specified union:** From `hp.1 : p ∈ G` and `dist (c D) p = D ≤ D`, `mem_iUnion₂_of_mem` and `Metric.mem_closedBall.mpr` establish `hMem : c D ∈ ⋃ g ∈ G, Metric.closedBall g D`. This also witnesses nonemptiness of `thickening` for `Metric.le_infDist`.
3. **First triangle comparison (same-basepoint transfer to `c E`):** For any `g ∈ G`, `hp.2` and `Metric.infDist_le_dist_of_mem` give `dist p x ≤ dist x g`; combining `dist x (c E) = dist p x - E` with `dist_triangle x (c E) g` gives `hCenter : E ≤ dist (c E) g`.
4. **Second triangle comparison (thickening radius subtraction):** For any `y ∈ thickening`, `mem_iUnion₂.mp` produces `g ∈ G` with `dist y g ≤ D`. Combining `hCenter` with `dist_triangle (c E) y g` and `dist y g ≤ D` yields `E - D ≤ dist (c E) y`. Passing to the infimum over the nonempty set `thickening` via `(Metric.le_infDist ⟨c D, hMem⟩).mpr` gives `hLower : E - D ≤ Metric.infDist (c E) thickening`.
5. **Extra infimum equality and projection assembly:** `Metric.infDist_le_dist_of_mem hMem` rewritten with `dist (c E) (c D) = E - D` gives `hUpper : Metric.infDist (c E) thickening ≤ E - D`. Antisymmetry yields `hInfDist : Metric.infDist (c E) thickening = E - D`, which together with `hMem` and `dist (c E) (c D) = E - D` proves both conjuncts.

### F5. Boundary cases (PASS)

All inequalities in both statement and proof are non-strict (`≤`), with no division or strict-positivity assumptions:

- `D = 0`: `Metric.closedBall g 0 = {g}`, `c 0 = p`, `thickening = G`, recovering `IsProjection G (c E) p ∧ Metric.infDist (c E) G = E` (AFP's `proj_set_geodesic_same_basepoint`). (names-exception: Isabelle/AFP names, not Lean)
- `D = E`: `c E = c D ∈ thickening`, `dist (c E) (c D) = 0 = E - D`, `Metric.infDist (c E) thickening = 0 = E - D`.
- `E = dist p x`: `c E = x`, `dist x (c E) = 0`, recovering AFP's `proj_set_thickening` directly. (names-exception: Isabelle/AFP names, not Lean)
- `dist p x = 0` (i.e. `x = p`): forces `D = E = 0`, `Icc 0 0 = {0}`, `c D = c E = p ∈ G`, `Metric.infDist p G = 0 = 0 - 0`.
- `G = ∅`: ruled out by `hp.1 : p ∈ G`.

### F6. Closed provider, history, and chronology (PASS)

- `formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ThickProjection.lean` is 63 lines, imports only `GrassmannianYangyang.Frozen.Hyperbolic.Projection` and `GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap`, and contains no `sorry`, `admit`, or axiom (`holes` PASS).
- `git log` for the node, frozen module, and provider shows clean chronology:
  - `291ce0483741` / `e813b66ab1b9`: specify and prepare frozen statement.
  - `ede21867f3bb`: pre-freeze statement review `PASS` (`ctx_14a975911418`).
  - `ab267020d1dd`: freeze.
  - `cd4fb8dfe86b`: provider proof (first added strictly after freeze).
  - `a17e50f260a5`: link frozen theorem to provider; status `formalized`.
  - `3ed1406462a9`: integration check `PASS`.

### F7. API and clarity (PASS, no findings)

The provider is concise, idiomatic, and self-contained, directly realizing Steps 1–3 of `blueprint/nodes/GE-X-morse-ThickProjection.md`. The node's `Proof`, `Lean correspondence`, and `Open issues` sections accurately document the Lean route and the extra infimum equality.

## Verdict

- `GE-X-morse-ThickProjection` (v1): **PASS** (unconditional; `conditional_on` is empty).

## Not checked

- I made no Lean recompilation or build; I reused the validated integration manifest `campaign/reviews/literature-integration-GE-X-morse-ThickProjection.json` and logs under `formalization_Yangyang/.lake/logs/integration-literature/20261215T031606Z/`.
- I did not run a full project build or global axiom audit (`remote_verify.py`); those remain milestone checks.
- The statement reviews of the input definitions `GE-X-morse-Projection` and `GE-X-morse-SegmentMap` were not re-audited; I checked only that the properties used by `thickProjection` follow directly from their frozen Lean bodies.

## Name check

Run from `formalization_Yangyang/`: `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-14-thick-projection-acceptance.md` (log: `.lake/logs/lead-14-thick-projection-acceptance-checknames.log`):

```text
OK ../campaign/reviews/lead-14-thick-projection-acceptance.md: 11 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 11 distinct name(s), 11 found in sources, 0 by Lean probe, 0 unresolved
```

Isabelle/AFP identifiers are on lines marked as name exceptions.
