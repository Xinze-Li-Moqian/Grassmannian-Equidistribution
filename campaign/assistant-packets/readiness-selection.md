# Selection readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Blueprint snapshot at `68639d690b892d698feea1f8532b6e400689de9b`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. The live checker queue was compared with the committed node metadata. This packet covers the whole package, including later dependent nodes. Ready entries show the checker stage, including sketch or proof work on frozen statements. Review and formal freeze remain separate.

**Ready (4/14)**  GE-P5.3, GE-S5-distinct, GE-S5-move, GE-S5-residual

**Package blockers reported by checker**  GE-D2-return, GE-D4-L, GE-D4-curve, GE-D4-length, GE-D4-mass, GE-D4-push, GE-D5-class, GE-D5-conformal, GE-L2.1, GE-L4.1, GE-L4.2, GE-L5.1, GE-L5.2, GE-P4.3, GE-S2-cont, GE-S4-crofton, GE-S4-density, GE-S4-orbit, GE-S4-pair, GE-S5-axis, GE-S5-exist

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

GE-P5.3 and GE-S5-move already have frozen targets. The reference law transports the symmetrized probability of an entire marked period from g to r. The movement statement asks for a witness in each neighborhood. GE-S5-continue concerns a prescribed period. The GE-S5-move note about adding the axis and continuity is historical. Both appear in its proof inputs at this snapshot. For current-dependent entries, compact tests and invariance are component APIs only.

The cross-package line includes both statement and proof inputs at frozen or later status. A frozen proof input can still lack a proof. Strict adaptations are leads for comparison. The declaration index also includes existing frozen targets where located.

Shared API for the package  35, 13, 42, 15, 14, 37, 34, 39

## GE-P5.3: Proposition 5.3 · Nearby metric selection

**statement-frozen · v1 · expansion**

Each $g\in\mathcal O$ admits metrics $h_j\in\mathcal O$ and
closed $h_j$-geodesics $\gamma_j$ with
$$
 h_j\longrightarrow g\ \text{smoothly},\qquad
 \eta_{\gamma_j}\rightharpoonup \mathfrak{m}_{g} .
$$

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:21-28 · paper/sections/05-selection.tex:3-7 · paper/sections/05-selection.tex:118-203
- Statement inputs  GE-D4-chi (accepted, geometry), GE-D1-region (accepted, geometry), GE-D1-metric (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D2-ref (accepted, geometry), GE-D2-radial (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-sphere (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S5-normalize (statement-specified, selection)
- Frozen or accepted elsewhere  GE-D4-chi in geometry, GE-D1-region in geometry, GE-D1-metric in geometry, GE-D1-orbit in geometry, GE-D2-ref in geometry, GE-D2-radial in geometry, GE-D1-liouville in geometry, GE-D1-flow in geometry, GE-D1-sphere in geometry
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  31, 57, 52, 48, 51, 47, 50, 49, 46, 45, 54, 16, 23, 24, 26, 11, 19, 20, 21, 22
- Node note  [note] The χ<0 convention is inherited from §5. The hsel premise in the existing reduction ranges over all surfaces. Use the nonnegative case separately.

## GE-S5-distinct: Extract distinct geometric images

**statement-specified · v1 · statement**

From any sequence converging individually to Liouville, extract one with injective base traces. A trace misses an open set of positive area, so Portmanteau precludes infinitely many repeats.

- Source  §5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:218-224
- Statement inputs  GE-D1-sym (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D1-base (accepted, geometry), GE-D1-flow (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- Frozen or accepted elsewhere  GE-D1-sym in geometry, GE-D1-liouville in geometry, GE-D1-base in geometry, GE-D1-flow in geometry
- External obligations  none
- API  30, 28, 29, 53, 46, 44, 45, 23, 24, 19, 20, 21, 22
- Node note  [note] Taking primitive representatives is optional for the stated conclusion. The paper also mentions singularity, stronger than the open-complement argument.

## GE-S5-move: Persistence in weak orbital neighborhoods

**statement-frozen · v1 · expansion**

For any reference r, metric g in O, marked orbit a of g and neighborhood U of its reference probability, every sufficiently nearby h in O has a marked orbit with reference probability in U.

- Source  §5 thm:individual (overleaf/sections/01-introduction.tex:113) · overleaf/sections/05-selection.tex:31 · paper/sections/05-selection.tex:97-104 · paper/sections/05-selection.tex:211-214
- Statement inputs  GE-D2-ref (accepted, geometry), GE-D1-orbit (accepted, geometry), GE-D1-region (accepted, geometry), GE-D1-metric (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-sphere (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S5-continue (statement-specified, selection), GE-S6-empty (statement-frozen, conclusion), GE-S5-axis (statement-specified, geodesics), GE-S2-cont (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D2-ref in geometry, GE-D1-orbit in geometry, GE-D1-region in geometry, GE-D1-metric in geometry, GE-D1-flow in geometry, GE-D1-sphere in geometry, GE-S6-empty in conclusion
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  31, 56, 50, 47, 48, 51, 45, 54, 55, 26, 23, 24, 16
- Node note  [filled] The empty case, nontrivial marked class and normalization are accounted for above. For the proof graph add GE-S5-axis and GE-S2-cont as proof inputs alongside GE-S6-empty and GE-S5-continue. The axis and continuity inputs already exist. The continuation interface must expose the local section point and marked time as in its Statement.
- [note] Proposed internal GE-S5-referenceLaw in package selection, consumed by GE-S5-move if Step 3 is split out. For any fixed r, relative open V⊆O and family b(h) of marked h-orbits with h↦radial(h,r)b(h).point and h↦b(h).period continuous on V, h↦referenceOrbit(r,h,b(h)) is weakly continuous on V. Statement inputs GE-D2-ref, GE-D2-radial, GE-D1-orbit and GE-D1-region. Proof inputs GE-S2-cont, GE-D1-sym and GE-D1-reverse. This helper takes no orbit existence or selection conclusion as a premise.

## GE-S5-residual: Open dense weak approximation sets for χ<0

**statement-specified · v1 · statement**

For χ<0 the metrics in O admitting a single orbit within 1/k of their own Liouville probability form an open dense set for each k≥1. Intersect and choose witnesses to obtain individual weak convergence.

- Source  §5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:205-219
- Statement inputs  GE-D1-region (accepted, geometry), GE-D2-ref (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D4-chi (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-P5.3 (statement-frozen, selection), GE-S5-move (statement-frozen, selection), GE-S2-cont (statement-specified, measures)
- Frozen or accepted elsewhere  GE-D1-region in geometry, GE-D2-ref in geometry, GE-D1-liouville in geometry, GE-D4-chi in geometry
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseIndex (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  32, 31, 48, 50, 46, 52, 57, 56, 16, 26, 19, 20, 21, 22

## GE-S5-normalize: Remove the positive weights

**statement-specified · v1 · off queue**

Divide by the mass converging to A_g>0. The factors wₙℓₙ cancel and the individual symmetrized probabilities converge on every fixed reference bundle.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:200-202
- Statement inputs  GE-D1-sym (accepted, geometry), GE-D1-liouville (accepted, geometry), GE-D4-mass (statement-specified, currents), GE-D2-ref (accepted, geometry), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  GE-D4-mass
- Proof inputs  GE-S5-limit (statement-specified, selection)
- Frozen or accepted elsewhere  GE-D1-sym in geometry, GE-D1-liouville in geometry, GE-D2-ref in geometry, GE-D1-metric in geometry
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  53, 46, 50, 51, 41, 23, 24, 19, 20, 21, 22, 27, 17, 18, 26
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S5-continue: Continuation at a prescribed period

**statement-specified · v1 · off queue**

Continue a marked orbit by the section implicit function theorem near its given period, also for powers. Obtain continuity in the smooth topology and smooth dependence on each finite-dimensional smooth family. The class is locally constant.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:97-104
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D2-return (statement-specified, dynamics), GE-D1-region (accepted, geometry), GE-D1-metric (accepted, geometry), GE-D1-orbit (accepted, geometry)
- Direct freeze blockers  GE-D5-class, GE-D2-return
- Proof inputs  GE-L5.2 (statement-specified, geodesics)
- Frozen or accepted elsewhere  GE-D1-region in geometry, GE-D1-metric in geometry, GE-D1-orbit in geometry
- External obligations  GE-X-greenLine (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  1, 12, 48, 51, 47, 8, 9, 10, 36, 2, 3, 4, 5, 6, 16, 23, 24
- Node note  No extension beyond the §5 hypothesis is needed for selection.

## GE-S5-moments: Simultaneous weighted moments

**statement-specified · v1 · off queue**

For the same maximizer tₙ and every chosen i, the weighted orbit integral equals ∫fᵢ exp(Σ(tₙ)ⱼfⱼ)dA_g+2(tₙ)ᵢ and converges to ∫fᵢ dA_g.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:171-177
- Statement inputs  GE-D1-area (accepted, geometry), GE-D5-class (statement-specified, geodesics), GE-D5-conformal (statement-specified, geodesics), GE-D1-region (accepted, geometry)
- Direct freeze blockers  GE-D5-class, GE-D5-conformal
- Proof inputs  GE-S5-variation (statement-specified, selection), GE-S5-penalty (statement-specified, selection)
- Frozen or accepted elsewhere  GE-D1-area in geometry, GE-D1-region in geometry
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  43, 48, 17, 18, 8, 9, 10, 36, 7, 16
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S5-current: Fixed single-curve approximation and length limit

**statement-specified · v1 · off queue**

Choose positive weights wₙ and classes cₙ independently of h with wₙcₙ→C_g. Then Fₙ(h)=wₙℓ_h(cₙ)→ℓ_h(C_g) at every h in N.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:127-141
- Statement inputs  GE-D4-L (statement-specified, currents), GE-D4-length (statement-specified, currents), GE-D4-curve (statement-specified, currents)
- Direct freeze blockers  GE-D4-L, GE-D4-length, GE-D4-curve
- Proof inputs  GE-S4-density (statement-specified, currents), GE-S4-pair (statement-specified, currents), GE-S4-crofton (statement-specified, currents)
- Frozen or accepted elsewhere  none
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  27, 40, 38
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S5-diagonal: Diagonal selection of metrics and orbits

**statement-specified · v1 · off queue**

Use a countable dense smooth family starting with 1, smooth seminorm bounds and strictly increasing indices. The same weighted measures have mass tending to A_g, base laws tending to area and endpoint currents tending to C_g.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:179-193
- Statement inputs  GE-D4-L (statement-specified, currents), GE-D4-push (statement-specified, currents), GE-D1-area (accepted, geometry), GE-D1-sym (accepted, geometry), GE-D4-curve (statement-specified, currents), GE-D2-radial (accepted, geometry)
- Direct freeze blockers  GE-D4-L, GE-D4-push, GE-D4-curve
- Proof inputs  GE-S5-moments (statement-specified, selection), GE-S4-orbit (statement-specified, currents), GE-S5-current (statement-specified, selection)
- Frozen or accepted elsewhere  GE-D1-area in geometry, GE-D1-sym in geometry, GE-D2-radial in geometry
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  43, 53, 49, 27, 40, 38, 17, 18, 23, 24, 11
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S5-limit: Every cluster equals unnormalized Liouville

**statement-specified · v1 · off queue**

Bounded finite mass on the compact reference bundle gives weak subsequential compactness. Each limit inherits invariances, base area and C_g, forcing L_g by angular rigidity. Hence the full sequence converges.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:195-200
- Statement inputs  GE-D4-L (statement-specified, currents), GE-D4-push (statement-specified, currents), GE-D4-mass (statement-specified, currents), GE-D2-radial (accepted, geometry)
- Direct freeze blockers  GE-D4-L, GE-D4-push, GE-D4-mass
- Proof inputs  GE-S5-diagonal (statement-specified, selection), GE-L2.1 (statement-specified, measures), GE-L4.1 (statement-specified, currents), GE-P4.3 (statement-specified, angular)
- Frozen or accepted elsewhere  GE-D2-radial in geometry
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  49, 41, 27, 40, 38, 17, 18, 11
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S5-log: Log comparison in a fixed conformal family

**statement-specified · v1 · off queue**

For positive weighted single-class lengths in a closed conformal ball in O, abs(log Fₙ(g_t)−log Fₙ(g_a))≤‖Σ(tᵢ−aᵢ)fᵢ‖∞ by testing each minimizer at the other metric.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:143-154
- Statement inputs  GE-D5-conformal (statement-specified, geodesics), GE-D4-length (statement-specified, currents), GE-D4-curve (statement-specified, currents)
- Direct freeze blockers  GE-D5-conformal, GE-D4-length, GE-D4-curve
- Proof inputs  GE-L5.1 (statement-specified, geodesics), GE-S4-crofton (statement-specified, currents), GE-S5-exist (statement-specified, geodesics)
- Frozen or accepted elsewhere  none
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  33, 7, 40, 38

## GE-S5-penalty: Interior maximizing parameters tend to zero

**statement-specified · v1 · off queue**

Subtract ∫exp(Σ tᵢfᵢ)dA_g and ‖t‖² from Fₙ(g_t). The limiting function is at most −‖t‖² and equals zero at zero. Any maximizers converge to zero and eventually lie in the interior.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:158-170
- Statement inputs  GE-D5-conformal (statement-specified, geodesics), GE-D4-length (statement-specified, currents), GE-D1-area (accepted, geometry), GE-D4-curve (statement-specified, currents)
- Direct freeze blockers  GE-D5-conformal, GE-D4-length, GE-D4-curve
- Proof inputs  GE-S5-uniform (statement-specified, selection), GE-L4.2 (statement-specified, currents), GE-S4-crofton (statement-specified, currents)
- Frozen or accepted elsewhere  GE-D1-area in geometry
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  43, 33, 7, 40, 38, 17, 18
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S5-uniform: Uniform convergence on compact parameter balls

**statement-specified · v1 · off queue**

With f₁=1 choose a closed ball having a neighborhood in O. The comparison and convergence at zero to positive A_g imply uniform boundedness and equicontinuity, hence uniform convergence on the ball.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:143-156
- Statement inputs  GE-D5-conformal (statement-specified, geodesics), GE-D4-length (statement-specified, currents), GE-D4-curve (statement-specified, currents)
- Direct freeze blockers  GE-D5-conformal, GE-D4-length, GE-D4-curve
- Proof inputs  GE-S5-log (statement-specified, selection), GE-S5-current (statement-specified, selection)
- Frozen or accepted elsewhere  none
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  33, 7, 40, 38
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S5-variation: Conformal first variation of marked length

**statement-specified · v1 · off queue**

For each class separately on a conformal ball in O, ∂ᵢℓ_{g_t}(c)=∫_{γ_c(g_t)} fᵢ ds. The closed curve variation vanishes and the metric variation contributes fᵢ per unit arclength.

- Source  §5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-116
- Statement inputs  GE-D5-class (statement-specified, geodesics), GE-D5-conformal (statement-specified, geodesics), GE-D4-length (statement-specified, currents), GE-D1-metric (accepted, geometry), GE-D1-region (accepted, geometry)
- Direct freeze blockers  GE-D5-class, GE-D5-conformal, GE-D4-length
- Proof inputs  GE-S5-continue (statement-specified, selection), GE-S4-crofton (statement-specified, currents), GE-S5-exist (statement-specified, geodesics)
- Frozen or accepted elsewhere  GE-D1-metric in geometry, GE-D1-region in geometry
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-greenLine (statement-specified, literature), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature), GE-X-primeReturnPerturbation (statement-specified, literature), GE-X-symplecticReturn (statement-specified, literature)
- API  33, 51, 48, 8, 9, 10, 36, 7, 40, 38, 16
- Node note  None at statement level. The proof obligations above remain.

## Declaration index

1. `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` — `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53`
2. `GrassmannianEquidistribution.SmoothMetric.ReturnChart` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:35`
3. `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:38`
4. `GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:42`
5. `GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45`
6. `GrassmannianEquidistribution.SmoothMetric.IrrationalElliptic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:47`
7. `GrassmannianEquidistribution.SmoothMetric.conformal` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:30`
8. `GrassmannianEquidistribution.SmoothMetric.traversal` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:34`
9. `GrassmannianEquidistribution.SmoothMetric.represents` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:43`
10. `GrassmannianEquidistribution.SmoothMetric.loopLength` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:47`
11. `GrassmannianEquidistribution.SmoothMetric.radial` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:94`
12. `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23`
13. `GrassmannianEquidistribution.SmoothMetric` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:30`
14. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`
15. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`
16. `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:118`
17. `GrassmannianEquidistribution.SmoothMetric.area` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:68`
18. `GrassmannianEquidistribution.SmoothMetric.areaProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:86`
19. `GrassmannianEquidistribution.SmoothMetric.angular` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:33`
20. `GrassmannianEquidistribution.SmoothMetric.liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`
21. `GrassmannianEquidistribution.SmoothMetric.grassmannianProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:42`
22. `GrassmannianEquidistribution.SmoothMetric.admissible` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:44`
23. `GrassmannianEquidistribution.orbitProbability` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:26`
24. `GrassmannianEquidistribution.symmetrizedOrbit` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:30`
25. `GrassmannianEquidistribution.ProjectedEquidistributed` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean:23`
26. `GrassmannianEquidistribution.SmoothMetric.referenceOrbit` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ReferenceOrbit.lean:24`
27. `GrassmannianEquidistribution.SmoothMetric.unnormalizedLiouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Unnormalized.lean:29`
28. `GrassmannianEquidistribution.SmoothMetric.trace_ne_univ` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:38`
29. `GrassmannianEquidistribution.SmoothMetric.base_orbit_zero` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:55`
30. `GrassmannianEquidistribution.SmoothMetric.distinct_subsequence` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:68`
31. `GrassmannianEquidistribution.theorem14_of_selection` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31`
32. `GrassmannianEquidistribution.residual_individual_of_selection` — `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Residual.lean:40`
33. `GrassmannianEquidistribution.SmoothMetric.conformal_traversal_length` — `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean:73`
34. `Flow.PeriodicTrajectory` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:320`
35. `Bundle.ContMDiffRiemannianMetric.chartCkTopology` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean:112`
36. `FundamentalGroup` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean:34`
37. `Flow` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:84`
38. `MeasureTheory.SMulInvariantMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Group/Defs.lean:59`
39. `MeasureTheory.ProbabilityMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean:102`
40. `CompactlySupportedContinuousMap` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/ContinuousMap/CompactlySupported.lean:40`
41. `MapClusterPt` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/Defs/Filter.lean:283`
42. `residual` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/GDelta/Basic.lean:164`
43. `GrassmannianYangyang.area` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean:17`
44. `GrassmannianYangyang.baseProjection` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean:17`
45. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
46. `GrassmannianYangyang.liouville` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean:19`
47. `GrassmannianYangyang.MarkedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/MarkedOrbit.lean:17`
48. `GrassmannianYangyang.NoConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean:18`
49. `GrassmannianYangyang.radial` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Radial.lean:17`
50. `GrassmannianYangyang.referenceOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/ReferenceOrbit.lean:20`
51. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`
52. `GrassmannianYangyang.surfaceEuler` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SurfaceEuler.lean:16`
53. `GrassmannianYangyang.symmetrizedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean:18`
54. `GrassmannianYangyang.UnitSphere` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean:17`
55. `GrassmannianYangyang.emptyInteriorOfNonnegativeEuler` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EmptyInteriorOfNonnegativeEuler.lean:17`
56. `GrassmannianYangyang.orbitPersistence` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean:21`
57. `GrassmannianYangyang.proposition53` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition53.lean:24`

## Source lines

### `overleaf/sections/01-introduction.tex:113-113`

~~~tex
\begin{theorem}\label{thm:individual}
~~~

### `overleaf/sections/05-selection.tex:19-19`

~~~tex
% INSERT HERE — Continuation and first variation of length.
~~~

### `overleaf/sections/05-selection.tex:21-28`

~~~tex
\begin{proposition}\label{prop:selection}
Each $g\in\mathcal O$ admits metrics $h_j\in\mathcal O$ and
closed $h_j$-geodesics $\gamma_j$ with
\[
 h_j\longrightarrow g\ \text{smoothly},\qquad
 \eta_{\gamma_j}\rightharpoonup \LiouvilleProb{g} .
\]
\end{proposition}
~~~

### `overleaf/sections/05-selection.tex:31-31`

~~~tex
% WRITE HERE — Proof of Theorem 1.4 (thm:individual) for $\chi(M)<0$.
~~~

### `paper/sections/05-selection.tex:3-7`

~~~tex
Continue to assume $\chi(M)<0$. A free homotopy class determines
a current independently of the metric. To control the base projection
of its orbital measure we differentiate the length of the class.
Inside $\mathcal O$ this is possible for every nontrivial class,
including powers.
~~~

### `paper/sections/05-selection.tex:97-116`

~~~tex
For a closed-curve current $c$ denote its geodesic representative at
$h\in\mathcal O$ by $\gamma_c(h)$, including multiplicity. Since the
linearized return has no eigenvalue one, the implicit function theorem
on a transverse section continues the marked geodesic, using the return
near the prescribed period even for a power. The orbit and period
depend continuously on the metric and smoothly in smooth
finite-dimensional families. The class is locally constant, so
uniqueness identifies the local branches up to parametrization.
In the family
\begin{equation}\label{eq:conformal-family}
 g_t=e^{2\sum_{i=1}^m t_i f_i}g
\end{equation}
with smooth real $f_i$ and $g_t\in\mathcal O$, the first variation is
\begin{equation}\label{eq:length-variation}
 \partial_{t_i}\ell_{g_t}(c)=\int_{\gamma_c(g_t)} f_i\,ds_{g_t}.
\end{equation}
The curve variation vanishes by stationarity, while the metric
variation $2f_i g_t$ contributes $f_i$ per unit of arclength.
The argument applies separately to each $c$ and requires no common
continuation neighborhood for infinitely many curves.
~~~

### `paper/sections/05-selection.tex:118-203`

~~~tex
\begin{proposition}\label{prop:selection}
Each $g\in\mathcal O$ admits metrics $h_j\in\mathcal O$ and
closed $h_j$-geodesics $\gamma_j$ with
\[
 h_j\longrightarrow g\ \text{smoothly},\qquad
 \eta_{\gamma_j}\rightharpoonup m_g .
\]
\end{proposition}

\begin{proof}
By the density theorem of Section~\ref{sec:currents}, choose
individual closed-curve currents $c_n$ with
\begin{equation}\label{eq:approx-current}
 w_nc_n\longrightarrow C_g,\qquad w_n>0 .
\end{equation}
Keep these classes and weights fixed as the metric varies. The
weighted length functions $F_n(h)=w_n\ell_h(c_n)$ satisfy
\begin{equation}\label{eq:length-limit}
 F_n(h)\longrightarrow\ell_h(C_g)
\end{equation}
for every $h\in\mathcal N$ by \eqref{eq:length-current} and
continuity of intersection. We select metrics at which the first
derivatives in \eqref{eq:length-variation} control finitely many
base integrals simultaneously.

Fix smooth real functions $f_1,\ldots,f_m$ with $f_1=1$. Choose a
closed ball $B_r$ of positive radius centered at zero in $\mathbb R^m$
so small that \eqref{eq:conformal-family} lies in $\mathcal O$ on an
open neighborhood of $B_r$. Convergence in \eqref{eq:length-limit}
is uniform on this ball. Indeed, compare the lengths of the same
curve in two metrics and minimize in the class in both directions
using Lemma~\ref{lem:minimizing}. This gives
\begin{equation}\label{eq:log-comparison}
 |\log F_n(g_t)-\log F_n(g_a)|
   \le\left\|\sum_{i=1}^m(t_i-a_i)f_i\right\|_\infty .
\end{equation}
Since $F_n(g)\to A_g>0$, we have uniform boundedness and
equicontinuity, so pointwise convergence on the compact ball is
uniform.

The length bound \eqref{eq:conformal-bound} suggests subtracting
its right side and enforcing a strict maximum at the origin in the
limit. Put
\begin{equation}\label{eq:penalty}
 Q_n(t)=F_n(g_t)-\int_M e^{\sum_i t_i f_i}\,dA_g-|t|^2 .
\end{equation}
The uniform limit satisfies
\[
 Q(t)=\ell_{g_t}(C_g)-\int_M e^{\sum_i t_i f_i}\,dA_g-|t|^2
      \le-|t|^2,\qquad Q(0)=0.
\]
Thus any maximizers $t_n$ of $Q_n$ on $B_r$ tend to zero, since
every limit point maximizes $Q$. They are interior for large $n$.
Differentiating \eqref{eq:penalty} there and using
\eqref{eq:length-variation} gives, for $1\le i\le m$,
\begin{equation}\label{eq:moments}
 w_n\int_{\gamma_{c_n}(g_{t_n})} f_i\,ds_{g_{t_n}}
 =\int_M f_i e^{\sum_j(t_n)_j f_j}\,dA_g+2(t_n)_i
 \longrightarrow\int_M f_i\,dA_g .
\end{equation}

Choose a countable uniformly dense family of smooth real tests
in $C(M)$ starting with $1$. For the first $m$ tests shrink the
ball so that every metric in it differs from $g$ by less than
$1/m$ in the first $m$ seminorms defining the smooth topology.
Choose strictly increasing indices $n(m)$ for which the first $m$
errors in \eqref{eq:moments} are less than $1/m$. Denote the
selected metrics by $h_m$, their geodesics by $\gamma_m$ and the
weighted measures by $\nu_m=w_{n(m)}\nu_{\gamma_m}$.
Then $h_m\to g$ smoothly. The constant test gives
$\nu_m(Y)\to A_g$, so uniform density gives convergence on all
base tests. Together with \eqref{eq:approx-current} we have
\begin{equation}\label{eq:diagonal}
 \pi_*\nu_m\rightharpoonup dA_g,\qquad
 \mathcal C_{h_m}(\nu_m)=w_{n(m)}c_{n(m)}\longrightarrow C_g .
\end{equation}

The bounded masses give weak subsequential compactness on $Y$.
Any limit $\nu$ is invariant for $g$ by \eqref{eq:invariance-limit},
is reversal symmetric and projects to $dA_g$.
Lemma~\ref{lem:current-continuity} and \eqref{eq:diagonal} give
$\mathcal C_g(\nu)=C_g$. Proposition~\ref{prop:angular} now forces
$\nu=L_g$. Thus the whole sequence converges to $L_g$.
Dividing by total mass cancels the weights and yields
$\eta_{\gamma_m}\rightharpoonup L_g/A_g=m_g$.
\end{proof}
~~~

### `paper/sections/05-selection.tex:205-224`

~~~tex
\begin{proof}[Proof of Theorem~\ref{thm:individual} when $\chi(M)<0$]
For $k\ge1$ put
\[
 E_k=\{h\in\mathcal O:\text{some closed }h\text{-geodesic }\gamma
                  \text{ satisfies }d_w(\eta_\gamma,m_h)<1/k\}.
\]
Each $E_k$ is open in $\mathcal O$. By Lemma~\ref{lem:nondegenerate}
the witnessing orbit continues, and both its normalized orbital
measure and $m_h$ vary continuously. Each $E_k$ is dense by
Proposition~\ref{prop:selection}, since $m_{h_j}\rightharpoonup m_g$
along the approximating metrics there. Hence $\bigcap_k E_k$ is
residual in $\mathcal O$.

At a fixed metric $g$ in this intersection choose one witnessing
orbit for each $k$. Their probabilities converge to $m_g$.
A fixed geometric image determines one symmetrized probability,
independent of orientation and iteration, and this probability is
singular with respect to $m_g$. Thus no image occurs infinitely often.
Pass to a subsequence with distinct images and to primitive
representatives to obtain \eqref{eq:individual}.
~~~

## Action and ownership

The selection lead should use the existing frozen targets and check the local continuation data and the distinct-image extraction. The currents and geodesics leads supply current lengths, classes and conformal families. Dynamics supplies the marked return. The coordinator handles any change to frozen interfaces or the proof graph. The optional reference-law split mentioned in the node is unchecked as a separate assignment.