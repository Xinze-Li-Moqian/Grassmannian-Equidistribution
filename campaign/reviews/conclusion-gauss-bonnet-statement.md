# Statement review: GE-S6-GB (external Gauss–Bonnet)

**Verdict: GE-S6-GB PASS** (scope `statement`, before the freeze, 2026-12-13).

## Reviewer and provenance

- Reviewer identity: Dispatch `ctx_e3df3afe28c6`, Task `task_4c9a5baaeb40`, Orca session `0eea3ec9-60e6-4654-8735-6565108f4374`. The terminal handle env value is `structworker_3eeee0b7-16b7-4745-90f3-02d4ea5e5110`, which is not a `term_` handle, so the Dispatch id is used in the verdict line.
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage statement.
- Independence: I authored nothing in package conclusion and made no proof contribution.
- Source lead Task `task_fe941e125b86` and Dispatch `ctx_58bf1285d338`; lead Run `run_e20c634ce13c`; paper coordinator Run `run:run_cef001381d97`.

## Reviewed artifacts

Candidate commit `09e95bfd6e1daddf45cc550a478e9e9dcf26bf70` ("Prepare the cited Gauss–Bonnet statement"). It is contained in main HEAD `a81ed563ce26157b89f6d90df45cd58bfac2bfbc`. `git diff 09e95bfd6e1d HEAD` is empty for the Lean module, the node and `Frozen/Geometry/`. The working tree is also unchanged for these paths.

Output of `campaign_ops.py receipt-hashes --commit 09e95bfd6e1daddf45cc550a478e9e9dcf26bf70 …`:

```
sha256 7ce186d59b76e2c3ddee23454d0f3c494ebbc8370092a0a96b7f4706e8bcd1fd  blueprint/nodes/GE-S6-GB.md
sha256 5403f24bf855650489e01ad5015088c6e470284106f7200dfbf8466cfcef2506  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GaussBonnet.lean
sha256 ba447241c2e06d06fc40fccce0df2448cd3bbe4474c09f734258f1a24d819ba1  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean
sha256 72166e0b1ccac3fda79ec47f81f2dbc1e036c45d1b455114774ef053093502c2  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SurfaceEuler.lean
sha256 5abc75f76275e1716ffe7287aca9d9fdd9dd459c135133558647ae81ab2d5ec5  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean
```

- Cited source: Claire Burrin, *Spectral theory of hyperbolic surfaces*, ETH Spring 2021. I downloaded it from `https://user.math.uzh.ch/burrin/download/spectral.pdf`. Its `shasum -a 256` is `df67fa9ff240385e832440847b021e16254867ea85cac49da106ef063555c49a`, which equals the hash recorded in the node. I extracted the text of pp. 9–13 with Ghostscript `txtwrite`.
- TauCeti package checkout: `c7c4564a2d2b8569c6b0b754ab2de02515355909`, read only.

## Elaborated statement

The following was run from `formalization_Yangyang/`:

`python3 …/check_blueprint.py --root ../blueprint --no-build --review GE-S6-GB`

- Exit 0, header `[statement checked]`, zero `⋯`, no printer failure or fallback marker.
- Log: `formalization_Yangyang/.lake/logs/review-GE-S6-GB-ctx_e3df3afe28c6.log` (sha256 `a89b890e59b93bd5438278315ff4fb9f416a8ffca0f067aa74384f0205063f8a`).
- The existing single-module olean was used. There was no build, no dependency refresh and no cache fetch.

```
∀ {B : Type u} [inst : NormedAddCommGroup.{u} B] [inst_1 : InnerProductSpace.{0, u} ℝ B]
  [inst_2 : FiniteDimensional.{0, u} ℝ B] [Fact (Eq.{1} (Module.finrank.{0, u} ℝ B) (2 : ℕ))] {M : Type v}
  [inst_4 : TopologicalSpace.{v} M] [inst_5 : ChartedSpace.{u, v} B M]
  [inst_6 : IsManifold.{0, u, u, v} (modelWithCornersSelf.{0, u} ℝ B) (↑Top.top.{0} : WithTop.{0} ℕ∞) M]
  [inst_7 : CompactSpace.{v} M] [inst_8 : T2Space.{v} M] [SecondCountableTopology.{v} M]
  [inst_10 : MeasurableSpace.{v} M] [inst_11 : BorelSpace.{v} M] [ConnectedSpace.{v} M]
  (g : GrassmannianYangyang.SmoothMetric.{u, v} B M),
  Eq.{1}
    (∫ (x : M),
      HDiv.hDiv.{0, 0, 0} (Bundle.ContMDiffRiemannianMetric.scalarCurvature.{u, u, v} g x)
        (2 : ℝ) ∂(↑(GrassmannianYangyang.area.{u, v} g) : MeasureTheory.Measure.{v} M))
    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (2 : ℝ) Real.pi) (↑(GrassmannianYangyang.surfaceEuler.{u, v} B M) : ℝ))
```

The checker flagged one operation: `divByZero: x / 0 = 0`. It is harmless here because the divisor is the literal `(2 : ℝ)`.

## Source (quoted from the PDF bytes)

- **Definition 11 (p. 9):** "A topological n-dimensional manifold is a second countable connected Hausdorff space M for which each point p ∈ M has an open neighborhood U ⊂ M that is homeomorphic to an open subset V ⊂ R^n."
- **Definition 14 (p. 10):** "A smooth n-dimensional manifold is a topological n-dimensional manifold M where each point has an open neighborhood that is homeomorphic to an open subset of R^n equipped with a maximal smooth atlas."
- **The paragraph after Definition 14:** it says that the earlier embedded Definition 3 "rules out, for example, the Klein bottle, which is smooth but can not be embedded in R^3 without self-intersections". So the abstract definition is meant to include the Klein bottle.
- **Definition 15 (p. 10):** a Riemannian metric is a family of inner products g_p that "vary differentiably in p".
- **Theorem 6 (Gauss–Bonnet), §1.5, p. 11:** "Let M be a compact Riemannian surface. Then ∫_M K dA = 2πχ(M), where χ(M) is the Euler characteristic of M."
- **Theorem 7, same page:** "Each compact orientable topological surface is homeomorphic to either the sphere, the torus or a connected sum Σ_g (with g ≥ 2) of tori." This is explicitly orientable, while Theorem 6 is not.
- **Example 16, p. 11:** H with ds² = y⁻²(dx²+dy²) "has constant Gaussian curvature K = −1".

## Finding-by-finding comparison

1. **Dimension and manifold class.** `B` is a real inner-product space with `finrank ℝ B = 2`. The model is `modelWithCornersSelf ℝ B`, so the manifold has no boundary, and it is `IsManifold … ⊤`, i.e. C^∞. This matches a smooth surface in Definitions 11 and 14, which have no boundary.
2. **Topological hypotheses.** The statement has `CompactSpace`, `T2Space`, `SecondCountableTopology` and `ConnectedSpace`. These are exactly Burrin's Definition 11 plus "compact" from Theorem 6. `ConnectedSpace` also gives nonemptiness, which Definition 11 has implicitly. Nothing is added beyond the source.
3. **Orientation.** The Lean statement has no orientation hypothesis. Theorem 6 has none either; Definitions 11 and 14 do not require one; and Theorem 7 on the same page carries the qualifier explicitly. Burrin therefore states Theorem 6 for nonorientable surfaces too. The orientation-free scope is faithful and is not stronger than the source.
4. **Metric.** `g : SmoothMetric B M` is the accepted GE-D1-metric: a smooth positive-definite Riemannian metric, which the print shows coerced to `Bundle.ContMDiffRiemannianMetric`. Burrin only asks that it "vary differentiably". A smooth metric is a special case, so the Lean hypothesis is at least as strong as the source's and the conclusion is no stronger.
5. **Curvature: K = scalar curvature / 2.** TauCeti defines the following:
   - `ContMDiffRiemannianMetric.scalarCurvature g x` is the scalar curvature of the Levi-Civita connection of `g` (`Curvature/Scalar/Basic.lean:253`).
   - Scalar curvature is the metric trace of `ricciTensor` (line 67).
   - `Ric(u,v) = trace (w ↦ R(w,u)v)` (`Curvature/Ricci.lean:77-82`).
   - `R(X,Y)σ = ∇_X∇_Yσ − ∇_Y∇_Xσ − ∇_[X,Y]σ` (`Curvature/Basic.lean:93-97`).

   These are the standard conventions. For the unit sphere, R(w,u)v = ⟨u,v⟩w − ⟨w,v⟩u, which gives Ric = (n−1)g and scalar curvature n(n−1) = 2 in dimension 2. So scalar/2 = +K with the correct sign; in particular it is −1 on Example 16's H. The convention matches GE-S6-Hopf, whose frozen module integrates the same `g.scalarCurvature x / 2` against `area g`.
6. **Area.** `area g` is GE-D1-area. It is `FiniteMeasure` built from `riemannianVolume I M` for the metric `g` (`formalization/…/Measures/Borel.lean:66-70`, "Unnormalized Riemannian area"), and it is coerced to `Measure M`. Being a Riemannian density, it needs no orientation, and it is not normalized. This matches Burrin's dA.
7. **Integral.** This is a Bochner integral of a real function. The integrand is continuous because `g` is smooth, and the measure is finite on a compact space. So the integrand is integrable and the junk value 0 does not arise.
8. **Euler characteristic.** `surfaceEuler B M : ℤ` is the accepted GE-D4-chi: `TauCeti.eulerChar` of the finite CW structure derived from the manifold, with no triangulation hypothesis. It is cast to ℝ by `Int.cast`, shown as `↑… : ℝ`. This matches Burrin's χ = V − E + F.
9. **Right-hand side.** `2 * Real.pi * χ` equals 2πχ(M).
10. **Node text.** The Statement and Conventions sections of the node say exactly the above. They give the quote, the orientation-free scope, K = scalar/2, unnormalized area and the integer χ mapped into ℝ. The node lists the normalization as a project identification, which is correct. The Statement inputs (GE-D4-chi, GE-D1-area, GE-D1-metric) are the declarations that appear in the print.

I found no defect: no missing hypothesis, no conclusion stronger than the source, and every convention change is stated and correct.

## What I did not check

- No proof verdict; the target is an external stub.
- No fingerprint: none is recorded yet, and this review is before the freeze.
- I did not judge the internal correctness of the accepted inputs GE-D1-area, GE-D1-metric and GE-D4-chi beyond reading their definitions. I did not check whether `TauCeti.eulerChar` is independent of the CW structure.
- No build. The review print came from the existing olean with `--no-build`. That olean is dated after the module source, and the source is identical to the candidate blob.
- I relied on the accepted standard fact that Gauss–Bonnet holds for closed nonorientable surfaces. Burrin states Theorem 6 without proof ("compact Riemannian surface"), so its scope comes from her definitions, as compared above.
- No check-names was needed for cited evidence, because the node cites no report or packet. The check-names result for this report is recorded in the deliveries.
