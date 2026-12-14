# Lead 1 · GE-S4-radon v1 linkage candidate

Lead 1 is Codex gpt-6.2-sol, high, on branch `formalize-thm11` in the shared checkout at `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution`. Source Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`, owned Run `run_9f77944b8d22`.

## Candidate

The post-edge candidate is `7693e5f95e747c7e34a942f2fc13926601a512f9`. This commit records the direct GE-D2-radial proof dependency.

| Committed path at the post-edge candidate | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-S4-radon.md` | `495449e7baf48bfe87fa378f04327e4f688750646774818e5a3ef2c6d076027a` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/EndpointCurrentRadon.lean` | `4ac068243eb5e56e995ee303c83b90f3d93d4c798a2b5aabd8724f38cb3f84a2` |

Hashes come from `campaign_ops.py receipt-hashes --commit 7693e5f95e747c7e34a942f2fc13926601a512f9` on these two paths. The declaration is `GrassmannianYangyang.Provider.endpointCurrentRadon`. The provider first landed at `9a6a8ca781fb15ee9cf711c58c44066523a9372b`.

The provider proves the local finiteness and deck invariance assertions of paper/sections/04-currents.tex:110–117 and 174–189. The uniform radius bound uses the finite-segment exponential distance identity at the ideal ends and the equidistant point on a normalized line, followed by the matching constant and speed bound from GE-S4-track. GE-S4-lift and GE-S4-end supply the transverse law and the measurable endpoints. The occupation-time estimate and uniqueness of the transverse law apply to every representative of the frozen graph. The open-disk deck restriction adapts the short-identity proof, and local compactness adapts the coefficient-space argument from the intersection fundamental-domain proof. The provider re-proves the supporting results locally.

## Mechanical checks

Lean commands ran from the formalization_Yangyang directory. The variable `skill` denotes the research-lean-formalization skill directory.

| Command | Exit | Log under `formalization_Yangyang/.lake/logs/` |
| --- | --- | --- |
| `lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/EndpointCurrentRadon.olean GrassmannianYangyang/Provider/Paper/EndpointCurrentRadon.lean` | 0 | `currents-radon-provider-compile.log` |
| `lake env python3 "$skill/modules/quality/quality_report.py" "$PWD/GrassmannianYangyang/Provider/Paper/EndpointCurrentRadon.lean" --json --linters` | 0 | `currents-radon-provider-quality.json` |
| `python3 "$skill/modules/blueprint/check_blueprint.py" --root blueprint --proof-layout GE-S4-radon` from repository root | 0 | `currents-radon-proof-layout.log` |
| `lake env python3 "$skill/modules/blueprint/check_blueprint.py" --root ../blueprint --lean GE-S4-radon --no-build` | 0 | `currents-radon-lean-check.log` |
| `lake env lean .lake/logs/EndpointCurrentRadonLinkProbe.lean` | 0 | `currents-radon-link-probe.log` |

The scoped check reports “OK GE-S4-radon: sketched”. Quality reports zero failing files. The exact link probe prints `[propext, sorryAx, Classical.choice, Quot.sound]`. The cited external obligation is GE-X-morseTracking via GE-S4-track and GE-S4-end. The other two direct proof inputs are unconditional.

The receipt check resolves both committed-blob claims. The name check exits 0.

> OK check-names: 1 file(s), 1 distinct name(s), 1 found in sources, 0 by Lean probe, 0 unresolved

## Intake action

Link with `:= Provider.endpointCurrentRadon g h hg o` after importing the provider. Keep the exact v1 interface. Lead 1 will run scoped integration after canonical linkage, then launch independent acceptance review.
