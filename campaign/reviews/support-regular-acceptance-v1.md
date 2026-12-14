# Support · GE-S3-regular v1 — acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_67774ba27d81`, Dispatch `ctx_c107536a1317`, session `orca_session_id:4d8899cb-009a-466a-b483-5882b8922690`, terminal `structworker_23a72426-0efb-49e6-b6de-0391d9e920a8` (review Run `run:run_e20c634ce13c`; assigning Lead 4 Codex GPT-6.2 Sol high, Task `task_fe941e125b86`, Dispatch `ctx_58bf1285d338` in paper Run `run:run_cef001381d97`). Authored nothing in `support`.

## Per-node verdict

- `GE-S3-regular` (`GrassmannianYangyang.regular`, interface v1, fingerprint `n1:000000005798b881`): **PASS (conditional on external stubs `GE-T2.8`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-morseIndex`)**

Note: This is a conditional acceptance modulo exactly those five registered external stubs (`external: true`, frozen as `by sorry`). The node is not complete and not eligible for audit promotion while any of those stubs remains unproved.

## Candidate receipt

```
commit a68e7b32f3b027141597d3b7b49c6af6aa791307
sha256 59e5fc8e39463215c7d4cebd9521d6afe60bada5d9ea9f18eb8efb0b9ffb7848  blueprint/nodes/GE-S3-regular.md
sha256 55d491e255fe43578bfb1adf52187eb2762e8b4ed0a4b1dfc40cac0d0b160abf  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean
sha256 de9c08f1cdfbb9db6f0c08aa7cdde1003e10136865fd561b35a491e52c48cd73  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Regular.lean
sha256 03b0cbe04e916b00012e0f1c3f1cb55a624c25b15d1f2f65ea4e21497eea7331  campaign/reviews/support-regular-integration.json
sha256 56f05e15257f3f3033b69860992258a0e951b1615a04e1f74eb9e27ee150edba  campaign/reviews/support-regular-sketch.md
(computed by: campaign_ops.py receipt-hashes --commit a68e7b32f3b027141597d3b7b49c6af6aa791307 blueprint/nodes/GE-S3-regular.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Regular.lean campaign/reviews/support-regular-integration.json campaign/reviews/support-regular-sketch.md)
```

All five file hashes match the corresponding blobs recorded in `campaign/reviews/support-regular-integration.json` (which was committed on top of those exact blobs).

## Mechanical verification summary

- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/support-regular-sketch.md ../blueprint/nodes/GE-S3-regular.md` (run from the campaign Lake directory):
  `OK ../campaign/reviews/support-regular-sketch.md: 3 name(s) resolved, 0 unresolved`
  `OK ../blueprint/nodes/GE-S3-regular.md: 15 name(s) resolved, 0 unresolved`
  `OK check-names: 2 file(s), 17 distinct name(s), 17 found in sources, 0 by Lean probe, 0 unresolved`
- `check_blueprint.py --root ../blueprint --review GE-S3-regular` (run from the campaign Lake directory): exit 0, statement checked, live type matches frozen interface, conditional on exactly `GE-T2.8`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`, `GE-X-morseIndex`.
- Axiom footprint check (`lake env lean --stdin` importing `GrassmannianYangyang.Frozen.Paper.Regular`):
  - `'GrassmannianYangyang.regular' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.regular' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`
  No custom axioms are introduced; `sorryAx` arises solely from the five registered external stubs (confirmed by `blueprint.err` in the integration log: `OK GE-S3-regular: proved, conditional on external stub(s) GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-morseIndex`).

## Finding-by-finding review

### 1. Frozen interface, source fidelity, and chronology — PASS

- **Source fidelity:** Checked `GrassmannianYangyang.regular` against `paper/sections/03-conjugate-points.tex:14-20` and `overleaf/sections/03-conjugate-points.tex:10-62`. On a closed connected oriented smooth Riemannian surface `(M, g)`, given an admissible probability measure `μ ∈ admissible g` and a direction `z ∈ UnitSphere g` whose complete geodesic has conjugate points and which lies outside the support of `μ` (`Measure.support`), the theorem produces an open neighborhood `W` of the full orbit `{geodesicFlow g t z : t ∈ ℝ}` disjoint from the support of `μ`, together with a function `F : UnitSphere g → ℂ` representing the positive-mode distribution `u` (whose partial sums `pairing (liouville g) f + ∑ k < n, 2 * pairing μ.toMeasure (dualMode o (k + 1) f)` converge to `u f` for every smooth test `f`) smoothly on `W`, with `flowDerivative F w = 0` for all `w ∈ W`. All quantifiers, conventions, and hypotheses match the paper and node statement.
- **Chronology:** Verified via `git log --stat`:
  - Frozen candidate prepared at commit
    `bf8634a6e6d34afa3b0d23ff2e9e64e00da0ec12`
  - Independent statement review (`ctx_ea8b13a4ec25`, PASS) published at commit
    `3ad62aacd4e314316df85dad327fcabee0cdea05`
  - Node frozen (`n1:000000005798b881`) at commit
    `45e8bc981343b01dc30f8dc0ed654d5dc309363c`
  - Independent expansion review v2 (`ctx_2f9c68e8ca01`, PASS) published at commit
    `7373aaa7003c0309703b51a77cedeffb410fd498`
  - Provider first committed at commit
    `f2473a0943a24fd69d7cab00f1d9425751ea33e9`
    (strictly after freeze and expansion PASS)
  - Provider adjusted at commit
    `b63abb43941f87da5adb5295119953d70f7bceb8`
  - Proof edges updated and frozen module linked at commit
    `3e71bbf822f0aae3b87064e496e3e4852897e9be`
  - Scoped integration manifest recorded at commit
    `a68e7b32f3b027141597d3b7b49c6af6aa791307`
- **Frozen diff:** `git diff` from freeze to candidate on `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean` shows only the permitted changes: adding `import GrassmannianYangyang.Provider.Paper.Regular` and replacing `by sorry` with `Provider.regular g o μ h z hz hs`.

### 2. Low modes and orbit exclusion — PASS

- `Provider.regular` applies `GrassmannianYangyang.positiveModes g o` (`GE-L2.6`) to `μ ∈ admissible g`, obtaining the distribution `u` with `IsDistribution o u`, partial-sum convergence, `WeakFirstIntegral o u`, `HasMode o u 0 (pairing (liouville g))`, and `HasMode o u 1 (fun _ ↦ 0)`.
- It converts the two low-mode hypotheses to `functionPairing ℓ (fun _ ↦ 1)` and `functionPairing ℓ (fun _ ↦ 0)` (with `smoothTest_const 1` and `smoothTest_const 0`) and invokes `GrassmannianYangyang.externalSingularSupport` (`GE-T2.8`), yielding that no point in `singularSupport o ℓ u` has conjugate points along its complete geodesic.
- It invokes `(GrassmannianYangyang.indexCriterion (B := B) (M := M)).2.2.1 g` (`GE-L2.3`), obtaining openness and flow invariance of the conjugate locus `C`.
- `regular_support_flow` proves `geodesicFlow g t z ∈ μ.toMeasure.support ↔ z ∈ μ.toMeasure.support` using `Measure.mem_support_map_of_continuousAt`, continuity of `g.flow s`, flow invariance `h.flowInvariant s`, and the inverse flow `g.flow (-t)`.
- Setting `W := C ∩ μ.toMeasure.supportᶜ` gives an open set containing the full orbit `geodesicFlow g t z`, disjoint from the support of `μ`, and disjoint from `singularSupport o ℓ u`.
- The series convergence in `recOn` is recovered from `hseries` via `Finset.mul_sum` and unfolding `verticalModes`.

### 3. Smooth angular atlas and finite partition for gluing — PASS

- `regular_charts` constructs a private `ChartedSpace ℰ S` (with `ℰ := WithLp 2 (B × ℝ)`) from the atlas of `AngularFrame o ∞` charts `d.chart ι`, with no global instance exported.
- `regular_manifold` proves `IsManifold 𝓘(ℝ, ℰ) ∞ S` via `isManifold_of_contDiffOn` and `AngularFrame.change_regular`.
- `regular_real_test` proves that any smooth real function `ContMDiff 𝓘(ℝ, ℰ) 𝓘(ℝ, ℝ) ∞ ψ` lifts to `SmoothTest o (fun z ↦ (ψ z : ℂ))`.
- `exists_representative o ℓ u` (upstream `Representative.lean`) produces a single function `F : S → ℂ` agreeing with local smooth representatives on every neighborhood off `singularSupport o ℓ u` (using `RepresentsOn.eq_on`, `zero_of_local_tests`, and `g.liouville_open_pos`).
- `regular_glue` upgrades local `RepresentsOn` on neighborhoods `V i` covering `W` to global `RepresentsOn o (liouville g) u F W`: for any smooth test `ψ` with `tsupport ψ ⊆ W`, it applies `SmoothPartitionOfUnity.exists_isSubordinate` on the closed set `tsupport ψ` (covered by `V`), uses compactness of `S` (`UnitTangent.compactSpace`) to obtain a finite index set `T` of partition functions with nonempty support, decomposes `ψ = ∑ i ∈ T, (ρ i · : ℂ) * ψ` with each piece `SmoothTest o` and supported in `V i`, and sums the local representation identities using `regular_test_sum` and `integral_finsetSum`.

### 4. Normalized Liouville invariance and pointwise flow derivative — PASS

- `Provider.regular` applies `g.liouville_admissible_oriented (GrassmannianYangyang.externalLiouville B M) o` (`GE-X-liouville` + `External/Liouville.lean:70`), dividing the invariant unnormalized Liouville integral by `2π area_g(M)` to obtain flow invariance `hflow (t : ℝ) : ℓ.map (g.flow t) = ℓ` of the normalized Liouville probability `liouville g`.
- It then invokes `hrep.flowDerivative_zero hW hX hflow hw` (upstream `StrongTransport.lean:46`), which integrates by parts on `W` against `ℓ` (using `integral_flowDerivative_zero`, `hX`, and the product rule for `flowDerivative`) and applies `zero_of_local_tests` with `ℓ.IsOpenPosMeasure` to conclude `flowDerivative F w = 0` for all `w ∈ W`.

### 5. Audited `GE-D1-region` and `GE-D2-radial` edges — PASS

- `GrassmannianYangyang.indexCriterion` (`GE-L2.3`) is a four-conjunct theorem whose second conjunct references `radial` (`GE-D2-radial`, audited) and whose fourth conjunct references `NoConjugatePoints` (`GE-D1-region`, audited).
- Projecting `.2.2.1` in `Provider.regular` exposes both definitions in the type of the applied theorem, so `GE-D1-region` and `GE-D2-radial` are properly registered in `proof_inputs` of `blueprint/nodes/GE-S3-regular.md`.

### 6. External stubs verification — PASS

All five stubs in `conditional_on` are transitive inputs of `GE-S3-regular`, carry `external: true`, are `statement-frozen` with independent statement review PASS, and faithfully formalize the cited literature results:
- `GE-T2.8` (`GrassmannianYangyang.externalSingularSupport`): BLP Cor. 4.2 (arXiv 2301.07391v3, p. 17) — singular support of an invariant distribution with smooth modes 0 and 1 is closed, invariant, and free of conjugate points.
- `GE-X-blpExpansion` (`GrassmannianYangyang.externalModeExpansion`): BLP §2.1.2 after (2.5) (p. 8) — symmetric partial-sum Fourier expansion of a distribution on `SM`.
- `GE-X-blpSmoothProjection` (`GrassmannianYangyang.externalSmoothProjection`): BLP §2.1.2 (2.4) (p. 8) — smooth tests project to smooth tests under `dualMode o k`.
- `GE-X-liouville` (`GrassmannianYangyang.externalLiouville`): PSU §3.6 (pp. 85–87 before Lemma 3.6.4) — flow invariance of unnormalized Liouville measure `dA_g dθ` on closed oriented surfaces.
- `GE-X-morseIndex` (`GrassmannianYangyang.morseIndex`): PSU Def. 3.7.14 and Thm. 3.7.18 (pp. 97–100) — equivalence of an interior conjugate time on `(a, b)` with existence of a negative Dirichlet variation in `H^1_0((a, b); ℝ)^2`.

### 7. Integration manifest rows and code quality — PASS

Checked all 17 rows of `campaign/reviews/support-regular-integration.json` (`schema: campaign-integration-manifest/v2`, raw verdict `PASS`, `failed: []`):
- `status`, `node-gates`, `lean`, `fingerprints`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`: all `PASS`.
- `integration-baseline`, `consumer-uses`, `importers`: appropriately `SKIP`.
- Quality/API: `Provider/Paper/Regular.lean` (235 lines) has 0 linter warnings, 0 unnamed/global instances, and 6 well-scoped `private` helper declarations. `Frozen/Paper/Regular.lean` has 2 pre-existing frozen `linter.style.longLine` warnings (lines 41 and 49), reported as `[frozen]` and not failed.

## What was not checked

- Full project `lake build` and global remote milestone axiom audit (`remote_verify.py`) were not run (outside bounded single-node acceptance review scope).
- Transitive proofs of already-accepted/audited dependencies (`GE-L2.6`, `GE-L2.3`, geometry definitions) were not re-proved; their frozen interfaces and relevant upstream helpers (`StrongTransport.lean`, `Representative.lean`, `External/Liouville.lean`) were inspected directly.
- No Git commit, status change, or root-import edit was performed by this review.
