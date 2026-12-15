# Lead 22 Acceptance Review: `GE-X-morse-ReplacementInterpolation`

## Summary and Verdict

- **Target node:** `GE-X-morse-ReplacementInterpolation` (interface version `1`, `variant: project`, `difficulty: standard`)
- **Reviewed candidate commit:** `174540874c935bcca6866504d81a6570f92ed47c` (`Verify scoped integration for GE-X-morse-ReplacementInterpolation` on `formalize-thm11`; parent `f3c8bd73353f1d169eb6f2d1e02a8de767b12275`)
- **Verdict:** **PASS** (unconditional; `conditional_on` is empty `{}`)
- **Non-blocking documentation finding:** `blueprint/nodes/GE-X-morse-ReplacementInterpolation.md` line 56 (`## Lean correspondence`) still ends with `"The node has no frozen proof inputs."`, which predates commit `36c09cb651157914e0ef0afaa020d8c3efba7aeb` adding `GE-X-morse-SegmentMap` to `proof_inputs`. The coordinator should update that sentence when publishing acceptance.
- **Proposed Review log line (for coordinator publication; not written to the node file per task instructions):**
  `- 2026-12-14 | reviewer: ctx_332fa1f550b4 | scope: acceptance | verdict: pass | campaign/reviews/lead-22-replacement-interpolation-acceptance.md`

## Reviewer Provenance

- **Agent / Model / Effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Role / Stage:** `reviewer` / `acceptance`
- **Task ID:** `task_6964a4a3ffcd`
- **Dispatch ID (registered reviewer identity):** `ctx_332fa1f550b4`
- **Orca Session ID:** `orca_session_id:915b826f-6ca2-48e5-afe5-7e3f154c7a9b`
- **Terminal Handle (`$ORCA_TERMINAL_HANDLE`):** `structworker_757437a8-0d8e-4880-978b-823d654227ac`
- **Independence:** Fresh acceptance reviewer session; authored no part of `GE-X-morse-ReplacementInterpolation` or its inputs (recorded contributors at launch: `codex`).

## Reviewed Candidate and File Hashes

Computed via `campaign_ops.py receipt-hashes --commit 174540874c935bcca6866504d81a6570f92ed47c`:

| File | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-X-morse-ReplacementInterpolation.md` | `2826d36f53f383e6b27130e5634fb6b715ba351a7359f4cbbf83b507669fc052` |
| `blueprint/nodes/GE-X-morse-Geodesic.md` | `1a276aee4fd5bd858a9cbbdf91ff929a08362dcf26e2ce701a4a3cf50d529710` |
| `blueprint/nodes/GE-X-morse-SegmentMap.md` | `e08bd59bc8f0427229e27d1b2af43e8827ddca62418624c78b86c241dcd1a68b` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/ReplacementInterpolation.lean` | `dc52d18a8fa4d08313a752446ada8c977bb569c2ec37fe27f5259c7767613ed3` |
| `formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/ReplacementInterpolation.lean` | `0368101b0b7ab7abbfe60a4e2da7a44595b17de4ce06386d42f44f225e91590a` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/Geodesic.lean` | `99bf329a9ce16c1edbcfe5fd6db05a4d7509fb37a4504b6f23c785d8fbcbbed2` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/SegmentMap.lean` | `705e42b8bb62debc1886717ee7a27c09e96950723369cd57e7780d27c980f9e2` |
| `campaign/reviews/literature-integration-GE-X-morse-ReplacementInterpolation.json` | `b1cffd371ce3c740b16006196be4df96e11bb8101f606fc5057fd8b74acf29ac` |
| `campaign/reviews/lead-10-morse-statements-wave3-review.md` | `9f9e484478fcdbd3b255a75550b44dbc02d4b9623034682aeb14766f77a2f405` |

Working tree diff against `174540874c935bcca6866504d81a6570f92ed47c` for the node, frozen module, provider module, and integration manifest is empty.

## Reused Mechanical Evidence and Chronology

- **Scoped integration manifest:** `campaign/reviews/literature-integration-GE-X-morse-ReplacementInterpolation.json` (`sha256 b1cffd371ce3c740b16006196be4df96e11bb8101f606fc5057fd8b74acf29ac`), generated at parent commit `f3c8bd73353f1d169eb6f2d1e02a8de767b12275` (`174540874c935bcca6866504d81a6570f92ed47c^`), reports `verdict: "PASS"`, `lean: "proved"`, `conditional_on: {}` (no external stubs), matching fingerprint `n1:00000000cd010cd0`, `quality: PASS` (linters enabled), `joint-import: PASS`, `holes: PASS`, and matching file hashes for every module, node, pin, and prior evidence file. This mechanical evidence is reused rather than rebuilt.
- **Prior review name check:** `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-10-morse-statements-wave3-review.md` returned `OK check-names: 1 file(s), 33 distinct name(s), 33 found in sources, 0 by Lean probe, 0 unresolved`.
- **Blueprint review check:** `check_blueprint.py --root ../blueprint --review GE-X-morse-ReplacementInterpolation` confirmed statement shape and flagged `divByZero: x / 0 = 0` for reviewer confirmation (verified safe below).
- **Provider and freeze chronology (`git log --stat`):**
  1. `0681feb3979d6d21ca3deb8563312f6d95cb1baa` (2026-12-14 22:09:20 -0500): Statement review published (`ctx_a7e4307ee4ca`, PASS).
  2. `abe62537f40c7fef2ef77cc0969f6120861eefdc` (2026-12-14 22:14:59 -0500): Node frozen.
  3. `7ab7d352877833a28b8adb3331eb2f2d93ec87d9` (2026-12-14 22:20:02 -0500): Proof expanded in node file.
  4. `d08cc6e5e6dc4b7fff4bb1e5f78f9d63375aa0db` (2026-12-14 22:32:30 -0500): Provider `Library/Hyperbolic/ReplacementInterpolation.lean` first committed (strictly after freeze).
  5. `36c09cb651157914e0ef0afaa020d8c3efba7aeb` (2026-12-14 22:39:54 -0500): Frozen module linked to provider; `proof_inputs` updated to `[GE-X-morse-SegmentMap]`; `status` set to `formalized`.
  6. `174540874c935bcca6866504d81a6570f92ed47c` (2026-12-14 22:40:29 -0500): Scoped integration manifest committed.

## Finding-by-Finding Review

### 1. Source Fidelity (AFP Isometries.thy lines 2381–2394 and 2643–2696)
- **PASS.** In local `.lake/logs/lead8-Isometries.thy`:
  - Lines 2381–2394 define the single-cell affine geodesic rescaling `d x = geodesic_segment_param {(c a)--(c b)} (c a) ((dist (c a) (c b) / (b - a)) * (x - a))` for `a < b`, verify `d a = c a` and `d b = c b`, and show the affine parameter maps `{a..b}` into `{0..dist (c a) (c b)}`.
  - Lines 2643–2696 define the piecewise geodesic interpolation `d` on a finite mesh `A ⊆ {a..b}` between adjacent points `u` and `v = next_in A u`, check boundary agreement at `x = u`, `x = v`, and interior `x ∈ {u<..<v}` (lines 2654–2678), and deduce the cell-wise Lipschitz bound from the affine rescaling into `{0..dist (c u) (c v)}` (lines 2681–2696).
- `GrassmannianYangyang.Hyperbolic.existsReplacementInterpolation` faithfully captures this construction as a `variant: project` indexed-mesh lemma: given `HasSegments X`, `f : ℝ → X`, `n : ℕ` (`0 < n`), and `p : ℕ → ℝ` with strictly positive cell widths `0 < p (i + 1) - p i` for `i < n`, it produces a total map `g : ℝ → X` agreeing with `f` at every knot `p i` (`i ≤ n`) and satisfying the exact constant-speed distance formula `dist (g s) (g t) = dist (f (p i)) (f (p (i + 1))) / (p (i + 1) - p i) * |s - t|` on each closed cell `Icc (p i) (p (i + 1))`. This exact distance identity immediately implies the cell-wise Lipschitz constant used downstream in the AFP proof.

### 2. Pinned Definitions and Input Fidelity
- **PASS.**
  - `GrassmannianYangyang.Hyperbolic.HasSegments` (`Frozen/Hyperbolic/Geodesic.lean`): `∀ x y : X, ∃ c : ℝ → X, SegmentMap c x y`.
  - `GrassmannianYangyang.Hyperbolic.SegmentMap` (`Frozen/Hyperbolic/SegmentMap.lean`): `c 0 = x ∧ c (dist x y) = y ∧ ∀ s t : ℝ, s ∈ Icc 0 (dist x y) → t ∈ Icc 0 (dist x y) → dist (c s) (c t) = |s - t|`.
  - The provider (`Library/Hyperbolic/ReplacementInterpolation.lean`) uses `hX x y` in `existsAffineCell` and unpacks the exact three clauses of `SegmentMap` (`hleft`, `hright`, `hdist`). Every property used follows directly from the pinned Lean definitions.

### 3. Edge Cases and Subtle Checks
- **Positive width for division (division-by-zero check):** **PASS.** In `existsReplacementInterpolation`, the denominator `p (i + 1) - p i` appears only under `i < n`, where `hp i hi : 0 < p (i + 1) - p i` strictly prevents zero division. In `existsAffineCell`, `huv : u < v` gives `sub_ne_zero.mpr huv.ne'` for `div_mul_cancel₀` and `(sub_pos.mpr huv).le` for `hspeed : 0 ≤ speed`. Lean's `x / 0 = 0` convention is never invoked.
- **Coincident images (`f (p i) = f (p (i + 1))`):** **PASS.** `HasSegments X` applies to `x = y`, yielding `SegmentMap c x x` with `c 0 = x` and `dist x x = 0`. In `existsAffineCell`, `speed = 0`, `hparam` maps every `t ∈ Icc u v` to `0 ∈ Icc 0 0`, and `dist (c (0 * (s - u))) (c (0 * (t - u))) = 0 = 0 * |s - t|`, giving the constant interpolant on that cell as stated in `## Conventions`.
- **Overlapping endpoint agreement:** **PASS.** `hp` implies `StrictMono (fun i : Fin (n + 1) => p i)` via `Fin.strictMono_iff_lt_succ`. For `i < j` in `Fin n` and `t ∈ cell i ∩ cell j`, the local `i < j` overlap proof splits `i + 1 ≤ j` into `i + 1 = j` (forcing `t = p j = p (i + 1)`, where both local interpolants equal `f (p (i + 1))`) and `i + 1 < j` (contradicting `p (i + 1) < p j ≤ t ≤ p (i + 1)`). Trichotomy extends agreement to arbitrary `i, j : Fin n`, so the classical selector `g t := if ht : ∃ i, t ∈ cell i then c ht.choose t else f (p 0)` satisfies `g t = c i t` on every closed cell.
- **Single-cell case (`n = 1`):** **PASS.** With `n = 1`, `hn : 0 < 1` holds; `Fin 1` has the single cell `0` (`[p 0, p 1]`). Knot agreement checks `i = 0 < 1` via the left endpoint of cell `0` and `i = 1 = n` via `j = ⟨n - 1, by omega⟩ = ⟨0, _⟩` and its right endpoint `p (0 + 1) = p 1`. The `i < j` overlap case is vacuous for `n = 1`.

### 4. Expanded Proof, API, and Documentation Discrepancy
- **Proof route and API:** **PASS.** The expanded proof in `blueprint/nodes/GE-X-morse-ReplacementInterpolation.md` (Steps 1 and 2) matches the Lean provider structure (`existsAffineCell` followed by strict-monotonicity overlap gluing and total extension by `f (p 0)`). The frozen module `GrassmannianYangyang.Frozen.Hyperbolic.ReplacementInterpolation` delegates directly to `GrassmannianYangyang.Library.Hyperbolic.existsReplacementInterpolation` with identical signature; `existsAffineCell` is properly `private`.
- **Documentation discrepancy (non-blocking finding):** In `blueprint/nodes/GE-X-morse-ReplacementInterpolation.md`, front matter line 8 correctly lists `proof_inputs: [GE-X-morse-SegmentMap]` (matching the provider's use of `SegmentMap` via `HasSegments`), whereas line 56 in `## Lean correspondence` still states:
  > `The node has no frozen proof inputs.`
  This sentence predates commit `36c09cb651157914e0ef0afaa020d8c3efba7aeb` and is stale. Because the canonical front matter, frozen/provider Lean files, and integration manifest are all consistent and mathematically sound, this is flagged as a non-blocking documentation cleanup for the coordinator.

## What Was Not Checked

- **No Lean rebuild or global axiom audit:** Per task instructions, the committed scoped integration manifest (`b1cffd371ce3c740b16006196be4df96e11bb8101f606fc5057fd8b74acf29ac`) was reused rather than running `lake build` or `remote_verify.py --deep`.
- **External arXiv PDF:** Gouëzel–Shchur (`arXiv:1810.04579`) was not downloaded or read directly; source fidelity was verified against the local AFP formalization `.lake/logs/lead8-Isometries.thy` (lines 2381–2394 and 2643–2696), which formalizes the same construction.
