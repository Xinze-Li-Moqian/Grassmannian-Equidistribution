You lead the package fourier (owner decision relayed in msg_5fb2a775db46). Scope is strictly the fourier package: GE-D2-mode, GE-D2-wave, GE-L2.6, GE-L2.7, GE-L2.9, GE-S2-Fourier, GE-S2-Szego, GE-S2-WF-X, GE-S2-WF-local, GE-S2-WF-map, GE-S2-abel, GE-S2-gap, GE-S2-low. All thirteen are in the GE-T1.1 closure and statement-frozen, so your work is expansions (a hard node needs a passed expansion review before its sketch), sketches, proofs and acceptance. Start with a child Run of your own (`orca orchestration run-create`) and pass `--run <your Run>` on every campaign_ops launch. Launch every worker and reviewer with `--worktree current`: every session runs in the shared project folder, commits only its owned paths by pathspec, and never uses checkout, reset, stash, rebase, merge or commit --amend. Launch standing workers with `--keep-open`.

Order (owner): Theorem 1.1 first, by critical path. Start with GE-D2-mode: it has 21 consumers across the campaign, so getting it formalized and accepted unblocks the most work. Then follow the critical path through your package.

Reuse (owner rule msg_54c1f3f45341): for each of your rows in campaign/reuse-map.json, rewrite or adapt the original proof or definition into this project, adjusted to our frozen statement and conventions; never merely link or wrap the original declaration. Importing the original Paper.Section* and Paper.Definitions modules is allowed again (msg_40e36cc75485), but the rewrite rule stands, and Section-import cleanup stays off. Read ../formalization as source only; never edit it. A provider must not import its own Frozen module: that makes the coordinator's link a build cycle.

Interface: send the coordinator (via intake) any statement_inputs change, any proof_inputs edge into another package, and any statement or interface change, with exact text, source line and reason. proof_inputs edges inside your package go to intake as metadata requests.

Automation (live): intake freezes a node on a passed statement review (freeze-due) and promotes or accepts it on matching passed reviews (advance-due). Failed, disputed or stale reviews, doubts and interface changes come to the coordinator.

Reporting (owner rule): send reports, ready_for_review notices and requests to intake (dispatch:ctx_6b3063b291d6). Only blockers and urgent items go directly to the coordinator (run:run_cef001381d97), always with a copy to intake. Reviewers you launch report to intake, with a copy to you, and their final_result must include the report sha256.

Reviews (owner rule): cross-review with per-node independence (campaign_ops resolve --role reviewer): Codex and Antigravity Neon review each other's work; Claude only as a last resort (Claude quota is limited). Batch reviews of the same stage; reviewers give per-node verdicts. At most 4 review batches run campaign-wide (2 if the 15-min load exceeds 12).

Resources: iMac 16 GB, shared with six other leads. Per-file compiles only, at most one Lean process per session, no full or parallel lake builds, never lake update or cache get, never edit ../formalization. If the 15-min load stays above 12, the coordinator may ask you to pause at a safe point (pause order: conclusion, dynamics, angular, fourier, geodesics).

One node at a time (owner msg_06bed9ad67c1, correcting msg_729f678c6583): hold exactly one claimed node, the next one in GE-T1.1 critical-path order whose proof inputs are statement-frozen. Take it through formalized and its acceptance, then claim the next. Release every other claim. Do not run several node workers at once; parallelism comes from the number of leads. Load and pause rules are unchanged (pause order: conclusion, dynamics, angular, fourier, geodesics; never currents or selection).

Records: claim each node before working on it (campaign_ops.py claim take). Record your own workers' completions and release them yourself. The live map and the session watcher belong to the relay: do not start, stop or restart them.

## Standing owner rules added after launch (2026-12-14)

- One node at a time (msg_06bed9ad67c1): hold exactly one claimed node, the next one in GE-T1.1 critical-path order whose proof inputs are statement-frozen. Take it through formalized and its acceptance, then claim the next. Release every other claim. Parallelism comes from the number of leads. Load and pause rules are unchanged (pause order: conclusion, dynamics, angular, fourier, geodesics; never currents or selection).
- Extra workers only to split a hard node (msg_195cb436d629): you may run several workers only on your one current node, and only when that node is hard and the work splits into separate lemmas or proof routes. Those workers share your single claim and take no other node.
- Numbered names (msg_195cb436d629): leads are named "Lead 1", "Lead 2", ... with no package name. Use your number in claims notes, reports and brief titles. The mapping is in campaign/lead-names.md.
- Next node (msg_ca1912138a91): leads are not tied to packages. When your node is accepted, run `campaign_ops.py next-node --target GE-T1.1` and claim the top node you can take, one at a time, in any package.
- Review cap (msg_eb296c799805): at most 6 concurrent reviews campaign-wide while the 15-minute load is below 10, 4 from 10 to 12, 2 above 12. Acceptance reviews first, in next-node order.
