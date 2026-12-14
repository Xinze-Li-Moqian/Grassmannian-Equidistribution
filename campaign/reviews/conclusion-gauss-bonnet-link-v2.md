# GE-S6-GB provider type correction

The provider's universe names differed from the frozen declaration at the first link attempt, a318. The revised candidate declares `universe u v`, uses `{B : Type u}` and `{M : Type v}`, and repeats the frozen statement header byte for byte. The proof body is the one documented in campaign/reviews/conclusion-gauss-bonnet-link.md.

The revised candidate commit is

f7e322825b884d484d5c8904b19567f41964f23b

The digests come from `campaign_ops.py receipt-hashes --commit f7e322825b884d484d5c8904b19567f41964f23b` on the two listed files.

| File | SHA-256 |
| --- | --- |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/GaussBonnet.lean | f10238ebb9793710f85ff8df6312247c43417e1fd93d46192cd2db89d4fb4cb9 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GaussBonnet.lean | 5403f24bf855650489e01ad5015088c6e470284106f7200dfbf8466cfcef2506 |

The standalone provider compile and quality check exited 0 against the shared store. The blueprint probe ran without building and with provider metadata added in memory. The direct and proof-normalized type fingerprints both returned `n1:00000000393dccdc` for the frozen declaration and provider. The probe reported no nonstandard provider axioms. The compile, quality and probe logs are under `formalization_Yangyang/.lake/logs/lead4-gauss-bonnet-upstream/`. The last is `store-link-fingerprint-preflight.log`.

The link request remains to use `GrassmannianYangyang.Provider.gaussBonnet` from `GrassmannianYangyang.Provider.Paper.GaussBonnet` with body `:= Provider.gaussBonnet g`. Register the provider and paper layer, remove the external flag, and pass the sketched and formalized gates together with the existing frozen inputs and fingerprint.
