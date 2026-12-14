---
id: GE-S3-selectJets
kind: step
status: accepted
source: none
package: density
statement_inputs: [GE-D1-metric, GE-D2-jet, GE-D2-KS]
proof_inputs: [GE-T2.11, GE-X-symplecticReturn, GE-D2-return]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.selectGenericJets
lean_module: GrassmannianYangyang.Frozen.Paper.SelectGenericJets
provider_target: GrassmannianYangyang.Provider.selectGenericJets
provider_module: GrassmannianYangyang.Provider.Paper.SelectGenericJets
layer: paper
lean_fingerprint: n1:000000005c656553
---

# GE-S3-selectJets: From Contreras chart data to the smooth generic locus

## Statement

For a closed connected smooth surface, the smooth metrics having both generic return jets and transverse intersections form a residual set. In the smooth metric topology, ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M), GenericJets g ∧ g.TransverseIntersections.

## Conventions

Use the chart C∞ topology on smooth metrics. Specialize GE-T2.11 to smooth regularity and one transverse complex direction. On each marked orbit use the geodesic flow's actual marked period, including positive multiples. At an elliptic mark use the whole transverse plane with the canonical contact area normalized in the prescribed disk convention of GE-D2-jet. Transverse intersections include both the equal-orbit and distinct-orbit cases. Select only on the original manifold without imposing orientability.

## Proof

Outline. Specialize the registered Contreras data to a smooth surface, identify its open dense sets in the project topology, and translate the two conclusions into the frozen flow predicates.

### Step 1: Read the registered residual conditions in the chart smooth topology

Justification: Use [GE-T2.11](GE-T2.11.md) with transverse dimension one, smooth metric regularity and the given real two-dimensional model. For a compact chart set, each derivative bound in its metric-open predicate is an open test on the corresponding compact-open continuous-map coordinate of the metric topology. A metric-open set is thus open. Conversely, the induced product topology of these coordinates has a finite intersection of compact-open tests inside each open neighborhood of a metric. In a normed derivative-value space each individual compact-open test has a uniform positive tolerance at the given continuous map, by compactness. Take the largest derivative order and the smallest of those tolerances to get the metric-open predicate. In the identity model the chart and extended-chart tests are the same. Thus each supplied set is open and meets every nonempty smooth open set, hence is dense. Each belongs to the residual filter, which is closed under countable intersections. Work at an arbitrary metric of their intersection.

### Step 2: Identify the coordinate return and its spectrum with the marked flow

Justification: For any marked period, take the projected geodesic of that mark in the registered unit-speed equation. Its chart velocities satisfy the given Christoffel equation, because the spray coefficients are given by the Koszul formula in coordinates. Conversely the registered unit-speed curves coincide with the corresponding spray trajectories by uniqueness for the coordinate equation. The coordinate map taking the disk point and flow time to position and velocity therefore lies in the unit sphere near the mark. Its derivative has rank three by the section-return hypothesis. Since the unit sphere is a three-dimensional regular level set of the tangent norm, the derivative into its local sphere coordinates is invertible. The inverse function theorem produces the regular flow coordinates on that germ. The section identity in GE-T2.11 is the flow-hit identity after differentiating the curves in time at zero. Differentiating this identity along the disk contributes a multiple of the flow velocity from the variable hit time. On the quotient by that velocity, the derivative is the transverse flow derivative. [GE-X-symplecticReturn](GE-X-symplecticReturn.md) gives the normal plane form of the marked return, and the chart transition conjugacy identifies its multipliers with those of the disk. The registered formulation by real and imaginary parts of an eigenvector equals the spectrum of the complexified derivative by splitting the complex equation into its two real parts. Thus the two pairwise distinct eigenvalues from the general third-jet condition give simple returns at every prescribed mark and every positive repeated period.

### Step 3: Realize the elliptic third jet in a smooth contact disk

Justification: At an elliptic return the whole real transverse plane is the center. The registered center dimension is one complex dimension, since there is a unit-circle multiplier and the injective derivative of the center map fits into the real transverse plane of dimension two. The finite-order nonresonance statement specializes to the required powers through order four, and its nonsingular twist matrix specializes to a nonzero scalar. The center form in the registered hypothesis is the expression for the contact area $d\lambda$ in velocity coordinates, with the sign fixed by the order of the coordinate axes. Its preservation by the actual return follows from invariance of $d\lambda$ under the geodesic flow. In differentiating the hit, the terms proportional to the flow direction vanish because $d\lambda$ annihilates that direction. Thus both the registered center coordinates and a smooth local Darboux disk preserve the same area form. A smooth Darboux disk in dimension two can be obtained from an arbitrary smooth transverse disk with area form $a(x,y)\,dx\wedge dy$ by retaining $x$ and replacing $y$ with $\int_0^y a(x,s)\,ds$, since $a$ is smooth and nonzero near the mark.

The transition from the registered $C^3$ center coordinates to this smooth area disk is a $C^3$ local symplectic diffeomorphism. Its third jet is realizable by a smooth symplectic local diffeomorphism. To see this, first factor out its symplectic linear part so that its derivative is the identity. For the transition $(x,y)\mapsto (X,Y)$, use $(x,Y)$ as local coordinates, with the other coordinates $y,X$ now $C^3$ functions. The one-form $y\,dx+X\,dY$ is closed because $dX\wedge dY=dx\wedge dy$. Its local primitive is $C^4$ and has derivatives $\partial_x S=y$ and $\partial_Y S=X$. Take its Taylor polynomial of order four at the origin. Solving $y=\partial_x S_{\rm Taylor}(x,Y)$ for $Y$ is a smooth local implicit equation since $\partial_{xY} S(0)=1$. Set $X=\partial_Y S_{\rm Taylor}(x,Y)$. This realizes the same third jet, including the inverse transition, and preserves area by equality of mixed derivatives. Restore the symplectic linear part. Express the actual smooth return in this resulting smooth chart. The jet equality and the registered normal form then give the frozen twist three-jet, while the actual hit has a smooth time correction and preserves area on the whole disk germ. This is the stronger smooth disk required by GenericJets.

### Step 4: Translate the weak branches and their transverse intersection

Justification: At any two hyperbolic periodic orbits appearing in the project transverse-intersection predicate, use their geodesic curves in GE-T2.11 and the projected curve of the intersection point as its third unit-speed curve. The transverse return equivalence from Step 2 supplies the registered hyperbolicity premises. The approach condition is the same neighborhood filter of the lifted orbit, under identification of the unit-sphere flow with the position-velocity curve. Each registered tangent branch lifts to a curve in the project weak leaf because the velocity lift intertwines the two parameterized flows and the simultaneous diagonal-neighborhood estimates translate verbatim through the sphere inclusion and its induced topology. The registered tangent vector is the derivative in the corresponding velocity chart.

For the stable weak leaf, the local stable graph at the marked orbit, followed by a finite-time flow box to the given point, provides a local defining scalar function for the selected stable branch. Its differential restricts to a nonzero covector on the tangent space to the unit sphere and annihilates the stable branch tangents. The local stable graph is used directly when the point is on the marked orbit. Apply the registered spanning conclusion to a unit-sphere tangent vector on which this covector is nonzero. Its stable part is annihilated, so its unstable part has nonzero derivative under the defining function. The registered unstable parameterized curve realizing that part supplies the transverse branch witness. This argument also applies when the two marked orbits coincide. It gives the project transverse-intersection predicate simultaneously for all such ordered pairs.

### Step 5: Assemble the residual conjunction

Justification: Steps 2–3 give the full GenericJets predicate and Step 4 gives TransverseIntersections at each metric of the one countable intersection from Step 1. The upward closure of the residual filter gives the conclusion that both predicates hold together residually.

## Lean correspondence

Implemented by `GrassmannianYangyang.Provider.selectGenericJets` in `GrassmannianYangyang.Provider.Paper.SelectGenericJets` (`formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SelectGenericJets.lean`), using four internal helper modules under `GrassmannianYangyang/Library/Dynamics/`:
- `SelectJetsFlowBox`: geodesic spray / Christoffel chart equivalence, unit-sphere regular flow box construction, and section-return conjugacy with complexified multiplier spectrum (`Step 2`).
- `SelectJetsContact`: canonical contact one-form and contact area in chart coordinates, geodesic-flow invariance, pullback determinant law, and `C^∞` local Darboux reparameterization (`Step 3`).
- `SelectJetsRealization`: `FlatJetThree` finite-jet calculus and order-four generating-function polynomial realization of `C^3` area-preserving transitions by `C^∞` area-preserving local diffeomorphisms (`Step 3`).
- `SelectJetsTransverse`: hyperbolic periodic orbit translation from `GE-T2.11` and `GE-X-symplecticReturn`, uniform-diagonal-to-`StableGerm` bridge, and stable/unstable branch-curve transversality (`Step 4`).
- `Provider.Paper.SelectGenericJets`: chart `C^∞` metric-open topology equivalence (`Step 1`), elliptic `q = 1` nonresonance / Darboux-chain normal form assembly (`Step 3`), and final residual conjunction (`Step 5`).

## Open issues

- [filled] The area-preserving realization of the $C^3$ transition is obtained by the order-four generating-function polynomial. This preserves the prescribed finite jet while allowing the genuine smooth disk and hit time required by the frozen project definitions.

## Review log

- 2026-12-13 | reviewer: ctx_aad9ef20ea61 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-selection-and-c2.md
- 2026-12-14 | reviewer: ctx_a7e0b51890b9 | scope: acceptance | verdict: pass | campaign/reviews/density-select-jets-acceptance.md
