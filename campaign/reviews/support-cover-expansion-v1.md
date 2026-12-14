# Support · GE-S3-cover — expansion review (v1)

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_9d6dddec31ef`, Dispatch `ctx_981f2cd27352`, session `orca_session_id:a8e53b28-f2e8-4533-89e5-0b4d8bc9bc56`, terminal `structworker_ece7b937-8739-4722-b5ad-36cbbaa2551f`, assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`. Authored nothing in `support`.

## Per-node verdict

- `GE-S3-cover` (`GrassmannianYangyang.liftSupport`): **PASS**

## Candidate receipt

```
commit 137ed7797580091e9cd21db154e9c42b96de446d
sha256 660aaa1e1b70dcd104ebe8afff19f0f939ec5190715be839e18f0e64f220bd86  blueprint/nodes/GE-S3-cover.md
(computed by: campaign_ops.py receipt-hashes --commit 137ed7797580091e9cd21db154e9c42b96de446d blueprint/nodes/GE-S3-cover.md)
```

Before appending the `expansion` Review log line, `git diff 137ed7797580091e9cd21db154e9c42b96de446d -- blueprint/nodes/GE-S3-cover.md` was empty and `shasum -a 256 blueprint/nodes/GE-S3-cover.md` matched `660aaa1e1b70dcd104ebe8afff19f0f939ec5190715be839e18f0e64f220bd86`.

## Mechanical checks

- Proof layout check (`python3 .../check_blueprint.py --proof-layout GE-S3-cover`):
  `ok GE-S3-cover: Proof layout as the sketch gate requires` (exit 0).
- Name resolution check (`python3 .../check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/support-first-statement-v1.md ../blueprint/nodes/GE-S3-cover.md` from `formalization_Yangyang`):
  ```
  OK ../campaign/reviews/support-first-statement-v1.md: 12 name(s) resolved, 0 unresolved
  OK ../blueprint/nodes/GE-S3-cover.md: 2 name(s) resolved, 0 unresolved
  OK check-names: 2 file(s), 14 distinct name(s), 14 found in sources, 0 by Lean probe, 0 unresolved
  ```
- Frozen statement & definition inspection via `check_blueprint.py --root ../blueprint --no-build --review <ID>` from `formalization_Yangyang`: inspected elaborated statements of `GE-S3-cover` (`GrassmannianYangyang.liftSupport`), `GE-L2.2` (`GrassmannianYangyang.orientationDoubleCover`), `GE-S2-segment` (`GrassmannianYangyang.conjugateDirection_iff_negativeIndex`), and elaborated definitions + consumer-use checks of `GE-D2-cover` (`GrassmannianYangyang.orientationCover`) and `GE-D2-index` (`GrassmannianYangyang.normalIndex`), along with the Lean sources of `GE-D1-admissible`, `GE-D1-jacobi`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-sphere`, and the cited strict-library files.

## Finding-by-finding review

### GE-S3-cover (`GrassmannianYangyang.liftSupport`) — PASS

Compared the expanded proof in `blueprint/nodes/GE-S3-cover.md` against the frozen Lean statement (`LiftSupport.lean`), the source passage (`paper/sections/03-conjugate-points.tex:63-66`, `overleaf/sections/03-conjugate-points.tex:3-9`), the frozen proof inputs (`GE-L2.2`, `GE-S2-segment`), the frozen definitions (`GE-D2-cover`, `GE-D2-index`, `GE-D1-*`), and the cited strict-library declarations at `836d63c`.

1. **Step 1 (Check the covering hypotheses) — sound and complete.**
   - Establishes `Nonempty M` (from `[ConnectedSpace M]`), `Nonempty Mc` (two-point fibers), `T2Space Mc`, `SecondCountableTopology Mc`, `CompactSpace Mc`, and `ConnectedSpace Mc` (using `hn : ¬ TauCeti.Orientable 𝓘(ℝ, B) M` and connectedness of `M`: a nonempty proper clopen subset of `Mc` would have locally constant fiber cardinality on `M`, hence constant cardinality `1`, yielding a continuous global section and an orientation of `M`, contradicting `hn`).
   - These are the exact typeclass hypotheses required to invoke `GE-L2.2` (`orientationDoubleCover g`, needing `Nonempty M` and `Nonempty Mc`) and `GE-S2-segment` (`conjugateDirection_iff_negativeIndex k w`, needing `CompactSpace`, `T2Space`, `SecondCountableTopology`, and `ConnectedSpace` on `Mc`).

2. **Step 2 (Transport the scalar index without a change of parameter) — sound and matches Lean definitions.**
   - By `GE-D2-cover` (`orientationCover g`), `k = OrientationLift.metric g = π* g` and `p = OrientationLift.sphereProjection g`.
   - Local isometry gives pointwise agreement of scalar curvature (`k.scalarCurvature x = g.scalarCurvature (π x)`) and uniqueness of complete unit-speed geodesics gives `p (geodesicFlow k t w) = geodesicFlow g t (p w)` for all `t : ℝ`.
   - Matches the exact Lean body of `GE-D2-index` (`normalIndex g z b := ∫ t : ℝ, (deriv b t) ^ 2 - g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * b t ^ 2`), yielding `normalIndex k w b = normalIndex g (p w) b` for every smooth compactly supported `b : ℝ → ℝ` without needing any periodic normal frame.

3. **Step 3 (Lift conjugate times by the negative test) — exact match with `GE-S2-segment`.**
   - Applies the forward implication of `GE-S2-segment` (`conjugateDirection_iff_negativeIndex g (p w)`) downstairs to obtain `b : ℝ → ℝ` with `ContDiff ℝ ∞ b`, `HasCompactSupport b`, and `normalIndex g (p w) b < 0`.
   - Step 2 gives `normalIndex k w b < 0`, and the reverse implication of `GE-S2-segment` (`conjugateDirection_iff_negativeIndex k w`), enabled by the `Mc` hypotheses from Step 1, yields `HasConjugatePoints k (fun t ↦ baseProjection k (geodesicFlow k t w))`.
   - Directly proves the first conjunct of `GrassmannianYangyang.liftSupport` for all `z : UnitSphere k`.

4. **Step 4 (Push support down by neighborhoods) — exact match with `GE-L2.2` and closed support.**
   - Applies the first conjunct of `GE-L2.2` (`orientationDoubleCover g`) to `μ` and `h : μ ∈ admissible g`, giving `μ̂ ∈ admissible k` and `(a.2.2.2.2.2 μ).map p = μ`.
   - For `w ∈ (a.2.2.2.2.2 μ : Measure (UnitSphere k)).support` and any open neighborhood `O` of `p w`, continuity of `p : C(UnitSphere k, UnitSphere g)` makes `p⁻¹' O` an open neighborhood of `w`, and Borel measurability of `O` and `p` yields `μ O = μ̂ (p⁻¹' O) > 0`, hence `p w ∈ (μ : Measure S).support`. This proves the second conjunct `p '' supp μ̂ ⊆ supp μ`.
   - The final note accurately explains how consumer `GE-L3.1` combines the two conjuncts with the oriented case while noting that `liftSupport` itself ends before invoking oriented support.

5. **Reuse-map citations and sketch readiness.**
   - `GrassmannianEquidistribution.OrientationLift.conjugateDirection` (`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Index.lean:43` at `836d63c`): verified at the exact line and commit; directly provides the `normalIndex` / `negativeIndex` transport pattern adapted here via frozen `GE-S2-segment` instead of `External.MorseIndex`.
   - `GrassmannianEquidistribution.OrientationLift.map_admissible` (`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:66` at `836d63c`): verified at the exact line and commit; uses `(sphereProjection g).continuous` and `sphereProjection_flow`. (Minor non-blocking note: `sphereProjection_flow` itself is defined in `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:73`, and the pushforward equality `p_* μ̂ = μ` is already exported directly by frozen `GE-L2.2`.)
   - The four steps are concrete and detailed enough for a worker to write the Lean sketch and proof without consulting the paper.

No blocking defects found.

## What was not checked

- No Lean sketch, provider proof, or Lake build was written or compiled (scope is `expansion` review prior to sketch).
- `GE-S3-cover` remains conditional on external stub `GE-X-morseIndex` (via `GE-S2-segment`), as recorded in its frozen metadata.
- No git commit or canonical status change was made.
