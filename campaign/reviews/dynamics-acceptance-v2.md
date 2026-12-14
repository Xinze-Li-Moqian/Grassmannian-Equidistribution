# Dynamics package acceptance review v2 (delta: Section02 removal)

I am independent reviewer ctx_b12fab379210 (Dispatch), on task task_fb569a3613be, Orca session bf3b29eb-b7db-4b25-bd66-f86bacc3eed3, terminal structworker_7ea251e4-6b0a-41ae-8102-022dacbbf274. I ran on claude claude-opus-5-5 at effort medium, role reviewer, stage acceptance, on 2026-12-13. I authored nothing in the dynamics package and made no proof contribution.

The candidate is commit db497ae0ab2e5e8ae257bb7b3d5e777b612776f5 on formalize-thm11. It implements owner decision msg_fbfdc6cdb1ac (v1 finding F2) and is contained in HEAD b2223932e. This is a focused delta review of the five affected nodes, scoped by coordinator msg_926d3ebb891f. The source fidelity and route of these nodes were judged in `campaign/reviews/dynamics-acceptance-v1.md`. The delta changes no statement, so I rely on that review for them.

## Verdicts

| Node | Verdict | Conditionality (from `check_blueprint.py --no-build --lean`) |
| --- | --- | --- |
| GE-S2-period | PASS | unconditional (`OK GE-S2-period: proved`) |
| GE-S2-lift | PASS | conditional only on GE-X-symplecticReturn |
| GE-L2.13 | PASS | conditional only on GE-X-symplecticReturn |
| GE-S2-spectrum | PASS | conditional only on GE-X-symplecticReturn |
| GE-L2.12 | PASS | conditional only on GE-X-symplecticReturn |

The four conditional nodes are accepted as conditional on exactly the external stub GE-X-symplecticReturn. They are never complete or audited while that stub remains.

## Checks against the scope

**(1) Seven covering and equivariance facts are native.** The new module `GrassmannianYangyang.Library.Dynamics.OrientationCoverEquivariance` proves seven theorems with real proofs, not re-exports or `abbrev`/alias forwards:

- `GrassmannianYangyang.Library.Dynamics.sphereProjection_deck`
- `GrassmannianYangyang.Library.Dynamics.sphereTwoSheeted`
- `GrassmannianYangyang.Library.Dynamics.tangent_projection`
- `GrassmannianYangyang.Library.Dynamics.ambient_inverse`
- `GrassmannianYangyang.Library.Dynamics.local_sphereProjection`
- `GrassmannianYangyang.Library.Dynamics.sphereProjection_flow`
- `GrassmannianYangyang.Library.Dynamics.sphereDeck_flow`

The module has three imports:

- `public import GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift`
- `GrassmannianEquidistribution.Geometry.Manifold.TangentLocalInverse`
- `GrassmannianEquidistribution.Topology.TwoSheeted`

The proofs use only these ingredients:

- `twoSheeted`, `projection_isometry` and `deck_isometry`, from `Paper/Definitions/Geometry/OrientationLift.lean` lines 39, 85 and 92.
- `directionMap_surjective`, `directionMap_inj_fiber` and `directionMap_flow`, from `Geometry/Manifold/Riemannian/UnitTangent/LocalIsometry.lean`.
- `tangent_local_inverse`, `OrientationCover.contMDiff_proj`, `OrientationCover.isLocalDiffeomorph_proj` and `sphere_compact`.

None of these lives under `Paper/Section02`; I located each by grep. The consumers now name these facts fully qualified (`Library.Dynamics.*`). PrimePeriodsUpstairs and LiftedSpectraTransversality also replace their earlier inlined copies of the local-inverse and local-homeomorphism derivation with calls to `ambient_inverse`, `local_sphereProjection` and `tangent_projection`. Each replacement is the same derivation moved into the helper, so the math is unchanged.

**(2) No dynamics provider or helper reaches Section02.** I computed a source-level transitive import closure over the formalization_Yangyang and formalization source trees (script in TMPDIR, not kept), stopping at Frozen modules. It found 0 Section02 modules reachable from each of the 11 dynamics modules:

- Providers: PrimePeriodsUpstairs, LiftedSpectraTransversality, LiftingPeriodicOrbits, SimpleSpectrum, Lemma212, HomoclinicTransversality, HomoclinicPoint.
- Library/Dynamics helpers: OrientationCoverEquivariance, SymplecticFlowBox, SurfaceFlowBox, HyperbolicBranch.

Without the stop at Frozen modules, the only path is `Paper.Section02.Lemma_2_2.Directions <- Frozen.Paper.OrientationCover <- Provider.Paper.PrimePeriodsUpstairs`. That is the audited GE-D2-cover (measures package) frozen interface. Coordinator msg_926d3ebb891f places it out of scope. The removed direct import `GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Local` no longer appears in SymplecticFlowBox or LiftingPeriodicOrbits.

**(3) No frozen statement changed.** `git show --stat` of the candidate lists only the five Library and Provider files. The last commits touching the five frozen modules predate the v1 acceptance (`git log` on them shows 3fd5d99e7, d06140799 and 25d924dfb). The candidate-blob sha256s below for the five frozen files, and for the unchanged SimpleSpectrum and Lemma212 providers, equal the v1 receipts at 09410404583d byte for byte. No node file changed in the candidate.

**(4) Mechanical checks.**

- `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --no-build --lean GE-S2-period GE-S2-lift GE-L2.13 GE-S2-spectrum GE-L2.12` exited 0 (log `formalization_Yangyang/.lake/logs/dynamics-acceptance-v2-lean.log`). Its output:
  - `OK   GE-S2-period: proved`
  - `OK   GE-S2-lift: proved, conditional on external stub(s) GE-X-symplecticReturn (...)`, and the same line for GE-L2.13, GE-S2-spectrum and GE-L2.12.
  - The only other lines are two unrelated WARNs about constitutional launch configurations.
- The build was not stale. Each of the five touched modules has an `.olean` newer than its source, and the working tree for these files equals the candidate (`git diff db497ae0a HEAD` is empty for `GrassmannianYangyang/`).
- quality_report.py --json --linters --lake-dir formalization_Yangyang (on the five files) (from the project root) exited 0 with `failing_files: 0` (log `formalization_Yangyang/.lake/logs/dynamics-acceptance-v2-quality.json`). A first attempt without `--lake-dir` failed to resolve the `GrassmannianEquidistribution` module prefix. That was an invocation error, not a code finding.

## Findings (non-blocking)

- **D1 (carried over from v1 F1, documentation, should fix).** The node prose still describes Section02 provenance:
  - GE-S2-period: the "Strict library implementation" correspondence block, lines 66–70, has "Import ... from Paper/Section02/Lemma_2_13" lines. Its Proof-step justifications cite Section02 names such as `OrientationLift.sphereProjection_flow`, `OrientationLift.ambient_inverse` and `OrientationLift.prime_period`.
  - GE-S2-lift: line 66 reads "Reuse ... from Paper/Section02/Lemma_2_13".
  - GE-L2.13: line 65 reads "Follows `OrientationLift.lemma213`".

  After db497ae0 the providers use none of these. The text should point to the native providers and to `Library/Dynamics/OrientationCoverEquivariance.lean`. This does not touch any frozen statement or fingerprint.
- **D2 (nit, API).** The seven facts now exist under two names: the Section02 originals in namespace GrassmannianEquidistribution.OrientationLift, and the new GrassmannianYangyang.Library.Dynamics copies. The Section02 originals stay visible through the public import chain of the frozen GE-D2-cover interface. The consumers qualify their calls, so nothing is ambiguous. A future cleanup could still note the duplication.

v1 findings F3 and F4 are unaffected by this delta and remain as recorded there.

## Not checked

- I compiled nothing myself (`--no-build`, reusing the existing oleans) and ran no separate axiom audit beyond `--lean`.
- I did not re-judge the source fidelity of the five statements, because they are unchanged since v1.
- I did not review the GE-D2-cover frozen module or the measures package.
- I did not compare the new proofs line by line with the Section02 originals. They are native proofs against non-Section02 infrastructure, and the kernel check through `--lean` covers their correctness.

## Committed blob receipts

~~~
commit db497ae0ab2e5e8ae257bb7b3d5e777b612776f5
sha256 88641c6bcc45468f5d6b36adc7675eb944944c072b0868fc368f140d04567834  formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/OrientationCoverEquivariance.lean
sha256 37b3d2eb86ab139109684112a3c130914b77a1080c8e0a81b71fe757fb211efa  formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SymplecticFlowBox.lean
sha256 9f7a1403ddfd37d5ed29af1e4747a747917708e1e84a614dae71f5e8b7e2383e  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PrimePeriodsUpstairs.lean
sha256 a9ac16414383bf9ad365047b74da50d332f8c82320101392addb014591b7dc77  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedSpectraTransversality.lean
sha256 3ab88748eeb4ed4ff749e56f9e271ecce6fc7fd53648d1987b13a74c0bf7d51f  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftingPeriodicOrbits.lean
sha256 1ba5b41fd9ac5b1c50a04fe753e8af46dbecc7f54454c8b76dff53102988c0f4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimePeriodsUpstairs.lean
sha256 50406b1c71ef016607dee0472546084d9e2af2a7017cdeb5b89103f2f520af8e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedSpectraTransversality.lean
sha256 f2ee6d30d0ad03b57130385d5151701da783a6cfb5f214cea696e71651212964  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftingPeriodicOrbits.lean
sha256 f6fcb4ba8ecebc57bee463f1a0409eaee844ca2c75a5ac7c3f34fe08773716ec  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SimpleSpectrum.lean
sha256 387a01eb4ebe3c45bf812a4970e498a33c0e265e85cc745e4cb98d31f3c90e11  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma212.lean
sha256 8941c303fb96af904e1e53dc63b94ba1c3d6c3c169e7397efa817c3864c447a7  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SimpleSpectrum.lean
sha256 5d661b59ee08d3562f10d9eb1d579d46c4856be1d96dfe2670c1be9c58fd2b81  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Lemma212.lean
sha256 fa26de5e8dd10ac7d50b5efdc7bb456102441bc735199a8d22c856e920d3ece7  blueprint/nodes/GE-S2-period.md
sha256 93ffa9a20f7d04b07b84de0f1b0e3497d71faf7cde6291c240b6a764ea462823  blueprint/nodes/GE-S2-lift.md
sha256 cc34299ef551f43cf718b852f415722e198f238ec8c5706b918cd7db7ca21f73  blueprint/nodes/GE-L2.13.md
sha256 34c9a8a78646f8620de0b0801325278c4d43406f1363307b9eb93fbf9e0f576c  blueprint/nodes/GE-S2-spectrum.md
sha256 7ea86dab3e3ed689d3d42984f16aa6f4c1770e9aa23bd75939dea743439f5011  blueprint/nodes/GE-L2.12.md
(computed by: campaign_ops.py receipt-hashes --commit db497ae0ab2e5e8ae257bb7b3d5e777b612776f5 formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/OrientationCoverEquivariance.lean formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SymplecticFlowBox.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PrimePeriodsUpstairs.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftedSpectraTransversality.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiftingPeriodicOrbits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimePeriodsUpstairs.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedSpectraTransversality.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftingPeriodicOrbits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SimpleSpectrum.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma212.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SimpleSpectrum.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Lemma212.lean blueprint/nodes/GE-S2-period.md blueprint/nodes/GE-S2-lift.md blueprint/nodes/GE-L2.13.md blueprint/nodes/GE-S2-spectrum.md blueprint/nodes/GE-L2.12.md)
~~~
