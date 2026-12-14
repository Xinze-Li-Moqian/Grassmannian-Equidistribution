# GE-S1-approx v1 linkage request

Lead 1, Codex gpt-6.2-sol high, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`. The provider is `GrassmannianYangyang.Provider.approximatePeriodicMarks`.

## Candidate

```text
commit 65c3bb69a297f836ee770bb306803b4b4a9bc2f4
sha256 a0674f280891135cb50f83b273cb7563272fae04298667c9fe652e3e0c9e92e5  blueprint/nodes/GE-S1-approx.md
sha256 032202bff7492ebe588aefb848d68179586f669bac7010a1e22c7e5d30e59456  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ApproximatePeriodicMarks.lean
sha256 16502b66bd1ff82e7c29913c28f1add5b643643b80d1f69d9d44e480f4945cbf  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ApproximatePeriodicMarks.lean
```

The hashes come from `campaign_ops.py receipt-hashes` at the candidate commit. The frozen signature has fingerprint `n1:000000001a79a971`. The reviewed proof expansion remains as published at `b373dc438`. The provider chooses a sequence of metrics from the dense set by complete metrizability, transports the reference mark radially and selects a periodic mark in each varying sphere inside a shrinking tangent-bundle ball. In the original normalization argument the metric itself is rescaled. Here the nearby metrics stay fixed and the transported vector lies on their unit spheres.

## Verification

- Single-file provider compilation passed in `formalization_Yangyang/.lake/logs/lead1-approx-provider.log`.
- Quality with linters passed with zero failing files in `formalization_Yangyang/.lake/logs/lead1-approx-quality.json`.
- The proof layout check passed for GE-S1-approx.
- The scoped blueprint Lean check with existing artifacts returned `OK GE-S1-approx: sketched` in `formalization_Yangyang/.lake/logs/lead1-approx-prelink.log`.
- The exact frozen signature elaborates with `Provider.approximatePeriodicMarks g hd z` in the scratch contract check. The axiom print lists only `propext`, `Classical.choice` and `Quot.sound` in `formalization_Yangyang/.lake/logs/lead1-approx-contract.log`.

## Canonical link

Import `GrassmannianYangyang.Provider.Paper.ApproximatePeriodicMarks` in the frozen module and use `:= Provider.approximatePeriodicMarks g hd z`. Keep the frozen signature. The direct proof input is GE-S3-baire. Lead 1 will run scoped integration after linkage and arrange independent acceptance review.
