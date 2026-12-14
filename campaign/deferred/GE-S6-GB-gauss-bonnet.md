# Deferred: prove GE-S6-GB (Gauss–Bonnet) in the project

Decision (msg_13499ad37352, 2026-12-14): GE-S6-GB stays a cited result
(`external: true`, frozen statement unchanged). Its in-project proof is
deferred until Theorem 1.1 is done. Do not reclassify the node before then.

Detailed APIs, pinned Mathlib declarations and the open transport step are in
`campaign/checkpoints/lead-conclusion.md` (Lead 4 read-only preparation).

## Proof plan

Derive the frozen statement from the Euler-class endpoint theorems in the
pinned library. The pinned RiemannSurface/Genus proof is the model for shrinking
the manifold. Closing the Euler-class cache dependencies is a substantial job.

## Missing bridges

1. Parallelism of the complex structure. Differentiate skew-adjointness and
   J^2 = -1: the derivative of J is skew-adjoint and anticommutes with J, so it
   is zero on a real plane.
2. Curvature sign. The sectional-curvature convention gives
   R(e, Je) = -(Scal/2) J, which fixes the negative sign in the Hermitian form.
3. Degree-two transfers. The canonical orientation cover gives both transfers
   without splitting into connected cases.

A fourth bridge found during preparation: universes. The two Euler-class
endpoint theorems are stated in universe 0, but the frozen declaration is
universe-polymorphic, so a universe transport (or lowering) is needed.

## Implementation notes

- Obtain smoothness of the tangent quarter-turn from
  `contMDiff_rightAngleRotation` and `contMDiffOn_hom_of_localFrame`.
  For parallelism, `IsMetricCompatible.inner_hom_eq_neg` supplies skew-adjointness
  of the derivative and `hom_apply` supplies the differentiated square identity.
- Use `sectionalCurvature_eq_of_orthonormal` and `lineCurvatureForm_apply_eq`
  to identify the Hermitian curvature form with `−(Scal/2) · vol`.
  The Riemannian volume integration bridge then gives the Bochner integral
  in the frozen theorem.
- Pull the metric back to the canonical orientation cover. Use
  `scalarCurvature_pullback_of_isInvertible` for the integrand,
  `IsQuotientCoveringMap.integral_comp_riemannianVolume` for its integral,
  and `eulerChar_eq_mul_of_isCoveringMap` for the Euler characteristic.
- For universe transport, first identify the two-dimensional model with the
  standard real plane. Use the `ChartedSpace.small_of_lindelof` and
  `Shrink.homeomorph` pattern from the pinned genus proof. Transport the
  metric integral along the resulting diffeomorphism in addition to the
  Euler characteristic.

## Preferred route (msg_c5068b99a6b1, supersedes the bridges above)

Tau Ceti PR #56495 (merge commit 5a51bf5a3e70, 2026-12-12) proves Gauss–Bonnet
for closed oriented Riemannian surfaces in
`TauCeti.Geometry.Manifold.Riemannian.GaussBonnet.Closed.Basic`:
`integral_scalarCurvature_div_two_eq_two_pi_mul_eulerChar` and
`integral_scalarCurvature_leviCivitaConnection_div_two_eq_two_pi_mul_eulerChar`,
with K = Scal/2 as in our statement. Our pin c7c4564a2d2b (2026-12-11) does not
contain it: the pin is 61 commits behind that merge and about 1409 behind current main.

Plan after Theorem 1.1:
1. Bump the Tau Ceti pin, together with its Mathlib.
2. Use that theorem for the oriented case.
3. Add only the orientation-cover descent for nonorientable surfaces.

The parallelism and curvature-sign bridges are then not needed. Check whether the
universe bridge still applies against the new declarations.
