# Geodesics · GE-S5-exist expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_6af34ce43afb`, Dispatch `ctx_629253493e38`, session `orca_session_id:e6d227f0-e810-489b-ad5b-9e57b51391f7`, terminal `structworker_095a3c31-d1ea-44c8-9645-2573c9173c12` (coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `geodesics`.

## Per-node verdict

- `GE-S5-exist` (`GrassmannianYangyang.classMinimizer`): **PASS**

## Candidate receipts

Assigned candidate (math orchestrator expansion, codex):

```
commit 3e99cbc059b8218bef91d51475601202f44200f4
sha256 4eea6db5dd66f33210cd742eb88cbb5187c1061b2a841459ef4e633f89940fc6  blueprint/nodes/GE-S5-exist.md
sha256 d534400fce883ae92092083559c03e9cc80fd04ce9640cab804569d1cdb26beb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClassMinimizer.lean
sha256 633fe400a8b7a005081a4a0e879bc64de1b6e8737cd3cdbee707d74b22c334df  formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Existence.lean
sha256 5ab4939d5e63d632eb0a1cb1409ea12bcf8a95556bf97eeb4b40b878904bb645  formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Minimum.lean
sha256 1ed232104c2788d82b87296b9605dedd25aa63c1b2af30596cad2d2e39b8de88  formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Corner.lean
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
(computed by: campaign_ops.py receipt-hashes --commit 3e99cbc059b8218bef91d51475601202f44200f4 blueprint/nodes/GE-S5-exist.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClassMinimizer.lean formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Existence.lean formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Minimum.lean formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Corner.lean paper/sections/05-selection.tex)
```

Superseding candidate committed to the shared checkout during this review (Lead 5 native proof-route expansion, codex):

```
commit e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb
sha256 318140469332a2fb93a2dad0ecd5321c4726f3b34bd91b33ff16d925129c997d  blueprint/nodes/GE-S5-exist.md
(computed by: campaign_ops.py receipt-hashes --commit e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb blueprint/nodes/GE-S5-exist.md)
```

Both `3e99cbc059b8218bef91d51475601202f44200f4` and `e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb` were read in full and verified independently; both pass. The Review log line was appended to `blueprint/nodes/GE-S5-exist.md` on top of `e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb` (current HEAD).

## Mechanical checks

- `check_blueprint.py --proof-layout GE-S5-exist` on `3e99cbc059b8218bef91d51475601202f44200f4`:
  `ok GE-S5-exist: Proof layout as the sketch gate requires`
- `check_blueprint.py --root ../blueprint --proof-layout GE-S5-exist` (from `formalization_Yangyang`) on `e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb`:
  `ok GE-S5-exist: Proof layout as the sketch gate requires`
- `check_blueprint.py --root ../blueprint --review <ID>` (from `formalization_Yangyang`) ran with exit code 0 on `GE-S5-exist` (`GrassmannianYangyang.classMinimizer`, fingerprint `n1:00000000f0d24a00`) and all six statement inputs (`GE-D5-class`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`), confirming every elaborated type, definition body, and consumer-use block.
- `git diff 836d63c -- formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/{Existence,Minimum,Corner}.lean` was empty, confirming the cited strict-library declarations match commit `836d63c`.
- Note on `--check-names`: running `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/geodesics-four-statement-v1.md` from `formalization_Yangyang` failed the Lean probe due to a pre-existing unrelated `TauCeti` import truncation in the generated probe (`error: import TauCeti.Analysis.Calculus.TangentCon`) and flagged 4 prose tokens (`formalization_Yangyang`, `TauCeti.MetricCInfty`, `dispatch_run_mismatch`, `worker_done`); all 10 Lean declarations resolved in sources.

## Finding-by-finding review

### GE-S5-exist (`GrassmannianYangyang.classMinimizer`) — PASS

Reviewed `blueprint/nodes/GE-S5-exist.md` at both `3e99cbc059b8218bef91d51475601202f44200f4` and `e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb` against:
- Frozen Lean statement `GrassmannianYangyang.classMinimizer` (`ClassMinimizer.lean:30-33`, elaborated via `--review GE-S5-exist`)
- Elaborated Lean definitions of all six statement inputs (`GE-D5-class`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`)
- Source passage `paper/sections/05-selection.tex:33-39` and `overleaf/sections/05-selection.tex:12-16`
- Strict-library files `Existence.lean`, `Minimum.lean`, `Corner.lean`, `Segment.lean`, `Loop.lean`, `FreeClass.lean`, `LengthLift.lean`, and `Lemma_5_1/Proof.lean`.

1. **Frozen statement and dependency structure (`proof_inputs: []`).**
   - `classMinimizer` takes a 2-dimensional inner product space `B`, a compact connected Hausdorff second-countable smooth manifold `M`, an arbitrary `g : SmoothMetric B M` (no `NoConjugatePoints` or `χ(M) < 0` assumption, matching `variant: generalized`), `o : M`, and `δ : FundamentalGroup M o` with `δ ≠ 1`.
   - It concludes `∃ γ : MarkedOrbit g, g.represents δ γ ∧ ∀ c : ℝ → M, IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧ HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ c t.val) → ENNReal.ofReal γ.period ≤ g.loopLength c`.
   - `proof_inputs: []` is exact: the proof builds directly on the frozen statement inputs and pinned `TauCeti` / `GrassmannianEquidistribution` foundations without relying on any unproved blueprint theorem child. As the Outline of `3e99cbc059b8218bef91d51475601202f44200f4` rightly notes, `lemma51` (`GE-L5.1`) assumes `NoConjugatePoints` and cannot justify this general case; retaining the displacement minimum `∀ x, T ≤ dist x (δ • x)` from the compactness step is the right route.

2. **Step 1 — Universal cover completeness and realization of every deck displacement.**
   - Pullback Riemannian metric on `UniversalCover o` via `UniversalCover.isLocalRiemannianIsometry_proj` and `UniversalCover.isQuotientCoveringMap` is geodesically complete at every `x` because `M` is compact (`isGeodesicallyCompleteAt_of_compactSpace` + `isGeodesicallyCompleteAt_of_isCoveringMap`).
   - Free deck action (`hq.isCancelSMul`) and `δ ≠ 1` give `x ≠ δ • x`, hence `dist x (δ • x) > 0`.
   - Hopf–Rinow (`exists_riemannianExp_eq_and_norm_eq_dist`) produces a minimizing geodesic from `x` to `δ • x` of length `dist x (δ • x)`. Normalizing its initial velocity and pushing forward by `mfderiv` of the local isometry produces `z : UnitSphere g` whose projected unit-speed geodesic over `[0, 1]` rescaled by `dist x (δ • x)` has `HasMonodromy (UniversalCover.proj (x₀ := o)) δ` (matching `GE-D5-class` / `FreeClass.lean` and `Segment.lean:50-77`). Fixing one base point upstairs gives a finite upper bound `R = dist a (δ • a)`.

3. **Step 2 — Compact minimization of the return time over all deck displacements.**
   - `UnitSphere g × [0, R]` is compact (`UnitSphere g = g.Sphere` is compact since `M` is compact and `B` is finite-dimensional; `[0, R]` is compact).
   - `(t, (z, T)) ↦ baseProjection g (geodesicFlow g (t * T) z)` is jointly continuous from the frozen definitions (`GE-D1-base`, `GE-D1-flow`).
   - Closedness of `{p | HasMonodromy q δ (fun t ↦ f t p)}` holds both by the uniform-limit / short-joining-homotopy / path-lifting-uniqueness argument given in `3e99cbc059b8218bef91d51475601202f44200f4` and directly via `HasMonodromy.isClosed` (`Loop.lean:130-141`, cited explicitly in `e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb` and used in `Minimum.lean:52`).
   - Nonemptiness from Step 1 gives a minimizer `(z, T)` with `0 ≤ T ≤ R`. Constant paths have trivial monodromy (`HasMonodromy.ne_const`), excluding `T = 0` and yielding `0 < T`. Splitting `dist x (δ • x) ≤ R` vs `R ≤ dist x (δ • x)` yields `∀ x : UniversalCover o, T ≤ dist x (δ • x)`.

4. **Step 3 — Lower bound on all piecewise-`C¹` competitors in the marked class.**
   - Lifting any competitor `c` with `IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1` and `HasMonodromy q δ (fun t ↦ c t.val)` gives a continuous lift joining some `y` to `δ • y` whose `pathELength` equals `g.loopLength c` by local isometry on pieces (`LengthLift.lean:29-62`, `exists_displacement_le_length`).
   - Hence `ENNReal.ofReal T ≤ ENNReal.ofReal (dist y (δ • y)) = edist y (δ • y) ≤ g.loopLength c`.

5. **Step 4 — Corner removal and construction of `γ : MarkedOrbit g`.**
   - At `3e99cbc059b8218bef91d51475601202f44200f4`: the strongly convex normal ball chord-replacement argument (strict shortening of a broken arc across the seam while preserving free homotopy and monodromy after cyclic shift, contradicting Step 3) is mathematically valid, and the citation to `UnitTangent.minimal_no_corner` (`Corner.lean:33-90`) accurately points to the strict-library implementation of corner removal.
   - At `e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb`: the upstairs proof via lifted geodesics `α, β`, deck equivariance `α (t + T) = δ • β t`, half-period `s = T / 2`, `TauCeti.Manifold.dist_riemannianExp_lt_norm_add_norm`, and `SameRay.eq_of_norm_eq` is spelled out in full Lean-ready detail without importing `Section05`.
   - Both versions establish `geodesicFlow g T z = z`, nonstationarity from unit speed (`g.exists_flow_ne z`), and assemble `γ : MarkedOrbit g` (`GE-D1-orbit`) with `g.represents δ γ` and the competitor inequality from Step 3, retaining the marked period `T` even for a power.

6. **Reuse-map citations and Open issues.**
   - At `3e99cbc059b8218bef91d51475601202f44200f4`, all three cited strict-library declarations (`SmoothMetric.exists_representative` at `Existence.lean:28`, `UnitTangent.minimal_no_corner` at `Corner.lean:33`, `UnitTangent.minimal_segment` at `Minimum.lean:33` at `836d63c`) exist at the exact line numbers and match the argument (with the Outline correctly noting that `exists_representative` discards the minimum, which must be retained for Step 3).
   - At `e7211e6baf77a61b0fae9a26a16d89bf9fe9baeb`, Lean correspondence explicitly plans the native provider `GrassmannianYangyang.Provider.classMinimizer` using pinned `TauCeti`, `Loop`, `LengthLift`, and `Paper.Definitions` without importing `Section05`.
   - Open issues `[note]` accurately records that the paper uses compactness of loops (`paper/sections/05-selection.tex:33-39`) while the formalization minimizes deck displacement over the compact unit tangent bundle; there is no source gap.

No defects found.

## What was not checked

- Did not run any full Lake build, `lake update`, `cache get`, or compile a provider module (expansion review only; no proof code written).
- Did not inspect Mathlib or TauCeti internal proofs of `exists_riemannianExp_eq_and_norm_eq_dist`, `dist_riemannianExp_lt_norm_add_norm`, or `IsRiemannianManifold.edist_le_pathELength`.
- Did not create a Git commit or modify any file other than this report and the single `expansion` line appended to the Review log of `blueprint/nodes/GE-S5-exist.md`.
