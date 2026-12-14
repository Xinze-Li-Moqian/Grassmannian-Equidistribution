# Lead 4 GE-S6-GB provider link candidate

Lead 4 used Codex GPT-6.2 Sol at high effort in the shared checkout on branch `formalize-thm11`. The source assignment is Task task_fe941e125b86 and Dispatch ctx_58bf1285d338 in paper Run run_cef001381d97.

The immutable provider candidate is

9ba2fc1ba58d6ccdf66d0fb06165883fd2038f12

The proof ports the Hermitian-line argument from TauCeti PR #56495, using the Euler-number and tangent Euler-class endpoints already present in the project's pin. The orientation-cover transfer works on the whole cover. The provider then transports the formula from a universe-zero model to the independent frozen universes, preserving the unnormalized area integral and Euler characteristic. The Gaussian curvature normalization remains one half of scalar curvature.

## Candidate blobs

The digests below come from `campaign_ops.py receipt-hashes --commit 9ba2fc1ba58d6ccdf66d0fb06165883fd2038f12` on the listed paths.

| File | SHA-256 |
| --- | --- |
| blueprint/nodes/GE-S6-GB.md | 9a5a25ffbbce6cc6584f06354e6e89c6e361ff8b651d686459d20db92ebe1eab |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GaussBonnet.lean | 5403f24bf855650489e01ad5015088c6e470284106f7200dfbf8466cfcef2506 |
| formalization_Yangyang/GrassmannianYangyang/Library/GaussBonnet/OrientedSurfaceCurvature.lean | 23e5121946553cf22c8efdb84d610ce0f65488ff8ab4daca18121baaab725052 |
| formalization_Yangyang/GrassmannianYangyang/Library/GaussBonnet/OrientationCover.lean | 15e3952ba536571f0e63e6266805d5fdb333e3812080e4fb04fe8e75893de649 |
| formalization_Yangyang/GrassmannianYangyang/Library/GaussBonnet/OrientedIntegral.lean | 710d811e743fe64e121d304bb229d7acf6ae24335b6909dd04b31a3755a3ba36 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/GaussBonnet.lean | e3687f634ea4e5503e18fbf15806cabf8ca395a51a3d38c642acb31c1a233ab0 |

## Mechanical evidence

The local overlay was removed under owner decision msg_8cdf685d59b9. All four project modules compiled sequentially using `lake env lean -j 1 -o` and the shared pinned TauCeti artifact store. `lake env python3 quality_report.py <absolute-file> --json --linters` exited 0 with zero failing files for each module. All local logs are under `formalization_Yangyang/.lake/logs/lead4-gauss-bonnet-upstream/` with names beginning `store-`.

`lake env lean -j 1 .lake/logs/lead4-gauss-bonnet-upstream/FrozenTypeProbe.lean` exited 0. The probe copied the exact frozen declaration into a scratch module and used the proposed provider application as its body. `#print axioms GrassmannianYangyang.gaussBonnet` reported `[propext, Classical.choice, Quot.sound]` in `store-frozen-type-and-axioms-lean.log`. The proof-layout check exited 0. The node name check reported `OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`.

## Canonical link

The provider is `GrassmannianYangyang.Provider.gaussBonnet` in `GrassmannianYangyang.Provider.Paper.GaussBonnet`. Retain the three registered statement inputs. The proof uses upstream library results and needs no additional frozen proof input. Link the body as `:= Provider.gaussBonnet g` with a private provider import. Remove the external flag, register the provider and paper layer, and pass the sketched and formalized gates as one reclassification. The frozen type and its registered fingerprint must survive. The scoped integration manifest and independent acceptance review follow canonical formalization.
