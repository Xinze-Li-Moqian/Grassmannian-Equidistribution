# Lead 1 · GE-S2-Szego v1 linkage candidate

Lead 1 is Codex gpt-6.2-sol, high, on branch formalize-thm11 in the shared checkout. Source Task task_746f5efa196d, Dispatch ctx_ba9c3ab674ba, owned Run run_9f77944b8d22.

## Candidate

Commit `7ccf1c0a38e23f6a19fbdf7c62cba0272d5e435e`.

| Committed path | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-S2-Szego.md` | `db835f925d8ffd5b7ef08cb07170627113cfc832284c347d251333732943dcc6` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Szego.lean` | `8084c028d5951dcf63c6b471d3651d2ec489fea7ff4a0e58efa78ff9dfe3918b` |

Hashes come from `campaign_ops.py receipt-hashes --commit 7ccf1c0a38e23f6a19fbdf7c62cba0272d5e435e` on the two paths. The declaration is `GrassmannianYangyang.Provider.szego`.

The proof follows paper/sections/02-preliminaries.tex:118–134 and overleaf/sections/02-preliminaries.tex:205–220. It adapts the original Lemma 2.6 reconstruction and uses the existing smooth-test and flow-derivative identities. The frozen two-sided expansion gives summability on each fixed test. Compactness in translated angular charts controls all projected derivatives of a test-null sequence uniformly in the chosen mode. Applying this estimate to the second vertical derivative and integrating by parts twice gives the inverse-square bound needed for sequential continuity. The provider then computes the positive and zero coefficients, reconstructs the real part by conjugation, and verifies the weak first-integral equation using the frozen transport recurrence. The implemented continuity estimate is recorded in the node's Lean correspondence.

## Mechanical checks

| Check | Exit | Evidence |
| --- | --- | --- |
| Single-file provider compilation | 0 | formalization_Yangyang/.lake/logs/lead1-szego-provider.log |
| Provider quality report with linters | 0 | formalization_Yangyang/.lake/logs/lead1-szego-quality.json |
| GE-S2-Szego proof-layout gate | 0 | Proof layout as the sketch gate requires |
| Scoped GE-S2-Szego blueprint check without a build | 0 | formalization_Yangyang/.lake/logs/lead1-szego-blueprint.log |
| Exact frozen-type link probe | 0 | formalization_Yangyang/.lake/logs/lead1-szego-link-probe.log |

The quality report has zero failing files, and the scoped blueprint check reports sketched. Both declarations in the link probe print propext, Classical.choice, Quot.sound and sorryAx. The conditional inputs are exactly GE-X-blpExpansion, GE-X-blpSmoothProjection and GE-X-liouville. The first two also appear in the accepted transport proof's closure.

Receipt verification found zero mismatches in two claims. The scoped name check ended with the following result.

> OK check-names: 1 file(s), 1 distinct name(s), 1 found in sources, 0 by Lean probe, 0 unresolved

## Intake action

Import the provider in Frozen/Paper/Szego.lean and use the body `Provider.szego g o u`. The validated v1 type retains fingerprint n1:000000008b40c4e6. Lead 1 will run the scoped integration and request independent acceptance after canonical linkage.
