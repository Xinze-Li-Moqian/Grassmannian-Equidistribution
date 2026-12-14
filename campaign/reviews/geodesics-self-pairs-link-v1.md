# Lead 1 · GE-S5-self v1 linkage candidate

Lead 1 is Codex gpt-6.2-sol, high, on branch `formalize-thm11` in the shared checkout at `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution`. Source Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`, owned Run `run_9f77944b8d22`.

## Candidate

Commit `9b0e6612169564926e92886b4a08ed4f75b45536`.

| Committed path | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-S5-self.md` | `e5c258705ed2a5c603ca5a95ffec70eb2a80b96f7a5f69fdbdeabf74219984ad` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SelfPairs.lean` | `5c22c7be60f98e4d874df1ff2cb5989cbdc22196d9f0e9c8aaf72f03962b8c70` |

Hashes come from `campaign_ops.py receipt-hashes --commit 9b0e6612169564926e92886b4a08ed4f75b45536` on these paths. The declaration is `GrassmannianYangyang.Provider.selfPairs`.

The proof formalizes paper/sections/05-selection.tex:50–56. It adapts the original orbit proof's local exponential calculation, first by comparing small scaled initial vectors at every coincidence. Primeness then excludes distinct parameters with equal phase in the half-open period, while the flow-reversal identity excludes opposite velocities by evaluating at the common midpoint. The compactness argument covers the closed coincidence set in the closed parameter rectangle and uses neighborhoods that each contain at most one target pair. This accounts for both ends of the period while returning the half-open representative set of the frozen statement. Line equality would force equal or opposite unit velocities, both excluded. The node's reviewed Proof section is unchanged and the Lean correspondence records the implementation route.

## Mechanical checks

Lean commands ran from the formalization_Yangyang directory. The variable `skill` denotes the research-lean-formalization skill directory.

| Command | Exit | Log under `formalization_Yangyang/.lake/logs/` |
| --- | --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/SelfPairs.olean GrassmannianYangyang/Provider/Paper/SelfPairs.lean` | 0 | `geodesics-self-pairs-provider-compile.log` |
| `lake env python3 "$skill/modules/quality/quality_report.py" "$PWD/GrassmannianYangyang/Provider/Paper/SelfPairs.lean" --json --linters` | 0 | `geodesics-self-pairs-quality.json` |
| `python3 "$skill/modules/blueprint/check_blueprint.py" --root blueprint --proof-layout GE-S5-self` from repository root | 0 | Proof layout passed |
| `lake env python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --lean GE-S5-self --no-build` | 0 | `geodesics-self-pairs-lean-check.log` |
| `lake env lean .lake/logs/GeodesicsSelfPairsLinkProbe.lean` | 0 | `geodesics-self-pairs-link-probe.log` |

The scoped check reports “OK GE-S5-self: sketched”. Quality reports zero failing files. The link probe uses the exact frozen type and prints only `propext`, `Classical.choice` and `Quot.sound`.

The receipt check verifies both committed-blob claims. The name check exits 0.

> OK check-names: 1 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved

## Intake action

Link with `:= Provider.selfPairs g γ hp` after importing the provider. Keep the exact v1 interface. Lead 1 will run scoped integration after canonical linkage and then launch independent acceptance.
