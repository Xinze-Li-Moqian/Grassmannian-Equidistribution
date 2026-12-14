# Support · GE-S3-cover — acceptance review (v1)

2026-12-14. Independent noncontributing acceptance reviewer: claude / claude-opus-5-5 / medium. Task `task_9d3018b5e556`, Dispatch `ctx_0e4d2e05ed05`, session `orca_session_id:707778de-2de5-4c48-ba6a-11ce56895276`, assigning coordinator Lead 5 (`task_fabe2c10b51b` / `ctx_45ed61a6f73b`, session `orca_session_id:7c3f5d93-bc13-4217-904b-c07ccbf3779b`). Authored nothing in `support`.

## Verdict

- `GE-S3-cover` (`GrassmannianYangyang.liftSupport`): **PASS**, conditional on external stub `GE-X-morseIndex` only (not complete).

## Candidate receipt

```
commit f0bb40b482c60bca3796d62715922ab95f6f029a
sha256 6d7d93c148d673ca4d8208aba7374a0d5aadef88bd5a8d153d7ca5fb73690fa8  campaign/reviews/support-cover-integration.json
sha256 73b4acadae3840a36df942da49ac40ea831e3459fa8d25b153fa44d6d6133d93  blueprint/nodes/GE-S3-cover.md
sha256 1aa55fd203bf940d8aa7fd2f7b8e4824307aef39240f3268b49111958b7012c7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftSupport.lean
sha256 25f40f80439cf964ffae6870684a8d1856f3e23aa9a516de65bfe096821344e5  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftSupport.lean
(computed by: campaign_ops.py receipt-hashes --commit f0bb40b482c60bca3796d62715922ab95f6f029a campaign/reviews/support-cover-integration.json blueprint/nodes/GE-S3-cover.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftSupport.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftSupport.lean)
```

I recomputed all four hashes myself at `f0bb40b482c60bca3796d62715922ab95f6f029a`. They match the brief. HEAD of `formalize-thm11` is that commit. None of the four files is modified in the working tree.

## Checks

### 1. Integration manifest

`campaign/reviews/support-cover-integration.json` has verdict `PASS`, `failed: []`, and 14 non-skipped checks all at `PASS`: status, node-gates, lean, fingerprints, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes, config-pins. Three checks are `SKIP` (integration-baseline, consumer-uses, importers). `conditional_on` is `{"GE-S3-cover": ["GE-X-morseIndex"]}` and names nothing else.

The manifest was generated at `bb5fb26b0`, not at the candidate commit. Its recorded module and node sha256 values are the same as the candidate receipt, so the evidence carries over unchanged.

### 2. Frozen statement against the source

Source: `paper/sections/03-conjugate-points.tex:63-66` ("On a nonorientable surface, use the lift of μ … Conjugate points lift by local isometry and the image of the lifted support lies in supp μ"). This is the nonorientable step in the proof of `lem:support` (`overleaf/sections/03-conjugate-points.tex:3`).

`Frozen/Paper/LiftSupport.lean:32-40` assumes `¬ TauCeti.Orientable 𝓘(ℝ,B) M` and `μ ∈ admissible g`. It concludes a conjunction of two parts:
- every `z : UnitSphere k` whose projection `p z` has conjugate points (for `g`) has conjugate points (for `k`);
- `p '' supp(μ̂) ⊆ supp μ`.

I checked the projections in `orientationCover` (`Frozen/Paper/OrientationCover.lean:24-42`):
- `a.2.2.1` is the pullback metric `OrientationLift.metric g`;
- `a.2.2.2.1` is `OrientationLift.sphereProjection g`;
- `a.2.2.2.2.2` is the sheet-average lift `(sphereTwoSheeted g).lift`.

Both clauses of the source sentence are captured faithfully, and the quantifiers are not weakened: the lift holds for every lifted direction and both sheets. As the node's Step 4 notes, the descent from oriented support to the unrestricted inclusion is not part of the frozen conjunction. It happens in the consumer (Lemma 3.1). This is a correct scoping of the source sentence and loses nothing from the source.

### 3. Provider, line by line (`Provider/Paper/LiftSupport.lean`, 140 lines)

- **Imports (3-13).** The imports are frozen project modules (`OrientationCover`, `Admissible`, `NormalIndex`, `SmoothMetric`, `UnitSphere`, `BaseProjection`, `GeodesicFlow`, `HasConjugatePoints`, `OrientationDoubleCover`, `ConjugateDirectionIffNegativeIndex`) plus `TauCeti.MeasureTheory.Measure.Support`. The provider imports no `Section*` module directly.
- **Step 1 (47-50, 128-129).**
  - `orientationCover_nonempty` gets nonemptiness from surjectivity of `OrientationLift.twoSheeted`.
  - Connectedness comes from `OrientationLift.connected hn`. This is a definitional-layer library lemma in `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:47`, not one of the original paper theorems.
  - Hausdorffness, compactness and second countability of the cover come from instances.

  The blueprint's clopen-counting argument is therefore delegated to an existing library fact rather than re-proved. That is acceptable.
- **Step 2 (56-82).**
  - `sphereProjection_geodesicFlow` gives `p ∘ φᵏₜ = φᵍₜ ∘ p` through `UnitTangent.directionMap_flow` applied to `OrientationLift.projection_isometry`.
  - `normalIndex_lift` uses `scalarCurvature_pullback_of_isInvertible` to show scalar curvature is equal on the cover and downstairs. It then rewrites the integrand pointwise (`integral_congr_ae`) to get `normalIndex k z b = normalIndex g (p z) b` for every `b`.

  This matches Step 2 exactly, including the point that no reparametrization and no periodic frame are needed.
- **Step 3 (131-136).** The forward direction of the frozen `conjugateDirection_iff_negativeIndex` (GE-S2-segment) is applied at `p z`, which yields `b`. The provider rewrites its index with `normalIndex_lift` and applies the reverse direction on the cover. This is exactly Step 3.
- **Step 4 (86-106, 137-138).** `((orientationDoubleCover g).1 μ h).2.2` is the frozen GE-L2.2 equation `(μ̂).map p = μ`. `support_image_subset_of_map_eq` is a genuine neighbourhood proof: an open `U ∋ p z` with `μ U = 0` gives `μ̂ (p⁻¹U) = 0`, which contradicts `z ∈ supp μ̂`. This is exactly Step 4.

The provider is a genuine native proof. It does not wrap `OrientationLift.conjugateDirection` or `OrientationLift.map_admissible`; it goes through the frozen GE-S2-segment and GE-L2.2 interfaces. It contains no `sorry`, `admit` or `axiom`.

### 4. Chronology

- The frozen module was added at `efb52328b`.
- The node was frozen at `82294acf5` ("Freeze GE-S3-cover after its independent statement review").
- `git log --diff-filter=A` shows the provider was first added at `6de80adbf` (2026-12-14 04:59). `git merge-base --is-ancestor 82294acf5 6de80adbf` succeeds, so the provider was first committed after the freeze.
- The only later change to the module set was `bb5fb26b0`, which updated the node and linked the provider.

### 5. Independent tool runs (in `formalization_Yangyang/`)

- `check_blueprint.py --root ../blueprint --lean GE-S3-cover --no-build` printed `OK   GE-S3-cover: proved, conditional on external stub(s) GE-X-morseIndex (proved modulo cited results frozen as \`by sorry\`; not complete)`. The other WARN lines were about unrelated launches and nodes.
- I wrote an axiom probe to `.lake/logs/cover-accept/Probe.lean` and ran it with `lake env lean`:
  - `GrassmannianYangyang.liftSupport` depends on `[propext, sorryAx, Classical.choice, Quot.sound]`.
  - `GrassmannianYangyang.Provider.liftSupport` depends on the same four axioms.
- Source of `sorry`: I walked the import closure of `GrassmannianYangyang.Frozen.Paper.LiftSupport`, covering 59 project modules across `GrassmannianYangyang` and `GrassmannianEquidistribution` after stripping comments. The only file with `sorry`/`admit`/`axiom` is `GrassmannianYangyang/Frozen/Paper/MorseIndex.lean` (line 23, `... := by sorry`). That is the `lean_module` of `GE-X-morseIndex` (kind theorem, status statement-frozen, external stub).
- Upstream status: `GE-S2-segment` is `accepted`, conditional on `GE-X-morseIndex`. `GE-L2.2` is `audited`. So `GE-X-morseIndex` is the only condition.

## Non-blocking findings

1. The `## Lean correspondence` section of `blueprint/nodes/GE-S3-cover.md` still says "Partial. The cited declarations cover ingredients only." The proof outline also says "Adapt `OrientationLift.conjugateDirection` … `map_admissible`". The actual provider goes through GE-S2-segment and GE-L2.2 instead. This prose is stale and could be refreshed outside the frozen statement.
2. The integration manifest notes that neither LiftSupport module is reached from the root `GrassmannianYangyang.lean`. The full build and axiom check (remote_verify) must still cover them. My probe built and checked both directly.
3. Step 1's covering facts come from library instances and `OrientationLift.connected` rather than from a fresh proof. This is acceptable reuse of definitional-layer infrastructure, and the original paper theorems are not wrapped.

## Conclusion

The statement is faithful to `paper/sections/03-conjugate-points.tex:63-66`. The provider is a native proof that follows Steps 1–4, it was committed after the freeze, and its axioms are limited to the standard three plus `sorryAx` from `GE-X-morseIndex`. The result is **PASS**, conditional on `GE-X-morseIndex` only.
