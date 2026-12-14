# Dynamics package acceptance review v1

Independent reviewer ctx_8c1b23e801fc (Dispatch), task_680e3e7fb8d0, Orca session 01b5df5d-cb55-4e2d-b3f0-986a9a4eff8f, terminal structworker_403cbdc3-017c-4142-b551-2331267043fd. Claude claude-opus-5-5, effort medium, role reviewer, stage acceptance, 2026-12-13. I authored nothing in the dynamics package and made no proof contribution. Candidate commit 09410404583d8fc553af8bc226e183428344c7da on formalize-thm11. Its only change is the integration manifest. The manifest itself was generated at 690435c4a1ce5cfdd71955d6ec6572288bf55f30.

## Verdicts

| Node | Verdict | Conditionality |
| --- | --- | --- |
| GE-D2-return | PASS | unconditional (definition) |
| GE-D2-KS | PASS | unconditional (definition) |
| GE-D2-jet | PASS | unconditional (definition) |
| GE-S2-period | PASS | unconditional |
| GE-S2-lift | PASS | conditional only on GE-X-symplecticReturn |
| GE-L2.13 | PASS | conditional only on GE-X-symplecticReturn |
| GE-T2.14 | PASS | conditional only on GE-X-contrerasOliveira |
| GE-S2-spectrum | PASS | conditional only on GE-X-symplecticReturn |
| GE-L2.12 | PASS | conditional only on GE-X-symplecticReturn |
| GE-S2-cross | PASS | conditional only on GE-X-contrerasOliveira |

The six conditional nodes are accepted as conditional on exactly the listed stubs, never as complete or audited. Both stubs are `external: true` and statement-frozen. The manifest's `conditional_on` lists exactly these, and its `holes` check passes. Only `Library/Dynamics/SymplecticFlowBox.lean` references `externalSymplecticReturn`, and only `Provider/Paper/HomoclinicPoint.lean` references `externalHomoclinics` (grep over `GrassmannianYangyang`, excluding the frozen stubs themselves).

## Definitions: source fidelity

**GE-D2-return.** Overleaf §2 lines 299–305 define multipliers as eigenvalues of the linearized return on a transverse disk, with nondegenerate, hyperbolic, elliptic and irrational conditions. `HasMultiplier g p T z` existentially quantifies a regular flow-box chart with differentiable time-T return germ, and z is a multiplier of its complexified derivative. `hasMultiplier_iff` proves chart independence when φ_T p = p. This removes any dependence on the choice of chart. `HyperbolicReturn`, `NondegenerateReturn` and `IrrationalElliptic` are the literal clauses. The period is explicit, so iterates are represented by multiples of T. The existential is vacuous when no chart has a differentiable return. That is the A1 advisory: on surfaces a chart comes from GE-X-symplecticReturn through `symplecticReturn_of_external`, and the dynamics consumers carry `finrank ℝ B = 2`.

**GE-D2-KS.** Overleaf lines 312–316 (following CO p. 2) require that no multiplier is a root of unity and that W^s(Γ), W^u(Δ) meet transversely for all hyperbolic Γ, Δ, including Γ = Δ. `KupkaSmale` is `Nonresonant ∧ TransverseIntersections`. Both clauses range over all `PeriodicTrajectory` values (every positive period, hence every iterate) and over ordered pairs including the diagonal. W^s and W^u are encoded by `Approaches` to the orbit as a set (lines 307–309). `transverse` is the positive `TransverseBranches` predicate: a differentiable probe annihilates every stable branch curve and has nonzero derivative along some unstable branch curve. It is therefore not vacuous. The CO convention says "outside Γ" for homoclinics, which `HasTransverseHomoclinic` encodes with `q ∉ orbit`.

**GE-D2-jet.** Theorem 2.11 (Overleaf lines 318–329; Contreras Thm C(i), (3)–(4)) is encoded as `SimpleReturns`. At elliptic returns it adds `z^k ≠ 1` for 1 ≤ k ≤ 4 and a twist jet `exp(2πi(a + β|z|²)) z + O(|z|⁴)` with β ≠ 0. This is in Contreras' turn normalization, and α = 2πa, b = 4πβ give the paper's `e^{i(α + b|z|²/2)}`. The project refinement adds C^∞ smoothness of the slice and preservation of the canonical dλ area form, written as `|∂ₓs_B − ∂_y s_A| = 1` for the pulled-back contact form. Both are faithful to "area coordinates" in paper line 183 and to the Conventions. Preservation is invariant under a sign flip, as stated. The consumer-uses block shows that the library's `GenericJets` and `TwistJet` are recovered by forgetting the two extra conjuncts.

## Theorems: source fidelity and route

**GE-S2-period** (paper §3 lines 245–251; Overleaf lemma 2.13). The statement has four parts. (1) Every upstairs periodic trajectory projects with the same period. (2) Minimal periods are deck-invariant. (3) Prime period T downstairs gives one of two cases: in the fixed case the minimal period is T and the deck image is not on the orbit, so there are two distinct prime T-orbits; in the exchange case the minimal period is 2T. (4) A regular return chart downstairs lifts to one upstairs with the same T-germ. When φ_T fixes the base point, the 2T-germ is the square. These four parts match the source's two-T-orbits-or-one-2T-orbit statement and the claim that returns are conjugate to Φ or Φ². The route uses flow equivariance, the two-sheeted fibre property, deck freeness and period-subgroup arithmetic, then `FlowCoordinates.liftReturn` through the tangent local inverse. It is correct.

**GE-S2-lift** (paper §3 lines 251–259). The statement has four parts. (1) Multiplier sets agree upstairs and downstairs at each upstairs period. (2) Hyperbolicity is therefore equivalent. (3) Every downstairs hyperbolic orbit has a hyperbolic 2T-lift through any lifted mark. (4) Downstairs transversality at the projections lifts upstairs, with no distinctness restriction. The source's "hyperbolicity is preserved in both directions" and "transversality … even for distinct lifts projecting to the same orbit" are covered. (3) correctly uses that hyperbolicity passes to iterates, via reciprocal multipliers from the symplectic stub. (4) uses `TransverseBranches.lift` with compactness of both upstairs orbits over the projected orbit, as the source's local-germ argument does.

**GE-L2.13** (Overleaf lines 338–346). Kupka–Smale ascends, including for distinct lifts. Nonresonance uses parts (1) of S2-lift and S2-period. Transversality projects both `Approaches` hypotheses, applies the downstairs diagonal-or-not KS clause and lifts with S2-lift (4). Hyperbolicity, the prime-period dichotomy and the germ identities are re-exported from the two frozen steps. The Lean result holds on any surface, including orientable ones, where the cover is the trivial double. This is a harmless generalization of "on a nonorientable surface". The provider uses only the two frozen step theorems plus `Approaches.project`.

**GE-T2.14** (Overleaf lines 349–354; CO Theorem A). The statement covers a smooth Kupka–Smale metric on a closed, connected, oriented surface (`finrank ℝ B = 2`, an orientation `o`, `ConnectedSpace`). Every hyperbolic marked orbit has q ∉ orbit with forward and backward approach. The orientation is in the source. `SecondCountableTopology M` is redundant for a compact manifold and harmless. On the route: an oriented smooth flow box gives C^∞ returns F and F⁻¹. The planar spectral trichotomy then gives either a contracting map (both multipliers inside or both outside the unit disk) or a C¹ saddle stable graph. This yields a nonzero exponentially contracted point, and summed return times produce an asymptotic phase. The point therefore lies in the punctured strong-phase branch W(l) \ Γ. CO, as frozen, then gives a point of (W(atTop) ∩ W(atBot)) \ Γ. Strong phase convergence implies `Approaches`. The route is correct. It deliberately does not use the symplectic stub, so it covers the degenerate "both inside" case without needing area preservation. The conditionality is therefore only on GE-X-contrerasOliveira.

**GE-S2-spectrum** (paper §2 lines 153–159). The paper says the multipliers are reciprocal, so a root of unity would give a repeated eigenvalue 1 for some power. In Lean, simple multipliers at every periodic trajectory imply three things: no root of unity at any period, each orbit is hyperbolic or irrationally elliptic, and no multiplier equals 1. The route goes as follows. Distinct multipliers have product 1, from det = 1 via `exists_area_return`. Multiplier 1 would then force a single eigenvalue, which is excluded. `return_power` shows that zⁿ is a multiplier of the n-th iterate. A non-hyperbolic orbit has all multipliers of modulus 1 and nonreal, since a real one with w² = 1 is excluded at n = 2. The route is correct.

**GE-L2.12** (Overleaf lines 331–335). The hypotheses are `GenericJets g` and `TransverseIntersections`, the pointwise properties of Theorem 2.11's residual set. The conclusion is KS, plus hyperbolic or irrationally elliptic, plus nondegenerate for every marked orbit, and therefore for every iterate. It applies S2-spectrum to `hjet.1`. The node's note correctly defers residuality to metric selection.

**GE-S2-cross** (Overleaf lines 356–358; paper §3 lines 261–265). Apply T2.14, then the diagonal KS clause `hk.2 γ γ hh hh q hs hu`. The result is packaged as `HasTransverseHomoclinic`, exactly as the source states.

## External stubs (statement faithfulness, as frozen)

GE-X-symplecticReturn freezes the Contreras §2 pp. 766–767 statement, specialized to surfaces. It gives a C^∞ hypersurface σ through θ tangent to ker λ_θ = θ⊥ ⊕ θ⊥ via the horizontal/vertical splitting, and a local return diffeomorphism P with inverse Q and differentiable hitting time δ, δ(0) = a. D₀P preserves ω = dλ, and the Jacobi transport determines D₀P. The σ normalization and the Jacobi clause rule out degenerate witnesses. GE-X-contrerasOliveira freezes CO Theorem A for the strong-phase stable and unstable sets of the orbit. It gives equal closures, and every punctured point of W^{s/u} is joined by a path in the branch topology to the orbit of a homoclinic point off Γ. Its `KupkaSmale` hypothesis (the project's version, which includes Γ = Δ) implies CO's p. 2 condition, so using the stub is sound. I compared these against the quotations recorded in the node files. I did not reopen the cited PDFs.

## Owner rule msg_54c1f3f45341 (native providers)

I read all seven providers and the three helpers in full or at the key declarations. None wraps a Paper/Section02 theorem. Specific checks:

- PrimePeriodsUpstairs was originally (77a39ad41) a direct forward to `OrientationLift.projected_trajectory`, `period_deck`, `prime_period` and `lifted_return` from `Paper/Section02/Lemma_2_13`. c46d9240f replaced it with private native re-proofs, which no longer import any `Paper/Section02/Lemma_2_13` module. LiftedSpectraTransversality was rewritten in the same commit (native `multiplier_iff_local`, `hyperbolic_iff_local`, `hyperbolic_iterate_of_hyperbolic`, `hyperbolic_lift_local`, `transverse_lift_local`).
- LiftingPeriodicOrbits, Lemma212 and HomoclinicTransversality assemble only frozen campaign theorems.
- SimpleSpectrum, HomoclinicPoint, SurfaceFlowBox, HyperbolicBranch and SymplecticFlowBox are native developments over non-Paper library infrastructure (`Dynamics/Flow/*`, `LinearAlgebra/Planar/*`, `Dynamics/StableManifold/Graph`, `Geometry/Manifold/*`). `Paper/External/SymplecticReturn` is only the library's hypothesis-shaped Prop and its two consequences, not a Section02 theorem.

Residual Section02-located infrastructure use is reported as finding F2 below.

## Findings (all non-blocking)

- **F1 (should fix, documentation).** The Lean correspondence of GE-S2-period still says "Strict library implementation" with four "Import `OrientationLift.*` from Paper/Section02/Lemma_2_13" lines. GE-S2-lift says "Reuse `OrientationLift.multiplier_iff`, `hyperbolic_iff`, `hyperbolic_lift`, `transverse_lift`" from Section02. Since c46d9240f both providers are native re-proofs and use none of these. GE-S2-period's Proof steps also cite those Section02 names as justifications. The provenance text is stale and contradicts the owner rule's intent. It should be updated to describe the native providers. This does not touch any frozen statement or fingerprint.
- **F2 (owner judgement, infrastructure reuse).** Several providers still use facts that live under `Paper/Section02`. `sphereTwoSheeted`, `sphereProjection_flow`, `sphereDeck_flow` and `sphereProjection_deck` come from `Lemma_2_2/Directions.lean`. They are used in PrimePeriodsUpstairs, LiftedSpectraTransversality, LiftingPeriodicOrbits and SymplecticFlowBox. `ambient_inverse` (a three-line wrapper of `tangent_local_inverse`), `local_sphereProjection` and `tangent_projection` come from `Lemma_2_13/Local.lean` and are used in SymplecticFlowBox. LiftingPeriodicOrbits imports `Lemma_2_13.Local` only for re-exported names. These are covering/equivariance facts about the orientation lift, not the Section02 theorems themselves. I judge the rule as stated ("do not wrap Paper/Section02/* theorems") satisfied. If the owner intends zero Section02 dependency, move these facts into a non-Paper library module or inline them. PrimePeriodsUpstairs already inlines `ambient_inverse`.
- **F3 (nit, semantics).** GE-S2-period part (4) asserts `D.poincare T =ᶠ d.poincare T` without any upstairs periodicity hypothesis. In the exchange case this germ goes to the deck sheet, and its meaning depends on the `FlowCoordinates.poincare` convention of the lifted chart. The source content (lifted 2T return is the square) is carried by the 2T conjunct. I did not check further what the T-conjunct means in the exchange case.
- **F4 (nit, API).** The frozen cover interface GE-D2-cover (measures package) is consumed through positional projections `c.2.2.1`, `c.2.2.2.1` and `c.2.2.2.2.1`, which makes these statements hard to read. Named accessors would help. This is outside this package's surface.

## History and mechanical evidence

From `git log` on the node, frozen, provider and helper files:

| Node(s) | Freeze | Provider and helper commits | Promotion |
| --- | --- | --- | --- |
| GE-S2-period | e179abf2c (18:21) | provider 77a39ad41 (18:24), native rewrite c46d9240f (21:04) | 1127aedb5 |
| GE-S2-lift, GE-L2.13 | 605243f2c (18:56) | providers and SymplecticFlowBox d06140799 (20:03); S2-lift rewrite c46d9240f | e3b3ef744 (20:40) |
| GE-T2.14 | 605243f2c (18:56) | provider, SurfaceFlowBox and HyperbolicBranch 3fd5d99e7 (21:00) | b6941f580 |
| GE-S2-spectrum, GE-L2.12, GE-S2-cross | 1f6fe42de (20:52) | providers 3fd5d99e7 (21:00) | b6941f580 |

No provider or helper predates its node's freeze. The frozen-file diffs I inspected (for example HomoclinicPoint at 3fd5d99e7) only add the provider import and replace `by sorry` with the forwarding call. The S2-period and S2-lift rewrites at c46d9240f touched only provider files, after promotion, with frozen statements unchanged. The manifest's freeze-to-current and fingerprint checks confirm this.

Manifest `campaign/reviews/dynamics-integration.json` (schema campaign-integration-manifest/v2) gives a raw verdict of FAIL, with `failed: [importers, config-pins]`. The `importers` failure is GE-S3-mark (selection package): no fingerprint was computed because `Provider/Paper/OrientedMark.olean` was not built when the probe ran. The `config-pins` failure is "GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages", for the local path dependency `../formalization`. Neither concerns a dynamics module's correctness. All dynamics-scoped checks pass: status, node-gates, lean (all 10 `proved`), fingerprints, consumer-uses, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality (17 modules, linters), joint-import (17) and holes. I treat both failures as nonblocking for this package. The importers finding must be cleared for GE-S3-mark by its own package.

## Not checked

I compiled nothing and ran no axiom audit (reused manifest `lean`/`holes`). I did not reopen the Contreras or CO PDFs. I did not review consumer packages or the selection importer. I did not check the internal proofs of the three helper libraries line by line beyond their exported statements and route (752 + 236 + 792 lines). Their correctness rests on the Lean kernel result in the manifest.

## Committed blob receipts

~~~
commit 09410404583d8fc553af8bc226e183428344c7da
sha256 8f93aced2161540a7c3cdc6303382f9d2db2ee94f92971c92eb4526808d6a926  blueprint/nodes/GE-D2-return.md
sha256 e42073685cba0c076d17db58ebf2737ea335c5877b773b538f2e62f873dc3d14  blueprint/nodes/GE-D2-KS.md
sha256 139271946634ae7eed3a4664e035805ae8ab6aa03ebc933314402bc5e0c322be  blueprint/nodes/GE-D2-jet.md
sha256 9d0fa0734e4a2e4a2b2fed5443b78c0e285ce7200d391399e6ad753af56d49de  blueprint/nodes/GE-S2-period.md
sha256 cd9325333fa27f68bda59d0fceb977accf025edb14856ab5ae9ceb1cf4f64ad2  blueprint/nodes/GE-S2-lift.md
sha256 9863e5a78023019760d371b49851f05d3e519390927465d62fe313a60c1717a7  blueprint/nodes/GE-L2.13.md
sha256 66225d8fd4d08fad30eb2cf444425c7b9bd0f522512b88234846fd1707b8385d  blueprint/nodes/GE-T2.14.md
sha256 d81a1c5da4b49e9811329cb1bfa39121bda15f9ac975655107de92f650c8b54c  blueprint/nodes/GE-S2-spectrum.md
sha256 cfcff75ecab84c5a4b3fcfa10491563eef33d01d93bb462f0f05e8720ff460d2  blueprint/nodes/GE-L2.12.md
sha256 e9535ace7a68559a640b9fa9e8a38bc837feec0edf768fcfeb13e09a4a719071  blueprint/nodes/GE-S2-cross.md
sha256 4a78139105828d8f756777bc59aafca85e9e6561c097b822947d8fe3718ba052  blueprint/nodes/GE-X-symplecticReturn.md
sha256 6d0bde23f061b477f6fe4ccd960198a9ee73ca0ecce45b1e4f4cf5dfabbfbc6f  blueprint/nodes/GE-X-contrerasOliveira.md
sha256 a6cb78c67d04633f47c106e590a2db4f9d8f4ce4673d86ed8bc60b507191d4c6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HasMultiplier.lean
sha256 a6107877779c367e32d8232e07b1aca74d6cfbc66e987651efd7f4063270c7cd  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean
sha256 fed965533a8239ea7df0092088dfeb4f31fc9618ed9c4dc122cb7d4a0d4f2065  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericJets.lean
sha256 1ba5b41fd9ac5b1c50a04fe753e8af46dbecc7f54454c8b76dff53102988c0f4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimePeriodsUpstairs.lean
sha256 50406b1c71ef016607dee0472546084d9e2af2a7017cdeb5b89103f2f520af8e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedSpectraTransversality.lean
sha256 f2ee6d30d0ad03b57130385d5151701da783a6cfb5f214cea696e71651212964  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftingPeriodicOrbits.lean
sha256 31716c65a998e266ed902dd0cf4e2d3f3b7cc4d41873602f2aa9f7e106a20e03  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HomoclinicPoint.lean
sha256 f6fcb4ba8ecebc57bee463f1a0409eaee844ca2c75a5ac7c3f34fe08773716ec  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SimpleSpectrum.lean
sha256 387a01eb4ebe3c45bf812a4970e498a33c0e265e85cc745e4cb98d31f3c90e11  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma212.lean
sha256 c8000ce1ff283b0febf5111fb54652415a20e68681cc6462969c47c6c98b4912  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HomoclinicTransversality.lean
sha256 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean
sha256 6d11ac833068dd344f859a413e91acd04100e92338e24bcc5525a731f7604420  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalHomoclinics.lean
sha256 75b40950edfd694fe7d4c9834a7ca92e0773063f5dc1b863613170df1324ad8a  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PrimePeriodsUpstairs.lean
sha256 0b3aac794541df2425a57b70c3ff7d43d8e3e1111de629344d087d558d3e2e3a  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedSpectraTransversality.lean
sha256 a65385818d70af52d72a72bc698651f6caa965b8dda9fa6c624083c57119b0c1  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftingPeriodicOrbits.lean
sha256 3e1added2fcfb1f9464e4aecc291628fa4e2fd12cb378577c7d9cf829b54e988  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HomoclinicPoint.lean
sha256 8941c303fb96af904e1e53dc63b94ba1c3d6c3c169e7397efa817c3864c447a7  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SimpleSpectrum.lean
sha256 5d661b59ee08d3562f10d9eb1d579d46c4856be1d96dfe2670c1be9c58fd2b81  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Lemma212.lean
sha256 c3b0763da9270ec36d1af567e70dedcadc8d06f073f59892c836fd4e196e4d2a  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HomoclinicTransversality.lean
sha256 4408965e137c1ad8a445750dce03b663e51942e0e0961207a44211b673f4f59c  formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SymplecticFlowBox.lean
sha256 48393681ed2d06f78af23bf1b8dff9128443d13dfb9471f458a6cba773266d1e  formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SurfaceFlowBox.lean
sha256 d723cf9e489467577ef0b497713505ba266891c3e818b246104b28c81a9a9be9  formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/HyperbolicBranch.lean
sha256 e0c947046bab9c9f30f58d8080f6a172c19307af9ef65d723e93a999bb1f0be6  campaign/reviews/dynamics-integration.json
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
(computed by: campaign_ops.py receipt-hashes --commit 09410404583d8fc553af8bc226e183428344c7da blueprint/nodes/GE-D2-return.md blueprint/nodes/GE-D2-KS.md blueprint/nodes/GE-D2-jet.md blueprint/nodes/GE-S2-period.md blueprint/nodes/GE-S2-lift.md blueprint/nodes/GE-L2.13.md blueprint/nodes/GE-T2.14.md blueprint/nodes/GE-S2-spectrum.md blueprint/nodes/GE-L2.12.md blueprint/nodes/GE-S2-cross.md blueprint/nodes/GE-X-symplecticReturn.md blueprint/nodes/GE-X-contrerasOliveira.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HasMultiplier.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericJets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimePeriodsUpstairs.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedSpectraTransversality.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftingPeriodicOrbits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HomoclinicPoint.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SimpleSpectrum.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma212.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HomoclinicTransversality.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalHomoclinics.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PrimePeriodsUpstairs.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedSpectraTransversality.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftingPeriodicOrbits.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HomoclinicPoint.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SimpleSpectrum.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Lemma212.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HomoclinicTransversality.lean formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SymplecticFlowBox.lean formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SurfaceFlowBox.lean formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/HyperbolicBranch.lean campaign/reviews/dynamics-integration.json overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex paper/sections/03-conjugate-points.tex)
~~~
