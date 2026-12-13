# Jacobi frame, index and closedness proof candidates

Lead Codex `gpt-6.2-sol` high, Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`. Main checkout on `formalize-thm11`. The proof candidate
is commit `c73aaa4a5d61bf64adf06dc07412cb9d5822b314`.

## Proof correspondence

- GE-S2-frame links `GrassmannianYangyang.orientedFrameBrackets` to
  `GrassmannianYangyang.Provider.orientedFrameBrackets`. The provider uses
  the strict smooth angular-chart cover and the local frame equations. It
  obtains linear independence from spanning in dimension three. For each
  smooth chart transition, it compares the same flow curve and the same fiber
  rotation curve in both charts to relate X and V. Bracket naturality then
  relates H. This is the global smooth frame required by the covector step
  and the Fourier package.
- GE-S2-square links `GrassmannianYangyang.normalIndex_eq_of_positive_jacobi`
  to `GrassmannianYangyang.Provider.normalIndex_eq_of_positive_jacobi`.
  The provider specializes the pinned scalar identity to half scalar
  curvature along the given complete geodesic, and lowers the smooth compact
  test to C¹ as required by that identity. The positivity assumption excludes
  zero denominators everywhere on the real line.

Neither proof uses a registered literature stub. Both frozen statements keep
their recorded fingerprints after linking their providers.

## Checks

The four changed modules each compiled with `lake env lean`. The two provider
and two frozen-module quality checks with `--linters` exited 0. The frame
provider has five private declarations reported as information. The square
has no quality findings. `check_blueprint.py --root ../blueprint --proof-layout
GE-S2-frame GE-S2-square` checked the expansion format. In formalization_Yangyang/,
`check_blueprint.py --root ../blueprint --no-build --lean GE-S2-frame GE-S2-square`
exited 0 and printed `OK GE-S2-frame: proved` and `OK GE-S2-square: proved`.
The general division diagnostic remains visible for GE-S2-square and was
explicitly addressed by its passing statement review.

Logs beneath `formalization_Yangyang/.lake/logs/jacobi/` are
`frame-provider-lean.log`, `square-provider-lean.log`, `frame-linked-lean.log`,
`square-linked-lean.log`, `frame-square-provider-quality.json`,
`frame-square-linked-quality.json`, and `frame-square-linked-blueprint.log`.
The remaining gates are canonical sketch and formalized promotion, scoped
integration, and independent acceptance review.

## Committed byte receipts

`campaign_ops.py receipt-hashes --commit c73aaa4a5d61bf64adf06dc07412cb9d5822b314`
on the six changed paths gives:

```text
81f96157ae98e8adc9978e7124229e8d4429296296297f0667286d02a1687a0a  blueprint/nodes/GE-S2-frame.md
83204665275443ccada03d256fb2954e58b9b08d6be97b2766aa08d0d21e0733  blueprint/nodes/GE-S2-square.md
135d735f7d50cdc471ecd98afa61ab5aaef0d07fcdf7e3d709a36b299a026bdb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean
6562f14cb50b420301f57a86f5bafb508f45701c3b9dac9705f28b530d29cff2  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiIndex.lean
c5109c72cbbb53d43b795e6bf711de33154daabcbbf94605cf359da0b6a5487f  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientedFrameBrackets.lean
79d9ccd1b62291ed367e4f883a50752218c83bab431ec7539e3faa481e9dfccd  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiIndex.lean
```

## Completed segment, persistence and closedness proofs

GE-S2-segment was proved by the Codex `gpt-6.3-astra` medium worker
`task_048c2ec09de1`, `ctx_cc324d3dffaa` in
`a9dd8ba656e2d8749c893494133d4370ea21af45`. Its full-line equivalence uses
the strict interval criterion through the frozen GE-X-morseIndex witness,
extends beyond the later conjugate time and encloses the compact support in
the converse. GE-S2-persist was proved by the Codex `gpt-6.3-astra` low worker
`task_ea4568981d3f`, `ctx_760771927062` in
`51366e4d7861529e96ffc5b593f4f8a543c70750`. Its provider specializes the
strict fixed-test persistence and shift and reversal invariance results.
Their scoped Lean and quality checks passed. Both completions were accepted
and recorded by the lead and both workers were released.

GE-S2-closed links `GrassmannianYangyang.closedNoConjugate` to
`GrassmannianYangyang.Provider.closedNoConjugate` at
`27c1134b29d9b144e0bdb01ecc61a0881bbe9dfc`. The provider uses the two
frozen child declarations. It takes the strict negative test from the
segment criterion, restricts persistence to the fixed-direction radial
section and pulls the chart C² neighborhood back to the smooth metric
topology. Qualifying the two frozen child names prevents the now-linked
child providers from being selected by namespace resolution.

The parent module and provider compile and pass quality with zero findings.
The five-node `check_blueprint.py --root ../blueprint --no-build --lean`
command on GE-S2-frame, GE-S2-square, GE-S2-segment, GE-S2-persist and
GE-S2-closed exited 0. Its final results are `proved` for all five, with
GE-S2-segment and GE-S2-closed conditional on GE-X-morseIndex alone. See
`formalization_Yangyang/.lake/logs/jacobi/five-linked-proofs-final.log`.
The parent compilation and quality details are in `closedness-provider-final.log`,
`closedness-linked-lean.log` and `closedness-linked-quality.json` in the
same directory. GE-X-morseIndex remains an open literature obligation.

`campaign_ops.py receipt-hashes --commit 27c1134b29d9b144e0bdb01ecc61a0881bbe9dfc`
on the three closedness paths gives:

```text
11f784c98bffe862c9f3522fc6aea083f09db4fa2bbef432bb01f06b09357c71  blueprint/nodes/GE-S2-closed.md
56aac1a59c825ef9b2d0ae56b299dc4ad1d58ddd670f4dfd490ab218d2ea7fe8  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClosedNoConjugate.lean
c2dc91d5a88388e544b2228eb329609303aac8bb7abff32bfc72e6be6359cad0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean
```
