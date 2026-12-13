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
| GE-D2-index | The normal index definition is implemented, independently reviewed, and frozen. This is a definition with no proof provider required. |
| GE-S2-frame, GE-S2-square, GE-S2-persist | Linked and formalized unconditionally. Acceptance review passed. Await canonical publication of the review and acceptance. |
| GE-S2-segment, GE-S2-closed | Linked and formalized with exactly GE-X-morseIndex as an external obligation. Acceptance review passed with that condition. Await canonical publication of the review and acceptance. |
| GE-X-morseIndex | Frozen registered literature stub and still open. The strict segment theorem, with conjugate time in the open segment, is the only stub on the index path. |
| GE-L2.3 | Statement frozen and proof expanded. Provider compiled and linted. The focused audit calls for GE-D1-reverse because projecting time invariance from the frozen GE-S2-persist conjunction exposes its reversal clause to the dependency audit. The node and provider are clean at commit `a90dc519dd82eef115c15cc8030082fab4645dc7` (verified by `campaign_ops.py receipt-hashes`). The successor coordinator has the proof edge on the handover list. After registration, rerun the focused check, link the frozen statement to the provider, verify and request canonical promotion. |
| GE-L2.4 | The linked proof is compiled and linted, with focused blueprint status proved conditional exactly on GE-X-morseIndex. Candidate commit `12b3d398cc2f49aff1e232bab9d3b770bef926ef` (verified by `campaign_ops.py receipt-hashes`). Receipt `campaign/worker-reports/jacobi-positive-solutions-proof.md`. Await canonical formalized promotion, then scope the acceptance batch with GE-L2.3 when eligible. |
| GE-S2-covector, GE-L2.5 | Statements frozen and natural-language expansions layout-checked and committed. GE-L2.5 next needs the finite signed-time tube and germ-differentiation proof, sketched against the frozen covector child. GE-S2-covector next needs the chart variational equation, overlap pairing laws, and characteristic nonvanishing. Once GE-L2.5 has a canonically checked sketch, dispatch the frozen covector child through the ordinary proof gate. |

The raw scoped integration manifest `campaign/reviews/jacobi-integration.json`
has its original FAIL on `config-pins` only. The checker expects the strict
library in Lake's package store although the pinned relative path
`../formalization` resolves and the tracked sources are clean. The
coordinator authorized acceptance review under the same defect disposition
as the pilot in `msg_a4ed01405535`. The reviewer reproduced the disposition,
confirmed that no other integration check failed, and recorded one PASS
verdict for each of the five nodes. Segment and closedness remain
conditional on the external Morse index theorem.

## Build scope awaiting decision

The two cotangent proofs reuse the already written joint smoothness theorem
in the strict Surface JointAction module. The preflight from
`formalization/` lists only that module as out of date (exit 3). Its log is
`formalization_Yangyang/.lake/logs/jacobi/joint-action-preflight.log`. The
paper Run has the one-target scope request `msg_75b0cad23693`. If authorized,
run from `formalization/` and stop if Lake schedules any prerequisite build.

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
`task_486d41c3520d`, Dispatch `ctx_92122155f376`. The reviewer settled and
the lead recorded completion. Orca marked its terminal reclaimable and
scheduled auto-release. It owns the unedited
`campaign/reviews/jacobi-five-proofs-acceptance.md` and appended verdict
lines on the five reviewed nodes. Those working-tree changes are for the
coordinator to publish. The paper Run has acceptance request
`msg_dd07e7eb16e2`. The review report name check passed with 22 names
resolved and none unresolved. All prior preparation and proof workers
were recorded complete and released.

The three current coordinator actions are the GE-L2.3 reversal edge,
GE-L2.4 promotion, and the one-target build scope, in addition to the
review publication and acceptance. No owner question is open. Use the
claims ledger before starting a node and commit ledger changes by pathspec.
New workers should be admitted only for useful bounded work in this child
Run. There are no uncommitted lead-owned Lean or node edits in this
checkpoint. Compiler logs are ignored under `formalization_Yangyang/.lake/logs/jacobi/`.
