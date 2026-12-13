# Jacobi package close-out

Jacobi lead Codex gpt-6.2-sol high, Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`, session
`orca_session_id:60993c55-af5c-4b3d-b258-9c3bb44b95cb`. Work in the main
checkout on `formalize-thm11`. The Jacobi child Run is `run_ddd112c20fc9`
and the paper Run is `run_cef001381d97`. Send reports, notices and ordinary
decision requests to intake `ctx_6b3063b291d6`. Send blockers and urgent
items to the paper Run with a copy to intake. Reviewers send their
independent copies to intake. The relay manages the live map and watcher.

## Accepted package scope

All ten Jacobi nodes are accepted in the committed branch. Six are
unconditional, and four depend only on the external Morse index theorem.
The last acceptance commit is
`e8cb4e586eb19f74217a5a69029c71e1569ebc8b`, verified by
`campaign_ops.py receipt-hashes`. The coordinator has recorded audit
transitions for the six unconditional nodes in the shared checkout.

| Node | Acceptance |
| --- | --- |
| GE-D2-index | Accepted unconditionally. |
| GE-S2-frame, GE-S2-square, GE-S2-persist | Accepted unconditionally. |
| GE-S2-segment, GE-S2-closed | Accepted conditional exactly on GE-X-morseIndex. |
| GE-X-morseIndex | Frozen registered literature stub and still open. The strict segment theorem, with conjugate time in the open segment, is the only stub on the index path. |
| GE-L2.3 | Accepted conditional exactly on GE-X-morseIndex. |
| GE-L2.4 | Accepted conditional exactly on GE-X-morseIndex. |
| GE-L2.5 | Accepted unconditionally. |
| GE-S2-covector | Accepted unconditionally. |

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

## Released workers and reviewers

The five-proof acceptance reviewer was Claude claude-opus-5-5 medium,
terminal `structworker_ecd02e3e-fdb6-4215-9bbf-b17061d655f3`, Task
`task_486d41c3520d`, Dispatch `ctx_92122155f376`. The reviewer settled, the
lead recorded completion, and Orca shows its terminal released. The
coordinator published the unedited report and verdicts in
`campaign/reviews/jacobi-five-proofs-acceptance.md` and accepted all five.
All prior preparation and proof workers were recorded complete and released.

The hard proof worker was Codex gpt-6.3-astra medium, terminal
`structworker_d70062aa-a4b0-4dba-af5b-e004fd800f90`, Task
`task_6af4fdf9001e`, Dispatch `ctx_2bbd1a3d160b`. Its scope was
GE-S2-covector and its provider, frozen link, and proof report. The lead
accepted its report, integrated the work, and released the worker. The
ordered promotion request went to intake in `msg_5740cf821224`.

The index acceptance reviewer was Antigravity Gemini 4 Neon medium,
terminal `structworker_8eef8dde-1646-4bc9-b431-7efb7dd80e5d`, Task
`task_ec8968b4e949`, Dispatch `ctx_e2f8c2e83136`. It reviewed the complete
definition GE-D2-index and both formalized index lemmas. The unedited
original `campaign/reviews/jacobi-index-acceptance.md` has three PASS
verdicts and independently verifies the recorded checker-defect
disposition. The coordinator published the unedited original and accepted
all three. The lead recorded completion and Orca released the reviewer.
The report's own name-check log resolves all 20 declaration
names from source. It flags four items that are a config field, directory,
notation scope, and warning label, and its fallback hits a tangent-cone
import collision. The lead recorded a skill issue and reported it to intake.

The transport acceptance reviewer was Antigravity Gemini 4 Neon medium,
terminal `structworker_88658d0b-bb71-4225-9a64-f8c40b166a27`, Task
`task_eba1f0cb2ccd`, Dispatch `ctx_30c2d660181e`. Its unedited original
`campaign/reviews/jacobi-transport-acceptance.md` gives unconditional PASS
for both nodes and independently verifies the path dependency. The review
went to intake. The coordinator published the unedited review and accepted
both nodes. The lead recorded completion and Orca released the reviewer. One prose
formula in the report reverses the transition's composition order. The
proved overlap lemma uses the inverse chart at time s followed by the
chart at time t, as verified in the covector provider.
The unedited review passed the lead name check.
`OK check-names: 1 file(s), 28 distinct name(s), 28 found in sources, 0 by Lean probe, 0 unresolved`.
Intake received this result in `msg_c0e39a19fd40`.

Orca lists all 15 Jacobi child dispatches released. No Jacobi claims or
owner questions remain open. Candidate checks and source summaries are in
`campaign/worker-reports/jacobi-index-transport-stage.md` and
`campaign/worker-reports/jacobi-transport-linked.md`. Compiler logs are
under `formalization_Yangyang/.lake/logs/jacobi/`. The coordinator owns
the six audit transitions. The lead's close-out commit covers only this
record.

GE-X-morseIndex remains an external literature obligation for GE-S2-segment,
GE-S2-closed, GE-L2.3 and GE-L2.4. There are no open Jacobi package nodes.
