# Measures v1 acceptance review of the orientation cover

Independent reviewer ctx_640927fc2069, task_e5db43fbd08d, Orca session 89d1a809-6e5d-4533-9b53-00558eef615f, terminal structworker_b3a62a51-3544-498c-a27c-a06c72229cf3. Codex gpt-6.3-astra, medium, acceptance, 2026-12-13. No authorship or proof contribution. The receipts below identify the candidate and the separate manifest commit.

## GE-S2-sheet — PASS unconditional

The first eight-part theorem realizes the equal-weight construction in paper §2 lines 26–36 and Overleaf §2 lines 36–56. The accepted cover abbreviation fixes one pullback metric, tangent projection, sphere deck map and probability lift. The two-sheeted projection is surjective, so the right-inverse quantifier has instances. The lift mixes a continuous conditional law of two equally weighted Dirac masses. Exchanging the chosen preimage with its deck mate preserves the midpoint, so no measurable choice is assumed. The divByZero note is harmless. The only explicit quotient in the test formula divides a real sum by the nonzero constant 2. Normalized area uses positive finite mass on the nonempty compact surfaces.

The provider uses the integral and recovery laws of that same lift. The mass identity doubles area. Naturality for the commuting projection and deck squares, followed by the downstairs marginal hypothesis and the normalized area lift identity, gives the claimed upstairs marginal. Flow and reversal commute with projection and respect the deck action, as used by lift_admissible. Mapping the angular mixture uses fibre isometry and projected normalized area, with no invocation of flow invariance of Liouville. The arbitrary probability claims and the admissibility implication have distinct, correct scopes.

## GE-L2.2 — PASS unconditional

Paper §2 lines 26–38 and Overleaf lines 36–59 use exactly this lift. The test identity is exported by the sheet theorem for the very same cover data. The normalized marginal and mass conjuncts together give both denominators in the text. The Lean generality permits disconnected covers and does not need nonorientability. In the source case the connected orientation cover is nonempty. The accepted geometry abbreviations refer to the metric's actual sphere, base, flow, reversal, finite area, area probability, angular mixture and admissible set. In particular the marginal supplied by membership is applicable without any density condition.

The extra pushforward conjunct is the explicitly labelled Conventions addition. The upstream map_admissible proof composes pushforwards through the flow and reversal squares and maps the upstairs base probability to the downstairs one. Under the upstairs Liouville singleton hypothesis, lifting, replacing by the unique member and projecting proves one inclusion. The other pushes the upstairs singleton member down using that extra conjunct. This avoids any appeal to the subsequent membership theorem. The singleton formulation matches the paper's identified unique probability.

## GE-S2-liouville — PASS conditional only on GE-X-liouville

Paper §2 lines 11–13 and Overleaf lines 29–33 assert membership for every metric without orientability. This theorem isolates that assertion. GE-X-liouville is a direct registered external input (external: true), frozen at 5edd975dd. The unchanged GrassmannianYangyang.externalLiouville is a by sorry witness. This result remains conditional, neither complete nor audited.

I checked [Paternain, Salo and Uhlmann, §3.6, pp. 85–87](https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf#page=102) immediately before Lemma 3.6.4. The downloaded PDF digest matched the node. The invariant volume integrates sphere volume over base volume. In dimension two the external predicate tests this unnormalized integral with fibre angle from 0 to 2π against continuous real functions for all real times on closed connected oriented surfaces. This is a faithful specialization. The oriented helper normalizes by area and 2π, uses equality on continuous tests, and supplies reversal symmetry and base projection independently. The provider obtains an orientation in the orientable case. Otherwise it establishes connectedness of the cover, uses its canonical orientation and instantiates the same polymorphic stub upstairs. The two pushforward conclusions of GE-L2.2 then yield membership downstairs. No second external input is needed.

## History, API and mechanical evidence

Git log --stat places the Liouville statement review and freeze at ed729a88f and 5c9d5a35a, and the other two at 4a6e87cda and 5964878f9. All three providers first appear at 44ba586f3, followed by node updates at 6afe74480. Frozen diffs only add provider imports and replace stub proofs by forwarding calls. Existing upstream library results supply the reusable mathematics. No new package helper predates a freeze. The documented wrappers have a small public surface. Positional projections are verbose but keep the witness shared, and the consumers use frozen theorem conclusions directly.

The v2 ten-node manifest below reports raw FAIL, solely config-pins, with finding “GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages”. All 14 other executed checks passed. Integration-baseline and importers were skipped. The lean entries say proved for all three. The separate conditional_on and status data identify only GE-X-liouville for the third among these targets. Recorded and live fingerprints match. Freeze, review and provider chronology, imports, consumer uses, file and source hashes, quality, joint import and holes support the above scope. The root import note limits what can be inferred from a root-only build.

Independent disposition of config-pins follows from the unchanged Lake manifest's path entry for ../formalization. From formalization_Yangyang, realpath resolves to /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization and lake env printenv LEAN_PATH includes that directory's .lake/build/lib/lean. Git status for tracked formalization files and git diff against the candidate were empty. The installation-location check assumes a packages-directory checkout for a valid path dependency. I regard this as nonblocking and retain the original failure.

I reused the manifest without compiling providers, rebuilding packages or conducting a fresh axiom audit. Scope excludes independent verdicts for other nodes and verification of the external theorem itself.

## Committed blob receipts

~~~
commit 7b5a39ecc1f164ee68dc25b1eaf528eab162bb43
sha256 a46e1512d9274886fafb210c254cc6992e84f059af58f913aa0c6817fd00c3fb  blueprint/nodes/GE-S2-sheet.md
sha256 71fab71f165aae58b6c4ecc176ac2a6cbcd274ed300be9898a5a237f1f288833  blueprint/nodes/GE-L2.2.md
sha256 95c83b3550ce5cb8390db1e0e38da635731be85385276dc223fb4cc1b3dfc052  blueprint/nodes/GE-S2-liouville.md
sha256 a34c60e4bb364309aac89c1a11451fe8160e1e761e83c8564a2bb3d705819fae  blueprint/nodes/GE-X-liouville.md
sha256 d1a95f7dcce7f4a85c244ace3401db68aa5610e0791f45141cfccdab831316b1  blueprint/nodes/GE-D2-cover.md
sha256 70aac30fcdac40012f823af3339e5590fd4817136343778a278391cd6f910882  blueprint/nodes/GE-D1-admissible.md
sha256 33238d2c4b68aa3f3314b05a30749c02e8d1734fc9eb018314b9f00fa821bd5b  blueprint/nodes/GE-D1-area.md
sha256 b450df8c4f1c8c04e230a0c9886eb4fed08924cde8991115656816f078ff5b0c  blueprint/nodes/GE-D1-base.md
sha256 1c6a1f700c554ee21dffc31dce58c023c363b93ab15f2174cb4aa71f044d8e4d  blueprint/nodes/GE-D1-flow.md
sha256 bbd1a2f092186506149c7243b8dc283b02b063b6049bc1b644eb2ff31008dcd0  blueprint/nodes/GE-D1-liouville.md
sha256 afac38d3c98f76fc0e76cc547a56df06d4e097dc8b821c97fc27e6a480c2ee86  blueprint/nodes/GE-D1-metric.md
sha256 a2554a4a438b75767aaa18c8810ba65e95e6be32a944e47649292716cbcdb476  blueprint/nodes/GE-D1-normal.md
sha256 b2e485f40986271afa589995853401f6e5fe19c697653079a33131888341b1ef  blueprint/nodes/GE-D1-reverse.md
sha256 4dc5b9ae9427cbb8afebb739cd2390f74a5c82e4119da1a7a6f76a9002eb5d09  blueprint/nodes/GE-D1-sphere.md
sha256 f2a275ea576424532a8435ad0c0ccd5d2026b18eca660fdb1f14c8d18e4ded5d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean
sha256 ff20600da054c274dfa257d51560d9c4d3f1eeef49332a9f9a045f00c044399b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean
sha256 1fd7af2ab40dbed6f8c47101a2f29c016a0f51954264f8eaced6818060932a5c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean
sha256 135ed0cc6bedde04345832fc59724f3f02935783fc118eb2753c825b8d6a0ec9  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SheetLift.lean
sha256 f8bb69e85da4eb610889b8b7660b8940a4c005511e0ba267fbedd09e67f85483  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientationDoubleCover.lean
sha256 98a57974a573184c28c9f42bd34a5aa2988b9da504b064c9c7e83c00895f2aef  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiouvilleAdmissible.lean
sha256 51faa953b035226cece86e2ec07caf65d8d1571330818ee5f4fd919f4211eb14  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean
sha256 0f1ae84c894d50892733947dafc2dbc5b1445b54cc06ed0e07e8495374bde565  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
sha256 a81fc8016c516d227e405d34d0069a52f413dfe992c0b1ce5b6549d299a7db93  campaign/reviews/measures-statement-v1-batch1.md
sha256 84ddf767af9ffcdfd98ff221c3991b66f5fc9f15ceb09b49f1aa90eea528a6b0  campaign/reviews/measures-statement-v1-batch2.md
sha256 2ec258029082e3a730d008a0a17fc800d7eb86e376030ead05e23f9535857dfc  formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean
sha256 ade325dfa65d6d699563a20300b8d9e1f97c5ae4c53987e01b3248b55851063d  formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean
sha256 6668343c11999290363581d56925223df6fd9c663e0b785fb210945c0ea1f1c5  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean
sha256 22a97a9950173cea24ff0f62d4707fb7740fff247dbe9a1c76934727da54737e  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean
sha256 0a2a451808add8dc779d26475d080ad2381c967dafe7824438c56dd667f6da87  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean
sha256 8986f29bfd2846a27dd9bd76f76a2c69131afb0b8af233976b821acd687c3daf  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean
(computed by: campaign_ops.py receipt-hashes --commit 7b5a39ecc1f164ee68dc25b1eaf528eab162bb43 blueprint/nodes/GE-S2-sheet.md blueprint/nodes/GE-L2.2.md blueprint/nodes/GE-S2-liouville.md blueprint/nodes/GE-X-liouville.md blueprint/nodes/GE-D2-cover.md blueprint/nodes/GE-D1-admissible.md blueprint/nodes/GE-D1-area.md blueprint/nodes/GE-D1-base.md blueprint/nodes/GE-D1-flow.md blueprint/nodes/GE-D1-liouville.md blueprint/nodes/GE-D1-metric.md blueprint/nodes/GE-D1-normal.md blueprint/nodes/GE-D1-reverse.md blueprint/nodes/GE-D1-sphere.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SheetLift.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientationDoubleCover.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LiouvilleAdmissible.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex formalization_Yangyang/lake-manifest.json campaign/reviews/measures-statement-v1-batch1.md campaign/reviews/measures-statement-v1-batch2.md formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean)
commit a3ed421f5371ec2f7c77ad5cb7cd65a5fd495723
sha256 24d884e29a689844a37de3eda8e69c43a8273abcaa50f2a29cc3b3e2eff812c4  campaign/reviews/measures-integration.json
(computed by: campaign_ops.py receipt-hashes --commit a3ed421f5371ec2f7c77ad5cb7cd65a5fd495723 campaign/reviews/measures-integration.json)
~~~

## Nonblocking evidence finding

From formalization_Yangyang I reran check_blueprint.py --root ../blueprint --check-names on the two statement reports and the integration manifest (the initial repository-root invocation lacked Lake context). Exit 1. Batch 2 resolved 10/10, the manifest had zero names, and batch 1 left 9/31 unresolved. The fallback probe failed on a TauCeti import (local .lake/blueprint-check/report-names-5klp5rw3/report-names.log). Batch 1 lines 36–37 themselves list prior unresolved namespaces and unused alternatives (GrassmannianEquidistribution.OrientationLift, OrientationCoverData, measureLift, liouville_mem_admissible, TauCeti.MetricCInfty, GrassmannianEquidistribution.Surface, integral_disintegrate, SmoothOnSphere). Line 132 uses dA_g as mathematical notation. None is required as a Lean declaration by these proofs. This finding concerns the historical report, with no change to the candidate verdicts.
