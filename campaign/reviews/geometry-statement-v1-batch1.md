# Independent statement review: geometry-statement-v1-batch1

- Reviewer identity: Dispatch `ctx_a7ed88c6ef20` (Orca Task `task_17eceb626e12`, session `orca_session_id:5253f686-bd08-40b9-bea8-1479d4b6b6cd`; `$ORCA_TERMINAL_HANDLE` = `structworker_0d466711-52ff-463e-9bbf-8bf3e3949233`, not a `term_` handle, so the Dispatch id is the registered reviewer id).
- Provenance: agent claude, model claude-opus-5-5, effort medium, role reviewer, stage statement. I authored nothing in the geometry package and made no proof contribution.
- Source lead: Task `task_2e3949f3de5f`, Dispatch `ctx_aa1c6a9af310`. Assigning lead Run `run:run_7fef509addb7`; independent copy to paper coordinator Run `run:run_cef001381d97`.
- Reviewed candidate: `a1a192b6e5f89388272d3e86ed3c8cb2a50399cc` on `formalize-thm11` (main checkout HEAD). `git diff a1a192b6e -- <the 12 files below>` is empty, so the working tree equals the candidate for every reviewed file. The upstream `../formalization` definitions are unchanged from the pinned `836d63c` (`git diff --stat 836d63c HEAD` on the cited upstream directories is empty and `git status` shows no local edits there).
- Scope: statement only. No proof verdict.

## Candidate blob hashes

Pasted from `campaign_ops.py receipt-hashes --commit a1a192b6e5f89388272d3e86ed3c8cb2a50399cc ...`:

```
sha256 c44d77b2b4a68894d8d3e5dc1e518c4ea0d31bb1c8d1a197c98d4a2c7ce057aa  blueprint/nodes/GE-D1-angle.md
sha256 f1c9effa95764b8fa955c346838f8eea10aafa1e5562ba93b7a1298a2b914c6a  blueprint/nodes/GE-D1-area.md
sha256 8732ab030181232435932a86af96b06754c8eed8a647839a7519d4318e7e9dda  blueprint/nodes/GE-D1-curve.md
sha256 3ec5546af02fff4770fa4b3557ecd847f8814b87b6e39e11621b4f07da418191  blueprint/nodes/GE-D1-jacobi.md
sha256 27d2c6103bb6ba4e0067f10585cbe8e24aac9c6f4bb4ec2c3dd8437f61eab5b9  blueprint/nodes/GE-D1-orbitLaw.md
sha256 d62698b6fdb7f95cd4dc6e0a04c271a688bf94ac85baf81f55d36c95c3e5b07d  blueprint/nodes/GE-D2-normalize.md
sha256 bb72bc7f563dac5e467542e14876d88742ad1cbb73e831bd4b2a2a681eaf0e55  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/AngularLaw.lean
sha256 ba447241c2e06d06fc40fccce0df2448cd3bbe4474c09f734258f1a24d819ba1  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean
sha256 5d86bd59ebb5ab8b827157b243bd236b50d3b675f0aa342a8ed59e08c9ca786d  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ClosedGeodesic.lean
sha256 fce1e1d40fea3f36d52e6c6b243dbd242c2e58162a8ffe06c77ecc648adfe32d  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/HasConjugatePoints.lean
sha256 d9c77f40016702c2fb51f7c6f6ff565744c0d1ee7b63da7565509f6f9a44e885  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NormalizeVector.lean
sha256 b1995dbdd81d8ef847ae6731cdd5fcfec0af8174a51b0d8806043941ab6aa616  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/OrbitProbability.lean
sha256 f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
```

## Commands run

From the formalization_Yangyang directory, using the existing compiled modules (no `lake build`, `lake update` or cache fetch):

- `python3 .../blueprint/check_blueprint.py --root ../blueprint --no-build --review <ID>` for each of the six targets. Every run exited 0 and printed `[statement checked]`, a complete statement with no `⋯`, the definition body, and "1 consumer-use block(s) elaborate downstream". Logs: `formalization_Yangyang/.lake/logs/review-batch1-<ID>.log`.
- A supplementary instance check, `lake env lean` on a scratch file containing only `set_option pp.explicit true` and `#check`/`#print` of `GrassmannianYangyang.angularLaw`, `orbitProbability`, `HasConjugatePoints` and `IsClosedGeodesic`. Both runs exited 0. Logs: `.lake/logs/review-batch1-explicit.log` and `.lake/logs/review-batch1-explicit2.log`. In these `pp.explicit` prints `⋯` appears only for Prop-valued instance or proof arguments, such as `IsManifold` smoothness proofs and the `IsContMDiffRiemannianBundle` proof. They are not used as print records, and no verdict depends on them alone; I used them only to identify instance terms that the default `--review` printer hides.

The upstream definitions I read in full: `GrassmannianEquidistribution.SmoothMetric.angular` (Paper/Definitions/Measures/Liouville.lean), `UnitTangent.framedDirection`, `UnitTangent.framedLaw`, `UnitTangent.framedLaw_eq`, `UnitTangent.frameAtPoint`, `UnitTangent.angularLaw` (Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean), `angularVector` (Analysis/Fourier/Angular/CircleMeasure.lean), `SmoothMetric.area`, `SmoothMetric.sphereMeasurable` (Paper/Definitions/Measures/Borel.lean), `TauCeti.riemannianVolume` (TauCeti VolumeDensity/Volume.lean), `TauCeti.Manifold.IsGeodesicCurveOn`, `TauCeti.Manifold.curveVelocity`, `TauCeti.Manifold.curveVelocityWithin`, `TauCeti.Manifold.IsJacobiFieldOn`, `TauCeti.Manifold.IsConjugateOn`, `GrassmannianEquidistribution.HasConjugatePoints`, `GrassmannianEquidistribution.orbitProbability`, `GrassmannianEquidistribution.integral_orbitProbability` (Paper/Definitions/Measures/Orbital.lean), `Flow.PeriodicTrajectory` (TauCeti Dynamics/Flow/ClosedOrbit.lean), `SmoothMetric.normalizeVector`, `SmoothMetric.normalizeVector_unit` and `SmoothMetric.radialMap` (Paper/Definitions/Geometry/Radial.lean), and the frozen inputs `GrassmannianYangyang.SmoothMetric`, `UnitSphere`, `MarkedOrbit` and `geodesicFlow`.

Name check of this report: `check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/geometry-statement-v1-batch1.md` printed `OK check-names: 1 file(s), 55 distinct name(s), 55 found in sources, 0 by Lean probe, 0 unresolved` (exit 0). No other report or packet is cited as evidence.

## Findings by target

### GE-D1-angle: `GrassmannianYangyang.angularLaw`: PASS

- Source (overleaf 01-introduction.tex:15-18): "If $v_\theta$ is the unit vector of angle $\theta$ in a local orthonormal frame, then $d\LiouvilleProb{g}=\frac{dA_g}{A_g}\,\frac{d\theta}{2\pi}$."
- Elaborated type: `C(M, ProbabilityMeasure (UnitSphere g))` under `[Fact (finrank ℝ B = 2)]`, `T2Space M` and `SecondCountableTopology M`. The explicit print shows the measurable structure on `UnitSphere g` is `SmoothMetric.sphereMeasurable g`, which is `borel g.Sphere`, so the measure is Borel, as the Conventions require.
- Body: `g.angular` = `⟨UnitTangent.angularLaw, continuous_angularLaw⟩` with the bundle metric `⟨g.toRiemannianMetric⟩`. `angularLaw x` = `framedLaw ⟨x, frameAtPoint x⟩`, the pushforward of normalised Haar on `AddCircle (2π)` under θ ↦ (x, e(toCircle θ)). Here e is an orthonormal frame ℂ ≃ₗᵢ T_xM and `toCircle θ` = exp(iθ). This is exactly the law of v_θ under dθ/2π.
- Frame independence: `framedLaw_eq` holds for any two frames at the same point, through `exists_angular_reparametrization` covering all of O(2), reflections included. This matches "A reflected or rotated frame has the same law". A pointwise frame in place of a local one is harmless because the law depends only on the point.
- Continuity in x is part of the type, as the consumers need.
- No issue.

### GE-D1-area: `GrassmannianYangyang.area`: PASS

- Source (01-introduction.tex:9-10): "let $dA_g$ be area measure and $A_g=\Area_g(M)$."
- Elaborated type: `FiniteMeasure M` under `[CompactSpace M] [MeasurableSpace M] [BorelSpace M]`.
- Body: `g.area` = `⟨riemannianVolume I M, inferInstance⟩` with the bundle metric g. `TauCeti.riemannianVolume` is documented as "the unique measure whose restriction to the source of each preferred chart is ... coordinate Lebesgue measure weighted by the square root of the metric Gram determinant". That is the orientation-free Riemannian density measure, so its total mass (`FiniteMeasure.mass`) is A_g.
- Finiteness uses compactness, which is available for the closed surface.
- No issue.

### GE-D1-curve: `GrassmannianYangyang.IsClosedGeodesic`: PASS

- Source (01-introduction.tex:25-43): "nonconstant closed $g$-geodesics", with lengths "counting each traversal", "parametrized by $g$-arclength".
- Elaborated body: `0 < ℓ ∧ Function.Periodic c ℓ ∧ IsGeodesicCurveOn 𝓘(ℝ,B) c Set.univ ∧ ∀ t, ‖curveVelocity 𝓘(ℝ,B) c t‖ = 1`.
- Geodesic equation: `IsGeodesicCurveOn` on `univ` requires `UniqueDiffOn`, C² regularity and zero Levi-Civita covariant acceleration, all for the bundle metric g.
- Norm (an operation whose meaning could differ on some inputs): the explicit print shows the norm instance is the norm projection (Mathlib NormedAddCommGroup.toNorm) of the Riemannian-bundle normed-group instance (printed as Bundle.instNormedAddCommGroupOfRiemannianBundleOfIsTopologicalAddGroupOfContinuousConstSMulReal) built on RiemannianBundle.mk applied to g.toRiemannianMetric. It is therefore the g-norm, not the model-space norm of B. Unit speed is g-arclength.
- `curveVelocity` takes Mathlib's junk value 0 where c is not differentiable. The geodesic clause forces C², so the junk value does not arise.
- Unit speed implies nonconstant. Allowing a non-least period matches "counting each traversal".
- No issue.

### GE-D1-jacobi: `GrassmannianYangyang.HasConjugatePoints`: PASS

- Source (02-preliminaries.tex:66-73): "It has conjugate points if it admits a nonzero Jacobi field vanishing at two distinct times. Neither time is required to be zero."
- Elaborated body: `GrassmannianEquidistribution.HasConjugatePoints 𝓘(ℝ,B) γ` with `RiemannianBundle.mk (g.toRiemannianMetric)`. This unfolds to `∃ a b, IsConjugateOn I γ univ a b`, and `IsConjugateOn I γ univ a b` is `a ∈ univ ∧ b ∈ univ ∧ a ≠ b ∧ ∃ V, IsJacobiFieldOn I γ V univ ∧ V a = 0 ∧ V b = 0 ∧ ∃ t ∈ univ, V t ≠ 0`. That is distinct unprescribed times on the full line, a nonzero field, and vanishing at both times.
- The `IsContMDiffRiemannianBundle` instance argument is a Prop, shown as `⋯` in the explicit print. It is derived from g as a `ContMDiffRiemannianMetric`, so it cannot change the meaning.
- `IsJacobiFieldOn` requires γ to be a geodesic on `univ`, a C² lift, and D²J + R(J,γ')γ' = 0 with R(X,Y)Z = [∇_X,∇_Y]Z − ∇_[X,Y]Z. That is Lee's convention and the standard Jacobi equation. In dimension 2 its normal component gives j'' + K_g j = 0, as in 02-preliminaries.tex:78-80.
- For a non-geodesic γ the predicate is false. This is harmless, since the source applies it only to geodesics γ_{x,v}; the node and the consumer example use `g.base (g.flow t z)`.
- No issue.

### GE-D1-orbitLaw: `GrassmannianYangyang.orbitProbability`: PASS

- Source (01-introduction.tex:104-111) defines the symmetrised measure ν_γ(φ) = ½∫_0^ℓ (φ(γ,γ̇) + φ(γ,−γ̇)) ds and η_γ = ℓ⁻¹ν_γ.
- The node is the oriented summand, s ↦ (γ(s), γ̇(s)) averaged over [0,ℓ]. Its Statement says exactly that: "Push Haar probability on the real parameter circle of length ℓ forward under the periodic trajectory".
- Elaborated type: `{g} → MarkedOrbit g → ProbabilityMeasure (UnitSphere g)`, with `sphereMeasurable` (Borel) on the target.
- Body: `(haarAddCircle (T := γ.period)).toProbabilityMeasure.map γ.circleMap`. `Flow.PeriodicTrajectory` carries `period_pos`, `apply_period` and nonstationarity. `integral_orbitProbability` (used in the consumer block) gives ∫F d(orbitProbability γ) = (∫_0^{γ.period} F(φ_t γ.point) dt)/γ.period. On the unit bundle φ_t is unit-speed, so this is ℓ⁻¹∫_0^ℓ φ(γ(s),γ̇(s)) ds.
- Over a non-least marked period, every traversal is included with equal weight, as the Statement says.
- Non-blocking note: the source tag eq:orbital names the symmetrised η_γ, not this oriented law. The node title and Statement are explicit that it is the oriented component, so this is a labelling remark, not a mismatch.

### GE-D2-normalize: `GrassmannianYangyang.normalizeVector`: PASS

- Source (02-preliminaries.tex:18-21): "identify the unit bundle $S_{g_*}M$ ... with $S_gM$ by radial rescaling $(x,v)\mapsto(x,v/|v|_g)$."
- Elaborated type: `SmoothMetric B M → TangentBundle 𝓘(ℝ,B) M → TangentBundle 𝓘(ℝ,B) M`, where the first argument h is the destination metric.
- Body: `⟨z.proj, (Real.sqrt (h.inner z.proj z.snd z.snd))⁻¹ • z.snd⟩`. It keeps the footpoint and divides by the h-norm.
- Operations whose Lean meaning differs on some inputs: `Real.sqrt` is applied to a nonnegative value (h is positive definite), and real `⁻¹` sends 0 to 0, so the zero vector maps to itself. The Statement and Lean correspondence disclose this junk value. The consumers (`radialMap`) apply it only to unit vectors of the source metric, which are nonzero.
- `normalizeVector_unit` confirms the image has h-norm 1 when the vector is nonzero.
- No issue.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-D1-angle | PASS |
| GE-D1-area | PASS |
| GE-D1-curve | PASS |
| GE-D1-jacobi | PASS |
| GE-D1-orbitLaw | PASS (non-blocking labelling note above) |
| GE-D2-normalize | PASS |

## Not checked

- No proofs, and no proof status or axiom closure (`--lean`, `--deep`).
- I did not re-run compile or lint; the Task reports both passed. The `--review` runs re-elaborated the consumer-use blocks.
- I did not audit the internal correctness of the Tau Ceti and upstream lemmas I cite (`framedLaw_eq`, `integral_orbitProbability`, `riemannianVolume`'s characterisation); I judged them from their statements and doc strings.
- I did not compare against `paper/main.pdf` beyond the overleaf sources named in the node tags.
- The `pp.explicit` records were not validated with `--check-print`, since they are supplementary and no verdict rests on them alone.
