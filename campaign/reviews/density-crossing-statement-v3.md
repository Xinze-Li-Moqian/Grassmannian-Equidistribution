# Independent Statement Review: `density-crossing-statement-v3`

## Provenance and Scope

- **Package**: `density`
- **Target**: `GE-S3-cross` (`GrassmannianYangyang.persistentCrossing`)
- **Stage / Scope**: `statement` (pre-freeze independent review, replacement after `density-statement-v2` FAIL)
- **Reviewer**: `ctx_83eb2eb00707` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_88de11bf4993`, Dispatch `ctx_83eb2eb00707`, Orca session `orca_session_id:ae90561f-749c-4591-b563-ba1f802b4ac1`, terminal handle `structworker_435674a2-477b-42ed-9afa-65b089f9ab16`)
- **Independence**: Confirmed. Recorded contributors to `density` are `codex` (`codex/gpt-6.3-astra`); this reviewer authored nothing in `density`.
- **Candidate commit**: `776aafe4e4207a3fb7a345e83e4205ec5a7bdd23` (*Publish density statement review v2 (seven pass, GE-S3-cross fail)* on `formalize-thm11`)
- **Replacement commit inspected**: `e5ed9d7de04f897126d8b5682b6802ef244fb04c` (*Track the continued transverse homoclinic off the full moving orbit*)
- **Lake directory**: `formalization_Yangyang`
- **Primary source**: `paper/sections/03-conjugate-points.tex:300-304`, `overleaf/sections/03-conjugate-points.tex:112`, `paper/main.pdf` (sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Candidate File Hashes

Computed by `campaign_ops.py receipt-hashes --commit 776aafe4e4207a3fb7a345e83e4205ec5a7bdd23 blueprint/nodes/GE-S3-cross.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PersistentCrossing.lean`:

| File | SHA256 |
| --- | --- |
| `blueprint/nodes/GE-S3-cross.md` | `3b3b5e226a9822cf082e371dc82f8736f5fe7a2f67015d4f0b397bf95682c05f` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PersistentCrossing.lean` | `9e233e07857616e45ff53f8e16207d5a67d1adc2bf9d795a7ed23d2cb1f36d20` |

Confirmed identical blob hash `9e233e07857616e45ff53f8e16207d5a67d1adc2bf9d795a7ed23d2cb1f36d20` for `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PersistentCrossing.lean` at `e5ed9d7de04f897126d8b5682b6802ef244fb04c` via `campaign_ops.py receipt-hashes --commit e5ed9d7de04f897126d8b5682b6802ef244fb04c`.

## Mechanical Checker Receipts

- **Statement elaboration check**: `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review GE-S3-cross` exited with code `0`, printed `# GE-S3-cross: GrassmannianYangyang.persistentCrossing  [statement checked]` with full explicit universes/instances, zero elisions (`⋯`), and no printer fallback markers.
- **Cited report name check**: `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/density-statement-v2.md` exited with code `1`: `FAIL check-names: 1 file(s), 25 distinct name(s), 22 found in sources, 0 by Lean probe, 3 unresolved` (`formalization_Yangyang` on line 11, `TauCeti.MetricCInfty` on line 75, `worker_done` on line 121; the Lean probe failed with `error: import TauCeti.Analysis.Calculus.TangentCon`). All 22 actual Lean declaration names in the cited v2 report resolved in sources; the 3 unresolved tokens are a directory name, a scoped notation namespace, and an Orca message type (non-blocking for `GE-S3-cross`).

## Verdict Summary

| Node | Lean Declaration | Verdict | Key Finding |
| --- | --- | --- | --- |
| `GE-S3-cross` | `GrassmannianYangyang.persistentCrossing` | **PASS** | Faithful replacement at `e5ed9d7de`: tracks the continued crossing `z` through `z 0 = q`, excludes the full moving periodic orbit `(φ s).orbit (D.slice s 0)`, preserves both weak branches (`Approaches ... atTop` / `atBot`) and `TransverseBranches` matching `GE-D2-KS`, and matches the finite-time transport framework of `EmbeddedFlow`, `SectionFamily`, and `BranchCoordinates`. |

---

## Detailed Review: `GE-S3-cross` (`GrassmannianYangyang.persistentCrossing`) — **PASS**

### 1. Source and Blueprint Comparison

- **Source (`paper/sections/03-conjugate-points.tex:300-304`)**:
  > In a section through the homoclinic point disjoint from the orbit, the two crossing arcs are obtained by following pieces of these local manifolds for finite forward and backward times and projecting along the flow. Their transverse crossing persists away from the continued orbit.
- **Blueprint Statement (`blueprint/nodes/GE-S3-cross.md`)**:
  > Finite time transport of the local arcs and an implicit transverse crossing give an intersection that remains off the continued orbit.
  > For C¹-close local returns and transported arcs, the continued intersection remains transverse in a section disjoint from the periodic orbit.
- **Resolution of `density-statement-v2` findings**: Both blocking issues from `campaign/reviews/density-statement-v2.md` (pure planar 2D `C^1` arc-crossing lemma omitting flow transport, off-orbit exclusion, and weak-branch transversality; unused `GE-D2-KS` import) are completely resolved by the replacement at `e5ed9d7de04f897126d8b5682b6802ef244fb04c`.

### 2. Hypotheses, Quantifiers, Domains, and Instances

From the complete `--review` elaboration of `GrassmannianYangyang.persistentCrossing`:

- **Ambient phase space and embedded flow**: `N` is a `[TopologicalSpace N] [T2Space N] [RegularSpace N]` space embedded via `j : N → Z` into a `C^1` manifold `Z` (`[IsManifold I 1 Z]`, model `I : ModelWithCorners ℝ E H`), with a one-parameter family of flows `φ : ℝ → Flow ℝ N` and `F : EmbeddedFlow I j φ` (`IsEmbedding j`, ambient `C^1` extension `act s t (j x) = j (φ s t x)`).
- **Moving transverse section and periodic orbit**: `D : SectionFamily F` is a `C^1` family of planar (`ℝ × ℝ`) transverse sections around `D.slice s 0` with inverse flow-box germs `slice`/`read`. `h : D.Periodic T` records `ContDiffAt ℝ 1 T 0`, `0 < T 0`, and `∀ᶠ s in 𝓝 0, φ s (T s) (D.slice s 0) = D.slice s 0` (no primitivity of `T` assumed or required).
- **Hyperbolic saddle return**: `hd : DiagonalSaddle (D.returns T 0)` matches the fixed-eigenbasis diagonal saddle convention of `GE-S3-sequences` (`GrassmannianYangyang.stableGraphs`).
- **Specified initial off-orbit transverse homoclinic**: `{q : N}` satisfies:
  - `ho : q ∉ (φ 0).orbit (D.slice 0 0)` (off the full periodic orbit at `s = 0`),
  - `hs : Approaches (φ 0) (D.slice 0 0) q atTop` (weak stable branch),
  - `hu : Approaches (φ 0) (D.slice 0 0) q atBot` (weak unstable branch),
  - `ht : TransverseBranches I j (φ 0) (D.slice 0 0) (D.slice 0 0) q` (transverse weak branch planes at `q`).

### 3. Conclusion Verification

The conclusion produces a continuous curve `z : ℝ → N` with:

1. **Continued crossing through the specified point**: `z 0 = q` and `Tendsto z (𝓝 0) (𝓝 q)`. This directly matches the output of `EmbeddedFlow.BranchCoordinates.crossing`, which tracks the implicit transverse intersection through `(0, q)`.
2. **Full moving periodic orbit exclusion**: `∀ᶠ s in 𝓝 0, z s ∉ (φ s).orbit (D.slice s 0)`. Because `T 0 > 0`, `T` is continuous at `0`, and `φ s` is `T s`-periodic at `D.slice s 0`, compactness of `[0, T 0 + 1]` and `T2Space N` exclude the entire moving orbit (even when `T s` is a non-minimal period), matching `EmbeddedFlow.SectionFamily.Periodic.off_orbit`.
3. **Both weak branches**: `Approaches (φ s) (D.slice s 0) (z s) atTop` and `Approaches (φ s) (D.slice s 0) (z s) atBot`, matching the weak-branch approach convention of `GE-D2-KS` (approach to the orbit as a set without prescribing an asymptotic phase).
4. **Finite-time transport in `EmbeddedFlow`, `SectionFamily`, and `BranchCoordinates`**: Verified against the upstream definitions (`EmbeddedFlow.lean`, `SectionFamily.lean`, `Periodic.lean`, `LocalBranch.lean`, `BranchCoordinates.lean`, `BranchExistence.lean`, `Crossing.lean`, `Homoclinic.lean`): `Periodic.coordinates` constructs `BranchCoordinates` by transporting local stable/unstable graph charts from the section around `D.slice s 0` to `q` in finite forward/backward time, and `BranchCoordinates.crossing` solves the transverse intersection via `regular_crossing`.
5. **Exact match with `GE-D2-KS` predicates**: Confirmed in `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean` and `KupkaSmale.lean` (reexported by `GrassmannianYangyang.Frozen.Paper.KupkaSmale`) that `SmoothMetric.transverse` is literally `TransverseBranches (IB).tangent (fun w : g.Sphere ↦ (w.val : TM)) g.flow` and `SmoothMetric.HasTransverseHomoclinic p` is literally `∃ q, q ∉ g.flow.orbit p ∧ Approaches g.flow p q atTop ∧ Approaches g.flow p q atBot ∧ g.transverse p p q`. Thus `persistentCrossing` uses the exact transversality and convergence predicates of `GE-D2-KS`.
6. **Consumer compatibility (`GE-S3-C2`)**: `GE-S3-C2` (`GrassmannianYangyang.persistence`) consumes `GE-S3-cross` together with `GE-S3-sequences` and `GE-S2-persist`; as already documented in `blueprint/nodes/GE-S3-C2.md`, extending the 1-parameter family result to a `chartCkTopology 2` neighborhood is a proof obligation of `GE-S3-C2`.

## What Was Not Checked

- No proof terms, proof bodies, or axiom closures were checked (`statement` review only).
- No full Lake builds, parallel builds, `lake update`, `cache get`, or edits to `formalization/` were performed.
- No git commits were made in the shared checkout (integration and canonical commits belong to the coordinator).
