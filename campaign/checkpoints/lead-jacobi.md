# Jacobi lead checkpoint

Jacobi lead Codex gpt-6.2-sol high, Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`, session
`orca_session_id:60993c55-af5c-4b3d-b258-9c3bb44b95cb`. Work in the main
checkout on `formalize-thm11`. The Jacobi child Run is `run_ddd112c20fc9`
and the paper Run is `run_cef001381d97`. Send routine receipts to intake
`ctx_6b3063b291d6` and action requests to the paper Run. Reviewers send their
independent copies to the paper Run.

## Current package scope

| Node | State and next action |
| --- | --- |
| GE-D2-index | The normal index definition is implemented, independently reviewed, and frozen. The paper layer is recorded and the complete definition and downstream consumer checks pass. Canonical formalized promotion was requested before scoped integration with GE-L2.3 and GE-L2.4. |
| GE-S2-frame, GE-S2-square, GE-S2-persist | Accepted unconditionally. |
| GE-S2-segment, GE-S2-closed | Accepted conditional exactly on GE-X-morseIndex. |
| GE-X-morseIndex | Frozen registered literature stub and still open. The strict segment theorem, with conjugate time in the open segment, is the only stub on the index path. |
| GE-L2.3 | Linked and formalized conditional exactly on GE-X-morseIndex. The coordinator registered the reversal edge. The focused blueprint proof and quality linters pass. Await the GE-D2-index promotion to include it in scoped integration and the second acceptance batch. |
| GE-L2.4 | Linked and formalized conditional exactly on GE-X-morseIndex. Receipt `campaign/worker-reports/jacobi-positive-solutions-proof.md`. Include in the second acceptance batch. |
| GE-L2.5 | Statement frozen, expansion checked, and the provider proves the signed first-integral clause. Focused blueprint check reports sketched against GE-S2-covector. Canonical sketch promotion was requested. After GE-S2-covector is proved and linked, recompile the provider, link GE-L2.5, and check both. |
| GE-S2-covector | Statement frozen and expansion checked. Dispatch the proof after the parent sketch is canonical. The proof needs the actual inverse angular flow equation, the overlap pairing laws and propagation of characteristic nonvanishing. |

The raw scoped integration manifest `campaign/reviews/jacobi-integration.json`
has its original FAIL on `config-pins` only. The checker expects the strict
library in Lake's package store although the pinned relative path
`../formalization` resolves and the tracked sources are clean. The
coordinator authorized acceptance review under the same defect disposition
as the pilot in `msg_a4ed01405535`. The reviewer reproduced the disposition,
confirmed that no other integration check failed, and recorded one PASS
verdict for each of the five nodes. Segment and closedness remain
conditional on the external Morse index theorem.

## Strict JointAction build complete

The two cotangent proofs reuse the already written joint smoothness theorem
in the strict Surface JointAction module. The coordinator authorized the
single target under q1213-163935 in `msg_17d7d93c41e0`. The command below
ran from `formalization/`, exited 0 and compiled only JointAction.

```sh
lake --no-cache build GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.JointAction > ../formalization_Yangyang/.lake/logs/jacobi/joint-action-build.log 2>&1
```

The three earlier authorized strict builds are complete. Their logs in
`formalization_Yangyang/.lake/logs/jacobi/` are `strict-import-build.log`,
`frame-strict-build.log`, and `index-child-strict-build.log`. No dependency
sources may be edited. No update or cache download is needed. The
`transport-import-closure.log` diagnostic is for a broader candidate that
also included the strict Variation module and is outside the current
one-target request.

## Custody and open items

The five-proof acceptance reviewer was Claude claude-opus-5-5 medium,
terminal `structworker_ecd02e3e-fdb6-4215-9bbf-b17061d655f3`, Task
`task_486d41c3520d`, Dispatch `ctx_92122155f376`. The reviewer settled, the
lead recorded completion, and Orca shows its terminal released. The
coordinator published the unedited report and verdicts in
`campaign/reviews/jacobi-five-proofs-acceptance.md` and accepted all five.
All prior preparation and proof workers were recorded complete and released.

The current coordinator actions are the GE-D2-index promotion and GE-L2.5
sketch publication requested in `msg_76dbb2540f1b`. No owner question is
open. Both candidate checks and source summaries are in
`campaign/worker-reports/jacobi-index-transport-stage.md`. Use the claims
ledger before starting a node and commit ledger changes by pathspec.
There are no uncommitted lead-owned Lean or node edits in this checkpoint.
Compiler logs are ignored under `formalization_Yangyang/.lake/logs/jacobi/`.
