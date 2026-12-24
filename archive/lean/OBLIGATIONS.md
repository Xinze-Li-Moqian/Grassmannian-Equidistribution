# External inputs and open proof obligations

The manuscript uses three volume-spectrum results in §3.2, Bohr–Lefeuvre–Paternain regularity in §4, and Bonahon density in §5. The Stage 1 code registers the two inputs for which the underlying mathematical objects are already available in Lean. Each is a theorem admitted in its designated external module.

| Source | Status |
|---|---|
| Chodosh–Mantoulidis (2023), Lemma 2.4 | Pending. Continuity of the $p$-width in the $C^0$ metric topology. |
| Chodosh–Mantoulidis (2023), Theorem 1.2 | Pending. Realization by positive integer multiples of geometrically distinct primitive closed geodesics. |
| Liokumovich–Marques–Neves (2018), Theorem 1.1 | Pending. A universal positive Weyl constant for surface widths normalized by the square root of $p$ times area. |
| Bohr–Lefeuvre–Paternain (2024), Corollary 4.2 | [`externalSingularSupport`](../../formalization/Grassmannian/External/SingularSupport.lean). Invariant distributions with smooth zeroth and first modes have singular support disjoint from the conjugate region. |
| Bonahon (1988), Proposition 2 | [`externalBonahon`](../../formalization/Grassmannian/External/Bonahon.lean). Weighted closed-curve density for closed orientable hyperbolic surfaces, expressed in Klein coordinates. |

The three width results concern the **same** volume spectrum from the [sweepout definition](../../overleaf/sections/selection/widths.tex). That definition requires mod-two integral flat cycles in the zero component, finite cubical parameter spaces, a nonzero pullback of the power of the Almgren class, no concentration of mass, and the infimum of the maximal mass over such sweepouts. The critical-selection reduction works with an explicit candidate spectrum and its hypotheses. A geometric definition and its link to these hypotheses remain open.

The Bonahon admission is strictly weaker than the Bonahon (1991) hyperbolic-group density result cited in the [proof of Lemma 5.15](../../overleaf/sections/periodic/approximation.tex). The [orientation-cover density proof](../../formalization/Grassmannian/Paper/NoConjugate/Currents/OrientationCoverCurveDensity.lean) passes from the orientable double cover to the nonorientable surface. Finiteness and independence of the crossing fundamental domain have a [direct Lean proof](../../formalization/Grassmannian/Geometry/GeodesicCurrents/IntersectionFundamentalDomain.lean). The [actual crossing formula](../../formalization/Grassmannian/Paper/NoConjugate/Currents/ActualCrossingIntersection.lean) also has an internal proof.

Hopf's curvature conclusion and Gauss–Bonnet are proved in Lean. The [Euler-characteristic result](../../formalization/Grassmannian/Paper/NoConjugate/EulerCharacteristic.lean) applies them to the conformal interior of the locus without conjugate points.

The definitions of the two main theorems use no external imports. See [the formalization README](../../formalization/README.md) for the checked Stage 1 scope.
