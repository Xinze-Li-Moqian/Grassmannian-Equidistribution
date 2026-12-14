# Support · GE-S3-regular expansion v2 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_74b845f28a86`, Dispatch `ctx_2f9c68e8ca01`, session `orca_session_id:1d2442b8-962f-4949-9eef-f0000d64c760`, terminal `structworker_fe1f0d4d-69ba-4bba-b247-609157ff213e` (assigning lead coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `support`.

## Per-node verdict

- `GE-S3-regular` (`GrassmannianYangyang.regular`, fingerprint `n1:000000005798b881`): **PASS**

## Candidate receipt

```
commit a6b9769f884c88ac88bbf9d56790cc4814bcbcf6
sha256 c8f56b65960fb557d3344973273fa6175d2e99ef7bd05ece191c913de6c25f3e  blueprint/nodes/GE-S3-regular.md
(computed by: campaign_ops.py receipt-hashes --commit a6b9769f884c88ac88bbf9d56790cc4814bcbcf6 blueprint/nodes/GE-S3-regular.md)
```

Working-tree sha256 of `blueprint/nodes/GE-S3-regular.md` matched `c8f56b65960fb557d3344973273fa6175d2e99ef7bd05ece191c913de6c25f3e` prior to appending the Review log line.

Mechanical checks:
- `check_blueprint.py --proof-layout GE-S3-regular` → exit 0 (`ok GE-S3-regular: Proof layout as the sketch gate requires`).
- `check_blueprint.py --root ../blueprint --review <ID>` (from the campaign Lake directory) succeeded (exit 0) for `GE-S3-regular`, `GE-L2.6`, `GE-T2.8`, `GE-L2.3`, and `GE-X-liouville`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/support-regular-expansion-v1.md ../blueprint/nodes/GE-S3-regular.md`: `OK ../blueprint/nodes/GE-S3-regular.md: 14 name(s) resolved, 0 unresolved` (the 5 tokens flagged in `support-regular-expansion-v1.md` are non-declaration tokens: directory name, field projection expression, and quoted diagnostic tokens from line 73).

## Finding-by-finding review

Checked `blueprint/nodes/GE-S3-regular.md` against:
- Frozen Lean statements (`--review` output and `.lean` files): `GE-S3-regular` (`Regular.lean`), `GE-L2.6` (`PositiveModes.lean`), `GE-T2.8` (`ExternalSingularSupport.lean`), `GE-L2.3` (`IndexCriterion.lean`), `GE-X-liouville` (`ExternalLiouville.lean`), `GE-D1-admissible` (`Admissible.lean`), `GE-D2-mode` (`VerticalModes.lean`), `GE-D1-liouville` (`Liouville.lean`), `GE-D1-flow` (`GeodesicFlow.lean`), `GE-D1-base` (`BaseProjection.lean`), and `GE-D1-jacobi` (`HasConjugatePoints.lean`).
- Base library definitions and upstream reference proofs at commit `836d63c`: `External/Liouville.lean`, `Section02/Disintegration/Proof.lean`, `Section02/Lemma_2_6/Generator.lean`, and `Section03/Lemma_3_1/{RegularLocus,Separation,Representative,Differentiation,StrongTransport}.lean`.
- Source passages: `paper/sections/03-conjugate-points.tex:14-20` and `overleaf/sections/03-conjugate-points.tex:10-62`.
- Prior v1 review: `campaign/reviews/support-regular-expansion-v1.md` (FAIL).

### Resolution of v1 findings

1. **v1 Blocking finding (Step 5 Liouville flow invariance) — RESOLVED.**
   - `GE-X-liouville` (`GrassmannianYangyang.externalLiouville : GrassmannianEquidistribution.External.Liouville B M`) is now listed in `proof_inputs` of `blueprint/nodes/GE-S3-regular.md` and cited explicitly in Step 5.
   - All typeclass and orientation hypotheses of `GrassmannianYangyang.externalLiouville` (`CompactSpace M`, `ConnectedSpace M`, `T2Space M`, `SecondCountableTopology M`, `BorelSpace M`, `Fact (finrank ℝ B = 2)`, and `Nonempty (Orientation 𝓘(ℝ, B) M (Fin 2))` from the parameter `o`) are available in `GrassmannianYangyang.regular`.
   - Step 5 correctly derives flow invariance of the normalized Liouville probability `liouville g` from the unnormalized measure `dA_g dθ` (`External.liouvilleIntegral g`), whose total mass is `2π area_g(M) > 0`, by dividing by this positive constant (matching `SmoothMetric.integral_liouville_normalized` and `SmoothMetric.liouville_admissible_oriented` in `External/Liouville.lean:55-83`).
   - The unproved "Hamiltonian volume and energy" remark from v1 has been removed.
2. **v1 Non-blocking finding #2 (`Lean correspondence` adaptation references) — RESOLVED.**
   - All 11 `Adapt ... at 836d63c` citations in `Lean correspondence` were verified directly against `git show 836d63c:<path>` and match their exact declaration names and line numbers:
     - `GrassmannianEquidistribution.SmoothMetric.admissible_regular` (`RegularLocus.lean:34`), with explicit prose noting adaptation to the `1 + 2∑` convention.
     - `GrassmannianEquidistribution.SmoothMetric.support_flow_iff` (`Disintegration/Proof.lean:78`).
     - `GrassmannianEquidistribution.Surface.zero_of_local_tests` (`Separation.lean:78`).
     - `GrassmannianEquidistribution.Surface.RepresentsOn.eq_on` (`Representative.lean:51`) and `exists_representative` (`Representative.lean:67`).
     - `GrassmannianEquidistribution.Surface.SmoothTest.flowDerivative` (`Differentiation.lean:41`), `flowDerivative_support` (`Differentiation.lean:71`), and `smoothTest_mul_of_support` (`Differentiation.lean:84`).
     - `GrassmannianEquidistribution.Surface.RepresentsOn.flowDerivative_zero` (`StrongTransport.lean:46`).
     - `GrassmannianEquidistribution.Surface.integral_flowDerivative_zero` (`Generator.lean:72`).
     - `GrassmannianEquidistribution.SmoothMetric.liouville_admissible_oriented` (`External/Liouville.lean:70`).
3. **v1 Non-blocking finding #3 (Outline Overleaf line range) — RESOLVED.**
   - Outline now cites `paper/sections/03-conjugate-points.tex:14–20, overleaf/sections/03-conjugate-points.tex:10–23,46–62`, matching the exact source lines for support invariance (`10–23`) and regularity of the reconstruction (`46–62`).

### Step-by-step verification

- **Step 1 (Choose a single invariant distribution) — PASS.**
  Uses the admissible clause and positive-mode clause of `GE-L2.6` (`GrassmannianYangyang.positiveModes`), unfolds `GrassmannianYangyang.verticalModes`, and distributes the scalar `2` over the finite sum to match the exact `Tendsto` partial-sum convergence in `recOn` (`Regular.lean:44-47`), retaining `IsDistribution o u`, `WeakFirstIntegral o u`, `HasMode o u 0 (pairing (liouville g))`, and `HasMode o u 1 (fun _ ↦ 0)`.
- **Step 2 (Exclude the entire orbit from the singular support) — PASS.**
  Applies `GE-T2.8` (`GrassmannianYangyang.externalSingularSupport`) with constant smooth tests `1` and `0` (whose `functionPairing`s with `liouville g` are `pairing (liouville g)` and `0`), together with the third conjunct of `GE-L2.3` (`GrassmannianYangyang.indexCriterion`: openness and flow invariance of the conjugate-direction locus `C`). Every point on the orbit through `z` lies in `C` and outside `singularSupport o (liouville g) u`.
- **Step 3 (Separate the measure support) — PASS.**
  Uses `GE-D1-admissible` (flow invariance of `μ`) and `GE-D1-flow` (homeomorphism inverse `φ_{-t}`) to show every orbit point lies outside the support of `μ`. Sets `W = C ∩ (supp μ)ᶜ`, which is open, contains the orbit, is disjoint from the support of `μ`, and avoids the singular support of `u`.
- **Step 4 (Glue the smooth representatives on W) — PASS.**
  Glues local smooth representatives on `W` via phase rotation, nonnegative bump tests, and positive Liouville density (`Measure.IsOpenPosMeasure`), yielding a well-defined smooth `F` on `W` extended arbitrarily off `W`. Upgrades local `RepresentsOn` to global `RepresentsOn o (liouville g) u F W` by explicitly constructing a finite smooth partition of unity over the compact support of any smooth test supported in `W` (finitely many nonnegative smooth bumps supported in local representative neighborhoods with strictly positive sum on the compact support, dividing by the sum where positive and extending by zero elsewhere).
- **Step 5 (Convert weak transport into a pointwise identity) — PASS.**
  Uses `GE-X-liouville` on the oriented closed surface to establish flow invariance of the normalized Liouville probability `m = liouville g`, differentiates the constant integral of `(F * f) ∘ φ_t` at `0` using smoothness and compactness for a uniform derivative bound on `|t| ≤ 1` to obtain `∫ X(Ff) dm = 0`, combines with `∫ F(Xf) dm = u(Xf) = 0` and the product rule to get `∫ (XF)f dm = 0`, and applies the positive-density bump argument to conclude `flowDerivative F w = 0` for all `w ∈ W`. Supplies `u` and `F` to `recOn`.

### Sketch readiness

Every step follows from the listed `proof_inputs` (`GE-L2.6`, `GE-T2.8`, `GE-L2.3`, `GE-X-liouville`) and `statement_inputs`, matches the source passages and frozen Lean signature, and provides enough detail for a worker to formalize a Lean sketch without consulting the paper.

## What was not checked

- No Lean sketch or provider was written or compiled (scope is `expansion` review prior to sketching).
- Full axiom closure and Lake builds were not run.
- No Git commit was created by this review.
