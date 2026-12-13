# GE-S2-period independent statement review

**PASS** · version 1 · 2026-12-13 · pre-freeze

Independent reviewer codex / gpt-6.3-astra / medium, dispatch ctx_417ab2f3ab49, Task task_410b577438cd, Run run_8534826cb7b3, session orca_session_id:320724ad-7eae-4a41-8040-11ed10797be2. I authored no part of the target.

## Candidate evidence

commit 18ac385fed2b014f24dda1f508dfbdf21c16e30f
sha256 6343b905785339f3b977caffe61a6c0e0e807ac6dcddd844b717dad8887a100a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimePeriodsUpstairs.lean
sha256 97ec9549582b9873c5c81bd5c4308365d857d30717fca2e590fff8cbe50a1b6d  blueprint/nodes/GE-S2-period.md
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
(computed by: campaign_ops.py receipt-hashes --commit 18ac385fed2b014f24dda1f508dfbdf21c16e30f formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimePeriodsUpstairs.lean blueprint/nodes/GE-S2-period.md overleaf/sections/02-preliminaries.tex paper/sections/03-conjugate-points.tex)

The Task's full node digest is incorrect. The committed digest above agrees with the generated target prefix and the working file before review. The Lean file matches the Task. I used the exact candidate blobs and read the complete checked type of `GrassmannianYangyang.primePeriodsUpstairs` in `formalization_Yangyang/.lake/logs/GE-S2-period.review.log` from `check_blueprint.py --root ../blueprint --no-build --review GE-S2-period`. The print shows all four conjuncts with no elision or fallback.

## Findings

1. Overleaf lines 338–346 and paper lines 245–251 concern the pullback metric on the orientation cover. The accepted cover's dependent components select precisely that metric, the unit tangent projection and the sphere deck transformation. The compact Hausdorff smooth manifold and finite-dimensional real model allow specialization to a closed connected nonorientable surface. Neither nonorientability nor the Kupka–Smale hypothesis is needed for this step. The transverse model is the real plane. The statement makes no assertion of chart existence in other dimensions.
2. Every upstairs marked trajectory projects with its actual mark and full positive period. The accepted marked-orbit type excludes stationary trajectories and permits repeats. This yields a periodic downstairs point to which the positive minimal-period clause applies, including when the projected traversal is multiple. Deck invariance concerns the upstairs minimal period. It does not identify the two levels' minimal periods.
3. At every lift over a point of prime period T, the fixed branch gives minimal period T and excludes hitting the deck mate at any real time. Together with the two-sheeted fiber and deck invariance this distinguishes two prime orbits. The exchange branch states both time-T equalities and minimal period 2T, hence a single orbit through both marks. The quantification over lifts covers every downstairs mark by surjectivity.
4. In the final conjunct each regular downstairs chart with differentiable map admits one upstairs chart witnessing both comparisons. Equality on a neighborhood of zero in common transverse coordinates gives local conjugacy. At a fixed lift use the T equality. In the exchange case the downstairs return condition holds and the 2T equality uses actual function composition with itself. Regularity of the same section and differentiability of that composition at the fixed origin give the required doubled germ. These are map germs as in the source's power assertion.
5. In the library's Multipliers and TransverseSection definitions, ReturnChart requires regularity and differentiability alone. The projected flow formula for poincare is total even away from a return. Consequently the auxiliary T equality in the exchange case does not assert that the upstairs mark returns at T. This broader coordinate comparison is consistent with the library's LiftReturn and Lemma_2_13/Returns interfaces. Only the equality at the true prime period is needed for the node.

No blocking finding. Hyperbolicity and transversality belong to GE-S2-lift and GE-L2.13. I reused the supplied mechanical review evidence and did not rerun builds, judge proofs, audit axioms or review those consumers for acceptance.
