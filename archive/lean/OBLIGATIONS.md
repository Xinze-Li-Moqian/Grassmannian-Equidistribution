# External inputs

The verified formalization has three external admissions. The shared surface spectrum packages three results from §3.2, and the two remaining declarations supply Bohr–Lefeuvre–Paternain regularity in §4 and Bonahon density in §5.

| Source | Contract |
|---|---|
| Chodosh–Mantoulidis (2023), Lemma 2.4 | Continuity of the $p$-width in the $C^0$ metric topology. |
| Chodosh–Mantoulidis (2023), Theorem 1.2 | Realization by positive integer multiples of geometrically distinct primitive closed geodesics. |
| Liokumovich–Marques–Neves (2018), Theorem 1.1 | A universal positive Weyl constant for surface widths normalized by the square root of $p$ times area. |
| Bohr–Lefeuvre–Paternain (2024), Corollary 4.2 | [`externalSingularSupport`](../../formalization/Grassmannian/External/SingularSupport.lean). Invariant distributions with smooth zeroth and first modes have singular support disjoint from the conjugate region. |
| Bonahon (1988), Proposition 2 | [`externalBonahon`](../../formalization/Grassmannian/External/Bonahon.lean). Weighted closed-curve density for closed orientable hyperbolic surfaces, expressed in Klein coordinates. |

The three width results are fields of one spectrum supplied by `externalVolumeSpectrum`. The admission represents the geometric construction and the three cited contracts. The manuscript's construction takes the infimum of maximal mass over finite cubical sweepouts by mod-two integral flat cycles in the zero component, with a nonzero pullback of the power of the Almgren class and no concentration of mass. The Lean continuity field states its contract independently of realization and the Weyl law. [VolumeSpectrum.lean](../../formalization/Grassmannian/External/VolumeSpectrum.lean) · [§3.2](../../overleaf/sections/selection/widths.tex)

The Bonahon admission is strictly weaker than the Bonahon (1991) hyperbolic-group density result cited in the [proof of Lemma 5.15](../../overleaf/sections/periodic/approximation.tex). The [orientation-cover density proof](../../formalization/Grassmannian/Paper/NoConjugate/Currents/OrientationCoverCurveDensity.lean) passes from the orientable double cover to the nonorientable surface. Finiteness and independence of the crossing fundamental domain have a [direct Lean proof](../../formalization/Grassmannian/Geometry/GeodesicCurrents/IntersectionFundamentalDomain.lean). The [actual crossing formula](../../formalization/Grassmannian/Paper/NoConjugate/Currents/ActualCrossingIntersection.lean) also has an internal proof.

Hopf's curvature conclusion and Gauss–Bonnet are proved in Lean. The [Euler-characteristic result](../../formalization/Grassmannian/Paper/NoConjugate/EulerCharacteristic.lean) applies them to the conformal interior of the locus without conjugate points.

Both main theorem statements are independent of the external inputs. The compiled proofs of `Grassmannian.theorem11` and `Grassmannian.corollary12` reach `externalVolumeSpectrum` and `externalBonahon`. The library-wide audit also finds `externalSingularSupport` in the auxiliary regularity argument. [Verification instructions](../../formalization/README.md)
