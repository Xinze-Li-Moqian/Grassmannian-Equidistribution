# Support · First statement v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_ec8f5a6b19a5`, Dispatch `ctx_c12f887f4da6`, session `orca_session_id:de56a37e-75b6-4183-a1d9-797869939b60`, terminal `structworker_4780a76a-9ea1-40d1-8978-13e80e20b376`, Run `run_539726ab26c3` (assigning lead coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`). Authored nothing in `support`.

## Per-node verdicts

- `GE-L3.1` (`GrassmannianYangyang.supportInclusion`): **PASS**
- `GE-C3.2` (`GrassmannianYangyang.conjugateMember`): **PASS**
- `GE-S3-cluster` (`GrassmannianYangyang.admissibleClusters`): **PASS**
- `GE-S3-hit` (`GrassmannianYangyang.conjugateHit`): **PASS**
- `GE-S3-cover` (`GrassmannianYangyang.liftSupport`): **PASS**

## Candidate receipt

```
commit efb52328b59e5328a3d0eb7d99eea94e82c97120
sha256 3a4ba91f86c686b9430cff3dcab386e58d9d67cee3404defa311f276151bce5f  blueprint/nodes/GE-L3.1.md
sha256 0a89305a1ab467f8007983532f756e313ae2e1687e2e3794a3ca24d21afa2559  blueprint/nodes/GE-C3.2.md
sha256 b219319de04ab37614d313b618fdd70d1fdba74d3e5bf8c532625e4a93947bd1  blueprint/nodes/GE-S3-cluster.md
sha256 092c854015df9bba742b1594d31ce82d9e4d67c1c0ee3380c3f23987eda1e1e7  blueprint/nodes/GE-S3-hit.md
sha256 26ffbfc42c11f60a5a9bf9175ad55cc64bfe445b8b739ec23dd65ef8e7863258  blueprint/nodes/GE-S3-cover.md
sha256 4ff289ace35bb2071a3813b7ba3cbcea17771eed2671352e7ca50f13a4e1ed10  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SupportInclusion.lean
sha256 e2c3da24dbc000d880ecdc584fa53e440e1271736cbd8cd6758e7bba16b326f5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateMember.lean
sha256 097aa003605a8d0651170668a593ab43a182997200ef992cdf4a21c5b57e2e09  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AdmissibleClusters.lean
sha256 738bcce464003094cb762387c7e0411c40cb70c84b65a66403e514b834ec21fc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateHit.lean
sha256 5c4ab73fcea41145432726843c298eac94de55ddfd73d70fa64f825830d5936b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftSupport.lean
(computed by: campaign_ops.py receipt-hashes --commit efb52328b59e5328a3d0eb7d99eea94e82c97120 blueprint/nodes/GE-L3.1.md blueprint/nodes/GE-C3.2.md blueprint/nodes/GE-S3-cluster.md blueprint/nodes/GE-S3-hit.md blueprint/nodes/GE-S3-cover.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SupportInclusion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateMember.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AdmissibleClusters.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateHit.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftSupport.lean)
```

Working-tree blobs of all ten candidate files matched `efb52328b59e5328a3d0eb7d99eea94e82c97120` (`git diff efb52328b59e5328a3d0eb7d99eea94e82c97120 -- ...` was empty prior to appending the five Review log lines).

Validated print logs (generated sequentially via `check_blueprint.py --root ../blueprint --review <ID>` from formalization_Yangyang, one Lean process at a time, and validated via `check_blueprint.py --root blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/support-GE-L3.1-review.log: 2230 bytes uncompressed, sha256 edec063971aa1dd06c18720deaf38bdff6673240377a4dbb5b6f92e7300a0855; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/support-GE-C3.2-review.log: 2203 bytes uncompressed, sha256 e749382bc66b1e1cd9a5ccd15ca7cb29fc00572708e005332c8c38d9878f228a; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/support-GE-S3-cluster-review.log: 3020 bytes uncompressed, sha256 7fd42f404ddffbde5caebbe538064693ba147304be099d2117ba4786132cd560; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/support-GE-S3-hit-review.log: 3680 bytes uncompressed, sha256 7c815ea989cffe590d3edff6d61155cc2a283b86a4b2a74d35fd142f73f3afaf; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/support-GE-S3-cover-review.log: 3706 bytes uncompressed, sha256 d9e6759744b7ace752e5baeed47f78e49d02f49317b77bbf14b3d3a6cb8aaaa2; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-L3.1 (`GrassmannianYangyang.supportInclusion`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-L3.1-review.log` (0 elisions) against `blueprint/nodes/GE-L3.1.md`, source passages (`overleaf/sections/03-conjugate-points.tex:3-9`, `paper/sections/03-conjugate-points.tex:8-12, 14-66`), audited statement inputs (`GE-D1-admissible`, `GE-D1-jacobi`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`), and consumer `GE-C3.2` (`ConjugateMember.lean`).

- **Surface and metric hypotheses.** Quantifies over a 2-dimensional real inner product space `B` (`Fact (finrank ℝ B = 2)`), a closed connected smooth surface `M` (`IsManifold 𝓘(ℝ, B) ∞ M`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, `ConnectedSpace M`), and `g : SmoothMetric B M`. No orientability assumption is imposed, matching the source statement on arbitrary closed connected surfaces.
- **Measure and support inclusion.** Assumes `μ : ProbabilityMeasure (UnitSphere g)` with `h : μ ∈ admissible g` (audited `GE-D1-admissible`, encoding flow-invariance, reversal-symmetry, and normalized area marginal) and concludes `{z | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))} ⊆ (μ : Measure S).support`. Here `MeasureTheory.Measure.support` is the closed support in `UnitSphere g`, and `fun t ↦ baseProjection g (geodesicFlow g t z)` is the complete unit-speed geodesic $\gamma_z$ on $\mathbb{R}$. Matches Lemma 3.1 verbatim.
- **Consumer fit.** Matches `GE-C3.2` (`conjugateMember`) directly when combined with `GE-S3-cluster` and `GE-S3-hit`.

No defects found.

### GE-C3.2 (`GrassmannianYangyang.conjugateMember`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-C3.2-review.log` (0 elisions) against `blueprint/nodes/GE-C3.2.md`, source passages (`overleaf/sections/03-conjugate-points.tex:67-71`, `paper/sections/03-conjugate-points.tex:68-72, 74-81`), audited statement inputs (`GE-D1-metric`, `GE-D1-flow`, `GE-D1-orbit`, `GE-D1-projected`, `GE-D1-base`, `GE-D1-normal`, `GE-D1-region`, `GE-D1-jacobi`, `GE-D1-sphere`), and frozen consumer `GE-S3-select` (`SelectPrimeMark.lean`).

- **Hypotheses and domain.** Assumes a closed connected smooth surface `M` (nonorientable allowed), `g : SmoothMetric B M`, `γ : ℕ → MarkedOrbit g`, `hg : ¬ NoConjugatePoints g` ($g \in \mathcal{C}$), and `he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)` (base-equidistributed sequence of closed geodesics with period-weighted cumulative averages over `Finset.range (n + 1)`).
- **Conclusion and consumer fit.** Concludes `∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point))`, asserting that some member `γ n` has conjugate points along its complete geodesic on $\mathbb{R}$. Directly supplies `GE-S3-select` (`SelectPrimeMark.lean`) together with `GE-T2.11` and `GE-L2.3`.

No defects found.

### GE-S3-cluster (`GrassmannianYangyang.admissibleClusters`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-S3-cluster-review.log` (0 elisions) against `blueprint/nodes/GE-S3-cluster.md`, source passages (`paper/sections/03-conjugate-points.tex:74-81, 347-356`), audited statement inputs (`GE-D1-sym`, `GE-D1-projected`, `GE-D1-admissible`, `GE-D1-normal`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`, `GE-D1-orbit`, `GE-D1-reverse`, `GE-D1-flow`), library definitions (`WeightedProbability.lean`, `Projected.lean`), and consumers `GE-C3.2` and `GE-S3-project` (`ProjectUnique.lean`).

- **Cumulative averages and cluster definition.** Uses `weightedProbability (Finset.range (n + 1)) (fun i ↦ (γ i).period) ... (fun i ↦ symmetrizedOrbit (reversal g) (γ i))`, matching both `ProjectedEquidistributed` (0-based `Finset.range (n + 1)` with period weights `(γ i).period > 0`) and consumer `GE-S3-project` (`ProjectUnique.lean:42-47`) verbatim, as well as `GE-S3-hit`. Defines `cluster ν` as `∃ k : ℕ → ℕ, StrictMono k ∧ Tendsto (fun n ↦ avg (k n)) atTop (𝓝 ν)` in the weak topology on `ProbabilityMeasure (UnitSphere g)`.
- **Both conclusions.** Under `he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)` on an arbitrary closed connected smooth surface `M`, concludes `(∃ ν : ProbabilityMeasure S, cluster ν) ∧ ∀ ν : ProbabilityMeasure S, cluster ν → ν ∈ admissible g`. Both existence of a cluster point and admissibility of every weak subsequential limit are stated cleanly.

No defects found.

### GE-S3-hit (`GrassmannianYangyang.conjugateHit`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-S3-hit-review.log` (0 elisions) against `blueprint/nodes/GE-S3-hit.md`, source passage (`paper/sections/03-conjugate-points.tex:74-80`), audited statement inputs (`GE-D1-orbit`, `GE-D2-index`, `GE-D1-sym`, `GE-D1-jacobi`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-reverse`), and consumer `GE-C3.2`.

- **Shared cluster definition and support condition.** Uses the exact same `avg` (period-weighted averages of `symmetrizedOrbit (reversal g) (γ i)` over `Finset.range (n + 1)`) and `cluster` (`StrictMono` weak subsequential limit) as `GE-S3-cluster`. Assumes `cluster μ` and `∃ z : S, z ∈ (μ : Measure S).support ∧ HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))` (closed support meeting the open, flow-invariant, reversal-stable conjugate-point locus in `UnitSphere g`, whose openness and invariance follow from proof input `GE-L2.3`).
- **Conclusion and consumer fit.** Concludes `∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point))`, matching `GE-C3.2` verbatim with no superfluous `ProjectedEquidistributed` or orientability hypothesis. (Minor non-blocking observation: `NormalIndex` / `GE-D2-index` is imported and listed in `statement_inputs` without appearing in the elaborated type; this is benign and passes `--review`.)

No defects found.

### GE-S3-cover (`GrassmannianYangyang.liftSupport`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/support-GE-S3-cover-review.log` (0 elisions) against `blueprint/nodes/GE-S3-cover.md`, source passage (`paper/sections/03-conjugate-points.tex:63-66`), audited statement inputs (`GE-D2-cover`, `GE-D1-admissible`, `GE-D2-index`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-jacobi`), library definitions (`OrientationCover.lean`, `TwoSheeted.lean`, `Lemma_2_2/Index.lean`), and consumer `GE-L3.1`.

- **Orientation cover normalization and lift.** Assumes a closed connected smooth surface `M`, `hn : ¬ TauCeti.Orientable 𝓘(ℝ, B) M`, and `h : μ ∈ admissible g`. Unpacks `a := orientationCover g` (audited `GE-D2-cover`), with pullback metric `k := a.2.2.1`, unit-sphere covering `p := a.2.2.2.1`, and equal-weight probability lift `a.2.2.2.2.2 μ` (`TwoSheeted.lift`, weight $1/2$ on each sheet, pushing forward to `μ` under `p` and preserving admissibility on `k` by `GE-L2.2`).
- **Conjugacy lifting and support descent.** Concludes both:
  1. `∀ z : UnitSphere k, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (p z))) → HasConjugatePoints k (fun t ↦ baseProjection k (geodesicFlow k t z))`, and
  2. `p '' (a.2.2.2.2.2 μ : Measure (UnitSphere k)).support ⊆ (μ : Measure S).support`.
  Both conjuncts match `GE-S3-cover.md` and `paper/sections/03-conjugate-points.tex:63-66` verbatim, using closed `Measure.support` on `UnitSphere k` and `UnitSphere g`. (Minor non-blocking observation: `NormalIndex` / `GE-D2-index` is imported and listed in `statement_inputs` without appearing in the elaborated type; benign and passes `--review`.)

No defects found.

## What was not checked

- Proofs, provider implementations, and axiom closures were not checked (scope is `statement` before the freeze; all five frozen targets currently hold `by sorry`).
- No full Lake build, `lake update`, `cache get`, or edits under `formalization/` were run.
- During incremental reporting from the active Dispatch `ctx_c12f887f4da6`, sending to `run:run_cef001381d97` was refused by the runtime (`dispatch_run_mismatch: Dispatch ctx_c12f887f4da6 belongs to Run run_539726ab26c3, not run_cef001381d97`), while incremental sends to `dispatch:ctx_6b3063b291d6` succeeded. Cross-Run copy delivery to `run:run_cef001381d97` is performed after settling the review Task.
