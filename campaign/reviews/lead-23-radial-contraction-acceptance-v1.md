# Acceptance Review: `GE-X-morse-RadialContraction`

## Provenance

- **Reviewer configuration:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`, effort `default`), role `reviewer`, stage `acceptance`
- **Review Task / Dispatch:** `task_369a300e6ee4` / `ctx_58a0ec6de3b3`
- **Orca session / terminal handle:** `orca_session_id:4835e879-73a1-4335-b3ec-cef74afedc09` / `structworker_c4dd9342-4d1b-42ca-bdcd-d254b9e52488`
- **Assigning lead:** Lead 23, Run `run:run_cb4a2b709730` (source lead Task `task_f7694db808c0` / Dispatch `ctx_d535c5dac96b` in the paper Run)
- **Independent copy recipient:** paper coordinator Run `run:run_cef001381d97`
- **Independence:** Authored nothing in package `literature` or `GE-X-morse-RadialContraction`. Codex lead `ctx_d535c5dac96b` supplied the provider, and Codex `ctx_ef4113a3f0e6` and `ctx_505614461e6a` supplied report-only preparation.
- **Review date:** 2026-12-14

## Verdict Summary

| Node | Scope | Verdict | Conditional on external stubs | Candidate Commit |
| --- | --- | --- | --- | --- |
| `GE-X-morse-RadialContraction` | `acceptance` | **PASS** | None (`conditional_on: {}`) | `edf6c61b7421f0d43b90a6601d99fa39943e1d32` |

### Proposed Review Log Line (for coordinator)

Per the task instructions, the node file was not edited by this review; the coordinator may append the following line to `blueprint/nodes/GE-X-morse-RadialContraction.md`:

```markdown
- 2026-12-14 | reviewer: ctx_58a0ec6de3b3 | scope: acceptance | verdict: pass | campaign/reviews/lead-23-radial-contraction-acceptance-v1.md
```

## Reviewed Candidate Commit and File Hashes

Candidate commit `edf6c61b7421f0d43b90a6601d99fa39943e1d32` ("Verify scoped integration for GE-X-morse-RadialContraction" on `formalize-thm11`, which adds only `campaign/reviews/literature-integration-GE-X-morse-RadialContraction.json` on top of the verified commit `509aa1d49f47b5b1f1e7e48648bd975e12277d08`):

```text
commit edf6c61b7421f0d43b90a6601d99fa39943e1d32
sha256 c772d1bd343c8e08994344943cd4fb271afa1a3c0d7c2a8b261c5a4a00d6f9c7  blueprint/nodes/GE-X-morse-RadialContraction.md
sha256 54470926ff7b1cb3e5187d98056415f50e1a10bda8c9ba99fa578365690d7405  formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/RadialContraction.lean
sha256 e9f639cfc743c0a87351e529790369956ca2e88b4ea5cb5c61072bdaf553443d  formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/RadialContraction.lean
sha256 84360898226c8635f340cb1e6a8603ff76219c1e00616d2e3dcc0554b8a9a381  campaign/reviews/literature-integration-GE-X-morse-RadialContraction.json
sha256 9f9e484478fcdbd3b255a75550b44dbc02d4b9623034682aeb14766f77a2f405  campaign/reviews/lead-10-morse-statements-wave3-review.md
sha256 4639d577ed84cc2a9fe6fd0e6e3ac053cbd83a7611e96f94859627c9ef8e0d85  campaign/reviews/lead-10-morse-contraction-expansion-review.md
(computed by: campaign_ops.py receipt-hashes --commit edf6c61b7421f0d43b90a6601d99fa39943e1d32 blueprint/nodes/GE-X-morse-RadialContraction.md formalization_Yangyang/GrassmannianYangyang/Frozen/Hyperbolic/RadialContraction.lean formalization_Yangyang/GrassmannianYangyang/Library/Hyperbolic/RadialContraction.lean campaign/reviews/literature-integration-GE-X-morse-RadialContraction.json campaign/reviews/lead-10-morse-statements-wave3-review.md campaign/reviews/lead-10-morse-contraction-expansion-review.md)
```

Every node, module, and prior-review SHA256 above matches `campaign/reviews/literature-integration-GE-X-morse-RadialContraction.json` (`file-hashes`) byte-for-byte.

## Scoped Integration Manifest and Branch Chronology

1. **Scoped integration manifest (`campaign/reviews/literature-integration-GE-X-morse-RadialContraction.json`):**
   - Overall verdict: `PASS` (`failed: []`) at commit `509aa1d49f47b5b1f1e7e48648bd975e12277d08` (`lake_dir: formalization_Yangyang`).
   - `lean`: `GE-X-morse-RadialContraction: proved`; `conditional_on: {}` (no external stubs).
   - `fingerprints`: recorded `n1:00000000f0473fc9` equals live `n1:00000000f0473fc9`.
   - `importers`: downstream consumer `GE-X-morse-DyadicContraction` retains its recorded fingerprint `n1:000000006d6d6ff2`.
   - `holes`, `quality`, `joint-import`, `import-closure`, `freeze-to-current`, `review-chronology`, `provider-chronology`, `config-pins`: all `PASS`.
2. **Branch history (`git log --stat edf6c61b7421f0d43b90a6601d99fa39943e1d32` on node, frozen, and provider files):**
   - `291ce04837419a6a85d78c303439c3fc7e4e4f11`: Node specified.
   - `5f6d1ef80b7e8e4a13fe083571d92c2e2bbfa1a2`: Frozen stub added (`Frozen/Hyperbolic/RadialContraction.lean`).
   - `0681feb3979d6d21ca3deb8563312f6d95cb1baa`: Statement review published (`ctx_a7e4307ee4ca`, PASS).
   - `abe62537f40c7fef2ef77cc0969f6120861eefdc`: Statement frozen.
   - `8fb4209f102a3656b4a3795e7ea57c077c815902`: Proof expanded.
   - `9a4567ab7e59bd5f6311962933e1e052aa812d19`: Expansion review published (`ctx_2d89ce08c118`, PASS).
   - `045dc4ec46068a3e491dac444fa1d55df4adc59b`: Provider first added (`Library/Hyperbolic/RadialContraction.lean`), strictly after both the freeze and expansion review.
   - `509aa1d49f47b5b1f1e7e48648bd975e12277d08`: Frozen module linked to provider and node marked `formalized`.
   - `edf6c61b7421f0d43b90a6601d99fa39943e1d32`: Scoped integration manifest added.
   - Chronology is strictly compliant; no provider or helper Lean predates the freeze.

## Mechanical Checks Run in This Review

1. **Statement review display (`check_blueprint.py --root ../blueprint --review GE-X-morse-RadialContraction`):**
   - Printed `[statement checked]` with the complete elaborated type of `GrassmannianYangyang.Hyperbolic.radialContraction` and zero elisions.
   - Confirmed the single checker semantic-caveat flag `divByZero: x / 0 = 0`: both divisions in the statement (`15 * η / 2` and `C / 2`) divide by literal `(2 : ℝ) ≠ 0`, so Lean's division-by-zero convention is never triggered.
2. **Cited prior-review name check (`check_blueprint.py --root ../blueprint --no-build --check-names`):**
   - `OK ../campaign/reviews/lead-10-morse-statements-wave3-review.md: 33 name(s) resolved, 0 unresolved`
   - `FAIL ../campaign/reviews/lead-10-morse-contraction-expansion-review.md: 4 of 28 name(s) unresolved`: all 24 Lean names resolved; the 4 unresolved tokens are Isabelle/AFP lemma names in headings (geodesic_projection_exp_contracting_aux at line 77, geodesic_projection_exp_contracting at line 109, Morse_Gromov_theorem_aux1 at line 140, and Ind_k at line 140), not broken Lean identifiers.

## Finding-by-Finding Mathematical and API Review

### 1. Source Fidelity (AFP Morse_Gromov_Theorem.thy, lines 488–615)

Fetched directly from `https://raw.githubusercontent.com/isabelle-prover/mirror-afp-devel/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy` (lines 480–625, lemma geodesic_projection_exp_contracting_aux).

| AFP hypothesis / conclusion | Lean declaration (`GrassmannianYangyang.Hyperbolic.radialContraction`) | Verdict |
| --- | --- | --- |
| Locale `Gromov_hyperbolic_space_geodesic` with constant `deltaG(TYPE('a))` | `{X : Type*} [MetricSpace X]`, `(hδ : ProductBound X δ)`, `(hX : HasSegments X)` | Exact match |
| `delta ≥ deltaG(TYPE('a))` | `(hη : δ ≤ η)` (with `η` playing AFP's `delta`) | Exact match |
| `C ≥ 0` | `(hC : 0 ≤ C)` | Exact match |
| `geodesic_segment G` | `{G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁)` | Exact match (explicit endpoint witnesses per Conventions) |
| `px ∈ proj_set x G`, `py ∈ proj_set y G` | `(hx : IsProjection G x px) (hy : IsProjection G y py)` | Exact match |
| `geodesic_segment_param {px--x} px M`, `geodesic_segment_param {py--y} py M` | `{c d : ℝ → X} (hc : SegmentMap c px x) (hd : SegmentMap d py y)` | Exact / cleaner generalization (valid for any segment parametrizations, matching consumer use) |
| `dist x y ≤ 10 * delta + C`, `M ≥ 15/2 * delta`, `dist px x ≥ M + 5 * delta + C/2`, `dist py y ≥ M + 5 * delta + C/2` | `hxy : dist x y ≤ 10 * η + C`, `hM : 15 * η / 2 ≤ M`, `hMx : M + 5 * η + C / 2 ≤ dist px x`, `hMy : M + 5 * η + C / 2 ≤ dist py y` | Exact match |
| `dist (geodesic_segment_param {px--x} px M) (geodesic_segment_param {py--y} py M) ≤ 5 * delta` | `dist (c M) (d M) ≤ 5 * η` | Exact match |

### 2. Frozen Inputs Verification

All 10 input frozen modules were inspected directly at commit `edf6c61b7421f0d43b90a6601d99fa39943e1d32`:

- `ProductBound` (`Frozen/Hyperbolic/Hyperbolic.lean`): `0 ≤ δ ∧ ∀ x y z w, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤ gromovProduct w x z`. Provider uses `hδ.1 : 0 ≤ δ` and `hδ.2` directly.
- `HasSegments` (`Frozen/Hyperbolic/Geodesic.lean`): `∀ x y, ∃ c, SegmentMap c x y`. Passed directly to `quasiconvexThickening`.
- `SegmentBetween` (`Frozen/Hyperbolic/SegmentBetween.lean`): `∃ c, SegmentMap c x y ∧ G = c '' Icc 0 (dist x y)`. Passed directly to `(quasiconvexThickening hδ hX).1`.
- `IsProjection` (`Frozen/Hyperbolic/Projection.lean`): `p ∈ G ∧ dist x p = Metric.infDist x G`. Provider uses `hp.1`, `hp.2`, and `Metric.infDist_le_dist_of_mem` in `projection_dist_le`.
- `SegmentMap` (`Frozen/Hyperbolic/SegmentMap.lean`): `c 0 = x ∧ c (dist x y) = y ∧ ∀ s t ∈ Icc 0 (dist x y), dist (c s) (c t) = |s - t|`. Provider uses `hc.1`, `hc.2.1`, `hc.2.2` at `0, M, dist p x ∈ Icc 0 (dist p x)`.
- `IsQuasiconvex` (`Frozen/Hyperbolic/Quasiconvex.lean`) & `quasiconvexThickening` (`Frozen/Hyperbolic/QuasiconvexThickening.lean`): first conjunct yields `IsQuasiconvex 0 G` from `SegmentBetween G g₀ g₁`. Exact match.
- `projectionBounds` (`Frozen/Hyperbolic/ProjectionBounds.lean`): third conjunct yields `dist px py ≤ max (5 * δ + 2 * 0) (dist x y - dist x px - dist y py + 10 * δ + 4 * 0)`. Exact match.
- `thickProjection` (`Frozen/Hyperbolic/ThickProjection.lean`): applied at `D = 0`, `E = M` with `0 ≤ 0`, `0 ≤ M`, `M ≤ dist p x`; combined with `(⋃ q ∈ G, Metric.closedBall q 0) = G` and `hc.1 : c 0 = p`, yields `IsProjection G (c M) p`. Exact match.
- `productBound_iff_fourPoint` (`Frozen/Hyperbolic/FourPoint.lean`): applied with `hδ.1 : 0 ≤ δ` to `(px, py, d M, c M)`, yielding `dist px (d M) + dist py (c M) ≤ max (dist px py + dist (d M) (c M)) (dist px (c M) + dist py (d M)) + 2 * δ`. Exact match.

### 3. Proof Route and API Quality (`Library/Hyperbolic/RadialContraction.lean` & `Frozen/Hyperbolic/RadialContraction.lean`)

- **Frozen wrapper (`Frozen/Hyperbolic/RadialContraction.lean`):** Thin, exact delegation to `GrassmannianYangyang.Library.Hyperbolic.radialContraction` with identical signature and minimal imports.
- **Provider structure (`Library/Hyperbolic/RadialContraction.lean`, 122 lines):**
  - Clean `module` / `public section` layout, selective `open`, zero `sorry`/`admit`/`axiom`, zero linter warnings.
  - Factors out three small, well-documented `private` helpers:
    1. `projection_dist_le`: nearest-point minimality `dist p x ≤ dist q x` for `q ∈ G`.
    2. `radial_product_lower`: proves `dist p (c M) = M` and `∀ q ∈ G, M ≤ Metric.gromovProduct q (c M) x` via `SegmentMap` and `thickProjection` at `D = 0`, eliminating the symmetric duplication in AFP lines 526–564.
    3. `product_lower_along_four`: combines three consecutive Gromov product lower bounds at a common basepoint into `M - 2 * δ ≤ Metric.gromovProduct q a d` via two applications of `hδ.2`.
  - Main theorem `radialContraction`:
    - Step 1 (`hsep`): proves `dist px py ≤ 2 * M - 10 * η` directly from `quasiconvexThickening` (at `K = 0`), `projectionBounds`, `hsum : 2 * M ≤ dist px x + dist py y - dist x y`, `hη`, and `hM`.
    - Step 2 (`hcx`, `hcxProd`, `hdy`, `hdyProd`, `hmid`): establishes `dist px (c M) = M`, `dist py (d M) = M`, and `M ≤ (c M, x)_q`, `M ≤ (x, y)_q`, `M ≤ (y, d M)_q` uniformly for all `q ∈ G`.
    - Step 3 (`hproducts`, `hcrossX`, `hcrossY`, `hquad`): derives `M - 4 * η + dist (c M) (d M) ≤ dist px (d M)` and `≤ dist py (c M)`, applies `productBound_iff_fourPoint` to `(px, py, d M, c M)`, and splits on the two `max` branches via `le_total` to obtain `dist (c M) (d M) ≤ 5 * η` in both cases.
  - Matches the published 3-step expansion and AFP lines 488–615 faithfully.
  - Consumer alignment: `GE-X-morse-DyadicContraction` invokes `GrassmannianYangyang.Hyperbolic.radialContraction` directly in its inductive step with `M = 5 * η * k + 15 * η / 2` and keeps its recorded fingerprint.

### 4. Non-Blocking Observations

- The integration manifest notes one non-failing `[linter.style.longLine]` warning on the frozen wrapper `Frozen/Hyperbolic/RadialContraction.lean` (provider has zero linter warnings).
- Proof input `GE-X-morse-QuasiconvexThickening` is currently `formalized` (proved, awaiting its own acceptance; not an external stub).
- `## Open issues` in `blueprint/nodes/GE-X-morse-RadialContraction.md` still contains the pre-integration note ("The provider is ready for the coordinator's scoped integration check and frozen link"); the coordinator may clear it when updating status to `accepted`.

## What Was Not Checked

- **Lean compilation / `--lean` rerun:** Not re-executed; compiler, fingerprint, hole, importer, and linter evidence was reused from the scoped integration manifest `campaign/reviews/literature-integration-GE-X-morse-RadialContraction.json` (`PASS`, sha256 `84360898226c8635f340cb1e6a8603ff76219c1e00616d2e3dcc0554b8a9a381`).
- **Full milestone build and `--deep` axiom audit:** Deferred to the campaign milestone verification (`remote_verify.py`).
- **Proofs of upstream input nodes:** Outside the scope of this single-node acceptance review.
