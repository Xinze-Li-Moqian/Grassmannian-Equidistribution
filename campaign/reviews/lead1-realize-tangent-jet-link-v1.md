# GE-S1-jet v1 linkage request

Lead 1, Codex gpt-6.2-sol high, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`. The provider is `GrassmannianYangyang.Provider.realizeTangentJet`.

## Candidate

```text
commit 7515d20d075aa1b7770366c5bc274fcffbbf32a8
sha256 8b111c8ca49031feeae87d331fa1c74547eff1b12c16cc348958be059c2432b4  blueprint/nodes/GE-S1-jet.md
sha256 12353ebba611f7a48487e18a45437ec271c20207242a977d8f2601b2add84e2d  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/RealizeTangentJet.lean
sha256 d0eda4892dc98eaa3766e6c53f031970928c683408ee933e2bcf90b9361e88d8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/RealizeTangentJet.lean
```

The hashes come from `campaign_ops.py receipt-hashes` at the candidate commit. The frozen fingerprint is `n1:000000004eb918db`. The source is audit/CLOSING_LEMMA.md:55–75. The provider adapts the original support and tangent-map computations inside this project and derives the required convergence for every chart. The small perturbation on the model space is defined for all parameters by a cutoff that agrees with the requested displacements near zero. The extension fixes the complement of one compact subset of the preferred chart. For each compact chart test set, local continuity of the joint derivatives and compactness give uniform convergence of all derivatives of the parameter slices. The published expansion was preserved and the Lean correspondence describes the implemented proof.

## Verification

- Single-file provider compilation passed with no warnings in `formalization_Yangyang/.lake/logs/lead1-jet-provider.log`.
- Quality with linters passed with zero failing files in `formalization_Yangyang/.lake/logs/lead1-jet-quality.json`.
- The GE-S1-jet proof layout passed. The independently compiled chart-limit proof passed in `formalization_Yangyang/.lake/logs/lead1-jet-chart-limit.log`.
- The scoped blueprint Lean check with existing artifacts returned `OK GE-S1-jet: sketched` in `formalization_Yangyang/.lake/logs/lead1-jet-prelink.log`.
- The exact frozen signature elaborates with `Provider.realizeTangentJet z hz w hw` in `formalization_Yangyang/.lake/logs/Lead1JetContract.lean`. The axiom print lists only `propext`, `Classical.choice` and `Quot.sound`. The public provider retains all standing surface assumptions in the frozen signature, with the construction proved in a private lemma under the assumptions it uses.
- The two new pinned Tau Ceti imports are the Diffeomorph Extend and Perturbation modules made available by the CRC build at `c7c4564a2d2b` under `msg_42684ab3f08c`. No local dependency build was needed.

## Canonical link

Import `GrassmannianYangyang.Provider.Paper.RealizeTangentJet` in the frozen module and use `:= Provider.realizeTangentJet z hz w hw`. Keep the frozen signature and fingerprint. Lead 1 will run scoped integration after linkage and arrange independent acceptance review.
