# Support · GE-L3.1 expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_df89873c952b`, Dispatch `ctx_cd4027f9ae34`, session `orca_session_id:f5169620-a972-4a12-aa06-199b5395e2d6`, terminal `structworker_172c148b-c454-4359-aa61-a86dc9377b57` (assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `support`.

## Per-node verdict

- `GE-L3.1` (`GrassmannianYangyang.supportInclusion`, fingerprint `n1:0000000000978e76`): **PASS**

## Candidate receipt

```
commit fa02c31611e5e3da76a98f92877eb6cfa79a637a
sha256 55cd2bc781afe85c98a2b78872b21d70fbf4210f8cbb5dd1e15b50f3cc56245d  blueprint/nodes/GE-L3.1.md
(computed by: campaign_ops.py receipt-hashes --commit fa02c31611e5e3da76a98f92877eb6cfa79a637a blueprint/nodes/GE-L3.1.md)
```

Before appending the `expansion` Review log line, `git diff fa02c31611e5e3da76a98f92877eb6cfa79a637a -- blueprint/nodes/GE-L3.1.md` was empty and `shasum -a 256 blueprint/nodes/GE-L3.1.md` matched `55cd2bc781afe85c98a2b78872b21d70fbf4210f8cbb5dd1e15b50f3cc56245d`.

## Mechanical checks

- Proof layout check (`python3 .../check_blueprint.py --proof-layout GE-L3.1`):
  `ok GE-L3.1: Proof layout as the sketch gate requires` (exit 0).
- Name resolution check (`python3 .../check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/support-first-statement-v1.md ../blueprint/nodes/GE-L3.1.md` from formalization_Yangyang):
  ```
  OK ../campaign/reviews/support-first-statement-v1.md: 12 name(s) resolved, 0 unresolved
  OK ../blueprint/nodes/GE-L3.1.md: 8 name(s) resolved, 0 unresolved
  OK check-names: 2 file(s), 20 distinct name(s), 20 found in sources, 0 by Lean probe, 0 unresolved
  ```
- Frozen statement & definition inspection (`python3 .../check_blueprint.py --root ../blueprint --review <ID>` from formalization_Yangyang, all exit 0):
  - Target: `GE-L3.1` (`GrassmannianYangyang.supportInclusion`).
  - Proof inputs: `GE-S3-regular` (`GrassmannianYangyang.regular`), `GE-S3-J` (`GrassmannianYangyang.positiveJacobi`), `GE-S3-cover` (`GrassmannianYangyang.liftSupport`), `GE-L2.4` (`GrassmannianYangyang.positiveJacobiSolutions`), `GE-L2.2` (`GrassmannianYangyang.orientationDoubleCover`).
  - Statement inputs and cover definition: `GE-D1-admissible`, `GE-D1-jacobi`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`, and `GE-D2-cover` (`GrassmannianYangyang.orientationCover`, with consumer-use block passing).

## Finding-by-finding review

### GE-L3.1 (`GrassmannianYangyang.supportInclusion`) — PASS

Compared `blueprint/nodes/GE-L3.1.md` against:
- Frozen Lean statements (`--review` outputs and `.lean` files): `SupportInclusion.lean`, `Regular.lean`, `PositiveJacobi.lean`, `LiftSupport.lean`, `PositiveJacobiSolutions.lean`, `OrientationDoubleCover.lean`, and `OrientationCover.lean`.
- Underlying library definitions: `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean` and `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean`.
- Source passages: `paper/sections/03-conjugate-points.tex:3-12, 14-66` and `overleaf/sections/03-conjugate-points.tex:3-9, 10-65`.
- Reuse-map citations at `836d63c`: `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Proof.lean:36` and `formalization/ExternalInputs/SupportApplications.lean:33`.

### Step-by-step verification

1. **Step 1 (Supply the smooth representative in the oriented case) — PASS.**
   - Fixes an orientation `o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)`, `h : μ ∈ admissible g`, `z : UnitSphere g`, `hz : HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))`, and assumes by contradiction `hs : z ∉ μ.toMeasure.support`.
   - Applies `GE-S3-regular` (`GrassmannianYangyang.regular g o μ h z hz hs`), whose elaborated hypotheses match verbatim, obtaining an open `W : Set (UnitSphere g)` with `∀ t : ℝ, geodesicFlow g t z ∈ W`, `Disjoint W μ.toMeasure.support`, and `F : UnitSphere g → ℂ` satisfying `recOn F W` (with `u`, `IsDistribution o u`, convergence of the partial sums `pairing (liouville g) f + ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ) + 1) f)` to `u f`, and `RepresentsOn o (liouville g) u F W`).
   - Applies `GE-S3-J` (`GrassmannianYangyang.positiveJacobi g o μ F h z hz hs W hw ht hrec`), whose `recOn F W` predicate and ambient hypotheses are term-for-term identical to those output by `GE-S3-regular`.

2. **Step 2 (Contradict conjugacy) — PASS.**
   - `GE-S3-J` yields `j : ℝ → ℝ := fun t ↦ -(verticalDerivative o F (geodesicFlow g t z)).im` with `ContDiff ℝ ∞ j` and `∀ t : ℝ, 1 / 2 ≤ j t ∧ deriv (deriv j) t + g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0`.
   - Restricting smoothness from `∞` to `2` (`ContDiff.of_le`), deducing `0 < j t` from `1 / 2 ≤ j t`, and rearranging the ODE to `deriv (deriv j) t = -(g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) * j t` discharges every hypothesis of `GE-L2.4` (`GrassmannianYangyang.positiveJacobiSolutions g z j`).
   - The second conjunct of `GE-L2.4` gives `¬ HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))`, contradicting `hz` and proving `z ∈ (μ : Measure S).support`.
   - For orientable `M` (`TauCeti.Orientable 𝓘(ℝ, B) M`), choosing an orientation `o` and applying Steps 1–2 settles the orientable case. Crucially, the outline notes proving the oriented implication for an arbitrary closed connected surface `(B, M)`—and `GE-S3-regular`, `GE-S3-J`, and `GE-L2.4` are all universe-polymorphic in two independent universes `u, v`, so the oriented helper applies directly to `OrientationCover 𝓘(ℝ, B) M : Type (max u_1 u_2)` in Step 4 without recursion or universe mismatch.

3. **Step 3 (Pass to the connected orientation double cover otherwise) — PASS.**
   - Under `hn : ¬ TauCeti.Orientable 𝓘(ℝ, B) M`, passes to `a := orientationCover g` (`GE-D2-cover`), with base `Mc := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M`, pullback metric `k := a.2.2.1 = OrientationLift.metric g`, canonical orientation `OrientationLift.canonical B M`, and unit-sphere covering `p := a.2.2.2.1 = OrientationLift.sphereProjection g`.
   - Correctly justifies `ConnectedSpace Mc` (a proper nonempty clopen subset has locally constant fiber cardinality on connected `M`, forcing cardinality `1` and a continuous orientation section, contradicting `hn`), `CompactSpace Mc`, `T2Space Mc`, `SecondCountableTopology Mc`, and smooth manifold structure on `Mc` (with `OrientationLift.measurable` / `OrientationLift.borelSpace` matching the scoped instances used in `GE-L2.2` and `GE-S3-cover`).
   - Lifting any downstairs direction `z : UnitSphere g` via a base preimage and the inverse differential of the local Riemannian isometry (in Lean, `(OrientationLift.sphereTwoSheeted g).surjective z`) yields `w : UnitSphere k` with `p w = z` and witnesses `Nonempty Mc` (alongside `Nonempty M` from `ConnectedSpace M`), satisfying the `[Nonempty M]` and `[Nonempty Mc]` hypotheses of `GE-L2.2`.

4. **Step 4 (Transfer the direction and the measure together) — PASS.**
   - Sets `μ̂ := a.2.2.2.2.2 μ`. The first conjunct of `GE-L2.2` (`orientationDoubleCover g`) applied to `μ` and `h : μ ∈ admissible g` gives `μ̂ ∈ admissible k` (for the exact same `orientationCover g` tuple `a`).
   - `GE-S3-cover` (`liftSupport g μ hn h`) gives both:
     1. `HasConjugatePoints k (fun t ↦ baseProjection k (geodesicFlow k t w))` from `p w = z` and `hz`, and
     2. `p '' (μ̂ : Measure (UnitSphere k)).support ⊆ (μ : Measure S).support`.
   - Applying the oriented implication (Steps 1–2) upstairs to `(Mc, k, canonical B M, μ̂, w)` yields `w ∈ (μ̂ : Measure (UnitSphere k)).support`. Projecting via `p` and `p w = z` gives `z ∈ (μ : Measure S).support`, completing the inclusion `{z | HasConjugatePoints g ...} ⊆ (μ : Measure S).support`.

### Reuse-map citations, source correspondence, and sketch readiness

- `GrassmannianEquidistribution.SmoothMetric.lemma31` (`formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Proof.lean:36` at `836d63c`) and `ExternalInputs.support` (`formalization/ExternalInputs/SupportApplications.lean:33` at `836d63c`) were verified directly against `git show 836d63c:...`; both names, line numbers, and adaptation roles are accurate.
- Source correspondence (`paper/sections/03-conjugate-points.tex:8-20, 40-66`) matches the full proof of Lemma 3.1 (`lem:support`), and the `[note]` in `Open issues` accurately records that the Overleaf draft stops at line 63 while the complete argument lives in `paper/sections/03-conjugate-points.tex`.
- All four steps follow directly from the listed `proof_inputs` (`GE-S3-J`, `GE-S3-cover`, `GE-S3-regular`, `GE-L2.4`, `GE-L2.2`) and `statement_inputs`, with sufficient detail for a worker to formalize the Lean sketch without reading the paper.

No blocking defects found.

## What was not checked

- No Lean sketch, provider proof, or Lake build was written or compiled (scope is `expansion` review prior to sketch).
- Full axiom closure was not audited (`GE-L3.1` remains conditional on external stubs `GE-T2.8`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-morseIndex`, as recorded).
- No Git commit or canonical status change was made by this review.
