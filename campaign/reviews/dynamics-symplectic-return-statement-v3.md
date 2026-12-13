# GE-X-symplecticReturn revision 3 — statement PASS

2026-12-13. Independent noncontributing literature reviewer codex / gpt-6.3-astra / medium. Task task_fa22d10fed40, Dispatch ctx_3541524a39d7, session orca_session_id:7d0b2443-4c84-479d-aee4-c4459c186ce4, terminal structworker_1ce6bf6c-ca6b-4a5a-8459-c085824aef8b, assigning Run run_8534826cb7b3. This reviews the correction to ctx_3201aa5fe0af under Option B (msg_9f24e35baa8a).

## Candidate receipt

```
commit 125afe3787a2f05d4322987634faa0851067b815
sha256 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean
sha256 96fe53cb783a536a4257fc4c1746f31b968cb0aa35eb7965b8ca65286b807a3b  blueprint/nodes/GE-X-symplecticReturn.md
(computed by: campaign_ops.py receipt-hashes --commit 125afe3787a2f05d4322987634faa0851067b815 formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean blueprint/nodes/GE-X-symplecticReturn.md)
```

## Source comparison

[Contreras, Geodesic flows with positive topological entropy, twist maps and hyperbolicity, Annals of Mathematics 172 (2010), §2, unnumbered construction, pp. 766–767](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=7). On p. 766 the return is between open neighborhoods of θ in the transverse section, with a differentiable time and a diffeomorphism. The relevant assertion on p. 767 reads, in mathematical transcription,

> The linearized Poincaré map P_g(θ) := d_θ P_g(Σ, θ) is an ω-symplectic linear map on N(θ) and P_g(J(0), J̇(0)) = (J(a), J̇(a)),

where the field is normal along the projected geodesic and the dot is covariant differentiation.

- **Hypotheses.** The real smooth boundaryless model of rank two specializes n + 1 to two. Compact Hausdorff with a finite chart cover gives the closed manifold setting. SmoothMetric and the unit sphere flow supply the metric and dynamics. PeriodicTrajectory includes positive time, return and nonstationarity. Any marked period is allowed. The construction is local to the orbit component and requires neither orientation nor genericity. The length normalization for perturbations preceding §2 plays no role here.
- **Section.** The open U contains zero and the map from Nθ into the tangent bundle obtained by including σ is ContMDiffOn of order ∞ on this same U. The two orthogonal complements are taken using g at the marked base point. The projected derivative and the Levi-Civita derivative along radial lines give the two components in the source splitting. Thus the parametrization through θ has injective derivative onto the transverse kernel and can be restricted to a local section. No global embedding on all of U is asserted.
- **Return.** The v2 objection is resolved. Each of P, Q and δ is differentiable eventually in the ordinary neighborhood filter at zero. Both inverse identities and the flow equation hold there as germs. The finitely many neighborhoods can be intersected and shrunk using continuity and P(0) = Q(0) = 0. This gives differentiable inverse germs, with δ(0) = a selecting hits near the positive marked time. The interface makes no separate claim of continuous derivatives for those three functions.
- **Form.** With λ(h,v) = g(θ,h), the displayed real subtraction pairs the second component of the first argument with the first of the second, then subtracts the opposite pairing. Both sides use exactly g(v₁,h₂) − g(h₁,v₂), the dλ convention. The two copies of the same positive definite normal space make this pairing nondegenerate. Preservation concerns D₀P, with differentiability ensured at zero.
- **Fields.** IsJacobiFieldOn on univ imposes geodesicity, C² regularity and the Jacobi equation. Orthogonality to curve velocity holds at every time. The four endpoint comparisons transport the field and its Levi-Civita derivative at zero and a to the marked fiber in that order. For normal pairs supplied with these identifications the same D₀P takes the initial pair to the final pair.
- **Boundary.** The node's historical predicate is clearly separated. Neither FlowCoordinates nor an ambient projection extension occurs in the elaborated theorem. The bridge to GE-D2-return, nonlinear area preservation and multiplier consequences stay with the project. I compared overleaf/sections/02-preliminaries.tex lines 299–305, paper/sections/02-preliminaries.tex lines 155–157 and paper/sections/03-conjugate-points.tex lines 231–237.

## Evidence and limits

I compared the unchanged candidate blobs with the full formalization_Yangyang/.lake/logs/GE-X-symplecticReturn.r3.review.log. The statement checked print has no elisions or fallback. I reran check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/dynamics-symplectic-return-statement-v2.md from formalization_Yangyang.

OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved

Statement only. I read the publisher PDF online without independently hashing it. I reused the mechanical review print and did not repeat builds, lint or consumer compilation. No proof, downstream acceptance or freeze verdict is given.
