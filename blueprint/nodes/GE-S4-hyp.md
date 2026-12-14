---
id: GE-S4-hyp
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:3-6 · paper/sections/04-currents.tex:9-13"
package: currents
statement_inputs: [GE-D4-chi, GE-D1-metric]
proof_inputs: [GE-S6-GB, GE-S4-disk, GE-S4-diskBoundary]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: [Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale]
lean_target: GrassmannianYangyang.auxiliaryHyperbolicModel
lean_module: GrassmannianYangyang.Frozen.Paper.AuxiliaryHyperbolicModel
provider_target: GrassmannianYangyang.Provider.auxiliaryHyperbolicModel
provider_module: GrassmannianYangyang.Provider.Paper.AuxiliaryHyperbolicModel
layer: paper
lean_fingerprint: n1:000000002fe19901
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-hyp: Auxiliary hyperbolic model

## Statement

When χ(M)<0 choose a hyperbolic metric, identify its simply connected cover with the hyperbolic plane, and identify the ideal boundary circle equivariantly for all comparisons.

The deck action is free, properly discontinuous and cocompact by hyperbolic isometries, including orientation-reversing elements when necessary.

## Conventions

Use one chosen curvature −1 metric h and the circle compactification of its lifted disk for every comparison. Equivariance means that the same isometry identifying the cover with the disk conjugates every deck transformation, including reflections of orientation, to its disk action.

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use GE-S6-GB and the pinned conformal uniformization theorem to obtain a curvature −1 metric. Construct the disk isometry in exponential coordinates on the complete universal cover. Extend every conjugated deck transformation to the closed disk by the explicit classification of disk isometries and verify the properties of the single deck action.

### Step 1: Choose a smooth metric of scalar curvature −2

Justification: On the closed surface in the frozen statement, choose a smooth initial metric $g$ by the existence of a smooth Riemannian bundle metric on the tangent bundle. Apply GE-S6-GB with this metric, the given compact Borel manifold, and the dimension-two hypothesis. It gives $\int_M (\mathrm{Scal}_g/2)\,dA_g=2\pi\chi(M)<0$. The measure underlying `area g` is the Riemannian volume for the local bundle instance specified by $g$. Multiply the integral by two and use the transport identity `WithMetric.integral_comp_ofWithMetric` to obtain $\int_{\mathrm{WithMetric}(g)}\mathrm{Scal}_g(x.\mathrm{ofWithMetric})\,d\mathrm{vol}<0$. Apply `Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale` with real dimension two and the boundaryless model. Take the metric of the returned hyperbolic structure. Its sectional curvature is −1 and its scalar curvature is $2(2-1)(-1)=-2$.

### Step 2: Compute the pullback metric in polar coordinates upstairs

Justification: Use the based universal cover of $M$ at the given $x_0$ and the projection $q$. Give the cover the pullback metric `h.universalCover x₀`. The projection is a local Riemannian isometry, so the sectional curvature upstairs is −1. Completeness of the downstairs hyperbolic metric and the Riemannian covering completeness theorem give completeness upstairs. Cartan–Hadamard in the complete simply connected case identifies the exponential at the based lift $o$ as a smooth diffeomorphism from $T_o\widetilde M$ onto $\widetilde M$. Choose an orthonormal basis $(u_1,u_2)$ at $o$ and set $v_\theta=\cos\theta\,u_1+\sin\theta\,u_2$ and $w_\theta=-\sin\theta\,u_1+\cos\theta\,u_2$. In the chart $X(r,\theta)=\exp_o(r v_\theta)$ for $r>0$, the radial derivative has norm one and the angular derivative is perpendicular to it by Gauss lemma. The angular derivative $J(r)$ is the normal Jacobi field with $J(0)=0$ and $D_rJ(0)=w_\theta$. Parallel transport $w_\theta$ along the radial geodesic. In that frame the scalar coefficient satisfies $j''-j=0$ by curvature −1, with $j(0)=0$ and $j'(0)=1$. The derivatives of $e^{-r}(j'+j)$ and $e^r(j'-j)$ vanish, so the initial data give $j=(e^r-e^{-r})/2$. This proves the metric expression $dr^2+\sinh^2(r)\,d\theta^2$. The pinned polar Jacobi API also provides the scalar equation and initial radial derivative for the angular norm in a normal domain.

### Step 3: Identify the distance with the frozen Poincaré formula

Justification: Write $z=\rho e^{i\theta}$ and set $r=2\operatorname{artanh}\rho$. The resulting disk-to-cover homeomorphism is the radial diffeomorphism onto the tangent plane followed by the exponential in Step 2. Its radial factor at zero is two, since $2\operatorname{artanh}\rho/\rho$ extends there as a smooth even function. For $0<\rho<1$, $dr=2\,d\rho/(1-\rho^2)$ and $\sinh r=2\rho/(1-\rho^2)$. The pulled-back metric therefore has length element $2|dz|/(1-|z|^2)$, with the same identity at zero by continuity. Let $e$ be the inverse homeomorphism. The disk distance from zero to $w$ is $2\operatorname{artanh}|w|$: the radial segment gives this length and the absolute derivative of the radius is bounded by the Euclidean speed of any competitor. The latter bound also holds for paths through zero, since the radius of a smooth path is absolutely continuous and the inequality holds almost everywhere.

For $a$ in the disk the map $m_a(z)=(z-a)/(1-\bar a z)$ is a smooth inverse pair with $m_{-a}$, carries $a$ to zero, and preserves that length element. Indeed, $m_a'(z)=(1-|a|^2)/(1-\bar a z)^2$ and $1-|m_a(z)|^2=(1-|a|^2)(1-|z|^2)/|1-\bar a z|^2$. The denominators are nonzero because $|a||z|<1$. Thus $d(z,w)=2\operatorname{artanh}|m_z(w)|$. For $u=|m_z(w)|$, the same identity gives $u/\sqrt{1-u^2}=|z-w|/\sqrt{(1-|z|^2)(1-|w|^2)}$. Since $\operatorname{arsinh}(u/\sqrt{1-u^2})=\operatorname{artanh}(u)$ for $0\le u<1$, this is the frozen formula. It is finite and nonnegative, giving the equality in extended distance by `ENNReal.ofReal`.

### Step 4: Extend the same disk action to the ideal boundary

Justification: Deck transformations are Riemannian isometries of the pullback metric because $q$ is a local Riemannian isometry and $q\circ\delta=q$. Conjugate each one by $e$. For any resulting disk isometry $F$, put $a=F(0)$ and $G=m_a\circ F$. Then $G(0)=0$. The radial distance formula in Step 3 shows $|G(z)|=|z|$. Applying the two-point formula then gives $|G(z)-G(w)|=|z-w|$ for all disk points. Polarization shows $G$ preserves their real Euclidean inner products. For a fixed $r$ with $0<r<1$, the vectors $G(r)/r$ and $G(ir)/r$ are orthonormal. Comparing inner products against these two vectors proves that $G$ is the restriction of the orthogonal linear map carrying $(1,i)$ to this basis. The orthogonal map extends to the closed disk and fixes its boundary circle setwise. The inverse of $m_a$ extends too, since the denominator of $m_{-a}$ is nonzero even when $|z|=1$. Thus $F$ extends to a homeomorphism of the closed disk preserving the circle. Uniqueness of the extension from the dense open disk gives the identity and multiplication laws for the closed-disk maps. Restriction to the circle gives the boundary homomorphism and its compatibility with the same $e$. Both determinants of the orthogonal map are permitted.

### Step 5: Verify freeness, proper discontinuity and cocompactness

Justification: The canonical fundamental-group action on the based universal cover acts simply transitively on each fiber of $q$, giving freeness. For compact $K$ upstairs, suppose infinitely many distinct deck transformations $a_n$ have $a_nK\cap K\ne\varnothing$. Choose $x_n,y_n\in K$ with $a_n x_n=y_n$ and pass to a subsequence with limits $x,y\in K$. Continuity gives $q(x)=q(y)$. Choose a connected evenly covered neighborhood of the common base point, with sheets through $x$ and $y$. For large $n$ the two points lie in those sheets. Each $a_n$ sends the first sheet onto the second. On the first sheet the map is the inverse of the projection on the second sheet composed with the projection on the first. Therefore all large $a_n$ agree there and uniqueness of lifts on the connected cover makes them equal globally, a contradiction. For cocompactness, choose finitely many open sets covering the compact base with closures inside connected evenly covered neighborhoods. Choose one sheet for each larger neighborhood and lift the corresponding compact closure to that sheet by the inverse covering chart. The union of the lifted closures is compact and meets every fiber. Fiber transitivity sends every point of the cover into that union by some deck transformation. These are the remaining conjuncts of the frozen statement.

## Lean correspondence

Candidate `GrassmannianYangyang.auxiliaryHyperbolicModel` uses the pinned based universal cover and its canonical `FundamentalGroup` deck action. Scalar curvature −2 is Gaussian curvature −1 in dimension two. A single disk homeomorphism identifies the pulled-back metric distance with Poincaré distance and conjugates the deck action. The action on the closed disk restricts to the specified action on the boundary circle. The theorem includes deck freeness, proper discontinuity and cocompactness.

Upstream candidate Bundle.ContMDiffRiemannianMetric.exists_hyperbolicMetric_metric_eq_rescale in Tau Ceti Geometry/Manifold/Riemannian/Hyperbolic/ClosedSurface.lean at c7c4564a2d2b.

The provider applies the frozen GE-S6-GB, GE-S4-disk and GE-S4-diskBoundary declarations. For compact-set finiteness it uses Hopf–Rinow on the lifted complete metric. Every deck transformation that moves a point of a compact set back into that set moves a fixed origin into a bounded ball. The origin orbit lies in one closed discrete covering fiber, so only finitely many such images occur, and freeness makes the orbit map injective. For cocompactness it projects interiors of compact neighborhoods upstairs and takes a finite subcover of the base; the union of those neighborhoods meets every fiber.

## Open issues

- [filled] Paper §4:9–13 fixes a hyperbolic metric and its ideal boundary without constructing them. The expanded proof supplies the curvature normalization, the Poincaré disk distance, the single boundary extension, and the deck-action properties.
- [note] The complete simply connected disk identification and closed-disk extension are substantial proof assemblies. Proposed internal proof children require coordinator statements and their ordinary freeze gates before use in a sketch.

## Review log

- 2026-12-13 | reviewer: ctx_da88faa6f78e | scope: statement | verdict: pass | campaign/reviews/currents-boundary-model-statement-v1.md
- 2026-12-13 | reviewer: ctx_5515baebf83f | scope: expansion | verdict: pass | campaign/reviews/currents-hyperbolic-model-expansion-v1.md
- 2026-12-13 | reviewer: ctx_18997eaa4934 | scope: acceptance | verdict: pass | campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md
