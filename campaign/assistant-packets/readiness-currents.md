# Currents readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Working tree at `53d0936c8d2cb643053f6d10a2c22f52b7384584`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. Warnings concern two historical reviewer configurations. The checker also flagged GE-X-liouville as statement-frozen without a matching logged transition. The packet reports the node field. The coordinator should reconcile its history. This packet covers the whole package, including later dependent nodes. Readiness means statement work can start. Review and formal freeze remain separate.

**Ready (4/30)**  GE-D4-current, GE-D4-mass, GE-S4-hyp, GE-S4-min

**Package blockers reported by checker**  GE-D2-cover, GE-D5-class, GE-D5-conformal, GE-L5.1, GE-S2-cont, GE-S2-liouville, GE-S2-weak, GE-S5-exist, GE-S6-GB, GE-X-morseTracking

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

No strict current type is identified in GE-D4-current. Mathlib’s unordered pairs include the diagonal. The source excludes it and uses compactly supported tests. The entries for downstream current statements list component APIs only. GE-D4-mass has a strict implementation multiplying Liouville probability by area. For GE-S4-hyp the Tau Ceti existence theorem takes negative integrated scalar curvature. The conversion from χ < 0 reaches GE-S6-GB. It still leaves the boundary identification and deck action to verify.

Shared API for the package  11, 17

## GE-D4-current: Current and vague topology

**statement-specified · v1 · statement**

Fix one auxiliary hyperbolic metric for all comparisons. A current is a deck-invariant Radon measure on distinct unordered boundary pairs. Convergence is on continuous compactly supported tests.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:3-8 · paper/sections/04-currents.tex:9-13
- Statement inputs  GE-D4-chi (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- External obligations  none
- API  35, 20, 21, 23, 24, 25, 26
- No direct strict provider listed in the node. Full provider unchecked.

## GE-D4-mass: Unnormalized Liouville measure

**statement-specified · v1 · statement**

Multiply Liouville probability by total area, so its footpoint measure is dA_g.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:31-35 · paper/sections/04-currents.tex:130-134
- Statement inputs  GE-D1-area (accepted, geometry), GE-D1-liouville (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- External obligations  none
- API  15, 28, 30, 13, 14

## GE-S4-hyp: Auxiliary hyperbolic model

**statement-specified · v1 · statement**

When χ(M)<0 choose a hyperbolic metric, identify its simply connected cover with the hyperbolic plane, and identify the ideal boundary circle equivariantly for all comparisons.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:3-6 · paper/sections/04-currents.tex:9-13
- Statement inputs  GE-D4-chi (accepted, geometry), GE-D1-metric (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  GE-S6-GB
- External obligations  GE-S6-GB (statement-specified, conclusion)
- API  35, 34, 18
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  The proposed disk helper and the conversion to the Tau Ceti metric interface remain internal proof work. No boundary identification for a variable metric is assumed.

## GE-S4-min: Global minimization on the universal cover

**statement-specified · v1 · statement**

When g has no conjugate points its exponential map is a covering, hence the lifted exponential is bijective on the simply connected cover. Each pair of points is joined by a unique minimizing geodesic segment.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:60-65
- Statement inputs  GE-D1-region (accepted, geometry)
- Direct freeze blockers  none
- Proof inputs  none
- External obligations  none
- API  3, 1, 2, 31, 27, 16, 12

## GE-D4-intersection: Linked-pair intersection

**statement-specified · v1 · waiting**

Take product mass on ordered pairs of linked unoriented lines modulo the diagonal deck group. Alternation requires four distinct endpoints. A transverse self-crossing counts twice.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:10-14 · paper/sections/04-currents.tex:13-22
- Statement inputs  GE-D4-current (statement-specified, currents)
- Direct freeze blockers  GE-D4-current
- Proof inputs  none
- External obligations  none
- API  20, 21, 22, 23, 24, 25, 26
- No direct strict provider listed in the node. Full provider unchecked.

## GE-D4-push: Endpoint current of an invariant measure

**statement-specified · v1 · waiting**

For a finite flow- and reversal-invariant measure on a no-conjugate unit bundle, lift with the same mass on each sheet. Take the transverse measure whose flow-box product with arclength is that lift, add both orientations and push to endpoint pairs.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:20-27 · paper/sections/04-currents.tex:104-117
- Statement inputs  GE-D4-current (statement-specified, currents), GE-D1-region (accepted, geometry), GE-D1-flow (accepted, geometry), GE-D1-reverse (accepted, geometry)
- Direct freeze blockers  GE-D4-current
- Proof inputs  none
- External obligations  none
- API  31, 29, 33, 20, 21, 23, 24, 25, 26, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-diverge: Intersecting lifts have disjoint endpoints

**statement-specified · v1 · waiting**

A shared endpoint forces bounded equal-time distance for two rays from the intersection, contradicting divergence of distinct rays on the simply connected cover.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:91-99 · audit/CLOSING_LEMMA.md:198-199
- Statement inputs  GE-D1-region (accepted, geometry), GE-D4-current (statement-specified, currents)
- Direct freeze blockers  GE-D4-current
- Proof inputs  GE-S4-track, GE-S4-min
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  31, 12, 20, 21, 23, 24, 25, 26
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  [note] The direct polar-coordinate proof replaces Green and Mamani–Ruggiero.

## GE-S4-domain: Fundamental domains on linked pairs

**statement-specified · v1 · waiting**

Choose a domain via the unique hyperbolic crossing. Deck invariance makes the product mass independent of the domain and counts two orders at a transverse self-crossing.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:13-22
- Statement inputs  GE-D4-intersection (statement-specified, currents)
- Direct freeze blockers  GE-D4-intersection
- Proof inputs  GE-S4-hyp
- External obligations  GE-S6-GB (statement-specified, conclusion)
- API  20, 21, 22
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-end: Joint endpoint continuity

**statement-specified · v1 · waiting**

For hⱼ→h smoothly in N and vⱼ→v radially, both ordered endpoints converge. Compactness gives subsequential endpoints and bounded parameters transfer the tracking estimate to the limit.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:74-89
- Statement inputs  GE-D4-current (statement-specified, currents), GE-D2-radial (accepted, geometry), GE-D1-region (accepted, geometry)
- Direct freeze blockers  GE-D4-current
- Proof inputs  GE-S4-track
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  32, 31, 20, 21, 23, 24, 25, 26, 10, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-lift: Local lift and transverse disintegration

**statement-specified · v1 · waiting**

The lifted flow is free and proper by minimization. Translation invariance gives a unique transverse measure compatible on overlaps, invariant under deck transport.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:104-113
- Statement inputs  GE-D4-push (statement-specified, currents)
- Direct freeze blockers  GE-D4-push
- Proof inputs  GE-S4-min
- External obligations  none
- API  20, 21, 23, 24, 25, 26
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-linked: Linked endpoints characterize crossings

**statement-specified · v1 · waiting**

Distinct lifted g-lines cross transversely at most once. They cross precisely when their endpoints alternate, by separation of the disk by a simple arc.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:91-102
- Statement inputs  GE-D4-intersection (statement-specified, currents), GE-D1-region (accepted, geometry)
- Direct freeze blockers  GE-D4-intersection
- Proof inputs  GE-S4-diverge, GE-S4-min
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  31, 20, 21, 22, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-local: Weak convergence after local lifting

**statement-specified · v1 · waiting**

A finite covering-chart partition on each compact support reduces convergence of local lifts on compact tests to weak convergence downstairs. Uniform bounds there permit uniformly converging integrands.

- Source  §4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · paper/sections/04-currents.tex:202-204
- Statement inputs  GE-D4-push (statement-specified, currents), GE-D2-radial (accepted, geometry)
- Direct freeze blockers  GE-D4-push
- Proof inputs  none
- External obligations  none
- API  32, 20, 21, 23, 24, 25, 26, 10
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-radon: Radon property of the endpoint push

**statement-specified · v1 · waiting**

All lines over a compact set of endpoint pairs meet a common ball and spend uniformly positive time in a larger ball, giving local finiteness of the equivariant endpoint push.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:110-117 · paper/sections/04-currents.tex:174-189
- Statement inputs  GE-D4-push (statement-specified, currents)
- Direct freeze blockers  GE-D4-push
- Proof inputs  GE-S4-lift, GE-S4-end, GE-S4-track
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  20, 21, 23, 24, 25, 26
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-test: Common cutoff representation

**statement-specified · v1 · waiting**

For a compact endpoint test ψ choose χ=1 on a common enlarged ball. Integrate χψ/T_h against the local lift with T_h the whole-line integral of χ. The zero extension is continuous and the integrands converge uniformly on a common compact set.

- Source  §4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · paper/sections/04-currents.tex:174-201
- Statement inputs  GE-D4-push (statement-specified, currents), GE-D2-radial (accepted, geometry)
- Direct freeze blockers  GE-D4-push
- Proof inputs  GE-S4-track, GE-S4-end, GE-S4-radon
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  32, 20, 21, 23, 24, 25, 26, 10
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-track: Uniform tracking and ideal endpoints

**statement-specified · v1 · waiting**

For smoothly converging metrics and their limit all in the no-conjugate-points locus, the metrics have common comparison bounds. Every lifted geodesic is a uniform quasigeodesic with distinct ideal endpoints and bounded Hausdorff distance to its hyperbolic line. Rays track with a common bound.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:65-71 · paper/sections/04-currents.tex:78-85
- Statement inputs  GE-D1-region (accepted, geometry), GE-D4-current (statement-specified, currents)
- Direct freeze blockers  GE-D4-current
- Proof inputs  GE-S4-min, GE-S4-hyp, GE-X-morseTracking
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  31, 12, 20, 21, 23, 24, 25, 26
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  Only the compact-segment Morse theorem is external here. Exhaustion and endpoint uniqueness are internal.

## GE-D4-L: Liouville current

**statement-specified · v1 · waiting**

C_g is the current of unnormalized Liouville measure, retaining both orientations. The normalization is 2/π times the current with unit marked-length intersection.

- Source  §4 eq:liouville-current (overleaf/sections/04-currents.tex:32) · overleaf/sections/04-currents.tex:31-35 · paper/sections/04-currents.tex:130-134
- Statement inputs  GE-D4-push (statement-specified, currents), GE-D4-mass (statement-specified, currents)
- Direct freeze blockers  GE-D4-push, GE-D4-mass
- Proof inputs  none
- External obligations  none
- API  20, 21, 23, 24, 25, 26, 15, 13, 14
- No direct strict provider listed in the node. Full provider unchecked.

## GE-D4-curve: Closed-curve current

**statement-specified · v1 · waiting**

Count distinct axes of the primitive hyperbolic geodesic with the traversal multiplicity of the given free class, up to inversion.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:16-16 · paper/sections/04-currents.tex:24-29
- Statement inputs  GE-D4-current (statement-specified, currents), GE-D5-class (statement-specified, geodesics)
- Direct freeze blockers  GE-D4-current, GE-D5-class
- Proof inputs  none
- External obligations  none
- API  20, 21, 23, 24, 25, 26, 5, 6, 7, 19
- No direct strict provider listed in the node. Full provider unchecked.

## GE-D4-length: Length of a current

**statement-specified · v1 · waiting**

For g without conjugate points set ℓ_g(α)=(π/2)i(α,C_g). On closed-curve currents this must be shown to agree with marked minimum length.

- Source  §4 eq:length-current (overleaf/sections/04-currents.tex:40) · overleaf/sections/04-currents.tex:39-42 · paper/sections/04-currents.tex:156-160
- Statement inputs  GE-D4-L (statement-specified, currents), GE-D4-intersection (statement-specified, currents)
- Direct freeze blockers  GE-D4-L, GE-D4-intersection
- Proof inputs  none
- External obligations  none
- API  20, 22, 21, 23, 24, 25, 26, 15
- No direct strict provider listed in the node. Full provider unchecked.

## GE-L4.1: Lemma 4.1 · Continuity of the endpoint current

**statement-specified · v1 · waiting**

Suppose $g_j\to g$ smoothly in $\mathcal N$ and the finite measures
$\nu_j$ on $S_{g_j}M$, invariant under the corresponding flows and
reversal, converge weakly to $\nu$ after radial identification. Then
$$
 \mathcal C_{g_j}(\nu_j)\longrightarrow\mathcal C_g(\nu).
$$
In particular $C_{g_j}\to C_g$.

- Source  §4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · overleaf/sections/04-currents.tex:44-52 · paper/sections/04-currents.tex:162-170 · paper/sections/04-currents.tex:172-205
- Statement inputs  GE-D4-push (statement-specified, currents), GE-D4-L (statement-specified, currents), GE-D2-radial (accepted, geometry), GE-D1-region (accepted, geometry)
- Direct freeze blockers  GE-D4-push, GE-D4-L
- Proof inputs  GE-S2-weak, GE-S2-cont, GE-S4-test, GE-S4-local
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  32, 31, 20, 21, 23, 24, 25, 26, 15, 10, 12
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-Bonahon: Bonahon density and intersection on oriented surfaces

**statement-specified · v1 · waiting**

[Proposition 4.4](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=5). “The homotheties of the geodesic currents defined by closed geodesics on S are dense in C(S).” [Proposition 4.5](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=7) states “The function ‘intersection number’ defined on the set of closed geodesics on S extends to a continuous symmetric bilinear mapping $i:\mathcal C(S)\times\mathcal C(S)\to\mathbb R_+$.”

- Source  paper/references.tex Bonahon · Irmer–Przytycki–Tapie translation, Props. 4.4–4.5 pp. 5, 7–8 · paper/sections/04-currents.tex:24-29
- Statement inputs  GE-D4-curve (statement-specified, currents), GE-D4-intersection (statement-specified, currents)
- Direct freeze blockers  GE-D4-curve, GE-D4-intersection
- Proof inputs  none
- External obligations  GE-S4-Bonahon (statement-specified, currents)
- API  20, 21, 23, 24, 25, 26, 22
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  Registration of the reviewed external declaration remains open. The paper uses only the closed oriented input before descent.

## GE-S4-actual: Pairing via actual crossing domains

**statement-specified · v1 · waiting**

Pull back a linked-pair domain to actual lines. Equivariance, freeness and the unique crossing for a fixed metric let one use the crossing point as domain selector. No endpoint injectivity is needed.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:119-125
- Statement inputs  GE-D4-push (statement-specified, currents), GE-D4-intersection (statement-specified, currents)
- Direct freeze blockers  GE-D4-push, GE-D4-intersection
- Proof inputs  GE-S4-domain, GE-S4-linked, GE-S4-radon
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  20, 21, 23, 24, 25, 26, 22
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-axes: Index-two axis counting

**statement-specified · v1 · waiting**

A projected parametrized closed curve c satisfies Jc=ĉ+τ_*ĉ. A discrete cyclic translation stabilizer gives two axis orbits for a two-sided primitive. For a one-sided primitive the two summands agree and the multiplicity is even.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:31-51
- Statement inputs  GE-D4-curve (statement-specified, currents), GE-D2-cover (statement-specified, measures)
- Direct freeze blockers  GE-D4-curve, GE-D2-cover
- Proof inputs  GE-S4-hyp
- External obligations  GE-S6-GB (statement-specified, conclusion)
- API  20, 21, 23, 24, 25, 26, 8, 9
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-count: Mixed intersection bound

**statement-specified · v1 · waiting**

Count all transverse crossing triples modulo deck maps. Forgetting the point costs at least one crossing per linked pair almost everywhere. Tonelli gives density 2‖v‖_h/π per g-arclength.

- Source  §4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:227-238
- Statement inputs  GE-D4-L (statement-specified, currents), GE-D4-intersection (statement-specified, currents)
- Direct freeze blockers  GE-D4-L, GE-D4-intersection
- Proof inputs  GE-S4-domain, GE-S4-tangent, GE-S4-densityAngle
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  20, 21, 23, 24, 25, 26, 15, 22
- No direct strict provider listed in the node. Full provider unchecked.
- Node note  None at statement level. The proof obligations above remain.

## GE-S4-density: Single-curve density downstairs

**statement-specified · v1 · waiting**

Approximate Jα by wₙĉₙ upstairs. Averaging its deck translate gives (wₙ/2)cₙ→α downstairs with positive weights and individual classes.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:31-52
- Statement inputs  GE-D4-curve (statement-specified, currents), GE-D2-cover (statement-specified, measures)
- Direct freeze blockers  GE-D4-curve, GE-D2-cover
- Proof inputs  GE-S4-Bonahon, GE-S4-axes
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion)
- API  20, 21, 23, 24, 25, 26, 8, 9
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-densityAngle: Crofton density

**statement-specified · v1 · waiting**

For crossings of a short arclength arc the transverse Liouville density is sin θ dθ ds/π on (0,π), from normal speed and the two orientations. Count multiplicities on longer arcs.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:135-143
- Statement inputs  GE-D4-L (statement-specified, currents), GE-D4-mass (statement-specified, currents)
- Direct freeze blockers  GE-D4-L, GE-D4-mass
- Proof inputs  GE-S4-lift, GE-S2-liouville
- External obligations  GE-X-liouville (statement-frozen, literature)
- API  20, 21, 23, 24, 25, 26, 15, 13, 14
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-orbit: Orbital current identification

**statement-specified · v1 · waiting**

For a closed geodesic in N the current of its unnormalized symmetrized measure equals the class current. Each orientation contributes half the traversal multiplicity.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:125-128
- Statement inputs  GE-D4-push (statement-specified, currents), GE-D4-curve (statement-specified, currents), GE-D1-sym (accepted, geometry)
- Direct freeze blockers  GE-D4-push, GE-D4-curve
- Proof inputs  GE-S4-radon, GE-S4-axes, GE-S4-hyp
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-morseTracking (statement-specified, literature)
- API  36, 20, 21, 23, 24, 25, 26
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-pair: Intersection descends

**statement-specified · v1 · waiting**

The two translates of a domain give i_up(Jα,Jβ)=2i_down(α,β), so joint continuity, symmetry and bilinearity descend.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:52-57
- Statement inputs  GE-D4-intersection (statement-specified, currents), GE-D2-cover (statement-specified, measures)
- Direct freeze blockers  GE-D4-intersection, GE-D2-cover
- Proof inputs  GE-S4-domain, GE-S4-Bonahon
- External obligations  GE-S4-Bonahon (statement-specified, currents), GE-S6-GB (statement-specified, conclusion)
- API  20, 21, 22, 8, 9
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-tangent: Mixed-metric tangencies are null

**statement-specified · v1 · waiting**

For a fixed g-line tangent h-lines are covered by countably many smooth one-parameter images in the two-dimensional h-line space, null for transverse Liouville. Linked endpoints force at least one meeting.

- Source  §4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:219-225
- Statement inputs  GE-D4-L (statement-specified, currents), GE-D4-intersection (statement-specified, currents)
- Direct freeze blockers  GE-D4-L, GE-D4-intersection
- Proof inputs  GE-S4-lift, GE-S4-track, GE-S4-densityAngle
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  20, 21, 23, 24, 25, 26, 15, 22
- No direct strict provider listed in the node. Full provider unchecked.

## GE-L4.2: Lemma 4.2 · Length comparison

**statement-specified · v1 · waiting**

If $g$ and $h$ have no conjugate points, then
$$
 \ell_h(C_g)\le\int_{S_gM}|v|_h\,d\mathcal{L}_{g}(x,v).
$$
In particular, whenever $g$ and $e^{2f}g$ have no conjugate points,
$$
 \ell_{e^{2f}g}(C_g)\le\int_M e^f\,dA_g .
$$

- Source  §4 lem:length-bound (overleaf/sections/04-currents.tex:55) · overleaf/sections/04-currents.tex:55-64 · paper/sections/04-currents.tex:207-216 · paper/sections/04-currents.tex:218-241
- Statement inputs  GE-D4-length (statement-specified, currents), GE-D4-mass (statement-specified, currents), GE-D1-region (accepted, geometry), GE-D5-conformal (statement-specified, geodesics)
- Direct freeze blockers  GE-D4-length, GE-D4-mass, GE-D5-conformal
- Proof inputs  GE-S4-count
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  31, 20, 22, 15, 13, 14, 12, 4
- No direct strict provider listed in the node. Full provider unchecked.

## GE-S4-crofton: Marked length and self-intersection

**statement-specified · v1 · waiting**

Integrating the transverse density gives i(c,C_g)=2ℓ_g(c)/π for a minimizing representative and i(C_g,C_g)=2A_g/π. Thus ℓ_g(C_g)=A_g.

- Source  §4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:143-160
- Statement inputs  GE-D4-length (statement-specified, currents), GE-D4-curve (statement-specified, currents), GE-D4-L (statement-specified, currents)
- Direct freeze blockers  GE-D4-length, GE-D4-curve, GE-D4-L
- Proof inputs  GE-S4-densityAngle, GE-S4-actual, GE-S5-exist, GE-L5.1
- External obligations  GE-S6-GB (statement-specified, conclusion), GE-X-liouville (statement-frozen, literature), GE-X-morseTracking (statement-specified, literature)
- API  20, 22, 21, 23, 24, 25, 26, 15
- No direct strict provider listed in the node. Full provider unchecked.

## Declaration index

1. `GrassmannianEquidistribution.bijective_exp_on_cover` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean:32`
2. `GrassmannianEquidistribution.dist_exp_of_injective` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean:51`
3. `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate` — `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean:62`
4. `GrassmannianEquidistribution.SmoothMetric.conformal` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:30`
5. `GrassmannianEquidistribution.SmoothMetric.traversal` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:34`
6. `GrassmannianEquidistribution.SmoothMetric.represents` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:43`
7. `GrassmannianEquidistribution.SmoothMetric.loopLength` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean:47`
8. `GrassmannianEquidistribution.OrientationLift.projection` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:27`
9. `GrassmannianEquidistribution.OrientationLift.deck` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:31`
10. `GrassmannianEquidistribution.SmoothMetric.radial` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:94`
11. `GrassmannianEquidistribution.SmoothMetric` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:30`
12. `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:118`
13. `GrassmannianEquidistribution.SmoothMetric.area` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:68`
14. `GrassmannianEquidistribution.SmoothMetric.liouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:40`
15. `GrassmannianEquidistribution.SmoothMetric.unnormalizedLiouville` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Unnormalized.lean:29`
16. `TauCeti.Manifold.IsGeodesicCurve` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Basic.lean:115`
17. `TauCeti.HyperbolicMetric` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic.lean:51`
18. `Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/ClosedSurface.lean:247`
19. `FundamentalGroup` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean:34`
20. `Sym2` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Data/Sym/Sym2.lean:102`
21. `MeasureTheory.SMulInvariantMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Group/Defs.lean:59`
22. `MeasureTheory.IsFundamentalDomain` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Group/FundamentalDomain.lean:68`
23. `MeasureTheory.Measure.InnerRegular` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Regular.lean:333`
24. `MeasureTheory.IsLocallyFiniteMeasure` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean:298`
25. `MeasureTheory.IsFiniteMeasureOnCompacts` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean:346`
26. `CompactlySupportedContinuousMap` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/ContinuousMap/CompactlySupported.lean:40`
27. `IsCoveringMap` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Topology/Covering/Basic.lean:290`
28. `GrassmannianYangyang.area` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean:17`
29. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`
30. `GrassmannianYangyang.liouville` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Liouville.lean:19`
31. `GrassmannianYangyang.NoConjugatePoints` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NoConjugatePoints.lean:18`
32. `GrassmannianYangyang.radial` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Radial.lean:17`
33. `GrassmannianYangyang.reversal` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Reversal.lean:17`
34. `GrassmannianYangyang.SmoothMetric` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16`
35. `GrassmannianYangyang.surfaceEuler` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SurfaceEuler.lean:16`
36. `GrassmannianYangyang.symmetrizedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SymmetrizedOrbit.lean:18`

## Source lines

### `overleaf/sections/04-currents.tex:1-1`

~~~tex
\section{Geodesic currents without conjugate points}\label{sec:currents}
~~~

### `overleaf/sections/04-currents.tex:3-8`

~~~tex
Throughout this section $\chi(M)<0$. Fix an auxiliary hyperbolic
metric and identify the ideal boundary of the universal cover
$\widetilde M$ with a circle. A geodesic current is a
$\pi_1(M)$-invariant Radon measure on the space of unordered pairs
of distinct points of this circle. Convergence is tested on continuous
compactly supported functions.
~~~

### `overleaf/sections/04-currents.tex:10-14`

~~~tex
Two pairs are \emph{linked} if their four endpoints alternate.
Following Bonahon \cite[Section~4.2]{Bonahon}, we define
$i(\alpha,\beta)$ as the $\alpha\otimes\beta$ mass of a Borel
fundamental domain for the diagonal deck action on \emph{ordered}
pairs of linked unoriented lines.
~~~

### `overleaf/sections/04-currents.tex:16-16`

~~~tex
% INSERT HERE — Closed-curve currents, intersection and the orientation cover.
~~~

### `overleaf/sections/04-currents.tex:20-27`

~~~tex
Let $g\in\mathcal N$ and let $\nu$ be a finite measure on $S_gM$
invariant under the flow and reversal. Its local lift to
$S_g\widetilde M$ assigns to each lift of an evenly covered set
the mass of that set. We use the transverse measure on oriented
lifted $g$-geodesics whose product with arclength in flow boxes
is this local lift. Denote its pushforward to unordered ideal
endpoint pairs by $\mathcal C_g(\nu)$, adding the masses of both
orientations.
~~~

### `overleaf/sections/04-currents.tex:31-35`

~~~tex
Define the unnormalized Liouville measure and its current by
\begin{equation}\label{eq:liouville-current}
 d\Liouville{g}=dA_g\,\frac{d\theta}{2\pi}=A_g\,d\LiouvilleProb{g},
 \qquad C_g=\mathcal C_g(\Liouville{g}).
\end{equation}
~~~

### `overleaf/sections/04-currents.tex:39-42`

~~~tex
For any current $\alpha$ put
\begin{equation}\label{eq:length-current}
 \ell_g(\alpha)=\frac{\pi}{2}i(\alpha,C_g).
\end{equation}
~~~

### `overleaf/sections/04-currents.tex:44-52`

~~~tex
\begin{lemma}\label{lem:current-continuity}
Suppose $g_j\to g$ smoothly in $\mathcal N$ and the finite measures
$\nu_j$ on $S_{g_j}M$, invariant under the corresponding flows and
reversal, converge weakly to $\nu$ after radial identification. Then
\[
 \mathcal C_{g_j}(\nu_j)\longrightarrow\mathcal C_g(\nu).
\]
In particular $C_{g_j}\to C_g$.
\end{lemma}
~~~

### `overleaf/sections/04-currents.tex:55-64`

~~~tex
\begin{lemma}\label{lem:length-bound}
If $g$ and $h$ have no conjugate points, then
\begin{equation}\label{eq:length-bound}
 \ell_h(C_g)\le\int_{S_gM}|v|_h\,d\Liouville{g}(x,v).
\end{equation}
In particular, whenever $g$ and $e^{2f}g$ have no conjugate points,
\begin{equation}\label{eq:conformal-bound}
 \ell_{e^{2f}g}(C_g)\le\int_M e^f\,dA_g .
\end{equation}
\end{lemma}
~~~

### `paper/references.tex:19-24`

~~~tex
\bibitem{Bonahon}
F.~Bonahon, \emph{Ends of hyperbolic $3$-manifolds} (in French),
Ann. of Math. (2) \textbf{124} (1986), no.~1, 71--158.
\doi{10.2307/1971388}. Citations refer to the
\href{https://www.math.mcgill.ca/pprzytyc/ends.pdf}{English translation
of Chapters IV--VI} by I.~Irmer, P.~Przytycki, and S.~Tapie.
~~~

### `paper/sections/04-currents.tex:9-22`

~~~tex
Fix an auxiliary hyperbolic metric, so the ideal boundary of the
universal cover $\widetilde M$ is a circle. A geodesic current is
a $\pi_1(M)$-invariant Radon measure on the space of unordered
pairs of distinct points of this circle. Convergence is tested on
continuous compactly supported functions. Call two pairs
\emph{linked} if their four endpoints alternate. The intersection
$i(\alpha,\beta)$ is the mass for $\alpha\otimes\beta$ of
\emph{ordered} pairs of linked unoriented lines modulo the diagonal
deck action. Equivalently, restrict the product to a Borel fundamental
domain on linked pairs. In the hyperbolic plane each such pair has
a unique crossing, so one may use a fundamental domain for the
crossing point. This is Bonahon's convention
\cite[proof of Proposition~4.5]{Bonahon}. In particular a transverse
self-crossing contributes twice to $i(c,c)$.
~~~

### `paper/sections/04-currents.tex:24-29`

~~~tex
A nontrivial free homotopy class, taken up to inversion, defines a
current $c$ by counting the distinct lifts of the primitive
hyperbolic geodesic with the traversal multiplicity of the class.
By \cite[Propositions~4.4 and~4.5]{Bonahon}, positive multiples
of individual closed-curve currents are dense in the space of
currents and $i$ is continuous, symmetric and bilinear.
~~~

### `paper/sections/04-currents.tex:31-57`

~~~tex
For clarity, these two facts pass to a nonorientable $M$ as follows.
Regard a downstairs current $\alpha$ as an upstairs current
$J\alpha$ on the same boundary-pair space for the index-two subgroup
of the orientation cover $\widehat M$. If $w_n\widehat c_n\to
J\alpha$ is a single-curve approximation upstairs and $\tau$ is
the deck involution, then
\[
 \frac{w_n}{2}\bigl(\widehat c_n+\tau_*\widehat c_n\bigr)
   \longrightarrow J\alpha .
\]
Here the action on currents is independent of the choice of lift of
$\tau$ to $\widetilde M$. For the projected parametrized curve $c_n$,
$Jc_n=\widehat c_n+\tau_*\widehat c_n$. Indeed, the stabilizer of
an axis acts faithfully on it by translations, since fixing a point
is impossible for a nonidentity deck transformation. This subgroup
of translations is discrete by proper discontinuity and hence cyclic.
For a two-sided primitive curve the stabilizer lies in the index-two
subgroup, so the axes split into two orbits of that subgroup.
For a one-sided primitive curve they form a single orbit, and a
closed lift traverses the primitive curve downstairs an even number
of times. The two terms then agree and supply the factor of two.
Thus $(w_n/2)c_n\to\alpha$. Also
\begin{equation}\label{eq:double-intersection}
 i_{\widehat M}(J\alpha,J\beta)=2i_M(\alpha,\beta)
\end{equation}
by taking two translates of a fundamental domain. This gives the
assertions about the pairing downstairs.
~~~

### `paper/sections/04-currents.tex:60-71`

~~~tex
Let $g$ have no conjugate points. On the simply connected cover any
two points are joined by a unique geodesic segment, which minimizes
length. Indeed, each exponential map is a local diffeomorphism, and
its pullback metric on the tangent plane is complete by the Gauss
lemma, since radial distance controls escape to infinity. The map is
therefore a covering and hence a diffeomorphism. Uniform metric
comparison on $M$ makes the lifted $g$-geodesics uniform
quasigeodesics in the hyperbolic plane. They have distinct ideal
endpoints and stay at uniformly bounded Hausdorff distance from
the hyperbolic lines with those endpoints. See
\cite[Corollary~2.5 and Proposition~2.6]{Constantine} in the
nonsingular case.
~~~

### `paper/sections/04-currents.tex:74-89`

~~~tex
\noindent\textit{Continuity of the endpoints.}
\emph{The ordered endpoints $(v_h^-,v_h^+)$ of the lifted
$h$-geodesic through $v$ depend jointly continuously on $h$ and $v$
for $h\in\mathcal N$, using radial identification.}
To prove this, take $h_j\to h$ smoothly and $v_j\to v$. The comparison
constants are uniform. The Morse lemma \cite[Theorem~1.1]{Morse},
applied to segments and then by exhaustion to rays, gives a common
tracking bound for the forward rays and the hyperbolic rays from
the same initial points to $v_{j,h_j}^+$. Along a subsequence on
which these endpoints converge, the hyperbolic rays converge locally
to the ray toward the limiting endpoint. The original rays converge
on compact time intervals by the geodesic equation. The tracking
bound passes to the limit, since points within bounded distance of
a bounded segment have bounded parameters on either ray by uniform
metric comparison and minimization. Thus the limiting endpoint is
$v_h^+$. The backward rays give $v_h^-$.
~~~

### `paper/sections/04-currents.tex:91-102`

~~~tex
Two distinct lifted $g$-lines meet at most once, by uniqueness of
segments, and a meeting is transverse by uniqueness of initial data.
Intersecting lines have no common ideal endpoint. Otherwise the two
rays from their intersection to that endpoint would be at bounded
Hausdorff distance by tracking, hence at bounded distance at equal
times by minimization and the triangle inequality. But by Green's
divergence theorem \cite{Green1954}, in the uniform form of
\cite[Proposition~A.1]{MR}, distinct rays from a point diverge.
Here we may pass to the orientation cover. Each line extends to a simple
arc in the closed disk. A crossing changes the side of the other
arc, and there can be no second crossing. The lines therefore cross
exactly when their endpoints alternate.
~~~

### `paper/sections/04-currents.tex:104-117`

~~~tex
Let $\nu$ be a finite measure on $S_gM$ invariant under the flow
and reversal. Lift it locally to $S_g\widetilde M$, with the same
mass on each lift of an evenly covered set. In flow boxes the lifted
measure is the product of a transverse measure and arclength $dt$,
by translation invariance. These transverse measures agree under
transport and define a measure on actual oriented lines. Indeed,
the lifted flow acts freely and properly, since a segment with both
ends in a compact set has bounded time by minimization. Forget
orientation, adding the two transverse measures, and push forward by
the endpoint map. Denote the resulting current by $\mathcal C_g(\nu)$.
Tracking implies that lines with endpoints in a compact set of pairs
all meet a fixed compact ball. Their transverse mass is finite by
integrating over a slightly larger ball where each spends a uniformly
positive time, as made explicit in \eqref{eq:current-test} below.
~~~

### `paper/sections/04-currents.tex:119-128`

~~~tex
No inverse to the endpoint map is needed. For the pairing pull
a fundamental domain on linked endpoint pairs back to pairs of
actual lines. This is again a fundamental domain, by equivariance
and freeness of the action on linked pairs. For a common metric
every such pair crosses exactly once, even when several lines have
the same endpoints. Thus the actual crossing point may equally
well be used to choose the domain. For the orbital measure of a
closed geodesic $\gamma$, each orientation contributes half the
traversal multiplicity on every lift, giving
$\mathcal C_g(\nu_\gamma)=c$, the current of its class.
~~~

### `paper/sections/04-currents.tex:130-160`

~~~tex
Define the unnormalized Liouville measure and its current by
\begin{equation}\label{eq:liouville-current}
 dL_g=dA_g\,\frac{d\theta}{2\pi}=A_g\,dm_g,
 \qquad C_g=\mathcal C_g(L_g).
\end{equation}
For unoriented lines crossing a short arc parametrized by
$g$-arclength $s$, the transverse density in the crossing angle is
\begin{equation}\label{eq:crofton-density}
 \frac{1}{\pi}\sin\theta\,d\theta\,ds,\qquad 0<\theta<\pi .
\end{equation}
Indeed, contraction with the flow gives the normal speed
$|\sin\theta|$ and summing the two orientations doubles $1/(2\pi)$.
The formula counts crossings with multiplicity for a general smooth
arc. Write $\ell_g(c)$ for the minimum length in the class $c$,
realized by a closed geodesic. Integration in angle gives
\begin{equation}\label{eq:crofton}
 i(c,C_g)=\frac{2}{\pi}\ell_g(c),\qquad
 i(C_g,C_g)=\frac{2}{\pi}A_g .
\end{equation}
For the first identity, integrate along a minimizing representative.
For the second, integrate along lines of the first factor against
their transverse measure, modulo deck transformations. Arclength
times this measure has total mass $L_g(S_gM)=A_g$ downstairs.
Thus $C_g$ is $2/\pi$ times the customary Liouville current with
intersection equal to marked length. Compare
\cite[Proposition~4.1, Definition~4.2 and Proposition~4.4]{Constantine}.
For any current $\alpha$ put
\begin{equation}\label{eq:length-current}
 \ell_g(\alpha)=\frac{\pi}{2}i(\alpha,C_g).
\end{equation}
This extends marked length and gives $\ell_g(C_g)=A_g$.
~~~

### `paper/sections/04-currents.tex:162-170`

~~~tex
\begin{lemma}\label{lem:current-continuity}
Suppose $g_j\to g$ smoothly in $\mathcal N$ and the finite measures
$\nu_j$ on $S_{g_j}M$, invariant under the corresponding flows and
reversal, converge weakly to $\nu$ after radial identification. Then
\[
 \mathcal C_{g_j}(\nu_j)\longrightarrow\mathcal C_g(\nu).
\]
In particular $C_{g_j}\to C_g$.
\end{lemma}
~~~

### `paper/sections/04-currents.tex:172-205`

~~~tex
\begin{proof}
The limit is invariant by \eqref{eq:invariance-limit} and reversal
symmetry passes to the limit. Let $\psi$ be continuous with compact
support on endpoint pairs. Hyperbolic lines with endpoint pairs
in a compact neighborhood of $\supp\psi$ meet a fixed compact ball.
Uniform tracking puts all corresponding lines for $g$ and the $g_j$
through a common larger ball. Take
$\chi\in C_c^\infty(\widetilde M)$ nonnegative and equal to one on
a still larger ball. For $(h,\rho)$ equal to $(g_j,\nu_j)$ or
$(g,\nu)$, put
\[
 T_h(v)=\int_{\mathbb R}\chi(\gamma_v^h(t))\,dt .
\]
This is uniformly bounded below by a positive constant on the
relevant lines. For starting points in $\supp\chi$, all visits to
$\supp\chi$ occur in a common bounded time interval by minimization.
Hence $T_h(v)$ varies continuously there with $h$ and $v$. If
$\widetilde\rho$ denotes the local lift of $\rho$, disintegration gives
\begin{equation}\label{eq:current-test}
 \int\psi\,d\mathcal C_h(\rho)
 =\int_{S_h\widetilde M}
   \frac{\chi(\pi v)\psi(v_h^-,v_h^+)}{T_h(v)}\,d\widetilde\rho(v).
\end{equation}
The factor $\chi/T_h$ integrates to one along each relevant line.
Define the quotient in \eqref{eq:current-test} to be zero wherever
$T_h=0$. At such a point either the base point lies outside
$\supp\chi$ or the endpoint pair lies outside the chosen neighborhood
of $\supp\psi$. Thus the numerator vanishes on a neighborhood there.
Joint continuity and the common compact support give uniform convergence
of the integrands under radial identification.
The lifted measures converge on compactly supported tests by a
partition of unity in finitely many covering charts. This proves
the assertion, including its application to $L_{g_j}\to L_g$.
\end{proof}
~~~

### `paper/sections/04-currents.tex:207-216`

~~~tex
\begin{lemma}\label{lem:length-bound}
If $g$ and $h$ have no conjugate points, then
\begin{equation}\label{eq:length-bound}
 \ell_h(C_g)\le\int_{S_gM}|v|_h\,dL_g(v).
\end{equation}
In particular, whenever $g$ and $e^{2f}g$ have no conjugate points,
\begin{equation}\label{eq:conformal-bound}
 \ell_{e^{2f}g}(C_g)\le\int_M e^f\,dA_g .
\end{equation}
\end{lemma}
~~~

### `paper/sections/04-currents.tex:218-241`

~~~tex
\begin{proof}
Consider an actual lifted $g$-line and an actual lifted $h$-line.
Linked endpoints force a meeting, although there can now be several.
For a fixed $g$-line the tangent $h$-lines have transverse Liouville
measure zero. In the two-dimensional space of $h$-lines these are
the image of the smooth one-parameter family of tangent initial
data, using countably many flow boxes. Thus almost every linked pair
contributes at least one transverse crossing.

Count all transverse crossings modulo deck transformations, retaining
the crossing point as part of the data. Forgetting that point on
linked pairs counts each pair at least once. Equivalently, one may
first fix a fundamental domain on linked pairs and sum over all
their crossings, then use the crossing point to choose a fundamental
domain and include also crossings of unlinked pairs. Tonelli's
theorem and \eqref{eq:crofton-density} for $h$ along a $g$-line
give a density $2|v|_h/\pi$ per unit of $g$-arclength. Integrating
against the transverse $g$-Liouville measure therefore gives
\[
 i(C_g,C_h)\le\frac{2}{\pi}\int_{S_gM}|v|_h\,dL_g(v).
\]
Now use \eqref{eq:length-current} and, for $h=e^{2f}g$, the equality
$|v|_h=e^f$ on $S_gM$.
\end{proof}
~~~

## Action and ownership

The currents lead can prepare the four ready statements and document any missing shared endpoint or deck conventions for the coordinator. The coordinator owns decisions on shared interfaces and freezes, including the oriented Bonahon obligation. The conclusion lead handles GE-S6-GB. Geodesics supplies free classes and conformal metrics, and measures supplies the orientation cover. Check each node’s direct blockers before scheduling its freeze.