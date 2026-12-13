# Jacobi lead checkpoint

## Current state after the closedness proof

Lead Task `task_4932eea95e05`, Dispatch `ctx_ecf3b2e00f26`. Continue in the
main checkout on `formalize-thm11`. The Jacobi Run remains `run_ddd112c20fc9`;
the current chat coordinator owns paper Run `run_cef001381d97`. Send routine
receipts to intake `ctx_6b3063b291d6` and actionable freezes, registrations,
acceptances and blockers directly to the paper Run. Independent reviewers
still send their own copies to the paper Run.

- GE-D2-index is statement-frozen. GE-X-morseIndex is frozen as a registered
  external stub and remains an open literature obligation.
- GE-S2-frame, GE-S2-square, GE-S2-segment, GE-S2-persist and GE-S2-closed
  have linked Lean proofs. The five-node check in
  `formalization_Yangyang/.lake/logs/jacobi/five-linked-proofs-final.log`
  reports each proved, with only the segment and closedness conditional on
  GE-X-morseIndex. Details, exact commits and evidence are in
  `campaign/worker-reports/jacobi-frame-square-proofs.md`. The coordinator
  has the request for canonical formalized promotions. After they land,
  run scoped integration on the five nodes with already compiled artifacts,
  then launch their batched independent acceptance review if the manifest
  passes.
- GE-L2.3, GE-L2.4, GE-S2-covector and GE-L2.5 all passed independent
  statement review `ctx_8de5ed8c76db` at the registered candidate. The
  original review report is `campaign/reviews/jacobi-remaining-theorem-statements.md`.
  Canonical publication and freeze were requested. After these freezes,
  expand their proofs, sketch GE-L2.3 from segment/persistence/closedness and
  GE-L2.4 from square/segment, then handle the smooth chart variational
  equation for GE-S2-covector and the actual transported negative differential
  for GE-L2.5. See the source preparation reports for exact APIs and the
  local first-integral argument.
- The two proof workers for segment and persistence delivered, passed the
  lead checks, were recorded as accepted under `completion`, and were
  released. The latest Dispatches were `ctx_cc324d3dffaa` and
  `ctx_760771927062`. Prior preparation workers were also released under the
  owner's current release rule. No new proof worker is needed until a
  suitable next sketch is ready. Check `campaign/claims.json` before any node
  work, make the applicable claim, and commit changes to that ledger by
  pathspec. Proof and review launches claim their targets automatically.
- The scoped strict builds for the statements, frame proof and index-child
  proofs already completed under owner answer `q1213-163935`. Logs are
  `strict-import-build.log`, `frame-strict-build.log`, and
  `index-child-strict-build.log` under `formalization_Yangyang/.lake/logs/jacobi/`.
  Any newly needed strict or shared package rebuild outside those scopes
  requires a fresh canonical decision. No dependency source was edited.

## Earlier handover record

Outgoing lead Codex `gpt-6.2-sol` high, Task `task_4932eea95e05`, Dispatch
`ctx_ecf3b2e00f26`. Main checkout on `formalize-thm11`. All listed node
interfaces are v1. The successor should take over the actual child Run
`run_ddd112c20fc9` with Orca `run-use`. The paper coordinator Run is
`run_cef001381d97`. The owner relay is only for owner questions and notices.

## First next step and build authorization

Coordinator message `msg_ae2e00b5ae47` carries owner answer `q1213-163935`:
“Allow a targeted lake build on the iMac that writes the missing TauCeti
oleans into the shared store”. The permission covers only the Tau Ceti and
strict-library prerequisites needed by the two modules below. The coordinator
explicitly asked the outgoing lead to leave the build for the successor.
From `formalization_Yangyang/`, run:

```sh
lake --no-cache build GrassmannianEquidistribution.Paper.External.MorseIndex GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation > .lake/logs/jacobi/strict-import-build.log 2>&1
```

Do not run dependency updates or cache downloads or edit upstream sources.
If a target outside the authorized strict-library and Tau Ceti scope needs
rebuilding, stop and report it to the coordinator. The earlier `--no-build
--no-cache` preflight exited 3 and identified missing or stale Tau Ceti
artifacts. Its log is `formalization_Yangyang/.lake/logs/jacobi/strict-import-preflight.log`.
`GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Vertical`
is also a direct import of the frame draft and its own
olean is missing. It is outside the two-target build's import closure. If it
remains absent afterwards, report its exact module to the coordinator for a
scope decision before adding a build target.

## Work by node

| Node | Current state and exact next action |
| --- | --- |
| GE-D2-index | A complete `GrassmannianYangyang.normalIndex` definition is committed in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean`. The focused compile, public import consumer and quality lint pass. The coordinator registered its target/module and both missing direct edges. `--no-build --lean GE-D2-index` now passes. `--no-build --review GE-D2-index` prints the complete type and definition, then fails because Lean correspondence lacks a `lean consumer-uses` block. Add a compiled block covering the value, strict negative witness, square identity result type and fixed-test/radial use as appropriate. Use `.lake/logs/jacobi/NormalIndexConsumer.lean` for the already compiled negative-test expression. Run `--consumer-uses GE-D2-index`, rerun `--review` and `--check-print`, commit by pathspec, then launch the configured statement reviewer. Candidate and log details are in `campaign/worker-reports/jacobi-statement-candidates.md`. |
| GE-S2-frame | Statement inputs are frozen or later. The uncommitted draft uses the actual smooth oriented angular charts and includes coverage, overlap compatibility, the three brackets, spanning and independence. The first type check stopped at the missing FlowEquation olean. After the authorized build and resolution of the Vertical import, compile and lint the draft. Submit the names `GrassmannianYangyang.orientedFrameBrackets` and `GrassmannianYangyang.Frozen.Paper.OrientedFrameBrackets` to the canonical writer, then run the statement checks and review. Preserve the smooth global scope by using the covering compatible charts. The strict library has an intrinsic manifold instance only in its analytic setting. |
| GE-X-morseIndex | Literature node is specified. The uncommitted draft exactly adapts the registered strict index proposition, with explicit binders, in `GrassmannianYangyang.Frozen.Paper.MorseIndex`. The direct type check stopped at the missing olean for the strict Morse index module. After the authorized build and the geometry lead's canonical GE-D1-jacobi freeze, compile and lint, request canonical target/module registration, then run the statement checks. Launch its independent statement review with `--package literature`, the Jacobi Run as lead Run, and the paper Run for the independent copy. The launcher dry-run already passed; report any real refusal without bypassing it. |
| GE-S2-persist | Await the canonical GE-D2-index freeze, then prepare and review the fixed-test statement including the actual chart C² product neighborhood, flow and reversal invariance. Its proof later needs the radial flow continuity and scalar curvature topology imports. |
| GE-S2-square | Await GE-D2-index, then prepare/review the identity with positive C² solution, the actual curvature of the full orbit and every compact smooth real test. The scalar square theorem can be reused with a C¹ test after lowering regularity. |
| GE-S2-segment | Await GE-D2-index and GE-D1-jacobi for statement preparation/review. Its provider sketch additionally needs the frozen GE-X-morseIndex external stub. Preserve the strict interior conjugate time and both directions of the complete-line equivalence. |
| GE-S2-closed | Already frozen. Expanded proof is committed in its node. The proof-layout and full blueprint structure checks passed. Sketch after GE-S2-segment and GE-S2-persist are frozen. Use opposite implications of the segment child and fixed-test persistence at a fixed radial direction. The closure will be conditional on GE-X-morseIndex. |
| GE-L2.3 | Await frozen GE-D2-index and GE-D1-jacobi. The statement retains the conjugate-time equivalence, fixed-test C² persistence, openness and flow-invariance of directions, and openness of the metric locus. Sketch using GE-S2-segment, GE-S2-persist and GE-S2-closed. |
| GE-L2.4 | Await frozen GE-D2-index and GE-D1-jacobi. Preserve the identity for every test and absence of a positive global solution on a conjugate orbit. Sketch using GE-S2-square and GE-S2-segment. |
| GE-S2-covector | Await frozen GE-D2-index as presently recorded. Prepare the oriented arbitrary-covector statement using the actual inverse time map. Cover every smooth field, and formulate nonvanishing as a pointwise condition on the pair. For the sketch use GE-S2-frame. Do not assume an analytic surface, an inverse variational equation, or distributional invariance in the statement. |
| GE-L2.5 | Await frozen GE-D2-index. Prepare the full oriented arbitrary-covector statement, including the actual transported negative differential of a local real first integral. Sketch using frozen GE-S2-covector. The existing first-integral scalar equation alone does not identify the transported differential. |

Detailed source locators, exact statement proposals and pinned API reuse are
in `campaign/worker-reports/jacobi-lead-frontier.md` and the linked preparation
reports. The geometry reviewer is owned by the geometry lead. Its GE-D1-jacobi
verdict goes to the geometry lead Run and paper coordinator Run.

## Worker custody and reviews

At handover, Orca `worker-list --environment local --run run_ddd112c20fc9 --json`
shows no live workers and no reviewers. Both initial launches were admitted,
delivered successfully and originally used `--keep-open`. Their latest rows
now say `succeeded`, `exited` and `released`. The outgoing lead did not release
them. Replace the standing workers through standard admission once the
successor has the Run and a distinct bounded workload. The pilot has been
accepted and the earlier post-pilot staffing/worker gate is clear.

| Former worker | Latest Task and Dispatch | Terminal | Owned report and originally named next work |
| --- | --- | --- | --- |
| Frame and cotangent transport | `task_71948034f4ad`, `ctx_68af61077594` | `structworker_315a5450-147b-490a-964a-70722d949b26` | `campaign/worker-reports/jacobi-frame-transport-preparation.md`; frozen frame or transport child |
| Compact index, segment and square | `task_65076d74f32a`, `ctx_10979e0ca7c9` | `structworker_ca1f95e0-d86b-444e-9a45-0550e20637e9` | `campaign/worker-reports/jacobi-index-segment-preparation.md`; frozen segment or square child |

No Jacobi review is in flight. Planned Jacobi and literature statement
reviewers use `--contributors codex --stage statement --worktree current
--run run_ddd112c20fc9`, with unique report paths. They settle their original
report to the lead Run and independently copy that immutable report to the
paper coordinator Run. The candidate commit must contain the canonical node
metadata and exact candidate file. The geometry handoff does not authorize
changing its files or claiming its reviewers.

## Open decisions and uncommitted files

No owner question remains open. The targeted build decision above is resolved.
The coordinator still owns freeze publication of each reviewed statement,
the GE-D1-jacobi freeze, and any expansion of build scope to the Vertical module.

- `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean`
  and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean`
  are local, uncommitted drafts. They have not elaborated because their pinned
  import artifacts are missing and do not yet have registered frozen-module
  metadata. Both contain the prescribed theorem stub body. Keep them out of
  main's committed history until the statement gates allow publication.
- `campaign/briefs/jacobi-frame-transport-prepare.md` and
  `campaign/briefs/jacobi-index-segment-prepare.md` are untracked generated
  launch records. The preparation reports and their receipt facts are already
  committed. The brief files are outside my owned node/module/report paths.
- The local logs and public-import consumer beneath
  `formalization_Yangyang/.lake/logs/jacobi/` are ignored evidence. Other
  modified paths and campaign event records belong to concurrent sessions.
