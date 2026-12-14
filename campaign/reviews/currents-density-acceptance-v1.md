# Acceptance Review: `GE-S4-density` (`currents-density-acceptance-v1`)

## Reviewer Provenance

- **Role / Stage:** independent `reviewer`, stage `acceptance`
- **Package:** `currents`
- **Agent / Model / Effort:** `claude` / `claude-opus-5-5` / `medium`
- **Task:** `task_7a3fe1bd0b09`
- **Dispatch:** `ctx_cd737e37062c`
- **Orca session ID:** `orca_session_id:ee9cfc91-fe83-4908-8151-bb069d02a339`
- **Independence:** fresh session; authored no code, blueprint text, sketch or review in `currents` before this report.
- **Date:** 2026-12-14

## Verdict

**PASS, conditional on external stub `GE-S4-Bonahon` only.** `GrassmannianYangyang.orientationCoverCurveDensity` is proved modulo `GrassmannianYangyang.externalBonahon` (frozen as `by sorry` in `Frozen/Paper/ExternalBonahon.lean`). It is not complete.

## 1. Receipt and integration manifest

Candidate commit `7a83227333f43d02e058ab66c9173d71e9b0df6f` (branch `formalize-thm11`). I recomputed the hashes with `campaign_ops.py receipt-hashes --commit 7a83227333f43d02e058ab66c9173d71e9b0df6f ...`. All 9 match the brief:

| File | sha256 | Match |
| --- | --- | --- |
| `campaign/reviews/currents-density-integration.json` | `46bf716d3f2b4dac8b030d03ca9e2b191d4942bdd6378f4a5f756cc5cf9a7352` | yes |
| `blueprint/nodes/GE-S4-density.md` | `1430108313cb56c500f578dc483a91b5eaf1a39245646eb0a16552b5b1110932` | yes |
| `Frozen/Paper/OrientationCoverCurveDensity.lean` | `d5110b19aa0e269e8ecbc53b3df3d442e0949bb42382f84830a29b6ac9007c4a` | yes |
| `Provider/Paper/OrientationCoverCurveDensity.lean` | `f1f3a60d323866abcffd7c2e75cae432b35027fe439d6bce23fb5bc630c6328c` | yes |
| `Library/Measures/KleinDisk.lean` | `137e415b54a401276418171def0efae68852ea866e41163bf9408bbf063ab589` | yes |
| `Library/Measures/KleinModel.lean` | `14a54b4208df17e94fc2b25be688b7118c175e2ecd8be3d404a8ba9c24f72211` | yes |
| `Library/Measures/KleinIsometries.lean` | `be61aee84ec42eaa317af5f792e0c7a6686da52847440ffc504929540d77e0e3` | yes |
| `Library/Measures/KleinStabilizer.lean` | `cd438c8ce3a7d44496ee66510d78fff586ec735f2588bb90aaf10c6b552ce990` | yes |
| `Library/Measures/KleinVagueExtract.lean` | `82851bfa31ad5dd648d1d63d224d21d66f75b5fd57a54c5144565105847b3e27` | yes |

Before I added the review-log line, `git diff 7a83227333f4 -- <path>` showed no worktree difference for any of the 9 files.

The integration manifest has schema `campaign-integration-manifest/v2`, verdict `PASS`, `failed: []` and `conditional_on = {"GE-S4-density": ["GE-S4-Bonahon"]}`. Its manifest `commit` is `5f3428002`, which is the parent of the candidate. The candidate commit adds only the manifest (`git diff --stat 5f3428002 7a8322733` shows one file), so the checked state is the candidate state. Row results:

- PASS: `status`, `node-gates`, `lean`, `fingerprints` (`n1:00000000c9dea17b` recorded = live), `importers` (6 downstream frozen nodes keep their fingerprints), `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`.
- SKIP: `integration-baseline` (no separately pinned library) and `consumer-uses` (no definition among the checked nodes). Both skips are legitimate.

## 2. Statement faithfulness

Source: `paper/sections/04-currents.tex:31-52` (sha256 `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8`, the same as in the statement review). Prior statement review: `campaign/reviews/currents-orientation-cover-statement-v1.md` (PASS, `ctx_cbc90a4da3ad`).

- **Hypotheses.**
  - `[ConnectedSpace Cover]` forces `M` to be nonorientable, as the paper's setting requires.
  - The `e : UniversalCover o ≃ₜ disk` distance identity fixes the auxiliary hyperbolic metric.
  - `deck`, `boundary` and `action` are compatible homomorphisms, and they are uniquely determined by `e` and continuity.
  - `b ∉ range j` together with the coset dichotomy makes `range j` index two with `b` a lift of `τ`. Quantifying over every such `b` gives independence of the lift (paper l.41-42).
- **Conclusion.** The conclusion matches the paper:
  - positive weights `w n`;
  - upstairs single classes `closedCurveCurrent hhat x upstreamBoundary` with `w_n ĉ_n → Jα`;
  - downstairs class currents for `j (γ n)` with `down n = up n + (up n).map (action b)`, i.e. `Jc_n = ĉ_n + τ_* ĉ_n`;
  - `(w_n/2) c_n → α` in the frozen vague topology `(geodesicCurrents action).2`.
- **Non-vacuity.** `closedCurveCurrent` requires a primitive `b ≠ 1`, multiplicity `m > 0` and a counting measure on a nonempty range, so `up n ≠ 0`. The conclusion cannot be met trivially. The hypotheses are satisfiable for a closed nonorientable hyperbolic surface.
- **Division and square-root safety.**
  - `‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))`: here `z, w ∈ Metric.ball 0 1`, so the radicand is strictly positive and the divisor is nonzero.
  - `w n / 2` is real division by a nonzero constant.
  - This confirms the intended meaning of the divByZero and `Real.sqrt` warning that `node-gates` raised.
- **Freeze integrity.** Since the freeze (`4bb40f8c3`, 2026-12-13 23:13), the frozen module has changed only in `fbfc162e5`. That commit adds `import GrassmannianYangyang.Provider.Paper.OrientationCoverCurveDensity` and replaces `by sorry` with `Provider.orientationCoverCurveDensity h x`. The fingerprint is unchanged.

## 3. Native proof and expansion alignment

The main proof is `GrassmannianYangyang.Provider.orientationCoverCurveDensity` (`Provider/Paper/OrientationCoverCurveDensity.lean:899`). It follows Steps 1–3 of `blueprint/nodes/GE-S4-density.md` (expansion v3, `campaign/reviews/currents-orientation-cover-expansion-v3.md`):

- **Step 1 (Klein conjugation, Bonahon hypotheses).**
  - Freeness, properness, compact fundamental set and orientation preservation are supplied by `deck_holomorphic_of_cover`, `exists_compact_fundamental_set` and `finite_deck_inter_compact`.
  - These feed `bonahon_of_holomorphic_cocompact`, which applies `GrassmannianYangyang.externalBonahon` at l.790 on `KleinLine ≃ₜ EndpointPair`.
  - The disk geometry comes from `classify_poincare_isometry`, `limitSet_eq_sphere_of_cocompact` and `disk_subset_convexHull_sphere`.
- **Step 2 (vague extraction and primitive single classes).**
  - `bonahon_dense_upstairs` uses `sequential_vague_extract` (compact exhaustion and cutoffs `kleinCutoff`).
  - `leaf_to_upstairs_curve_current` turns each leaf into `closedCurveCurrent hhat x upstreamBoundary` data, using `exists_primitive_stabilizer_gen` for primitivity.
  - `vague_pullback_endpointLineHomeo` transports convergence back to `E`.
- **Step 3 (symmetrize and project).**
  - `GrassmannianYangyang.orientationCoverAxisCounting` (GE-S4-axes, status `accepted`, axiom-clean) gives `down n` and `down n = up n + (up n).map (action b)`.
  - `symmetrized_vague_limit` gives `(w n / 2) • down n → α`.

**Imports and wrapping.**

- The provider imports only Mathlib and TauCeti, the declared statement inputs' frozen modules, the two `proof_inputs` frozen modules (`ExternalBonahon`, `OrientationCoverAxisCounting`) and the Klein Library modules.
- There are no `Section*` imports and no imports of the original `GrassmannianEquidistribution` library, so nothing wraps an original-library theorem. The only "Section" hits are `/-! ### Section k ... -/` heading comments.

**Decision `a276` Library hygiene.**

- The five `Library/Measures/Klein{Disk,Model,Isometries,Stabilizer,VagueExtract}.lean` import only Mathlib and each other, with zero `Provider` or `Section*` imports.
- A scripted scan found a docstring on every non-private `theorem`, `lemma`, `def`, `abbrev`, `structure` or `instance` in these five files and in the provider (25/43/5/1/12 exported declarations, 0 missing).

**Chronology.**

- The statement freeze of `GE-S4-density` is `4bb40f8c3` (2026-12-13 23:13:59 -0500).
- The provider and all five Library modules were first added in `1e2be6e03` (2026-12-14 07:24:30 -0500), after the freeze.
- This agrees with the manifest's `provider-chronology` PASS.

## 4. Independent Lean, axiom and sorry verification

- I ran `python3 check_blueprint.py --root ../blueprint --no-build --lean GE-S4-density` from `formalization_Yangyang/`. This script's `--lean` option takes the node ids after the flag. Output:
  `OK GE-S4-density: proved, conditional on external stub(s) GE-S4-Bonahon (proved modulo cited results frozen as `by sorry`; not complete)`.
  The run also printed the divByZero and `Real.sqrt` review warning (addressed in §2) and two unrelated constitutional-launch WARNs.
- `lake build --no-build GrassmannianYangyang.Frozen.Paper.OrientationCoverCurveDensity` printed "All targets up-to-date". The only `sorry` warning it replayed is `Frozen/Paper/ExternalBonahon.lean:20:8`. The probe below therefore ran on current oleans.
- I ran the scratch probe `formalization_Yangyang/.lake/logs/density-acceptance-v1/Probe.lean` with `lake env lean`; its log is `probe.log` in the same directory. Results:
  - `#print axioms GrassmannianYangyang.orientationCoverCurveDensity`: `[propext, sorryAx, Classical.choice, Quot.sound]`.
  - `GrassmannianYangyang.Provider.orientationCoverCurveDensity`: the same four axioms.
  - `GrassmannianYangyang.orientationCoverAxisCounting`: `[propext, Classical.choice, Quot.sound]`, with no `sorryAx`.
  - `GrassmannianYangyang.externalBonahon`: `[propext, sorryAx, Classical.choice, Quot.sound]`.
  - A custom traversal over the full dependency closure of `GrassmannianYangyang.orientationCoverCurveDensity` visited 65031 constants. Exactly one constant uses `sorryAx` directly: `GrassmannianYangyang.externalBonahon`.
  - So `sorryAx` comes only from GE-S4-Bonahon, and no custom axioms appear.

## Findings

**Blocking:** none.

**Non-blocking:**

1. **Orientation-preservation route.** Step 1's orientation-preservation argument takes a different route from the expansion's triangle-boundary argument. It shows that deck maps are holomorphic, via the Cayley and upper-half-plane bridge and a contradiction for antiholomorphic Möbius maps (`det_fderiv_antiholomorphic_mobius_neg`). The positive-determinant conclusion it feeds to `externalBonahon` is the same. This is a legitimate variant, not a gap.
2. **Not imported by the root.** As the manifest's `import-closure` note says, the frozen and provider modules are not imported by the `GrassmannianYangyang` root. Only the full build and axiom check (`remote_verify.py`) covers them globally. My probe covered them directly.
3. **Manifest commit field.** The manifest's `commit` field names the parent `5f3428002`, not the candidate. The two differ only by the manifest file itself.

## What was not checked

- `GE-S4-Bonahon` itself: an external citation frozen as `by sorry`, out of scope.
- A line-by-line audit of every private lemma's proof: Lean elaboration and the axiom closure establish soundness.
- The full project build.
