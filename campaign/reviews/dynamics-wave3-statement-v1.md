# Dynamics wave 3 independent statement review

GE-D2-jet v1 — PASS
GE-S2-lift v1 — PASS
GE-L2.13 v1 — PASS
GE-T2.14 v1 — PASS

2026-12-13 · codex / gpt-6.3-astra / medium · reviewer ctx_07e88afaa711 · Task task_4a69921ddef1 · Run run_8534826cb7b3 · session orca_session_id:0b1546ca-19f5-49da-8049-d6ab9ce36c7d. I authored no part of these targets. The assigned contributor agent is antigravity.

## Candidate receipt

```
commit 1464dca4b1f831e7c5f4e3045fc460de70f6cf01
sha256 fed965533a8239ea7df0092088dfeb4f31fc9618ed9c4dc122cb7d4a0d4f2065  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericJets.lean
sha256 ac81f18ae18cd7a0c473a1ac4ef1b8c3f0f9d077efa671e001e7364fdb0b827d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedSpectraTransversality.lean
sha256 5f386f75f8a9c4890cfc7e559e5fe3c73b0bab90ed60b6c98510e9bde6997960  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftingPeriodicOrbits.lean
sha256 a0f52756ed3b4cb010c7d38ce38fccd386b7c8b4fc77f480c17440e358d778bd  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HomoclinicPoint.lean
sha256 0a80b1a752fe1d7e5a4557b71fddf74dddfd0b548eed00b5d87637537476b825  blueprint/nodes/GE-D2-jet.md
sha256 43079daf269764a8164cfe1bf90d2fa23c13dc6388561a1294bfcb04dc1d1e6c  blueprint/nodes/GE-S2-lift.md
sha256 3f20b59a2098bcbadd4bc92539e6da611bdf6c8c2cd7272141345e207e9615a7  blueprint/nodes/GE-L2.13.md
sha256 2ae726a6cfd09bd3b40d6649a06c5e52596ff21503fa3c87d60f7b0cb24c31fe  blueprint/nodes/GE-T2.14.md
(computed by: campaign_ops.py receipt-hashes --commit 1464dca4b1f831e7c5f4e3045fc460de70f6cf01 formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericJets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedSpectraTransversality.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftingPeriodicOrbits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HomoclinicPoint.lean blueprint/nodes/GE-D2-jet.md blueprint/nodes/GE-S2-lift.md blueprint/nodes/GE-L2.13.md blueprint/nodes/GE-T2.14.md)
```

## Evidence and limits

I read the candidate blobs, input contracts, relevant imported definitions and source passages. The eight working files matched the candidate before review edits. I used the supplied complete check_blueprint.py --root ../blueprint --no-build --review records in formalization_Yangyang/.lake/logs/ for GE-D2-jet.r2.review.log, GE-S2-lift.review.log, GE-L2.13.review.log and GE-T2.14.review.log. All show checked statements with no elision or fallback. The jet record includes the definition body and one successful consumer block. The prior dynamics-ks-jet-statement-v1.md passed --check-names with zero unresolved names.

This review covers statement fidelity and consumer fit only. I reused mechanical evidence and did not rebuild, audit proofs, certify literature stubs or change any status. Both lifting results retain the GE-X-symplecticReturn dependency and the homoclinic result retains GE-X-contrerasOliveira.

## GE-D2-jet, revision 2

The previous smoothness and area objections are resolved. In GrassmannianYangyang.GenericJets the very same transverse coordinates used for the return now give a smooth slice into the tangent bundle near zero. With the metric bundle supplied by g, the two inner products pair its velocity with the derivatives of its base projection in the two real coordinate directions. Thus sA and sB are the coefficients of the pulled-back contact one-form. The difference of the indicated partials is the coefficient of its exterior derivative. Absolute value one on a neighborhood fixes the scale and allows either overall sign, constant on a smaller connected disk by smoothness. SymplecticDiskReturn separately supplies regularity, the actual hit with smooth time based at the marked period, the fixed origin and area preservation throughout a neighborhood.

SimpleReturns exhibits two distinct multipliers on every periodic trajectory, repeats included. This excludes vacuity in the elliptic test. The two-dimensional interpretation is at surface specialization, as for the return input. No orientation is assumed. The elliptic clause excludes powers one through four for each multiplier. In [Contreras, p. 768, (3)–(4)](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=9) negative exponents give the same exclusions on the unit circle. The single real matrix entry has nonzero determinant in dimension one. The complex exponential converts turns to radians with α = 2πa and b = 4πβ₀₀, retaining the sign. FlatJetThree vanishes through the third real derivative, so smoothness gives the fourth and third order remainder bounds for the map and derivative. This matches overleaf/sections/02-preliminaries.tex lines 318–329 and paper/sections/02-preliminaries.tex lines 148–159 and 183–197. The consumer block recovers the library jet predicate and TwistJet by dropping the extra conditions on that witness.

## GE-S2-lift

GrassmannianYangyang.liftedSpectraTransversality uses the prescribed pullback and its sphere projection on a smooth compact Hausdorff surface. Both lifting statements also cover orientable or disconnected bases. Specialization to the connected nonorientable case requires no change of metric. The multiplier equivalence uses the full upstairs marked period on both sides, so it transfers every root-of-unity exclusion even on a doubled traversal. Hyperbolicity is equivalent at that same period. In the opposite direction a hyperbolic downstairs mark has a hyperbolic traversal of twice its period through each chosen preimage. This traversal need not be prime.

The last implication keeps the lifted backward approach to the specified unstable orbit. Its stable mark is arbitrary. This suffices at every weak intersection, where both approaches are available. The asymmetric hypotheses agree with the transverse predicate testing stable curves against an unstable witness. No inequality of projected marks or orbits excludes the diagonal. This covers paper/sections/03-conjugate-points.tex lines 251–259 and supplies the spectral and branch data for the lemma.

## GE-L2.13

GrassmannianYangyang.liftingPeriodicOrbits gives Kupka–Smale ascent, including diagonal intersections, and both hyperbolicity clauses independently of genericity. For positive downstairs minimal period T, the fixed case asserts minimal period T and excludes reaching the deck mate at any real time. Applied over both points of the fiber this gives two distinct orbits. The exchange case states both time-T exchanges and minimal period 2T. This matches overleaf/sections/02-preliminaries.tex lines 338–346 and paper/sections/03-conjugate-points.tex lines 245–259. The chosen-mark clause supports GE-S3-mark.

One upstairs chart serves both map comparisons as germs at zero, matching GE-S2-period. In the fixed case use equality at T. In the exchange case the downstairs closing condition activates equality at 2T with the actual self-composition. ReturnChart means regularity and differentiability, and poincare is a total projected map. The extra equality at T in that case does not claim an upstairs closing time. Only the comparison at the true period has the return interpretation. The source here concerns map conjugacy and the statement gives no separate identity of time functions.

## GE-T2.14

GrassmannianYangyang.homoclinicPoint retains the smooth compact connected Hausdorff second-countable boundaryless surface, dimension two, explicit orientation, Kupka–Smale metric and arbitrary hyperbolic marked orbit. One unit vector lies outside the entire flow orbit and approaches that orbit as a set in both time directions. This matches overleaf/sections/02-preliminaries.tex lines 349–354 and paper/sections/02-preliminaries.tex lines 161–166. No common phase is imposed. GE-S2-cross can apply diagonal transversality to this same witness.
