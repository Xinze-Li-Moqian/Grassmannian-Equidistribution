# Geometric Lemma 3.3

The geometric statement is [proved in Lean](GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean#L38).
See the [complete type](#complete-type), [subject counts](#changes-relative-to-the-phase-1-checkpoint),
[proof dependencies](#tau-ceti-applications) and [verification](#verification).
Sections 2A through 2C describe the intermediate states at their respective
checkpoints. The final assembly in 2D discharges their remaining obligations.

This record concerns only `lem:analytic`. The starting sources are archived
in [phase2-input.zip](checkpoints/phase2-input.zip). The historical Phase 1
record is [VERIFICATION.md](VERIFICATION.md). A stage archive contains the
project sources, the same Lake pins, checks and logs under `verification/`,
and a SHA-256 manifest. Extract in a new directory and verify the manifest
before building. Move the extracted verification folder outside the project
before running the source inventory on the 2A archive, which includes a
standalone type-check driver. Dependencies and compilation products are excluded.

## 2A · Analytic oriented frames and curvature

The six preliminary surface files compiled in a fresh source copy, with
each module named explicitly because the old root did not import them.
The initial full-type printout covers 22 public declarations. The audit of
their local import closure found 88 compiled constants, all within the
three-axiom policy. All six files were retained verbatim at checkpoint 2A. `Surface.Intrinsic` adds
the positive quarter turn and basis-independent sectional-curvature check.
The local section of [the index](INFRASTRUCTURE.md#oriented-surface-geometry)
explains the signs. In particular the proof uses the negative exterior
derivative identity for the Levi-Civita connection form, never an assumed
curvature bracket. The horizontal equivalence computes both the projected
velocity and parallel transport of the direction.

The full build, public type checks, `lake test`, `lake lean Infrastructure.lean`
and all-declaration audit passed at 84 modules, 359 source declarations
and 868 compiled constants. The checkpoint is
[phase2a.zip](checkpoints/phase2a.zip). The next required result is to
construct the chart curves of the unit geodesic flow on common open
intervals and prove compatibility on overlaps. Distributional chart
readings and the geometric wave front statement are still pending here.

### Six preliminary modules

The final import cleanup changes only import lines in this group.
In addition to the 22 public declarations, `Horizontal` contains the
private algebraic lemma `lift_components`. The full types are in the
final archive under `verification/2D-six.log` and `2D-private.log`.

| Module | Mathematical check |
| --- | --- |
| [Oriented](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Oriented.lean) | An orthonormal frame has signed area of absolute value one. A single permutation fixes the sign at the centre and continuity fixes it on a smaller neighbourhood. Taking regularity $\omega$ gives an analytic frame. |
| [Connection](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Connection.lean) | The form is $\omega(w)=\langle\nabla_w a,b\rangle$. Metric compatibility gives both columns. Zero torsion yields $[a,b]=-pa-qb$. The exterior derivative on this noncommuting pair gives $a(q)-b(p)+p^2+q^2=-K$. |
| [Coordinates](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Coordinates.lean) | `directional_pullback` uses the inverse of the differential. `surfaceFrameAt` proves the coordinate structure equations for the pulled-back fields. `continuous_gauss_along` only needs a continuous curve. |
| [Analytic](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Analytic.lean) | The connection coefficients and the lifted fields are analytic wherever the base inverse chart is analytic with invertible derivative. The final proof uses `analytic_fields` for the preferred frame at every marked point. |
| [Direction](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Direction.lean) | Positive angle differentiates to the positive unit normal. Along a curve the covariant angular rate adds the connection form to the angular derivative. |
| [Horizontal](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Horizontal.lean) | `horizontal_iff` characterizes the derivative of a lifted curve by its projection and parallel direction. `normalField_iff` specializes to the horizontal normal. `geodesicField_iff` treats the full ODE on an open time set, including the velocity and unit speed. |

## 2B · Unit tangent bundle

[UnitTangent](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean)
applies Tau Ceti's global flow to the complete geodesic spray and restricts
it by conservation of speed. [Polar](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Polar.lean),
[AngularFrame](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularFrame.lean),
[Ambient](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Ambient.lean)
and [AngularChart](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularChart.lean)
construct the oriented angular atlas and its real analytic manifold structure.
The topology is the sphere subspace topology on the tangent bundle. The
orientation identifies common angular increments, including their sign.

[Canonical](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Canonical.lean)
computes the chart representatives of the two intrinsic generators and
their Lie bracket. [Orbit](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Orbit.lean)
produces all geometric data simultaneously, including analytic transitions,
the inverse differential identities and the exact time-zero representative.
These claims need no distribution. For the actual `MotionAtlas` the next
obligation is equality of germs of pulled-back chart readings of a single
distribution. The atlas includes distributional data, so it is assembled
only after that step.

[phase2b.zip](checkpoints/phase2b.zip) includes full checks of 124 new public
declarations relative to Phase 1. The `orbit_motions` dependency closure
reaches 28 local modules, including the analytic frames, geodesic ODE
and time-dependent coordinate changes. The TSV closure report follows
generated helpers and local declarations, recording Tau Ceti references
at the library boundary. Build, tests, infrastructure and axiom checks
passed at 102 modules, 460 source declarations and 1,210 compiled constants.
The two new regression examples instantiate the geometry with the
Euclidean two-plane as chart model and no flatness assumption.


## 2C · Test densities, angular modes and the analytic wave front set

[The index](INFRASTRUCTURE.md#scalar-distributions-and-intrinsic-covectors)
details the geometric constructions. The object is a single continuous
functional on global test densities. The chart restrictions and their
compatibility are derived. The weak equation acts on the Lie derivative of
test densities, whose existence and uniqueness follow by local integration
by parts, partition of unity and separation by smooth sections. The wave
front set is a subset of the actual cotangent bundle. The change of coordinates
proof uses the full target of any chart in the maximal real analytic atlas.

`Surface.PositiveAngularSpectrum` quantifies over oriented analytic frame
charts, each with an open semicircle branch. Its local bound is uniform
over all positive modes for each compact subset of the open base chart.
The product volume is $dx\,d\theta$. There is no normalized probability
in this definition. A change of frame preserves the local bounds. The
negative sign in the phase of the Fourier transform is unchanged.

[phase2c.zip](checkpoints/phase2c.zip) contains the build, test, infrastructure,
type and axiom results at 116 modules, 547 source declarations and 1,484
compiled constants. The regression check at an arbitrary unit vector
derives both local transport and the expansion from the two hypotheses
on the distribution. The closure of `geodesic_transport` includes 91
public declarations and that of `mem_iff_inChart` includes 81. All 207
new public declarations relative to Phase 1 have individual type and
axiom checks. The remaining step here is to combine the orbit charts
and the weak equation and transfer both conclusions to the manifold.

## 2D · Geometric theorem

**Proved in Lean, 2026-12-13 UTC.** The statement
[`GrassmannianEquidistribution.lemma33`](GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean#L38)
has both conclusions of `lem:analytic`. The [assembly](GrassmannianEquidistribution/Paper/ConjugatePoints/GeometricAtlas.lean)
constructs the hypotheses of `MotionAtlas.analytic_waveFront`.
There is no outstanding geometric or microlocal premise for Lemma 3.3.
The proof does not construct a distribution from an admissible probability,
derive a negative test from conjugate points or continue analyticity away
from the given neighbourhood. These are separate questions in the paper.

### Complete type

The following is the ordinary Lean output of `#check @lemma33` with
`GrassmannianEquidistribution`, `Surface` and `Bundle` open.
The final archive contains a second printout with `pp.explicit` and
the definitions of the predicates in `verification/2D-contract.log`.
Lean suppresses proof terms in that printout. To check the stored type
independently of the printer, `verification/2D-binders.lean.txt` walks
the outer binders and lists all local project constants in the type,
including those in proof and instance arguments. Its log shows two type
parameters, twelve instances on the model and the surface, and four
explicit arguments, namely the orientation, the distribution, weak
transport and the positive spectrum. The identification `e` is defined
locally. The unit bundle instances are **constructed** by
`AngularFrame.chartedSpace o e`, `AngularFrame.isManifold o e` and
`UnitTangent.compactSpace 𝓘(ℝ, B) M`.

```lean
@lemma33 : ∀ {B : Type u_1} [inst : NormedAddCommGroup B] [inst_1 : InnerProductSpace ℝ B]
  [inst_2 : FiniteDimensional ℝ B] [inst_3 : MeasurableSpace B] [inst_4 : BorelSpace B] {M : Type u_2}
  [inst_5 : TopologicalSpace M] [inst_6 : ChartedSpace B M] [inst_7 : T2Space M] [inst_8 : CompactSpace M]
  [inst_9 : IsManifold 𝓘(ℝ, B) ω M] [inst_10 : RiemannianBundle fun x => TangentSpace 𝓘(ℝ, B) x]
  [inst_11 : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B fun x => TangentSpace 𝓘(ℝ, B) x]
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)),
  have e := (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm;
  ∀ (u : ScalarDistribution (WithLp 2 (B × ℝ)) (UnitTangent 𝓘(ℝ, B) M)),
    u.SolvesTransport (geodesicVector o e) →
      PositiveAngularSpectrum o e u →
        u.analyticWaveFrontSet ⊆ {q | q.snd (geodesicVector o e q.proj) = 0 ∧ 0 < q.snd (verticalVector o e q.proj)} ∧
          ∀ (z : UnitTangent 𝓘(ℝ, B) M),
            (∃ b,
                ContDiff ℝ ∞ b ∧
                  HasCompactSupport b ∧
                    ∫ (t : ℝ),
                        deriv b t ^ 2 -
                          gaussianCurvature 𝓘(ℝ, B) (↑((UnitTangent.flow 𝓘(ℝ, B) M).toFun t z)).proj * b t ^ 2 <
                      0) →
              u.HasAnalyticRepresentative z
```

`B` is the real Euclidean chart model with its Borel structure.
`OrientationLift.card_eq` gives rank two. Charts use the identity model
with corners, so the base has no boundary. The metric is the analytic
inner product on the tangent bundle. At the pinned revisions,
[the metric class](https://github.com/leanprover-community/mathlib4/blob/a7bad5ae42e320dcf36ebf887120108d5239c727/Mathlib/Geometry/Manifold/VectorBundle/Riemannian.lean#L68)
specifies the regularity of the fiber inner product and
[the orientation lift](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Orientation/Lift.lean#L53)
specifies rank and signs on chart sources. The unit bundle is the norm-one
subtype in the actual tangent bundle. Its model is the Hilbert product
of the base model with the real line. The choice of this product does
not impose a product metric on the surface. A covector on the unit bundle
is a continuous linear functional on its tangent space. The inner-product
identification is only used for the chart frequency. Strict positivity
excludes the zero covector, also checked by `covector_ne_zero`.

The [call in Checks.lean](Checks.lean#L513) expands both distributional
assumptions and the regularity conclusion, with an arbitrary surface
modelled on `EuclideanSpace ℝ (Fin 2)`. In the proof the only variable
hypotheses on the distribution are `SolvesTransport` and
`PositiveAngularSpectrum`. These hypotheses and conclusions have the following meaning.

* [`DualDensityTest`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/VectorBundle/Section/Distribution.lean#L758)
  for the trivial real line uses the test topology on smooth compactly
  supported sections of its density-valued dual. The distribution takes
  complex values, acts real-linearly on these tests and uses complex-linear
  extension for the Fourier series.
* `IsDensityDerivative` is specified by pairing with arbitrary smooth
  functions. Existence and uniqueness for this actual geodesic generator
  are proved by `geodesic_density_derivative`. The coordinate Lie derivative
  differentiates the product of the test with each coefficient of the
  vector field. Its sign is that of the negative transpose of $X$.
* Each oriented analytic frame on an open base subchart with a real
  branch centre supplies an angular chart on an open semicircle. This
  family covers the unit bundle and is contained in the charts allowed
  by the paper. The test concerns convergence of ordinary partial sums,
  with term $a_{k+1}(x)e^{i(k+1)\theta}$ for $k$ starting at zero.
  The uniform essential bound may depend on the compact base subset.
  Relative to checkpoint 2C, `LocallyBoundedModes.hasSum_iff_partialSums`
  now proves the passage to unordered sums on tests. It truncates **only**
  on the projection of the current test support. Thus neither global
  boundedness nor unconditional convergence is requested from the caller.
* The joint flow, motion rectangles, overlap identities, structure equations,
  analytic time maps, invariance and Jacobi evolution are derived. The
  index coefficient is half the scalar curvature on the projected velocity
  lift in the original flow time. The [curvature identity](GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Intrinsic.lean)
  identifies it with sectional curvature on every tangent basis. The test
  may have support anywhere in $\mathbb R$.
* The intrinsic analytic wave front set uses the Fourier sequence definition
  of Phase 1. Its coordinate criterion is equivalent in all maximal analytic
  charts by `ScalarDistribution.mem_iff_inChart`. The definition of a
  representative specifies equality on all global densities supported
  in the neighbourhood, with a continuous extension of the representing
  function obtained by a cutoff. No equivalence with a second definition
  using the FBI transform is needed or claimed.

### Changes relative to the Phase 1 checkpoint

These are counts of named source declarations, including private lemmas.
A theorem column counts Lean theorems and lemmas. The first six preliminary
surface modules are included in this comparison.

| Subject | Modules | Definitions | Abbreviations | Structures | Theorems |
| --- | ---: | ---: | ---: | ---: | ---: |
| Differential calculus | 1 | 0 | 0 | 0 | 1 |
| Normed spaces | 1 | 0 | 0 | 0 | 1 |
| Distributions and test functions | 2 | 1 | 0 | 0 | 5 |
| Fourier analysis | 1 | 1 | 0 | 0 | 6 |
| Local flows | 2 | 0 | 0 | 0 | 3 |
| Riemannian geometry | 25 | 28 | 1 | 1 | 118 |
| Manifold vector fields | 1 | 0 | 0 | 0 | 3 |
| Cotangent geometry | 1 | 1 | 0 | 0 | 4 |
| Distributions on manifolds | 3 | 7 | 3 | 0 | 23 |
| Analytic wave front sets on manifolds | 2 | 3 | 0 | 0 | 8 |
| Paper, conjugate points | 2 | 1 | 0 | 0 | 4 |
| **Total** | **41** | **42** | **4** | **1** | **176** |

The 41 modules add 213 public and 10 private declarations. The six
preliminary modules account for 3 definitions and 20 theorems, including
the private `lift_components`. Starting from the actual Phase 2 input,
35 further modules contribute 156 theorems, 39 definitions, 4 abbreviations
and one structure. The [complete inventory](INVENTORY.md) has the totals
after these additions and the dependency graph by subject.

### Tau Ceti applications

These are selected references in **bodies** of local definitions and
proofs. “Main” marks references in the body dependency closure of
`lemma33`. “Additional” marks separate companion results. Links use
the revision and lines inspected in the pinned source. Local names
omit the project prefix and, for chart analysis, `Microlocal`.

| Pinned declaration | Local caller | Use |
| --- | --- | --- |
| [`TauCeti.exists_isLocalFrameOn_orthonormal`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/VectorBundle/GramSchmidt.lean#L219) | `Surface.exists_oriented_frame` | Main |
| [`TauCeti.Manifold.Orientation.eq_rightAngleRotation_iff_riemannianVolumeForm_eq_one`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Riemannian/Orientation/Rotation.lean#L90) | `Surface.normal_eq_quarterTurn` | Main |
| [`IsLocalFrameOn.mextDeriv_connectionForm_eq_neg_sectionalCurvature`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Metric/RankTwo.lean#L193) | `Surface.curvature` | Main |
| [`CovariantDerivative.hasSectionalCurvatureAt_scalarCurvature_div_two`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Polarization.lean#L270) | `Surface.curvature` | Main |
| [`CovariantDerivative.alongCurve_pullback`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/AlongCurve/Pullback.lean#L320) | `Surface.along_direction` | Main |
| [`TauCeti.Manifold.isGeodesicallyCompleteAt_of_compactSpace`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Compact.lean#L75) | `UnitTangent.complete_spray` | Main |
| [`TauCeti.Manifold.maximalIntegralCurveInterval_geodesicSpray`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Trajectory.lean#L101) | `UnitTangent.complete_spray` | Main |
| [`TauCeti.Manifold.norm_curveVelocity_maximalGeodesic`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/Riemannian/Geodesic/ConstantSpeed.lean#L255) | `UnitTangent.invariant` | Main |
| [`TauCeti.contMDiff_globalFlow_uncurry`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/IntegralCurve/GlobalFlow.lean#L216) | `UnitTangent.smooth_sprayFlow` | Main |
| [`TauCeti.isCompact_setOf_norm_eq_bundle`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Topology/VectorBundle/DiscSphere.lean#L73) | `UnitTangent.compactSpace` | Main |
| [`TauCeti.chartDensityCLM_eq_chartDensityCLM_pushforwardCLM`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/VectorBundle/Section/Distribution/ChartFamily.lean#L349) | `ScalarDistribution.read_change` | Main |
| [`Distribution.existsUnique_gluing`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/Gluing.lean#L161) | `ScalarDistribution.existsUnique_inChart` | Main |
| [`TauCeti.integral_lineDeriv_mul_eq_neg_of_contDiffOn`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Calculus/LineDeriv/IntegrationByParts.lean#L495) | `integral_divergenceTest` | Main |
| [`OpenPartialHomeomorph.toDual_toDual_symm_comp_mfderiv_symm_comp_mfderiv`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/MFDeriv/ModelChart.lean#L613) | `chartFrequency_pair` | Main |
| [`Distribution.hasSum_localFourier_compCLMOfOpenPartialHomeomorph`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/WaveFrontSet/ChangeOfVariables.lean#L114) | `exists_lattice_expansion` | Main |
| [`TestFunction.integral_pushforwardCLM_smul`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Analysis/Distribution/TestFunction/ChangeOfVariables.lean#L252) | `SmoothMotion.hasDerivAt_integral_push` | Main |
| [`MeasureTheory.ae_restrict_comp_of_leftInvOn`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/MeasureTheory/Function/Jacobian.lean#L364) | `LocallyBoundedModes.rephase` | Additional |
| [`TauCeti.BundleTest.ofSectionApplyCLM_injective`](https://github.com/TauCetiProject/TauCeti/blob/c7c4564a2d2b8569c6b0b754ab2de02515355909/TauCeti/Geometry/Manifold/VectorBundle/Section/Distribution/OfSection/DoubleDual.lean#L98) | `ScalarDistribution.IsDensityDerivative.unique` | Additional |

The full list in `verification/2D-tauceti.tsv` follows the compiled
bodies, including private helpers, to the first Tau Ceti reference on
each branch. Of the 265 distinct theorem constants so referenced in the
library, 218 occur along the path from `lemma33`. These counts include
instances and generated proof constants. The 291 Tau Ceti names in the
broader type-and-value dependency report also include definitions and
instances appearing in types. They do not count 291 applications of
mathematical theorems. The body closure reaches 360 local public
declarations, including `MotionAtlas.analytic_waveFront`. It is independent
of the regression models and of the measure and equidistribution modules.

### Verification

* All 77 Phase 1 library sources match the archived checksums. The
  [historical verification](VERIFICATION.md), migration checks, lock
  files and pinned toolchain are unchanged. Repeating the six-module
  full-type and axiom driver gave byte-identical output for all 22 public
  declarations. The private result has the same axiom set as well.
  The only changes to these six files were seven redundant import lines.
  Independently rebuilding the 83 library files from the incoming sources
  allowed [CompareAPI](scripts/CompareAPI.lean) to compare the resulting
  constants with the final library. It found zero mismatches among all 354
  original declarations and 107 constructors and projections. This checks
  universe arity, binder visibility, types, declaration kinds and the
  bodies of definitions. Proof text was compared in the source checks.
  Across the 804 previously compiled library constants and the 88 in
  the initial surface import closure, declaration kinds, axiom sets and
  recorded dependencies agree. The generated equation
  `TimeMap.back.eq_1` is first encountered in `AnalyticOrbit` instead
  of `SmoothOrbit` in the new root traversal. Both modules unfold
  `TimeMap.back` and their source checksums are unchanged.
* Individual import trials for the new modules used temporary copies.
  Sixteen imports were eliminated and the dependency on `Surface.Horizontal`
  moved from `ChartFields` to `FlowEquation`. Removing any single one
  of the remaining 100 import lines in these 41 modules caused the
  corresponding module to fail to elaborate. The graph check covers
  proof-only imports, the public closure, absence of cycles and separation
  of the 105 generic and example modules from the 13 paper modules.
* The 12 regression examples include the four new geometric calls. The
  single fully expanded example uses a local elaboration budget of 600,000
  heartbeats. The theorem itself uses the default budget. The separate
  direct-import test `2D-contract.lean.txt` uses only the geometric theorem
  module, without the flat examples or the root. `2D-witness.lean.txt`
  checks that the zero distribution satisfies both assumptions in all
  angular charts on any such surface. The nonzero singular flat model from
  Phase 1 tests the sign of frequency in a coordinate example only.
* All 554 named source declarations (497 public and 57 private) are indexed.
  All 497 public items and eight upstream names have individual axiom
  reports in `lake test`. New types are printed in `2D-types.log` and
  `2D-private.log`. Of 1,524 distinct compiled library constants including
  generated helpers, 272 use no axioms, 67 use only `propext`, and 1,185
  use exactly `propext`, `Classical.choice` and `Quot.sound`.
  The final theorem uses exactly the latter three.
* The independent build used only the Lean sources and three configuration
  files in a new temporary directory. All ten pinned dependency checkouts
  were checked for revision and tracked edits. Lake used those dependency
  builds with the artifact cache disabled and a checked search path excluding
  the working project's build directory. The 357 public, server and private
  object parts of the 119 modules matched byte for byte. The complete audit
  TSV and infrastructure output were identical. Only the timing line differed
  in the test logs.
* Lean 4.37.0-rc2 kernel replay in this independent build succeeded
  for **119 of 119** modules, including the root. The driver checked
  the exact set of names reported by
  `lake env leanchecker -v GrassmannianEquidistribution` and verified
  that the project sources had not changed during replay. The pinned
  upstream imports were used as built. The separate replay of `Checks`
  also passed. An additional audit of its 11 generated notation helpers
  found no axioms. The results are recorded in `verification/clean-progress.log`,
  `verification/clean/kernel.log`, `verification/2D-drivers-replay.log` and
  `verification/2D-drivers.tsv`.

### Recover and reproduce

The [final archive](checkpoints/phase2d.zip) contains the project sources,
the previous six archives and the verification logs. The files in
`verification/` ending in `.lean.txt` are independent inspection drivers.
This suffix keeps them out of the library and the import graph.

Extract the final archive into an empty directory. From that directory,
the following offline checks use the saved Lean output. They check the
hashes and reproduce the inventory, the comparison with the input, the
reference counts and the dependency closures.

```sh
shasum -a 256 -c SHA256SUMS
python3 -B scripts/inventory.py --rows verification/clean/audit.tsv
python3 -B verification/2D-delta.py
python3 -B verification/2D-closure.py 2D lemma33 exists_geometricAtlas analytic_in_angular_chart
shasum -a 256 -c SHA256SUMS
```

To repeat the mathematical checks with the pinned dependencies present,
run the following from the project directory. The final command makes a
new source-only copy and checks all library modules against the workspace.
Pass `--report` with a new directory outside the project to retain its logs.
The older migration script verifies the historical layout and is not the
verification command for this geometric theorem.

```sh
lake build
lake test
lake lean Infrastructure.lean
python3 scripts/inventory.py --write
python3 scripts/inventory.py
python3 -B scripts/verify_geometric.py
```
