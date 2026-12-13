# Dynamics statement review, 2026-12-13

GE-D2-KS v1 — PASS
GE-D2-jet v1 — FAIL

Independent reviewer Codex / gpt-6.3-astra / medium, task_1616b97d7ec1, ctx_fcb2a0432fd8, orca_session_id:9c2c3c4a-896b-4183-9a90-7c4d232491a1 in run_8534826cb7b3. Assigning dynamics lead Antigravity, source task_a6897fe1dc43 / ctx_dad8d2deef0d in run_cef001381d97. No authorship or proof contribution.

## Candidate receipts

commit d0100cad0b4afeda03c671f3a8a3f8608d37c590
sha256 a6107877779c367e32d8232e07b1aca74d6cfbc66e987651efd7f4063270c7cd  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean
sha256 4b0928641a316a0babe6852fcb7e0c4ee64a189484ea1f1100de1cbfecb2bf34  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericJets.lean
sha256 2ae6ba40f251a74efe0ee8a76da219a87f623f1ecb74d60eb2334fea4b4b1f59  blueprint/nodes/GE-D2-KS.md
sha256 10048b392a398ed0b060f4bb95b433428ad0249c2ac2dee4b66641783fd9e0aa  blueprint/nodes/GE-D2-jet.md
(computed by: campaign_ops.py receipt-hashes --commit d0100cad0b4afeda03c671f3a8a3f8608d37c590 formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericJets.lean blueprint/nodes/GE-D2-KS.md blueprint/nodes/GE-D2-jet.md)

## Scope and evidence

I compared both candidate files and nodes against the complete check_blueprint.py --review prints in formalization_Yangyang/.lake/logs/GE-D2-KS.review.log and GE-D2-jet.review.log. Both show the full type, body and successful downstream use block, with no elisions or fallback. The candidate paths matched the working files before review edits. Both bodies apply the corresponding library predicate directly to the same metric. Both take finite-dimensional real inner product models, smooth boundaryless compact Hausdorff manifolds and a smooth metric. They impose no orientation. As with the v1 metric, flow and return inputs, surface dimension and connectedness belong to the application. I inspected the imported definitions, source passages and representative consumer contracts. I reused the supplied mechanical checks and did not audit builds, prove equivalences, review external theorem proofs or judge acceptance.

## GE-D2-KS

Overleaf §2 lines 307–316 and paper §2 lines 140–166 agree with the conjunction in Paper/Definitions/Dynamics/KupkaSmale.lean. Nonresonance excludes every positive natural power equal to one. TransverseIntersections ranges over ordered hyperbolic pairs with no inequality and every meeting, even on the diagonal. This also permits distinct lifts projecting to a common orbit as in paper §3 lines 245–265. Homoclinic.lean excludes orbit points only for the separate homoclinic witness. Its bare point parameter is used with a hyperbolic orbit in applications. KS itself asserts no existence of homoclinics.

Asymptotic.lean uses the neighborhood filter of the orbit set at each time end independently. The uniform tail in StableGerm keeps the curve germ on the local sheet after flow transport. WeakTransversality.lean tests ambient differentiable curves through the meeting and uses reversed flow for the unstable side. A scalar differential vanishing on all stable velocities and nonzero on an unstable velocity detects distinct weak planes. For hyperbolic surface returns these are immersed two-planes in the three-dimensional unit bundle, so this is exactly spanning. Ambient differentials suffice by extension of a covector in local coordinates. The consumer examples expose both clauses and the equal-orbit specialization.

## GE-D2-jet

**Blocking discrepancy in the disk witness.** The node explicitly requires “one smooth disk and its actual time germ” and a symplectic coordinate. In Paper/Definitions/Dynamics/Twist.lean, SymplecticDiskReturn asks for RegularDisk and smoothness of F and δ. Dynamics/Flow/Recenter.lean lines 26–30 only require pointwise manifold differentiability of the slice near zero and a differentiable local extension of the projection at each point. FlowCoordinates in TransverseSection.lean starts from an open partial homeomorphism. Neither supplies a smooth slice. Furthermore the alternating-form equation constrains DF, with no pullback comparison between the slice and the induced contact area. Preservation by F alone does not identify that form on the chart. For instance a constant dilation of area coordinates retains preservation and a nonzero rescaled twist, while changing the pulled-back area by the square of the scale. This matters when identifying a cubic jet in smooth symplectic coordinates. First-order changes of section alone cannot transport a third-order jet.

Require the specified smooth symplectic parametrization, or explicitly approve a weaker formulation using a regular disk and smooth area-preserving coordinate return and time, with the source-to-interface implication and limits on downstream use documented. The current examples only extract the weaker witness. I found no normalization error and make no claim that the two existential properties are inequivalent for a particular geodesic flow.

**Normalization and remaining clauses.** I compared [Contreras, Annals 172 (2010), p. 768, (3)–(4) and pp. 769–770](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=9) with overleaf §2 lines 318–329, paper §2 lines 148–159 and 183–197, and Twist.lean. In one complex dimension the signed exponent test reduces to positive powers 1 through 4 since unit multipliers are invertible and conjugates are inverses. The real one-entry matrix has determinant β₀₀. With z=x+iy, 2π(a+β₀₀|z|²)=α+b|z|²/2 gives α=2πa and b=4πβ₀₀, keeping its sign. Thus |z|²=2s/q yields bs/q. The differential identity is dy∧dx evaluated on both vectors throughout a neighborhood as on p. 768. Negating both sides gives the p. 769 preservation convention without conjugating z.

F fixes zero and the same slice relates F to the actual flow at smooth time δ with δ(0) the positive marked period, hence positive locally. FlatJetThree in Analysis/Calculus/FlatJet.lean kills the value and real iterated derivatives through order three of the difference. Smoothness of this difference justifies the fourth-order value and third-order derivative estimates. The linear rotation has multiplier exp(iα) up to the conjugate choice, so the multiplier test gives the stated exponential test.

## Return advisories

A2 holds in both predicates. PeriodicTrajectory is the underlying MarkedOrbit, with positive period, return equality and nonstationarity, without minimality. No spectral clause tests arbitrary off-period data. A1 remains a consumer obligation for KS. Without a chart the universal nonresonance and hyperbolicity tests can be vacuous. In dimension two the separate SymplecticReturn input supplies a ReturnChart via exists_area_return and the planar spectrum is nonempty. No such existence is derived from KS here. GenericJets requires two distinct actual multipliers at each mark through SimpleReturns. Chart independence at a genuine period via hasMultiplier_iff puts them in one planar spectrum, ensuring simplicity and preventing an empty elliptic test. Neither definition asserts existence of a periodic trajectory.

Rechecked campaign/reviews/dynamics-return-statement-v1.md via check_blueprint.py --root ../blueprint --check-names from formalization_Yangyang. OK check-names: 1 file(s), 18 distinct name(s), 18 found in sources, 0 by Lean probe, 0 unresolved
