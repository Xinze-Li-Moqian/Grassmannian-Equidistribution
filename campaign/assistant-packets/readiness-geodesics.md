# Geodesics readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Working tree at `5edd975ddc63bc992b9ee48593be6b9f37f1101d`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. Warnings concern two historical reviewer configurations. This packet covers the whole package, including later dependent nodes. Readiness means statement work can start. Review and formal freeze remain separate.

**Ready (3/14)**  GE-D5-class, GE-D5-conformal, GE-S5-self

**Package blockers reported by checker**  GE-D2-return, GE-S4-min, GE-X-greenLine, GE-X-primeReturnPerturbation, GE-X-symplecticReturn

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

The strict traversal uses the full marked period on [0,1]. Its monodromy test fixes a group element. Check the unoriented comparison and powers separately. The strict conformal definition takes one smooth function, here the finite weighted sum. GE-L5.2 uses GE-S5-match and GE-S5-iterate. The adopted project argument at `2341bde` uses Green lines and prime perturbation. Lines 62–95 quoted below document the displaced argument. GE-S5-Fermi and GE-S5-periodic remain separate nodes.

Shared API for the package  18, 14, 52, 44

## GE-D5-class: Free classes and multiplicities

**statement-specified · v1 · statement**

Represent a class by monodromy δ with arbitrary initial lift. Allow δ or its inverse when comparing. Parametrize one entire marked period over [0,1] without division by its multiplicity.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:3-4 · paper/sections/04-currents.tex:24-26 · paper/sections/05-selection.tex:3-7
- Statement inputs  GE-D1-orbit (accepted, geometry), GE-D1-base (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- External obligations  none
- API  8, 7, 9, 57, 54, 51, 43, 53, 50, 47, 48

## GE-D5-conformal: Smooth conformal family

**statement-specified · v1 · statement**

For finitely many smooth real tests fᵢ set g_t = exp(2Σ tᵢ fᵢ)g. The exponent for length is half the metric exponent.

- Source  §5 sec:selection (overleaf/sections/05-selection.tex:1) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-109
- Statement inputs  GE-D1-metric (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- External obligations  none
- API  6, 60, 49

## GE-S5-self: Finitely many transverse self-crossings of a prime orbit

**statement-specified · v1 · statement**

Coincident unit tangents give a shorter period and opposite tangents force zero midpoint velocity. Local embeddedness excludes the diagonal, so compactness and transverse isolation give finite self-pairs.

- Source  §5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:50-56
- Statement inputs  GE-D1-orbit (accepted, geometry), GE-D1-line (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- External obligations  none
- API  57, 56, 47, 48, 45, 46, 15, 16, 17, 10, 11, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-L5.1: Lemma 5.1 · Marked minimization

**statement-specified · v1 · waiting**

Project specialization of Lemma 5.1. Let g have no conjugate points. For every deck transformation δ, every unit-speed closed g-geodesic γ with marked period T>0 representing δ and every piecewise C¹ loop c on [0,1] with monodromy δ, T≤length_g(c). No Euler characteristic bound is required.

- Source  §5 lem:minimizing (overleaf/sections/05-selection.tex:6) · overleaf/sections/05-selection.tex:6-9 · paper/sections/05-selection.tex:9-25
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D1-region (accepted, geometry), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D5-class
- Proof inputs  GE-S5-displacement
- External obligations  none
- API  25, 24, 58, 60, 7, 8, 9, 51, 43, 53, 50, 47, 48, 19
- Node note  To apply this comparison starting only from a free homotopy, align the monodromies by lifting that homotopy after choosing orientations. Rectifiable competitors beyond the piecewise C¹ class are outside this node.

## GE-S5-Fermi: Curvature bump along one embedded arc

**statement-specified · v1 · waiting**

On an isolated arc choose f=−r²χ(s)/2 near the trace, extended by cutoffs. The metric exp(2εf)g preserves speed and connection along the curve and increases curvature by εχ there.

- Source  §5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:62-76
- Statement inputs  GE-D1-region (accepted, geometry), GE-D5-conformal (statement-specified, geodesics)
- Direct freeze blockers  GE-D5-conformal
- Proof inputs  GE-S5-self
- External obligations  none
- API  58, 19, 6, 49
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  [note] Alternative manuscript route only. Check the sign with Δ=div grad.

## GE-S5-axis: Lift to a marked axis

**statement-specified · v1 · waiting**

The chosen closed geodesic of period T lifts to an axis for δ, and a competitor in the class lifts from some y to δy, allowing inversion.

- Source  §5 lem:minimizing (overleaf/sections/05-selection.tex:6) · paper/sections/05-selection.tex:14-19
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D1-region (accepted, geometry)
- Direct freeze blockers  GE-D5-class
- Proof inputs  GE-S4-min
- External obligations  none
- API  22, 1, 58, 7, 8, 9, 51, 43, 53, 50, 47, 48, 19

## GE-S5-displacement: Asymptotic displacement lower bound

**statement-specified · v1 · waiting**

The axis gives nT≤2d(x,y)+nB for each n>0 by concatenating translates. Let n tend to infinity to obtain T≤B with no orientability or primitivity restriction.

- Source  §5 lem:minimizing (overleaf/sections/05-selection.tex:6) · paper/sections/05-selection.tex:18-24
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D1-region (accepted, geometry)
- Direct freeze blockers  GE-D5-class
- Proof inputs  GE-S5-axis
- External obligations  none
- API  21, 23, 58, 7, 8, 9, 51, 43, 53, 50, 47, 48, 19

## GE-S5-exist: Existence in a nontrivial class

**statement-specified · v1 · waiting**

Every nontrivial class at a compact connected metric has a closed geodesic representative. A shortest deck displacement yields a minimizing segment with no corner at the seam.

- Source  §5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:33-39
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D5-class
- Proof inputs  none
- External obligations  none
- API  27, 26, 28, 60, 7, 8, 9, 51, 43, 53, 50, 47, 48
- Node note  [note] The paper uses compactness of loops. The library realizes a shortest displacement instead.

## GE-S5-iterate: Nondegeneracy at every marked period

**statement-specified · v1 · waiting**

For a metric in the smooth interior of the no-conjugate-points locus, write the given period as a positive multiple of its primitive period. Hyperbolicity passes to all powers and excludes multiplier one.

- Source  Contreras–Mazzucchelli arXiv 2407.02995v2 App. A.1 p. 15 · Contreras–Paternain §4 Thm. 4.1 proof and Cor. 4.2 pp. 14–25 · Contreras §2 pp. 766–767 · replaces paper 5:62–95 (paper/sections/05-selection.tex:62-95)
- Statement inputs  GE-D2-return (statement-specified, dynamics), GE-D1-region (accepted, geometry), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D2-return
- Proof inputs  GE-S5-prime, GE-X-symplecticReturn
- External obligations  GE-X-greenLine (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  20, 31, 58, 60, 38, 39, 40, 3, 4, 5, 19

## GE-S5-match: Trace determines the marked geodesic

**statement-specified · v1 · waiting**

If the traces agree, compare short meetings in exponential coordinates and match velocities up to sign. Flow uniqueness gives the same orbit up to shift and reversal. Equal length fixes multiplicity.

- Source  §5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:56-60
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D1-reverse (accepted, geometry), GE-D1-region (accepted, geometry)
- Direct freeze blockers  GE-D5-class
- Proof inputs  GE-S5-shrink, GE-S5-exist
- External obligations  none
- API  32, 33, 34, 59, 58, 7, 8, 9, 51, 43, 53, 50, 47, 48, 19
- Node note  [note] The proof by accumulating meetings bypasses the separate self-crossing lemma.

## GE-S5-prime: Robust real spectrum implies prime hyperbolicity

**statement-specified · v1 · waiting**

For g in the smooth interior all nearby returns have a real root of λ²−τλ+1 by the Green line. For every prime closed geodesic the linearized return is hyperbolic. A hypothetical prime multiplier of modulus one forces τ²=4, contradicted by nearby small rotations with trace squared below four.

- Source  Contreras–Mazzucchelli arXiv 2407.02995v2 App. A.1 p. 15 · Contreras–Paternain §4 Thm. 4.1 proof and Cor. 4.2 pp. 14–25 · Contreras §2 pp. 766–767 · replaces paper 5:62–95 (paper/sections/05-selection.tex:62-95)
- Statement inputs  GE-D2-return (statement-specified, dynamics), GE-D1-region (accepted, geometry), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D2-return
- Proof inputs  GE-X-symplecticReturn, GE-X-greenLine, GE-X-primeReturnPerturbation
- External obligations  GE-X-greenLine (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  29, 30, 2, 58, 60, 38, 39, 40, 3, 4, 5, 19
- Node note  [note] Proposed internal project helper GE-S5-smoothReturn, package geodesics, consumer GE-S5-prime. Statement inputs GE-D1-metric, GE-D1-orbit and GE-D2-return. Proof inputs GE-S5-self, GE-S5-Fermi and GE-X-symplecticReturn. Use only the local curvature calculation of GE-S5-Fermi. No periodic index argument or prime hyperbolicity is needed. The proof below supplies the fixed-orbit perturbation step directly, so the coordinator could replace the GE-X-primeReturnPerturbation edge by this helper after review.
- [note] Statement of GE-S5-smoothReturn. On a closed connected smooth surface with smooth metric g, fix a unit-speed prime closed geodesic γ of period T>0. In a fixed symplectic frame of normal Jacobi data at γ̇(0) write A for the full linear return. For every smooth neighborhood U of g there is a neighborhood V of A in Sp(1)=SL₂(ℝ) such that for each B∈V there is a smooth h∈U agreeing with g to first order along γ, retaining the same parametrized unit orbit and period, whose full return in that frame is B. The radius may depend on g, γ, the frame and U. No curvature or orientability condition enters the construction.
- [note] Smooth family. Use the local arguments of GE-S5-self and GE-S5-Fermi for arbitrary χ(M). Equal tangents at distinct times modulo T contradict primeness, and opposite tangents force zero speed at the midpoint by geodesic uniqueness. Thus all off-diagonal self-pairs are isolated transverse crossings. Local embeddedness excludes a neighborhood of the diagonal and compactness makes the remaining set finite. Hence choose an interval I compactly inside (0,T) with an isolated Fermi box. For each of three smooth nonnegative bumps χᵢ supported in its interior use the GE-S5-Fermi formula fᵢ(s,r)=−r²χᵢ(s)/2 near the trace, with a normal cutoff and extension by zero (paper/sections/05-selection.tex:50–56,62–76). For p∈ℝ³ set hₚ=exp(2∑pᵢfᵢ)g. Along γ the exponent and its differential vanish, so the connection, arclength and normal parallel transport are unchanged. The conformal curvature formula gives exactly Kₚ=K+∑pᵢχᵢ there. All metric derivatives in finitely many compact chart pieces depend continuously on p in each finite order, hence hₚ→g in the smooth topology.
- [note] Full rank. Use a parallel unit normal on [0,T]. Let Yₚ(0)=Id and Yₚ′=[[0,1],[−Kₚ,0]]Yₚ. The frame at T differs by a fixed sign σ, including σ=−1 on a one-sided orbit. GE-X-symplecticReturn gives Aₚ=σYₚ(T) in the initial Jacobi frame, up to a fixed conjugation. The coefficient matrix has zero trace, so det Yₚ=1. Smooth parameter dependence for this linear ODE and variation of constants give A₀⁻¹∂ᵢA₀=−∫₀ᵀχᵢ(t)Y₀(t)⁻¹E₂₁Y₀(t)dt in that frame, where E₂₁ has just one entry equal to one in row 2, column 1. This is the fixed-arc variation underlying Contreras–Paternain §4, Lemma 4.3 and (19)–(26), pp. 20–23.
- [note] Choice of controls and conclusion. Write the rows of Y₀ as (a,b),(a′,b′). On a smaller interval with a≠0, x=b/a has derivative 1/a² by the Wronskian, and Y₀⁻¹E₂₁Y₀=a²[[−x,−x²],[1,x]]. Such an interval exists because the Wronskian is one. Three distinct interior times therefore give independent traceless matrices by the Vandermonde determinant. Choose the three bumps with integral one and disjoint supports so small that their matrix averages remain independent by continuity. The inverse function theorem on the three-dimensional symplectic group now gives V after restricting p to hₚ∈U. This argument does not infer smooth control from the uniform C² conclusion of Corollary 4.2 on p. 16.
- [note] Apply with U=O at g∈O. For all sufficiently small θ take B=RθA with Rθ=[[cos θ,−sin θ],[sin θ,cos θ]]. Its trace is cos θ tr(A)+sin θ(A₁₂−A₂₁), giving the precise nearby traces needed above. The construction uses the existing scalar Fermi formula with three disjoint supports and works on a single arc even for a one-sided orbit.

## GE-L5.2: Lemma 5.2 · Unique classes and nondegenerate returns

**statement-specified · v1 · waiting**

For every $g\in\mathcal O$, each nontrivial free homotopy class has
a unique closed geodesic up to reparametrization. Every closed
geodesic and every iterate is nondegenerate modulo reparametrization.

- Source  §5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · overleaf/sections/05-selection.tex:12-16 · paper/sections/05-selection.tex:27-95
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D1-region (accepted, geometry), GE-D2-return (statement-specified, dynamics), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D5-class, GE-D2-return
- Proof inputs  GE-S5-match, GE-S5-iterate
- External obligations  GE-X-greenLine (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  37, 58, 60, 7, 8, 9, 51, 43, 53, 50, 47, 48, 19, 3, 4, 5
- Node note  [note] At 2341bde the full conclusion holds relative to three registered results. The proof needs no χ bound. Source lines 62–95 give the separate Fermi route.

## GE-S5-periodic: Periodic normal-field contradiction

**statement-specified · v1 · waiting**

A degenerate iterate has a nonzero periodic normal Jacobi field. Cancellation also holds for antiperiodic scalar coefficients on a one-sided loop. The bumped periodic index is −ε∫χ‖J‖²<0, contradicting minimality.

- Source  §5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:78-95
- Statement inputs  GE-D2-return (statement-specified, dynamics), GE-D1-region (accepted, geometry), GE-D5-conformal (statement-specified, geodesics), GE-D1-jacobi (accepted, geometry)
- Direct freeze blockers  GE-D2-return, GE-D5-conformal
- Proof inputs  GE-S5-Fermi, GE-L5.1
- External obligations  none
- API  58, 55, 3, 4, 5, 19, 6, 49, 13
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  [note] Alternative manuscript proof, not an additional dependency of the return-perturbation proof.

## GE-S5-shrink: Coincidence of traces

**statement-specified · v1 · waiting**

At a metric in O two representatives have equal periods and traces. A nonnegative bump away from the second trace would shorten the first in the same class while preserving the second.

- Source  §5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:41-48
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D1-region (accepted, geometry), GE-D5-conformal (statement-specified, geodesics)
- Direct freeze blockers  GE-D5-class, GE-D5-conformal
- Proof inputs  GE-L5.1
- External obligations  none
- API  42, 41, 35, 36, 58, 7, 8, 9, 51, 43, 53, 50, 47, 48, 19, 6, 49

## Declaration index

1. `GrassmannianEquidistribution.exists_displacement_le_length` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/LengthLift.lean:47`
2. `GrassmannianEquidistribution.Planar.trace_sq_ne_four_of_small_rotations` — `formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Rotation.lean:17`
3. `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:38`
4. `GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:42`
5. `GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45`
6. `GrassmannianEquidistribution.SmoothMetric.conformal` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:30`
7. `GrassmannianEquidistribution.SmoothMetric.traversal` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:34`
8. `GrassmannianEquidistribution.SmoothMetric.represents` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:43`
9. `GrassmannianEquidistribution.SmoothMetric.loopLength` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:47`
10. `GrassmannianEquidistribution.SmoothMetric.unit_ne_zero` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean:40`
11. `GrassmannianEquidistribution.SmoothMetric.geodesic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean:48`
12. `GrassmannianEquidistribution.SmoothMetric.periodic_iff_return` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean:63`
13. `GrassmannianEquidistribution.SmoothMetric.conjugateDirection` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:36`
14. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`
15. `GrassmannianEquidistribution.SmoothMetric.base` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:41`
16. `GrassmannianEquidistribution.SmoothMetric.reverse` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:45`
17. `GrassmannianEquidistribution.SmoothMetric.line` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:70`
18. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`
19. `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:118`
20. `GrassmannianEquidistribution.SmoothMetric.hyperbolic_iterate_iff` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Iteration.lean:26`
21. `GrassmannianEquidistribution.displacement_le_of_axis` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:30`
22. `GrassmannianEquidistribution.axis_of_periodic` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:51`
23. `GrassmannianEquidistribution.period_le_displacement` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:93`
24. `GrassmannianEquidistribution.SmoothMetric.traversal_length` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean:34`
25. `GrassmannianEquidistribution.lemma51` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean:60`
26. `GrassmannianEquidistribution.UnitTangent.minimal_no_corner` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Corner.lean:33`
27. `GrassmannianEquidistribution.SmoothMetric.exists_representative` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Existence.lean:28`
28. `GrassmannianEquidistribution.UnitTangent.minimal_segment` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Minimum.lean:33`
29. `GrassmannianEquidistribution.SmoothMetric.real_return_root` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:28`
30. `GrassmannianEquidistribution.SmoothMetric.prime_hyperbolic` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:43`
31. `GrassmannianEquidistribution.SmoothMetric.nondegenerate_of_interior` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:67`
32. `GrassmannianEquidistribution.SmoothMetric.line_eq_of_meet` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:28`
33. `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70`
34. `GrassmannianEquidistribution.SmoothMetric.exists_unique_geodesic` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:127`
35. `GrassmannianEquidistribution.SmoothMetric.conformal_same_orbit` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:29`
36. `GrassmannianEquidistribution.SmoothMetric.same_period` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:69`
37. `GrassmannianEquidistribution.lemma52` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Proof.lean:23`
38. `GrassmannianEquidistribution.SmoothMetric.HasReturnTrace` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:23`
39. `GrassmannianEquidistribution.External.GreenLine` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:35`
40. `GrassmannianEquidistribution.External.PrimeReturnPerturbation` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean:43`
41. `GrassmannianEquidistribution.SmoothMetric.traversal_lt_of_shrink` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean:39`
42. `GrassmannianEquidistribution.SmoothMetric.trace_subset` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean:59`
43. `GrassmannianEquidistribution.HasMonodromy` — `formalization/GrassmannianEquidistribution/Topology/Covering/Loop.lean:25`
44. `Flow.PeriodicTrajectory` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:320`
45. `Flow.PeriodicTrajectory.circleMap` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:393`
46. `Flow.PeriodicTrajectory.primitive` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:475`
47. `Flow.ClosedOrbit.IsPrimitive` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:662`
48. `Flow.ClosedOrbit.multiplicity` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:701`
49. `Bundle.ContMDiffRiemannianMetric.rescale` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Conformal.lean:89`
50. `IsConj` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Algebra/Group/Conj.lean:32`
51. `FundamentalGroup` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean:34`
52. `Flow` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:84`
53. `Manifold.pathELength` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Geometry/Manifold/Riemannian/PathELength.lean:66`
54. `GrassmannianYangyang.baseProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean:17`
55. `GrassmannianYangyang.HasConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/HasConjugatePoints.lean:17`
56. `GrassmannianYangyang.lineProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProjection.lean:18`
57. `GrassmannianYangyang.MarkedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/MarkedOrbit.lean:17`
58. `GrassmannianYangyang.NoConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean:18`
59. `GrassmannianYangyang.reversal` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Reversal.lean:17`
60. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`

## Source lines

### `overleaf/sections/05-selection.tex:1-1`

~~~tex
\section{The interior of the set without conjugate points}\label{sec:selection}
~~~

### `overleaf/sections/05-selection.tex:3-4`

~~~tex
Continue to assume $\chi(M)<0$. We take free homotopy classes
up to inversion and count traversals with multiplicity.
~~~

### `overleaf/sections/05-selection.tex:6-9`

~~~tex
\begin{lemma}\label{lem:minimizing}
For a metric without conjugate points, every closed geodesic minimizes
length in its free homotopy class.
\end{lemma}
~~~

### `overleaf/sections/05-selection.tex:12-16`

~~~tex
\begin{lemma}\label{lem:nondegenerate}
For every $g\in\mathcal O$, each nontrivial free homotopy class has
a unique closed geodesic up to reparametrization. Every closed
geodesic and every iterate is nondegenerate modulo reparametrization.
\end{lemma}
~~~

### `overleaf/sections/05-selection.tex:19-19`

~~~tex
% INSERT HERE — Continuation and first variation of length.
~~~

### `overleaf/sections/05-selection.tex:21-21`

~~~tex
\begin{proposition}\label{prop:selection}
~~~

### `paper/sections/04-currents.tex:24-26`

~~~tex
A nontrivial free homotopy class, taken up to inversion, defines a
current $c$ by counting the distinct lifts of the primitive
hyperbolic geodesic with the traversal multiplicity of the class.
~~~

### `paper/sections/05-selection.tex:3-7`

~~~tex
Continue to assume $\chi(M)<0$. A free homotopy class determines
a current independently of the metric. To control the base projection
of its orbital measure we differentiate the length of the class.
Inside $\mathcal O$ this is possible for every nontrivial class,
including powers.
~~~

### `paper/sections/05-selection.tex:9-25`

~~~tex
\begin{lemma}\label{lem:minimizing}
For a metric without conjugate points, every closed geodesic minimizes
length in its free homotopy class.
\end{lemma}

\begin{proof}
Lift a period-$T$ geodesic to an axis of a deck transformation
$\delta$, and let $x$ lie on the axis. A competitor of length $B$
in the class lifts, after a choice of lift and orientation, from
some $y$ to $\delta y$. Concatenate $n$ translates of that path.
Global minimization on the cover gives
\[
 nT=d_g(x,\delta^n x)\le 2d_g(x,y)+nB .
\]
Divide by $n$ and let $n\to\infty$. The argument includes iterates
and orientation-reversing deck transformations.
\end{proof}
~~~

### `paper/sections/05-selection.tex:27-95`

~~~tex
\begin{lemma}\label{lem:nondegenerate}
For every $g\in\mathcal O$, each nontrivial free homotopy class has
a unique closed geodesic up to reparametrization. Every closed
geodesic and every iterate is nondegenerate modulo reparametrization.
\end{lemma}

\begin{proof}
Existence follows by length minimization. A minimizing sequence
parametrized at constant speed has a uniformly convergent subsequence
by compactness. Sufficiently close loops are freely homotopic via
short joining segments. The limit thus remains in the class, minimizes
length by lower semicontinuity, and after arclength parametrization
is a geodesic by local shortening.

Two geodesic representatives have the same length by
Lemma~\ref{lem:minimizing}. If their traces differ, relabel them
so that a point of the first trace lies off the second. Take a
smooth $f\ge0$ positive there and supported away from the second
trace. For small $\varepsilon>0$ the metric $e^{-2\varepsilon f}g$
still lies in $\mathcal O$. The second curve remains a geodesic
of unchanged length, while the first is now a shorter competitor,
contradicting Lemma~\ref{lem:minimizing} for the perturbed metric.

A primitive closed geodesic has only finitely many self-intersections,
all transverse. Equal tangent vectors at two distinct parameters
modulo the period would give a shorter period. Opposite vectors
would force the two parametrizations running toward each other
to agree, giving zero velocity at the midpoint. Thus self-pairs
are isolated by transversality, and they stay away from the diagonal
by local embeddedness and compactness. On identical traces one can
therefore match tangent vectors at a regular point after a shift
and possibly reversal. Uniqueness of the geodesic equation gives
the same primitive orbit and equality of lengths fixes the traversal
multiplicity.

For nondegeneracy, take a Fermi coordinate box $(s,r)$ meeting the
primitive trace in a single embedded arc. Choose a smooth function
supported in the box with
$f(s,r)=-r^2\chi(s)/2$ near the trace, where $\chi\ge0$ is nonzero
and compactly supported inside the arc. Along the entire curve
$f=df=0$, and $\Delta_g f=-\chi$ on the arc, using
$\Delta_g=\operatorname{div}_g\nabla$. Thus for
$g_\varepsilon=e^{2\varepsilon f}g$ the arclength and connection
on the curve are unchanged. The curvature formula
\[
 K_{g_\varepsilon}
   =e^{-2\varepsilon f}\bigl(K_g-\varepsilon\Delta_g f\bigr)
\]
increases the curvature there by $\varepsilon\chi$, extended by
zero elsewhere on the trace.

If some iterate were degenerate, it would carry a nonzero periodic
normal Jacobi field $J$. Indeed the normal initial data of such fields
are the fixed vectors of the linearized return, and the only periodic
tangential Jacobi fields generate reparametrization. The periodic
index form on $J$ is zero by integration by parts. The boundary
terms cancel also on a one-sided geodesic, where the scalar
coefficient in a parallel normal frame and its derivative are both
antiperiodic. For the new metric the same periodic field satisfies
\begin{equation}\label{eq:periodic-index}
 I_{g_\varepsilon}(J,J)=-\varepsilon\int\chi\,|J|^2\,ds<0 ,
\end{equation}
with the integral over all traversals. A nonzero Jacobi field
cannot vanish on an interval. For sufficiently small positive
$\varepsilon$ we still have $g_\varepsilon\in\mathcal O$, and the
curve is still a geodesic. Its length minimality in the class
precludes negative second variation along a periodic normal field.
This proves the assertion for every iterate.
\end{proof}
~~~

### `paper/sections/05-selection.tex:105-109`

~~~tex
In the family
\begin{equation}\label{eq:conformal-family}
 g_t=e^{2\sum_{i=1}^m t_i f_i}g
\end{equation}
with smooth real $f_i$ and $g_t\in\mathcal O$, the first variation is
~~~

## Action and ownership

The geodesics lead can prepare free classes, conformal families and prime self-crossings. Dynamics supplies GE-D2-return for prime and iterate statements. The coordinator handles statement freezes and the external inputs for the adopted project argument. Keep the prime perturbation hypothesis in every smooth neighborhood and check all marked multiples.