# External inputs

The verified formalization has three external admissions. They supply the min-max model with realization and the Weyl law in §3.2, Bohr–Lefeuvre–Paternain regularity in §4, and Bonahon density in §5.

| Source | Contract |
|---|---|
| Chodosh–Mantoulidis (2023), Theorem 1.2 | [`externalVolumeSpectrum`](../../formalization/Grassmannian/External/VolumeSpectrum.lean) supplies realization by positive integer multiples of geometrically distinct primitive closed geodesics. |
| Liokumovich–Marques–Neves (2018), Theorem 1.1 | The same `externalVolumeSpectrum` supplies a universal positive Weyl constant for surface widths normalized by the square root of $p$ times area. |
| Bohr–Lefeuvre–Paternain (2024), Corollary 4.2 | [`externalSingularSupport`](../../formalization/Grassmannian/External/SingularSupport.lean). Invariant distributions with smooth zeroth and first modes have singular support disjoint from the conjugate region. |
| Bonahon (1988), Proposition 2 | [`externalBonahon`](../../formalization/Grassmannian/External/Bonahon.lean). Weighted closed-curve density for closed orientable hyperbolic surfaces, expressed in Klein coordinates. |

`externalVolumeSpectrum` supplies a `MinMaxWidthModel` with realization and the Weyl law for its widths. Its structural data represent the manuscript's construction from finite cubical sweepouts by mod-two integral flat cycles in the zero component, with a nonzero pullback of the power of the Almgren class and no concentration of mass. The model records a metric-independent admissible sweepout family, bounded nonnegative mass on each sweepout, and the pointwise metric comparison for mass. [§3.2](../../overleaf/sections/selection/widths.tex)

Lean proves Chodosh–Mantoulidis (2023), Lemma 2.4 (`thm:widths`) as `MinMaxWidthModel.continuous_width`. The port of Google DeepMind's Apache-2.0 PaperLib min-max calculus transfers mass comparison to widths. Compactness of the reference unit sphere bundle gives uniform comparison under chart $C^0$ perturbations. The same mass comparison gives the uniform conformal log-Lipschitz estimate for positive widths. The proved constructor `surfaceVolumeSpectrum_of_minMaxModel` combines this continuity with realization and the Weyl law. [MinMaxWidth.lean](../../formalization/Grassmannian/Analysis/Variational/MinMaxWidth.lean) · [WidthModel.lean](../../formalization/Grassmannian/Geometry/Variational/WidthModel.lean) · [SurfaceVolumeSpectrum.lean](../../formalization/Grassmannian/Geometry/Variational/SurfaceVolumeSpectrum.lean)

The Bonahon admission is strictly weaker than the Bonahon (1991) hyperbolic-group density result cited in the [proof of Lemma 5.15](../../overleaf/sections/periodic/approximation.tex). The [orientation-cover density proof](../../formalization/Grassmannian/Paper/NoConjugate/Currents/OrientationCoverCurveDensity.lean) passes from the orientable double cover to the nonorientable surface. Finiteness and independence of the crossing fundamental domain have a [direct Lean proof](../../formalization/Grassmannian/Geometry/GeodesicCurrents/IntersectionFundamentalDomain.lean). The [actual crossing formula](../../formalization/Grassmannian/Paper/NoConjugate/Currents/ActualCrossingIntersection.lean) also has an internal proof.

Hopf's curvature conclusion and Gauss–Bonnet are proved in Lean. The [Euler-characteristic result](../../formalization/Grassmannian/Paper/NoConjugate/EulerCharacteristic.lean) applies them to the conformal interior of the locus without conjugate points.

Both main theorem statements are independent of the external inputs. The compiled proofs of `Grassmannian.theorem11` and `Grassmannian.corollary12` reach only `externalVolumeSpectrum` (CM23 Theorem 1.2 and LMN18 Theorem 1.1) and `externalBonahon` (Bon88 Proposition 2). The library-wide audit finds `externalSingularSupport` in the auxiliary regularity argument. [Verification instructions](../../formalization/README.md)
