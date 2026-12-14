---
id: GE-S5-axis
kind: step
status: audited
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · paper/sections/05-selection.tex:14-19"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: [GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.liftedAxis
lean_module: GrassmannianYangyang.Frozen.Paper.LiftedAxis
lean_fingerprint: n1:00000000edb580e9
provider_target: GrassmannianYangyang.Provider.liftedAxis
provider_module: GrassmannianYangyang.Provider.Paper.LiftedAxis
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-axis: Lift to a marked axis

## Statement

The chosen closed geodesic of period T lifts to an axis for δ, and a competitor in the class lifts from some y to δy, allowing inversion.

For g∈N and any such lift γ̃ one has γ̃(t+T)=δγ̃(t) for all real t, hence d(γ̃(0),δⁿγ̃(0))=nT for n≥1.

## Conventions

Use the pullback length metric upstairs. For fixed endpoints take the infimum of lengths on [0,1] of projected piecewise C¹ paths with continuous lifts joining those endpoints. Local isometry gives equal lengths on the cover. Infimizing over projected paths without fixing the lifted endpoints would forget the deck class. Choose the orientation and lift once so the marked translation is δ, hence the nth traversal uses δⁿ (paper/sections/05-selection.tex:14–19).

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Construct a complete unit-speed geodesic lift through any specified point of the initial fiber. The marked monodromy selects an initial point, and uniqueness identifies every continuous lift through that point. Apply global minimization on the Riemannian cover and compare it with the endpoint-constrained infimum in the frozen statement.

### Step 1: The projected marked orbit has a complete unit-speed lift through each initial point

Justification: Let $I=\mathcal I(\mathbb R,B)$, $X=\mathrm{UniversalCover}(o)$, $q:X\to M$ the projection, $T=\gamma.\mathrm{period}$ and $\beta(t)=\pi\phi_t(\gamma.\mathrm{point})$. Install $g$ as the Riemannian bundle on $M$ and its pullback as the Riemannian bundle on $X$. The manifold charts give local path connectedness and semilocal simple connectivity. Connectedness gives path connectedness of $M$, so the based-path cover is simply connected and is a quotient covering for the left deck action. The pulled-back chart and metric instances give a smooth locally isometric projection. Give $X$ the metric of `TauCeti.MetricSpace.ofRiemannianMetric`, whose topology agrees with the covering topology and whose extended distance satisfies `IsRiemannianManifold`. Write $m=\beta(0)$ and let $v\in T_mM$ be the marked initial unit tangent. The projected flow equals the maximal geodesic from $(m,v)$ by `GrassmannianEquidistribution.SmoothMetric.geodesic_unit`.

For any $x\in X$ with $q(x)=m$, lift $v$ to $u\in T_xX$ by surjectivity of $dq_x$. The differential is an isometry, so $\|u\|=1$. Compactness of $M$ gives geodesic completeness at $q(x)$, and `TauCeti.IsLocalRiemannianIsometry.isGeodesicallyCompleteAt_of_isCoveringMap` transfers it to $x$. The maximal geodesic $\sigma_x$ from $(x,u)$ consequently has interval $\mathbb R$ and starts at $x$. It has speed $\|u\|=1$ at all times. The exponential identity for a local isometry from a point of geodesic completeness sends $\exp_x(tu)$ to $\exp_{q(x)}(t\,dq_x u)$ for every real $t$. Thus $q\sigma_x=\beta$. Any continuous lift of $\beta$ with initial value $x$ is this geodesic by `IsCoveringMap.eq_of_comp_eq` on the preconnected domain $\mathbb R$.

### Step 2: Monodromy selects a marked lift, and each marked lift translates by the deck element

Justification: If $g$ represents $\delta$ with the given orientation, the monodromy witness is a continuous $\ell:[0,1]\to X$ with $q\ell(s)=\beta(sT)$ and $\ell(1)=\delta\ell(0)$. Use $x=\ell(0)$ in Step 1. The continuous lift $s\mapsto\sigma_x(sT)$ agrees with $\ell$ at $0$ and projects to the same path, so covering uniqueness on $[0,1]$ gives $\sigma_x(T)=\delta\sigma_x(0)$. This supplies the first conjunct. Now take any $c$ satisfying the frozen lift predicate. The return relation for the marked vector and the flow law give $\beta(t+T)=\beta(t)$. Both $t\mapsto c(t+T)$ and $t\mapsto\delta c(t)$ are continuous lifts of $\beta$, because deck transformations commute with projection. They agree at $0$ by the lift predicate. Covering uniqueness on $\mathbb R$ gives $c(t+T)=\delta c(t)$ for every $t$. In particular $c(nT)=\delta^n c(0)$ for every natural $n$. For the induction, the zero case uses $\delta^0=1$ and the successor case applies the translation identity at $t=nT$ and the left action law $\delta\cdot(\delta^n\cdot x)=(\delta\delta^n)\cdot x$.

### Step 3: Each allowed competitor has a real-parameter lift with the prescribed endpoint

Justification: For the frozen competitor $b$ and the given $a\in\{\delta,\delta^{-1}\}$, take the monodromy witness $\ell:[0,1]\to X$ with $q\ell(s)=b(s)$ and $\ell(1)=a\ell(0)$. Put $p=\ell\circ\mathrm{projIcc}(0,1)$, with the standard clamping map $\mathbb R\to[0,1]$. It is continuous and clamping is the identity on $[0,1]$, including both endpoints. Hence $q\circ p=b$ there and $p(1)=a p(0)$. This construction keeps the representative $a$ supplied by the frozen hypothesis, including its inverse case.

### Step 4: Every admissible path in the infimum has length at least the axis segment

Justification: Take an arbitrary $c$ satisfying the lift predicate, and set $x=c(0)$ and $r=nT\ge 0$. Step 1 identifies $c$ with the complete geodesic through $x$ of speed one. In [GE-S4-min](GE-S4-min.md), take its simply connected Riemannian cover to be this $X$, its covering and local isometry to be $q$, and the compact base without conjugate points to be $(M,g)$. The final conjunct gives $d_X(c(0),c(r))=|r-0|=r$. Step 2 identifies the latter endpoint with $\delta^n x$, so the extended distance between the prescribed endpoints is $\operatorname{ofReal}(r)$.

For any competitor in the infimum, write $f=q\circ p$, with $p$ continuous, $p(0)=x$, $p(1)=\delta^n x$ and $f$ piecewise $C^1$ on $[0,1]$. On each closed $C^1$ piece $[s,t]$, local diffeomorphism of $q$ and continuity of $p$ make $p$ $C^1$ on that piece. Local isometry identifies its length with the length of $f$ on the piece. The Riemannian distance bound gives $\operatorname{edist}_X(p(s),p(t))\le L_g(f;[s,t])$. At a join, use the extended-distance triangle inequality and additivity of the directed length over consecutive intervals. Induction on the piecewise regularity witness gives the inequality over $[0,1]$. Thus each admissible value is at least $\operatorname{ofReal}(r)$, and the same bound holds for the infimum.

### Step 5: The rescaled axis is an admissible competitor of exactly the required length

Justification: Choose $p(s)=c(rs)$ for $s\in\mathbb R$. It is continuous, $p(0)=x$ and $p(1)=\delta^n x$. Its projection is $s\mapsto\beta(rs)$, the base maximal geodesic from $(m,rv)$ by `GrassmannianEquidistribution.SmoothMetric.geodesic_smul`. Compactness gives the full geodesic interval also for $rv$. The projection is at least $C^1$ and therefore piecewise $C^1$ on $[0,1]$ using a single piece. By `TauCeti.Manifold.pathELength_maximalGeodesic` its length on $[0,1]$ is $\|rv\|\,(1-0)=r$ since $\|v\|=1$ and $r\ge0$. This computation includes $n=0$, when the projected path is constant. The resulting witness bounds the infimum above by $\operatorname{ofReal}(r)$, proving equality together with Step 4.

## Lean correspondence

Steps 1–2 adapt the initial-tangent construction and lift uniqueness argument of `GrassmannianEquidistribution.axis_of_periodic` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:51–89`) to the frozen marked flow and to an arbitrary continuous lift. Step 3 adapts the clamped witness from `GrassmannianEquidistribution.exists_displacement_le_length` (`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/LengthLift.lean:47–62`) and exports the actual lift. Step 4 applies `GrassmannianYangyang.universalCoverMinimization` and uses the piecewise length comparison from the argument of `GrassmannianEquidistribution.lift_edist_le_length` in that same file. Step 5 supplies a witness for the exact endpoint-constrained infimum.

`GrassmannianYangyang.Provider.liftedAxis` proves the frozen type using `GE-S4-min` and the declared statement inputs. The provider reuses the piecewise induction through `GrassmannianEquidistribution.lift_edist_le_length` and proves the upper bound by constructing a rescaled lift whose projection has the exact marked length.

## Open issues

- [filled] The source uses the upstairs distance directly. Steps 4–5 identify it with the frozen infimum of projected competitor lengths and cover the frozen zero-power case.

## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
- 2026-12-14 | reviewer: ctx_e2b6a01c8108 | scope: expansion | verdict: pass | campaign/reviews/geodesics-axis-expansion-v1.md
- 2026-12-14 | reviewer: ctx_56412fd557a3 | scope: acceptance | verdict: pass | campaign/reviews/geodesics-axis-acceptance-v1.md
