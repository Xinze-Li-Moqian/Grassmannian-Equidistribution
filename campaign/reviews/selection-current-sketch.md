# Lead 4 linkage check for GE-S5-current

Codex, gpt-6.2-sol, high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c. The published v7 expansion covers the two orientation cases.

`GrassmannianYangyang.Provider.fixedCurveCurrentSequence` in `GrassmannianYangyang.Provider.Paper.FixedCurveCurrentSequence` proves the frozen `GrassmannianYangyang.fixedCurveCurrentSequence`. The connected-cover branch finds the index-two subgroup and constructs the doubled intersection transversal, then applies GE-S4-density and GE-S4-pair. The orientable branch constructs the full Klein deck action and applies GE-S4-Bonahon to obtain closed leaves and continuity. It transfers the pairing back through the Borel transversal comparison and extracts a sequence of primitive closed classes via the shared Klein Library exports under decision a276.

For either branch, the minimizer, orbital-current and Radon results certify the individual current measures. Product-measure scaling and the continuous pairing give the length limit for each comparison metric with the same positive weights and classes. The frozen limit is already stated using `currentLength`. The Crofton identification with periods in the expansion documents its source interpretation and does not enter the Lean proof.

| Check | Evidence under formalization_Yangyang |
| --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/FixedCurveCurrentSequence.olean GrassmannianYangyang/Provider/Paper/FixedCurveCurrentSequence.lean` | `.lake/logs/lead4-fixed-curve-current-provider.log` |
| `lake env python3 quality_report.py <absolute provider path> --json --linters --lake-dir formalization_Yangyang` using the skill's quality script | `.lake/logs/lead4-fixed-curve-current-quality.json` |
| `lake env lean .lake/logs/Lead4FixedCurveCurrentLinkPreview.lean` with the axiom print | `.lake/logs/lead4-fixed-curve-current-link-preview.log` |
| `lake env python3 check_blueprint.py --root ../blueprint --lean GE-S5-current --no-build` using the skill's checker | `.lake/logs/lead4-fixed-curve-current-sketch-check.log` |

Compilation, quality and exact link preview exited 0. The quality report warns on the 1,202-line file. The preview uses a private provider import and body `Provider.fixedCurveCurrentSequence g hAux o hg`. Its axioms are `[propext, sorryAx, Classical.choice, Quot.sound]`. The scoped checker validates the provider type and exits 1 on six unregistered proof inputs. The frozen statement review recorded the intended meanings of division and square root in the disk distance.

Request adding GE-D2-cover for the orientation cover and GE-D5-class for the represented class. Register GE-D4-push, GE-D1-base, GE-D1-reverse and GE-D1-sym for the orbital and Radon transport, including projected fields of the endpoint graph. Remove the unused GE-S4-crofton proof edge. GE-S4-crofton remains in the GE-T1.1 closure. With these adjustments the blueprint computes exactly GE-S4-Bonahon and GE-X-morseTracking as the external dependencies.

Candidate commit 498f3dacee937174e154281ffc7185c81f2488bf. Hashes from `campaign_ops.py receipt-hashes --commit 498f3dacee937174e154281ffc7185c81f2488bf` on the two candidate paths.

- `blueprint/nodes/GE-S5-current.md` sha256 00d4692dd831a6af426ab7229544b4ae797c55ab7da0359c4032eab012d34da2
- `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/FixedCurveCurrentSequence.lean` sha256 222b8f6c328ca06916ceefc96cda45be3eb6ef9738df13a01b67c32fe07d228a

`OK check-names: 1 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.
