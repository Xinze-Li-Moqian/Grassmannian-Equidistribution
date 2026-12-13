# Jacobi lead checkpoint

Jacobi lead Codex gpt-6.2-sol high, Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`, session
`orca_session_id:60993c55-af5c-4b3d-b258-9c3bb44b95cb`. Work in the main
checkout on `formalize-thm11`. The Jacobi child Run is `run_ddd112c20fc9`
and the paper Run is `run_cef001381d97`. Send reports, notices and ordinary
decision requests to intake `ctx_6b3063b291d6`. Send blockers and urgent
items to the paper Run with a copy to intake. Reviewers send their
independent copies to intake. The relay manages the live map and watcher.

## Current package scope

| Node | State and next action |
| --- | --- |
| GE-D2-index | The complete definition is formalized and passed independent acceptance review unconditionally. Await canonical acceptance. |
| GE-S2-frame, GE-S2-square, GE-S2-persist | Accepted unconditionally. |
| GE-S2-segment, GE-S2-closed | Accepted conditional exactly on GE-X-morseIndex. |
| GE-X-morseIndex | Frozen registered literature stub and still open. The strict segment theorem, with conjugate time in the open segment, is the only stub on the index path. |
| GE-L2.3 | Formalized and passed independent acceptance review conditional exactly on GE-X-morseIndex. Await canonical acceptance. |
| GE-L2.4 | Formalized and passed independent acceptance review conditional exactly on GE-X-morseIndex. Await canonical acceptance. |
| GE-L2.5 | Formalized without external conditions. Scoped transport integration has only the known config-pins checker defect. The authorized acceptance review is active. |
| GE-S2-covector | Formalized without external conditions. Included in the same transport integration and acceptance scope as GE-L2.5. |

The raw scoped integration manifest `campaign/reviews/jacobi-integration.json`
has its original FAIL on `config-pins` only. The checker expects the strict
library in Lake's package store although the pinned relative path
`../formalization` resolves and the tracked sources are clean. The
coordinator authorized acceptance review under the same defect disposition
as the pilot in `msg_a4ed01405535`. The reviewer reproduced the disposition,
confirmed that no other integration check failed, and recorded one PASS
verdict for each of the five nodes. Segment and closedness remain
conditional on the external Morse index theorem.

The three-node index scope uses
`campaign/reviews/jacobi-index-integration.json`. Its first run saw
concurrent edits in the campaign configuration. The rerun against the
committed configuration passed file hashes and every other applicable
check except the same `config-pins` defect. The rerun's original verdict
is preserved. The coordinator extended the recorded disposition to this
scope in `msg_e7e7cd83c31f` and required independent path verification.

The two-node transport scope uses
`campaign/reviews/jacobi-transport-integration.json`. Both proofs are
unconditional and the integration passed every applicable check apart
from the same path-dependency defect. The original verdict is preserved.
The coordinator authorized review under `msg_1f331733d177` with independent
verification of the defect.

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

The hard proof worker was Codex gpt-6.3-astra medium, terminal
`structworker_d70062aa-a4b0-4dba-af5b-e004fd800f90`, Task
`task_6af4fdf9001e`, Dispatch `ctx_2bbd1a3d160b`. It owns only
GE-S2-covector and its provider, frozen link, and proof report. The lead
accepted its report, integrated the work, and released the worker. The
ordered promotion request went to intake in `msg_5740cf821224`.

The index acceptance reviewer was Antigravity Gemini 4 Neon medium,
terminal `structworker_8eef8dde-1646-4bc9-b431-7efb7dd80e5d`, Task
`task_ec8968b4e949`, Dispatch `ctx_e2f8c2e83136`. It reviews the complete
definition GE-D2-index and both formalized index lemmas. The unedited
original `campaign/reviews/jacobi-index-acceptance.md` has three PASS
verdicts and independently verifies the recorded checker-defect
disposition. Its independent copy goes to intake. The lead recorded
completion and Orca released this reviewer. The coordinator owns publication
and acceptance. The report's own name-check log resolves all 20 declaration
names from source. It flags four items that are a config field, directory,
notation scope, and warning label, and its fallback hits a tangent-cone
import collision. The lead recorded a skill issue and reported it to intake.

The active transport acceptance reviewer is Antigravity Gemini 4 Neon medium,
terminal `structworker_88658d0b-bb71-4225-9a64-f8c40b166a27`, Task
`task_eba1f0cb2ccd`, Dispatch `ctx_30c2d660181e`. Its review covers
GE-S2-covector and GE-L2.5. Its unedited original will be
`campaign/reviews/jacobi-transport-acceptance.md`, independently copied to
intake. The reviewer will independently verify the path dependency.

No owner question is open. Candidate checks and source summaries are in
`campaign/worker-reports/jacobi-index-transport-stage.md`. Use the claims
ledger before starting a node and commit ledger changes by pathspec.
There are no uncommitted lead-owned Lean or node edits in this checkpoint.
Compiler logs are ignored under `formalization_Yangyang/.lake/logs/jacobi/`.
