# Lead 1 · GE-S4-crofton v1 linkage candidate

Lead 1 is Codex gpt-6.2-sol, high, on formalize-thm11 in the shared checkout. Source Task task_746f5efa196d, Dispatch ctx_ba9c3ab674ba, owned Run run_9f77944b8d22. Lead 2 authored the Borel cover-section and lifted-mass helper. Lead 7 authored the Tonelli crossing-mass helper.

## Candidate

Commit `7f8df80e7d47ab9481c529ca8c43c87ff05add96`.

| Committed path | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-S4-crofton.md` | `e9bea759c8494626fa8a425ce386b72e2903aadb2d9c0a256534736459942faa` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton.lean` | `ab6296f789710de7332718259d72dfac1ebf96044397d4113a76c0bbeaa561df` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton/CoverSection.lean` | `16be2e3b39854a28b63e3f921eeca1899399268162ce9f2dee7f77e397b35f40` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton/CrossingMass.lean` | `71ccaacced9341debd9039ae6897984fed30bd02688015cb90b58bbf84482ef4` |

Hashes come from `campaign_ops.py receipt-hashes --commit 7f8df80e7d47ab9481c529ca8c43c87ff05add96` on the four paths. The declaration is `GrassmannianYangyang.Provider.crofton`. The two helper modules were first committed at 2f27a5711 and 56c627fd respectively, after the v1 freeze. The provider and helpers use the reviewed project contracts and Mathlib.

The proof follows paper/sections/04-currents.tex:119–160. The cover-section helper disjointifies a finite open cover of the base and evaluates the open-sheet pushforward on its Borel pieces. The GE-S4-actual theorem gives measurable actual crossings through this section. Their right-hand sections agree almost everywhere with those in the GE-S4-densityAngle marginal for the Borel arclength preimage. Tonelli and the transverse-to-lift identity make the pairing the factor 2/π times the first downstairs measure's total mass. GE-D4-mass gives the area-scaled Liouville mass, and GE-S4-orbit gives the full-period-scaled orbital mass. The last step converts the finite pairing value to real and applies the current-length definition. The frozen conclusion quantifies over a marked geodesic, so GE-S5-exist and GE-L5.1 specify the paper's marked-minimum interpretation.

## Mechanical checks and direct inputs

| Check | Exit | Evidence |
| --- | --- | --- |
| Single-file provider compilation | 0 | formalization_Yangyang/.lake/logs/lead1-crofton-provider.log |
| Provider quality with linters | 0 | formalization_Yangyang/.lake/logs/lead1-crofton-quality.json |
| Proof-layout gate | 0 | GE-S4-crofton proof layout passes |
| Exact frozen-type link probe | 0 | formalization_Yangyang/.lake/logs/lead1-crofton-link-probe.log |
| Scoped blueprint check before the edge registration | 1 | formalization_Yangyang/.lake/logs/lead1-crofton-blueprint.log |

The scoped pre-link check identified exactly six direct proof edges to register: GE-D1-base for the sheet footpoint, GE-D1-liouville and GE-D4-mass for the Liouville mass, GE-D1-reverse and GE-D1-sym for the orbit source, and GE-D4-push for its local-lift and transverse predicates. Keep the existing proof inputs. The exact frozen-type probe prints propext, Classical.choice, Quot.sound and sorryAx. The proof's external conditions are GE-X-liouville and GE-X-morseTracking.

The receipt check verified all four committed-file claims. The link packet name check ended with the following result.

> OK check-names: 1 file(s), 1 distinct name(s), 1 found in sources, 0 by Lean probe, 0 unresolved

## Canonical linkage

After registering the direct proof edges and checking the scoped gate, import the provider in Frozen/Paper/Crofton.lean and use the body `Provider.crofton g h hg o`. The v1 fingerprint is n1:00000000f2d97084.
