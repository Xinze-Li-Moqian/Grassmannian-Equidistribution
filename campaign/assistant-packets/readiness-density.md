# Density readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Blueprint snapshot at `08ff511c49f638c7806a29e61bd5a71f2fdcf183`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. The live checker queue was compared with the committed node metadata. This packet covers the whole package, including later dependent nodes. Ready entries show the checker stage, including sketch or proof work on frozen statements. Review and formal freeze remain separate.

**Ready (5/16)**  GE-P3.5, GE-S3-Gdelta, GE-S3-baire, GE-S3-model, GE-S3-project

**Package blockers reported by checker**  GE-C3.2, GE-D2-KS, GE-D2-cover, GE-D2-jet, GE-D2-return, GE-L2.12, GE-L2.13, GE-L2.2, GE-L2.3, GE-L3-local, GE-P3.4, GE-S1-generic, GE-S2-cont, GE-S2-cross, GE-S2-graph, GE-S2-liouville, GE-S3-cluster, GE-T2.11, GE-X-symplecticReturn, GE-X-whitneyApproximation, GE-X-whitneyEmbedding

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

The marked predicate in the strict library retains hyperbolicity, the negative index and a transverse homoclinic point on one trajectory. For the C² persistence step, keep the same compact test and designated lift. Separate the chart C² topology used there from the smooth topology in the Baire and selection steps.

The cross-package line includes both statement and proof inputs at frozen or later status. A frozen proof input can still lack a proof. Strict adaptations are leads for comparison. The declaration index also includes existing frozen targets where located.

Shared API for the package  31, 30, 65, 63, 64, 29, 69, 66

## GE-P3.5: Proposition 3.5 · Density of rigidity

**statement-frozen · v1 · expansion**

The set $\{g\in\mathcal C:\mathcal P_g=\{\mathfrak{m}_{g}\}\}$
is dense in $\mathcal C$.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · overleaf/sections/03-conjugate-points.tex:112-115 · paper/sections/03-conjugate-points.tex:203-206 · paper/sections/03-conjugate-points.tex:208-329
- Statement inputs  GE-D1-region (accepted, geometry), GE-D1-admissible (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D1-metric (accepted, geometry), GE-D1-sphere (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S3-mark (statement-specified, density), GE-S3-open (statement-specified, density), GE-S3-approx (statement-specified, density), GE-S3-descend (statement-specified, density), GE-S2-closed (statement-frozen, jacobi)
- Frozen or accepted elsewhere  GE-D1-region in geometry, GE-D1-admissible in geometry, GE-D1-liouville in geometry, GE-D1-metric in geometry, GE-D1-sphere in geometry, GE-S2-closed in jacobi
- External obligations  GE-T2.10 (statement-specified, literature), GE-T2.11 (statement-specified, literature), GE-T2.8 (statement-specified, literature), GE-X-abbondandoloMajer (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-contrerasOliveira (statement-specified, literature), GE-X-liStaffa (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature), GE-X-whitneyApproximation (statement-specified, literature), GE-X-whitneyEmbedding (statement-specified, literature)
- API  58, 82, 74, 71, 73, 77, 78, 79, 34, 35, 36, 37
- Node note  [note] Use the smooth generic stage before analytic approximation. No genericity upstairs or preservation of genericity after approximation is available.

## GE-S3-Gdelta: Singleton admissible locus is Gδ

**statement-specified · v1 · statement**

The exact singleton fibre condition is Gδ by compactness and closed graph. Use a closed membership condition and countably many tests excluding competitors at distance ≥1/n.

- Source  §3 thm:rigidity (overleaf/sections/01-introduction.tex:97) · paper/sections/03-conjugate-points.tex:331-345
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D2-radial (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S2-graph (statement-specified, measures), GE-S2-cont (statement-specified, measures), GE-S2-liouville (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D1-admissible in geometry, GE-D1-liouville in geometry, GE-D2-radial in geometry
- External obligations  GE-X-liouville (statement-frozen, literature)
- API  43, 71, 73, 76, 68, 34, 35, 36, 37, 27

## GE-S3-baire: Baire space of smooth metrics

**statement-specified · v1 · statement**

Smooth metrics form a completely metrizable Baire space. Any nonempty open set meets each residual set.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:209-214 · paper/sections/06-conclusion.tex:36-41
- Statement inputs  GE-D1-metric (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-metric in geometry
- External obligations  none
- API  32, 33, 77, 67, 70

## GE-S3-model: Compatible analytic model

**statement-specified · v1 · statement**

Choose a compatible real-analytic model with an analytic Euclidean embedding and transport the smooth metric problem to it.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:306-313
- Statement inputs  GE-D1-metric (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-X-whitneyEmbedding (statement-specified, literature), GE-X-whitneyApproximation (statement-specified, literature)
- Frozen or accepted elsewhere  GE-D1-metric in geometry
- External obligations  GE-X-whitneyApproximation (statement-specified, literature), GE-X-whitneyEmbedding (statement-specified, literature)
- API  46, 50, 77, 22

## GE-S3-project: Unique cluster gives all line tests

**statement-specified · v1 · statement**

At a metric with unique admissible probability every base sequence has cumulative symmetrized laws converging to Liouville. Projection identifies the two orientations and gives every line test.

- Source  §3 thm:rigidity (overleaf/sections/01-introduction.tex:97) · paper/sections/03-conjugate-points.tex:347-360
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D1-projected (accepted, geometry), GE-D1-law (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S3-cluster (statement-specified, support)
- Frozen or accepted elsewhere  GE-D1-admissible in geometry, GE-D1-liouville in geometry, GE-D1-projected in geometry, GE-D1-law in geometry
- External obligations  none
- API  42, 44, 71, 73, 75, 72, 34, 35, 36, 37, 40

## GE-S3-approx: Approximate in the chosen finite orders

**statement-specified · v1 · off queue**

Inside any smooth neighborhood choose finite derivative controls, approximate symmetric coefficient functions analytically and preserve positivity. The pullback to the orientation cover is analytic in its lifted atlas.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:306-322
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D2-cover (statement-specified, measures)
- Direct freeze blockers  GE-D2-cover
- Proof inputs  GE-S3-model (statement-specified, density), GE-X-whitneyApproximation (statement-specified, literature)
- Frozen or accepted elsewhere  GE-D1-metric in geometry
- External obligations  GE-X-whitneyApproximation (statement-specified, literature), GE-X-whitneyEmbedding (statement-specified, literature)
- API  41, 47, 77, 22, 25, 26

## GE-S3-cross: Persistence on the chosen branches

**statement-specified · v1 · off queue**

Finite time transport of the local arcs and an implicit transverse crossing give an intersection that remains off the continued orbit.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:300-304
- Statement inputs  GE-D2-KS (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-KS
- Proof inputs  GE-S3-family (statement-specified, density), GE-S3-sequences (statement-specified, density)
- Frozen or accepted elsewhere  none
- External obligations  GE-X-symplecticReturn (statement-specified, literature)
- API  1, 9, 2, 4, 6, 13, 11, 12, 51

## GE-S3-descend: Analytic rigidity descends

**statement-specified · v1 · off queue**

For a metric analytic on the chosen model with the marked property upstairs, push the unique lifted admissible probability back to obtain uniqueness downstairs.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:324-329
- Statement inputs  GE-D1-admissible (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D2-cover (statement-specified, measures), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D2-cover
- Proof inputs  GE-P3.4 (statement-specified, analytic), GE-L2.2 (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D1-admissible in geometry, GE-D1-liouville in geometry, GE-D1-metric in geometry
- External obligations  GE-T2.10 (statement-specified, literature), GE-X-abbondandoloMajer (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-swCriterion (statement-specified, literature), GE-X-swOperator (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  45, 71, 73, 77, 22, 34, 35, 36, 37, 25, 26

## GE-S3-family: Continuation in a fixed section

**statement-specified · v1 · off queue**

Along a smooth one-parameter family on the oriented surface continue the marked saddle, corrected period and return derivative in a common radial section. Retain hyperbolicity.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-274
- Statement inputs  GE-D2-return (statement-specified, dynamics), GE-D2-radial (accepted, geometry)
- Direct freeze blockers  GE-D2-return
- Proof inputs  GE-X-symplecticReturn (statement-specified, literature)
- Frozen or accepted elsewhere  GE-D2-radial in geometry
- External obligations  GE-X-symplecticReturn (statement-specified, literature)
- API  59, 62, 5, 10, 76, 14, 15, 16, 17, 18, 27

## GE-S3-hyper: Hyperbolic mark retaining the same variation

**statement-specified · v1 · off queue**

Keep an already hyperbolic mark. Otherwise choose a sufficiently near hyperbolic cycle in the disk at the same metric, keeping the strict compact test.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:229-243
- Statement inputs  GE-D2-index (statement-frozen, jacobi), GE-D2-return (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-return
- Proof inputs  GE-S3-select (statement-specified, density), GE-S3-disk (statement-specified, density), GE-L3-local (statement-specified, cycles), GE-S2-persist (statement-frozen, jacobi)
- Frozen or accepted elsewhere  GE-D2-index in jacobi, GE-S2-persist in jacobi
- External obligations  GE-T2.11 (statement-specified, literature), GE-T2.8 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liStaffa (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  54, 53, 80, 81, 23, 24, 14, 15, 16, 17, 18

## GE-S3-sequences: Stable and unstable graphs with parameters

**statement-specified · v1 · off queue**

In the space of null sequences solve the stable recurrence forward and unstable recurrence backward. Invert the derivative at the saddle and apply the implicit function theorem, also to the inverse return.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:276-298
- Statement inputs  GE-D2-return (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-return
- Proof inputs  none
- Frozen or accepted elsewhere  none
- External obligations  none
- API  8, 3, 7, 14, 15, 16, 17, 18

## GE-S3-disk: Disk cycles are marked flow returns

**statement-specified · v1 · off queue**

The area disk return in the jet data gives a positive total period for every local cycle, with derivative representing the transverse flow at that period. Every closing iterate is nondegenerate at the selected generic metric.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:229-240 · overleaf/sections/02-preliminaries.tex:299-305
- Statement inputs  GE-D2-jet (statement-specified, dynamics), GE-D2-return (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-jet, GE-D2-return
- Proof inputs  GE-L2.12 (statement-specified, dynamics)
- Frozen or accepted elsewhere  none
- External obligations  GE-X-symplecticReturn (statement-specified, literature)
- API  48, 49, 19, 20, 21, 14, 15, 16, 17, 18
- Node note  [note] Registered linear symplecticity alone is insufficient for a nonlinear area germ. The generic twist data contain the disk.

## GE-S3-mark: Off-orbit crossing on the prescribed surface

**statement-specified · v1 · off queue**

Lift the chosen mark only if necessary, preserving its test. Use the lifted Kupka–Smale property on the prescribed pullback and obtain the transverse homoclinic.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:245-265
- Statement inputs  GE-D2-index (statement-frozen, jacobi), GE-D2-cover (statement-specified, measures), GE-D2-KS (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-cover, GE-D2-KS
- Proof inputs  GE-S3-hyper (statement-specified, density), GE-L2.13 (statement-specified, dynamics), GE-S2-cross (statement-specified, dynamics), GE-S2-persist (statement-frozen, jacobi)
- Frozen or accepted elsewhere  GE-D2-index in jacobi, GE-S2-persist in jacobi
- External obligations  GE-T2.11 (statement-specified, literature), GE-T2.8 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-contrerasOliveira (statement-specified, literature), GE-X-liStaffa (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  52, 55, 80, 81, 51, 23, 24, 25, 26, 13, 11, 12

## GE-S3-open: Open marked property downstairs

**statement-specified · v1 · off queue**

For smooth nearby metrics the existence of a hyperbolic mark with a negative test and transverse homoclinic on the chosen oriented surface persists, including continuous pullback from downstairs.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-304
- Statement inputs  GE-D2-KS (statement-specified, dynamics), GE-D2-index (statement-frozen, jacobi), GE-D2-cover (statement-specified, measures)
- Direct freeze blockers  GE-D2-KS, GE-D2-cover
- Proof inputs  GE-S3-C2 (statement-specified, density)
- Frozen or accepted elsewhere  GE-D2-index in jacobi
- External obligations  GE-X-symplecticReturn (statement-specified, literature)
- API  56, 57, 28, 80, 51, 13, 11, 12, 23, 24, 25, 26
- Node note  [note] Smooth openness suffices for Proposition 3.5. See GE-S3-C2 for the stronger assertion in the reference proof.

## GE-S3-select: Smooth generic selection with a fixed test

**statement-specified · v1 · off queue**

In every nonempty relatively open set in C select a smooth metric with generic jets and transversality and a prime orbit with a negative compact test. Keep that test even when its support spans several periods.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:208-227
- Statement inputs  GE-D1-region (accepted, geometry), GE-D2-index (statement-frozen, jacobi), GE-D2-KS (statement-specified, dynamics), GE-D2-jet (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-KS, GE-D2-jet
- Proof inputs  GE-S3-baire (statement-specified, density), GE-S1-generic (statement-specified, main), GE-C3.2 (statement-specified, support), GE-T2.11 (statement-specified, literature), GE-L2.12 (statement-specified, dynamics), GE-L2.3 (statement-specified, jacobi), GE-S2-closed (statement-frozen, jacobi)
- Frozen or accepted elsewhere  GE-D1-region in geometry, GE-D2-index in jacobi, GE-S2-closed in jacobi
- External obligations  GE-T2.11 (statement-specified, literature), GE-T2.8 (statement-specified, literature), GE-X-blpExpansion (statement-specified, literature), GE-X-blpSmoothProjection (statement-specified, literature), GE-X-liStaffa (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  60, 61, 74, 80, 79, 23, 24, 13, 11, 12, 51, 19, 20, 21

## GE-S3-C2: Persistence in the C² topology

**statement-specified · v1 · off queue**

At a smooth metric with a hyperbolic periodic orbit carrying a strict negative index test and an off-orbit transverse homoclinic on the designated oriented surface, these three properties persist for all smooth metrics sufficiently close in C² downstairs, using the fixed pullback if needed.

- Source  §3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-304
- Statement inputs  GE-D1-metric (accepted, geometry), GE-D2-KS (statement-specified, dynamics), GE-D2-index (statement-frozen, jacobi), GE-D2-cover (statement-specified, measures), GE-D2-return (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-KS, GE-D2-cover, GE-D2-return
- Proof inputs  GE-S3-cross (statement-specified, density), GE-S2-persist (statement-frozen, jacobi), GE-S3-sequences (statement-specified, density)
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D2-index in jacobi, GE-S2-persist in jacobi
- External obligations  GE-X-symplecticReturn (statement-specified, literature)
- API  56, 57, 28, 77, 80, 81, 51, 13, 11, 12, 23, 24, 25, 26, 14, 15, 16, 17, 18
- Node note  None at statement level. The proof obligations above remain.

## Declaration index

1. `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.branch_graph` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/BranchGraph.lean:34`
2. `GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.crossing` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Crossing.lean:49`
3. `GrassmannianEquidistribution.Saddle.stable_graph` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Graph.lean:54`
4. `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.off_orbit` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Homoclinic.lean:41`
5. `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53`
6. `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.persistence` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Persistence.lean:32`
7. `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.flipped_saddle` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Reverse.lean:83`
8. `GrassmannianEquidistribution.Saddle.stable_sequences` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/StableSequences.lean:25`
9. `GrassmannianEquidistribution.EmbeddedFlow.BranchCoordinates.tangent_arc` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Tangent.lean:36`
10. `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.hyperbolic` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Variation.lean:55`
11. `GrassmannianEquidistribution.SmoothMetric.transverse` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:30`
12. `GrassmannianEquidistribution.SmoothMetric.HasTransverseHomoclinic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:33`
13. `GrassmannianEquidistribution.SmoothMetric.KupkaSmale` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:48`
14. `GrassmannianEquidistribution.SmoothMetric.ReturnChart` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:35`
15. `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:38`
16. `GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:42`
17. `GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45`
18. `GrassmannianEquidistribution.SmoothMetric.IrrationalElliptic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:47`
19. `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:37`
20. `GrassmannianEquidistribution.SmoothMetric.TwistJet` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:47`
21. `GrassmannianEquidistribution.SmoothMetric.GenericJets` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:55`
22. `GrassmannianEquidistribution.SmoothMetric.IsAnalytic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/AnalyticMetric.lean:25`
23. `GrassmannianEquidistribution.SmoothMetric.normalIndex` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:30`
24. `GrassmannianEquidistribution.SmoothMetric.negativeIndex` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:33`
25. `GrassmannianEquidistribution.OrientationLift.metric` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:79`
26. `GrassmannianEquidistribution.OrientationLift.sphereProjection` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:103`
27. `GrassmannianEquidistribution.SmoothMetric.radial` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:94`
28. `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23`
29. `GrassmannianEquidistribution.SmoothMetric` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:30`
30. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`
31. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`
32. `GrassmannianEquidistribution.smoothMetric_completelyMetrizable` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean:32`
33. `GrassmannianEquidistribution.smoothMetric_baire` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean:44`
34. `GrassmannianEquidistribution.SmoothMetric.angular` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:33`
35. `GrassmannianEquidistribution.SmoothMetric.liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`
36. `GrassmannianEquidistribution.SmoothMetric.grassmannianProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:42`
37. `GrassmannianEquidistribution.SmoothMetric.admissible` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44`
38. `GrassmannianEquidistribution.orbitProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:26`
39. `GrassmannianEquidistribution.symmetrizedOrbit` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:30`
40. `GrassmannianEquidistribution.ProjectedEquidistributed` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean:23`
41. `GrassmannianEquidistribution.analytic_metric_density` — `formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean:54`
42. `GrassmannianEquidistribution.projectedEquidistributed_of_unique_admissible` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean:27`
43. `GrassmannianEquidistribution.uniqueness_metrics_isGδ` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:35`
44. `GrassmannianEquidistribution.cumulative_tendsto_of_unique_admissible` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:61`
45. `GrassmannianEquidistribution.rigidity_of_marked` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Analytic.lean:37`
46. `GrassmannianEquidistribution.exists_analytic_model` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/AnalyticModel.lean:26`
47. `GrassmannianEquidistribution.proposition35_on_analytic_model` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Approximation.lean:56`
48. `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn.area` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Cycles.lean:36`
49. `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn.flow_cycles` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Cycles.lean:46`
50. `GrassmannianEquidistribution.density_of_analytic_models` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Density.lean:30`
51. `GrassmannianEquidistribution.SmoothMetric.HasMarkedHomoclinic` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Homoclinic.lean:31`
52. `GrassmannianEquidistribution.SmoothMetric.homoclinic_or_lift` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Homoclinic.lean:39`
53. `GrassmannianEquidistribution.SmoothMetric.TwistJet.hyperbolic_near` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean:33`
54. `GrassmannianEquidistribution.SmoothMetric.hyperbolic_with_test` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean:64`
55. `GrassmannianEquidistribution.smooth_marked_in_open` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Marked.lean:31`
56. `GrassmannianEquidistribution.SmoothMetric.continued_homoclinic` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:32`
57. `GrassmannianEquidistribution.SmoothMetric.isOpen_markedHomoclinic` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:84`
58. `GrassmannianEquidistribution.proposition35` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Proof.lean:34`
59. `GrassmannianEquidistribution.SmoothMetric.smooth_ambientMotion` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialFamily.lean:48`
60. `GrassmannianEquidistribution.generic_negative_orbit` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Selection.lean:34`
61. `GrassmannianEquidistribution.select_negative_orbit` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Selection.lean:56`
62. `GrassmannianEquidistribution.SmoothMetric.geodesic_section` — `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/TransverseDisk.lean:38`
63. `Flow.PeriodicTrajectory` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:320`
64. `Bundle.ContMDiffRiemannianMetric.chartCkTopology` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean:112`
65. `Flow` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:84`
66. `MeasureTheory.ProbabilityMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean:102`
67. `BaireSpace` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/Defs/Basic.lean:245`
68. `IsGδ` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/GDelta/Basic.lean:64`
69. `residual` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/GDelta/Basic.lean:164`
70. `TopologicalSpace.IsCompletelyMetrizableSpace` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/Metrizable/CompletelyMetrizable.lean:161`
71. `GrassmannianYangyang.admissible` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Admissible.lean:22`
72. `GrassmannianYangyang.lineProbability` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/LineProbability.lean:20`
73. `GrassmannianYangyang.liouville` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean:19`
74. `GrassmannianYangyang.NoConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean:18`
75. `GrassmannianYangyang.ProjectedEquidistributed` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ProjectedEquidistributed.lean:17`
76. `GrassmannianYangyang.radial` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Radial.lean:17`
77. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`
78. `GrassmannianYangyang.UnitSphere` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean:17`
79. `GrassmannianYangyang.closedNoConjugate` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean:17`
80. `GrassmannianYangyang.normalIndex` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean:20`
81. `GrassmannianYangyang.normalIndexPersistence` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndexPersistence.lean:19`
82. `GrassmannianYangyang.proposition35` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition35.lean:20`

## Source lines

### `overleaf/sections/01-introduction.tex:97-97`

~~~tex
\begin{theorem}\label{thm:rigidity}
~~~

### `overleaf/sections/02-preliminaries.tex:299-305`

~~~tex
The first return germ $\Phi$ on a disk transverse to a prime orbit
preserves the area form induced by the differential of the geodesic
contact form. The multipliers of the $q$th iterate are the eigenvalues
of $D\Phi^q$ at the fixed point. A return is nondegenerate if neither
multiplier is $1$, hyperbolic if both lie off the unit circle, and
elliptic if they are nonreal and lie on it. In the elliptic case
irrationality means that neither multiplier is a root of unity.
~~~

### `overleaf/sections/03-conjugate-points.tex:112-115`

~~~tex
\begin{proposition}\label{prop:density}
The set $\{g\in\mathcal C:\mathcal P_g=\{\LiouvilleProb{g}\}\}$
is dense in $\mathcal C$.
\end{proposition}
~~~

### `paper/sections/03-conjugate-points.tex:203-206`

~~~tex
\begin{proposition}\label{prop:density}
The set $\{g\in\mathcal C:\mathcal P_g=\{m_g\}\}$ is dense in
$\mathcal C$.
\end{proposition}
~~~

### `paper/sections/03-conjugate-points.tex:208-329`

~~~tex
\begin{proof}
Let $\mathcal U$ be a nonempty relatively open subset of $\mathcal C$.
By Section~\ref{sec:measures} it is open in $\Met^\infty(M)$,
a Baire space since it is an open subset of the Fr\'echet space of
smooth symmetric two-tensors. Choose $g_0\in\mathcal U$ in both the
residual set of Section~\ref{sec:inputs} and that of
\cite[Theorem~1.1]{LiStaffa}. The latter supplies a base-equidistributed
sequence, also for continuous tests by uniform approximation.

By Corollary~\ref{cor:negative} and \eqref{eq:index}, there are a
periodic unit vector $z$, a compact interval $[a,b]$ and
$f\in C_c^\infty((a,b))$ such that
\[
 \int_a^b\bigl(|f'(t)|^2-K_{g_0}(\gamma_z(t))f(t)^2\bigr)\,dt<0 .
\]
Keep $[a,b]$ and $f$ fixed. The inequality holds throughout a
neighborhood of $(g_0,z)$ in the $C^2$ metric and initial vector
topologies by Section~\ref{sec:measures}. The interval may span
several periods, and a parallel unit normal along it suffices even
for a one-sided geodesic.

If $z$ is hyperbolic, mark it on its orbit. Otherwise take a small
transverse disk through $z$ and the local return near the prime
period. The return preserves the area given by the restriction of
$d\lambda$ for the geodesic contact form $\lambda$
\cite[pp.~766--767]{Contreras}. Indeed, the variable return time
contributes only a flow-direction term, annihilated by $d\lambda$.
At any cycle the derivative of a closing iterate represents the
linearized flow modulo the flow direction at the sum of the return
times. This sum is a positive multiple of the prime period of the
resulting closed orbit. Thus Section~\ref{sec:inputs} gives
nondegeneracy for every closing iterate, and a hyperbolic cycle gives
a hyperbolic flow orbit. By the local lemma in that section choose
a hyperbolic periodic point on the disk close enough to $z$ for the
same index inequality to hold. Mark this point on its orbit.
In either case let $\Gamma$ be the marked hyperbolic orbit.

If $M$ is nonorientable, pass to its connected orientation double
cover with the pullback of $g_0$. We check the Kupka--Smale property
for this particular metric. Over a prime orbit of period $T$ the
time-$T$ map permutes the two points above a mark. Thus there are
two lifts of prime period $T$ or one of prime period $2T$, and every
periodic orbit upstairs arises this way. The lifted return germs
are conjugate to the downstairs return or its square. No multiplier
upstairs is a root of unity, and hyperbolicity is preserved in both
directions. A hyperbolic return and its square have the same local
stable and unstable germs. Transport by the flow therefore identifies
the corresponding tangent planes under the covering on the global
manifolds. Transversality follows from Section~\ref{sec:inputs} even
for distinct lifts projecting to the same orbit. Choose a lift of
$\Gamma$ through a lift of its mark. Its index test is unchanged
by local isometry.

On the resulting oriented surface, which is $M$ itself if orientable,
the metric is smooth and Kupka--Smale. Contreras and Oliveira
\cite[Theorem~A]{CO} give a homoclinic point off the chosen orbit.
The intersection is transverse by the equal-orbit case of the
Kupka--Smale condition.

Only the marked hyperbolic orbit, its strict index inequality and
this transverse intersection are needed from now on. All three persist
under sufficiently small $C^2$ perturbations downstairs. Pullback to
the fixed cover is continuous. By the geodesic equation the vector
fields vary in $C^1$, and so do the return maps on fixed transverse
sections by the implicit function theorem. On a section at the
mark the hyperbolic fixed point continues, retaining the strict
inequality.

For continuity of the stable arcs in the $C^1$ topology, we use
the sequence construction of \cite[Sections~2--3]{AbbondandoloMajer}.
Recenter each return $\Phi$ at the continued fixed point. Write
$c_0$ for the space of null sequences $x=(x_j)_{j\ge0}$ in the
section coordinates, with the supremum norm.

On a neighborhood of zero in $c_0$ consider the map
\[
 x\longmapsto\bigl(\operatorname{pr}^s x_0,\,
                   (x_{j+1}-\Phi(x_j))_{j\ge0}\bigr)
\]
where $\operatorname{pr}^s$ projects onto the original
stable space $E^s$ along the unstable space. The map into
$E^s\times c_0$ is $C^1$ jointly in $x$ and the $C^1$ map $\Phi$
fixing zero, by uniform continuity of $D\Phi$ on a closed disk.
At the original return and the zero sequence the derivative in $x$
is invertible. One solves the stable recurrence forward from the
prescribed stable component and the unstable recurrence backward
from infinity, with geometrically summable bounds in both directions.
Setting the sequence component of the image to zero, the implicit
function theorem gives the local stable arc of initial points, varying
continuously in $C^1$. Apply the same argument to inverse returns
for the unstable arc.

In a section through the homoclinic point disjoint from the orbit,
the two crossing arcs are obtained by following
pieces of these local manifolds for finite forward and backward times
and projecting along the flow. Their transverse crossing persists
away from the continued orbit.

Since $M$ is compact, a basic smooth neighborhood imposes only
finitely many derivative bounds. Choose a finite $r\ge2$ and a $C^r$
ball about $g_0$ small enough for the preceding persistence and with
all its smooth metrics in $\mathcal U$. By Whitney
\cite[Section~8, Theorem~1]{Whitney} choose a compatible analytic
structure and analytic embedding $\iota:M\hookrightarrow\mathbb R^N$.
Identify $T_xM$ with its image and let $P_x$ be orthogonal projection
onto it. Since $v=\sum_j d\iota_j(v)P_xe_j$ for a tangent vector $v$,
\[
 g_0=\sum_{j,k}a_{jk}\,d\iota_j\otimes d\iota_k,\qquad
 a_{jk}(x)=g_0(P_xe_j,P_xe_k).
\]
Approximate the coefficients for $j\le k$ in $C^r$ by analytic
functions \cite[Section~8, Theorem~2(a),(d)]{Whitney} and extend by
symmetry. For a sufficiently close approximation the resulting tensor
$g$ is positive definite and lies in the ball. Its pullback, when
needed, is analytic in the lifted atlas.

Proposition~\ref{prop:analytic} gives uniqueness on the oriented
surface. In the double cover case, the probability lift of every
$\mu\in\mathcal P_g$ from Section~\ref{sec:measures} must therefore
equal $m_{\widehat g}$. Pushing down gives $\mu=m_g$. Thus
$g\in\mathcal U$ and $\mathcal P_g=\{m_g\}$.
\end{proof}
~~~

### `paper/sections/03-conjugate-points.tex:331-345`

~~~tex
\begin{proof}[Proof of Theorem~\ref{thm:rigidity}]
For each $n\ge1$ the set
\[
 B_n=\{g\in\Met^\infty(M):d_w(\mu,m_g)\ge1/n
                   \text{ for some }\mu\in\mathcal P_g\}
\]
is closed by compactness of $\Prob(Y)$, the closed graph property
in Section~\ref{sec:measures} and weak continuity of $m_g$.
Consequently
\[
 \{g:\mathcal P_g=\{m_g\}\}
   =\bigcap_{n\ge1}\bigl(\Met^\infty(M)\setminus B_n\bigr)
\]
is a $G_\delta$, dense in $\mathcal C$ by
Proposition~\ref{prop:density}.
~~~

### `paper/sections/03-conjugate-points.tex:347-360`

~~~tex
At any such metric, let $\{\gamma_j\}$ be base-equidistributed.
Form the length-weighted averages
\begin{equation}\label{eq:averages}
 \frac{\sum_{j=1}^N\ell_g(\gamma_j)\,\eta_{\gamma_j}}
      {\sum_{j=1}^N\ell_g(\gamma_j)} .
\end{equation}
Each average is invariant under the geodesic flow and reversal.
Its projection to $M$ converges to normalized area by base
equidistribution. Thus every weak subsequential limit satisfies
\eqref{eq:conditions} and equals $m_g$. Compactness gives convergence
of the whole sequence. Under $(x,v)\mapsto(x,[v])$ the two
directions in \eqref{eq:orbital} have the same image. Pushing
\eqref{eq:averages} forward therefore proves \eqref{eq:grassmannian}.
\end{proof}
~~~

### `paper/sections/06-conclusion.tex:36-41`

~~~tex
Finally, $\mathcal C\cup\mathcal O=
\Met^\infty(M)\setminus\partial\mathcal N$ is open and dense.
A relatively meagre subset of either open set is meagre in the
ambient space. The two exceptional sets together with the nowhere
dense boundary $\partial\mathcal N$ are therefore meagre. Take
$\mathcal R$ to be a dense $G_\delta$ in their complement.
~~~

## Action and ownership

The density lead can prepare the ready statements, keeping generic selection downstairs. Dynamics supplies the return, jet and Kupka–Smale interfaces. Measures supplies the orientation cover. The coordinator handles cross-package freezes and external assignments. The strict marked predicate alone leaves the stated C² persistence obligation open.