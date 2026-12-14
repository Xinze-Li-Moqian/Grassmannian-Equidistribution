# GE-X-symplecticReturn v2 — statement FAIL

2026-12-13. Independent noncontributing reviewer codex / gpt-6.3-astra / medium, literature. Task task_ca4cd05928b4, Dispatch ctx_3201aa5fe0af, session orca_session_id:2f8e7ea7-3eab-45e0-82dc-0308934c0431, terminal structworker_ca6e0f0f-74a5-469e-b8ff-8ffab8dc02f4, assigning Run run_8534826cb7b3.

## Candidate receipt

```
commit 14b85137ec26d12b585cd95289df073ccd398788
sha256 08758b041bca156ccb46b960a30420901ac9e5ebf5c08aeb8429dbd3b280f1f3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean
sha256 c8f17279f6c23472fd70579f3211c14ef137d4c083af725e0863bd53ec2f97b8  blueprint/nodes/GE-X-symplecticReturn.md
(computed by: campaign_ops.py receipt-hashes --commit 14b85137ec26d12b585cd95289df073ccd398788 formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean blueprint/nodes/GE-X-symplecticReturn.md)
```

## Verdict and required correction

The v1 blocker is resolved. The complete statement of GrassmannianYangyang.externalSymplecticReturn contains neither FlowCoordinates nor an ambient extension of a projection. The map into the tangent bundle is the inclusion of the parametrized section, in the correct direction. The old bundled predicate shown later in the node is explicitly historical. GE-D2-return still needs a separate internal bridge.

I cannot certify the claimed local diffeomorphism and differentiable hitting time as stated in the node. On [Contreras, Annals of Mathematics 172 (2010), §2, unnumbered construction, pp. 766–767](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=7), p. 766 says “Then there are open neighborhoods Σ₀ and Σₐ of θ and a differentiable function δ : Σ₀ → ℝ” and ends the sentence “is a diffeomorphism.” The node expressly claims these neighborhood properties in its Statement and Lean correspondence.

The Lean conjuncts require DifferentiableAt ℝ P 0, DifferentiableAt ℝ Q 0 and DifferentiableAt ℝ δ 0. Only the two inverse identities and the hitting equation hold eventually. Inverse functions differentiable at a single point need not even be continuous throughout any neighborhood. The geometric hitting equation might recover additional regularity after an internal transversality and implicit-function argument. The interface does not export that regularity. Similarly ContMDiffAt of order ∞ at zero gives each finite order locally with potentially different neighborhoods (mathlib contDiffAt_infty in Analysis/Calculus/ContDiff/Defs.lean). It does not specify a single smooth neighborhood for σ.

To match this node, require smoothness of the section on an open neighborhood and differentiability of P, Q and δ throughout neighborhoods of zero, retaining the inverse and hit identities. Alternatively explicitly limit the advertised Lean specialization to the pointwise regularity and identities it exports, leaving neighborhood regularity to project work. This is a weaker interface than advertised. I found no stronger external assumption or counterexample to the cited geometry.

## Remaining comparisons

- The closed manifold has the real boundaryless smooth model with finrank two, compact and Hausdorff, specializing n to 1. Compactness gives a finite chart cover. The metric is smooth. PeriodicTrajectory supplies positivity, return of the initial unit vector and nonstationarity. No primeness, orientation or genericity is needed. The construction applies on the component of the orbit. The preceding injectivity radius normalization for fixed-length perturbations does not enter this local construction.
- The two orthogonal complements use the metric from g at the marked base point. The projected derivative and Levi-Civita derivative of the velocity component along radial lines give precisely the horizontal and vertical components. This normalizes the section parametrization to the identity on the contact kernel, transverse to the flow. The fixed points, δ(0) = a and continuity at zero select the correct branch, allowing iterates.
- With λ(h,v) = g(θ,h) and the usual exterior derivative, dλ on two split vectors is g(v₁,h₂) − g(h₁,v₂). Lean preserves its negative on both sides, an equivalent preservation equation. Record this sign in the conventions when describing the displayed pairing. Nondegeneracy follows from the two normal factors paired by the same positive definite metric. No standalone nondegeneracy theorem or nonlinear preservation law is exported.
- The p. 767 identity is “P_g(J(0), J̇(0)) = (J(a), J̇(a))” in the source notation. TauCeti's IsJacobiFieldOn on univ includes the geodesic condition, C² lift and Jacobi equation. Orthogonality to curve velocity is imposed everywhere. The endpoint transports and four component equalities correctly specify pairs of normal data for this same P, in the right order with covariant derivatives. Callers supply the endpoint identifications and membership in the normal spaces.
- I compared overleaf/sections/02-preliminaries.tex lines 299–305, paper/sections/02-preliminaries.tex lines 155–157 and paper/sections/03-conjugate-points.tex lines 231–237. Nonlinear area preservation, chart comparison, the determinant argument and iterates remain separate project applications.

## Checks and limits

I read the full supplied formalization_Yangyang/.lake/logs/GE-X-symplecticReturn.r2.review.log with no statement elisions or printer failure and verified the candidate files against the checkout before appending the verdict. From formalization_Yangyang I ran check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/dynamics-symplectic-return-statement-v1.md.

OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved

Statement only. I did not rerun builds, linters or consumer compilation, hash the online PDF, check proofs or certify downstream applications.
