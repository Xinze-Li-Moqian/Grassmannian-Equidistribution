---
id: GE-S4-disk
kind: step
status: audited
source: none
package: currents
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.hyperbolicDiskModel
lean_module: GrassmannianYangyang.Frozen.Paper.HyperbolicDiskModel
lean_fingerprint: n1:000000004e2f09dc
provider_target: GrassmannianYangyang.Provider.hyperbolicDiskModel
provider_module: GrassmannianYangyang.Provider.Paper.HyperbolicDiskModel
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-disk: Poincaré disk model of the complete simply connected hyperbolic surface

## Statement

For a complete simply connected smooth boundaryless Riemannian surface of constant sectional curvature −1, there exists a homeomorphism e onto the open unit disk such that its Riemannian extended distance is ENNReal.ofReal of 2 arsinh(|e(x)−e(y)|/sqrt((1−|e(x)|²)(1−|e(y)|²))) at every pair of points.

Internal child of [GE-S4-hyp](GE-S4-hyp.md) (its sole consumer), split out from Steps 2–3 of its independently passed expansion (campaign/reviews/currents-hyperbolic-model-expansion-v1.md). Variant project: paper §4:9–13 fixes a hyperbolic metric and its disk model without constructing them.

## Conventions

Riemannian surface means real dimension two with the boundaryless model. The extended distance is the Riemannian (path-length infimum) extended distance of the metric. |·| is the Euclidean norm on ℂ ≅ ℝ². Both orientation types of e are permitted.

## Proof

Outline. Use global exponential coordinates and the constant-curvature polar Jacobian to identify the disk length element. The intrinsic radial distance and the Möbius isometries then give the two-point formula in the frozen statement.

### Step 1: Identify the surface with one tangent plane

Justification: Choose a point $o$ in the simply connected surface. For every independent tangent pair the sectional curvature is $-1\le 0$, so `TauCeti.Manifold.cartanHadamardDiffeomorph` applies with the given completeness and boundaryless model. Its forward map is $\exp_o$ on the whole tangent plane. Choose an orthonormal basis of that plane and use it to identify the plane, with its inner product, with $\mathbb C$ over $\mathbb R$.

### Step 2: Compute the exponential metric off the origin

Justification: In these coordinates write the unit radial direction as $v_\theta$ and its unit angular derivative as $w_\theta$. Since the exponential has full domain and the curvature is $-1$ along each radial segment, `TauCeti.Manifold.polarJacobian_of_inner_eq_zero_of_hasSectionalCurvatureAt` gives the norm of $d(\exp_o)_{rv_\theta}(r w_\theta)$ as $\sinh r$ for $r>0$. The model sine at curvature $-1$ is $\sinh r$. The radial derivative has norm one and its inner product with the angular derivative vanishes by the polar Gauss lemma `TauCeti.Manifold.inner_mfderiv_riemannianExp_polar`. Thus the exponential pulls the metric back to $dr^2+\sinh^2(r)\,d\theta^2$.

### Step 3: Transfer the length element to the whole disk

Justification: For $z=\rho e^{i\theta}$ set $r=2\operatorname{artanh}\rho$ and send $z$ to $r v_\theta$, sending $0$ to $0$. For $\rho>0$ the scalar factor of this map is $2\operatorname{artanh}(\rho)/\rho$. It is smooth through the origin because this factor is $2\int_0^1 (1-s t^2)^{-1}\,dt$ at $s=\rho^2$. The integrand and its derivatives in $s$ are bounded on every compact subinterval of $s<1$, uniformly for $0\le t\le1$. The radial map is bijective because $r$ increases from zero to infinity. Its differential is invertible away from zero by the positive radial and angular factors, and at zero it is twice the identity. Its inverse is smooth by the inverse function theorem. Compose with $\exp_o$ to obtain a diffeomorphism from the disk to the surface, and let $e$ be the inverse homeomorphism. The identities $dr=2\,d\rho/(1-\rho^2)$ and $\sinh r=2\rho/(1-\rho^2)$ yield the disk length element $2|dz|/(1-|z|^2)$. Both metric tensors are continuous at zero, so the identity holds there as well. In particular, the diffeomorphism and its inverse transport the $C^1$ paths used to define the extended distance and preserve their lengths with this length element.

### Step 4: Compute distances from zero and move the first endpoint there

Justification: The radial geodesic from $o$ to $\exp_o(r v_\theta)$ realizes the distance by `TauCeti.Manifold.cartanHadamard_pathELength_eq_edist`. Its constant speed gives length $r$, including the constant path when $r=0$. Consequently the transferred distance from zero to $w$ is $2\operatorname{artanh}|w|$. For $a$ in the disk let $m_a(z)=(z-a)/(1-\bar a z)$. The denominator is nonzero since $|a||z|<1$. Direct algebra gives its inverse $m_{-a}$ and
\[
1-|m_a(z)|^2=\frac{(1-|a|^2)(1-|z|^2)}{|1-\bar a z|^2},
\qquad
m_a'(z)=\frac{1-|a|^2}{(1-\bar a z)^2}.
\]
The two identities show that $m_a$ and its inverse preserve the disk length element. Taking infima of the corresponding path lengths gives invariance of the transferred extended distance. In particular, $m_z(z)=0$ gives distance $2\operatorname{artanh}|m_z(w)|$ from $z$ to $w$.

### Step 5: Express the distance in the frozen form

Justification: Set $u=|m_z(w)|\in[0,1)$. Applying the displayed identity in Step 4 gives $u/\sqrt{1-u^2}=|z-w|/\sqrt{(1-|z|^2)(1-|w|^2)}$. The inverse hyperbolic functions satisfy $\sinh(\operatorname{artanh}u)=u/\sqrt{1-u^2}$ on this interval, so the distance is the extended nonnegative value of $2\operatorname{arsinh}\bigl(|z-w|/\sqrt{(1-|z|^2)(1-|w|^2)}\bigr)$. All denominators are positive and the expression is nonnegative. This gives the stated equality using the single map $e$ from Step 3.

## Lean correspondence

Candidate `GrassmannianYangyang.hyperbolicDiskModel` assumes completeness for the Riemannian distance, simple connectivity and constant sectional curvature −1. It gives one disk homeomorphism and the two-point identity for the path-length extended distance on the surface.

The provider uses the Cartan–Hadamard exponential diffeomorphism and the `TauCeti.Manifold.norm_mfderiv_riemannianExp_of_inner_eq_zero_of_hasSectionalCurvatureAt` polar formula. It computes the radial map's differential at zero and on both orthogonal directions away from zero. The calculation in `GrassmannianYangyang.Internal.diskMobiusGeometry` then produces a Riemannian isometry of the surface by conjugation through these coordinates. The radial geodesic length and `Real.sinh_artanh` yield the stated formula.

## Open issues

- [note] Created by the coordinator on the currents lead request msg_174faf662a81; sole consumer GE-S4-hyp.

## Review log
- 2026-12-13 | reviewer: ctx_6fa366994eec | scope: expansion | verdict: pass | campaign/reviews/currents-disk-expansion-v1.md
- 2026-12-13 | reviewer: ctx_18997eaa4934 | scope: acceptance | verdict: pass | campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md
