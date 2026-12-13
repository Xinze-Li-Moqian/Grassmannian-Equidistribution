<!-- BEGIN GENERATED FACTS: campaign_ops.py status writes this block; edits inside it are lost -->
## Facts from records

As of event 1189 (2026-12-13T22:41:07+00:00), main 92a003a49242. Regenerate with `campaign_ops.py status`; durable detail is in the records named here.

- Phase 1: recorded 2026-12-13T21:21 at 4d31009c15c0 (blueprint complete: 236 nodes, 536 inventory items (78 excluded) at 4d31009c15c0); still holds
- Nodes: 236 (statement-specified 173, statement-frozen 31, sketched 1, formalized 5, accepted 26)
- Accepted or audited by kind: definition 25, step 1; source-facing non-definition nodes accepted or audited: 1 of 174 (external stubs excluded)
- Open external obligations (cited results frozen as `by sorry` stubs; results using them are conditional): 21; frozen 3 (GE-S6-GB, GE-X-liouville, GE-X-morseIndex); not yet frozen 18 (GE-S4-Bonahon, GE-T2.10, GE-T2.11, GE-T2.8, GE-X-abbondandoloMajer, ...)
- Conditional results (formalized or accepted, proved modulo external stubs; not complete): 2 (formalized 2)
- Main and constitutional results proved: GE-D1-admissible accepted; GE-D1-base accepted; GE-D1-flow accepted; GE-D1-law accepted; GE-D1-line accepted; GE-D1-lines accepted; GE-D1-liouville accepted; GE-D1-metric accepted; GE-D1-normal accepted; GE-D1-orbit accepted; GE-D1-projected accepted; GE-D1-region accepted; GE-D1-reverse accepted; GE-D1-sphere accepted; GE-D1-sym accepted; GE-D2-radial accepted; GE-D2-ref accepted; GE-D4-chi accepted; GE-S2-closed formalized, conditional on GE-X-morseIndex (not complete)
- Open doubts: 0 line(s) on 0 node(s)
- Ready queues (check_blueprint.py --ready): statements 0; freeze 0; sketch 0; prove 0
- Leads active (launched, no end recorded): 3 of max_leads 3; allocation: q1213-170556 (approved (cumulative) geometry, jacobi, measures, conclusion): "2) Close the geometry lead; approve conclusion instead (7 nodes ready, e.g. GE-S6-C, GE-S6-O)"
- Digest: 1189 event(s) since the last `digest --mark`, 69 decision item(s)
- Watcher: not running; OPEN PROBLEM (advance): periodic step failed: milestone exited 1; milestone problem: due for 26 node(s) (GE-D1-admissible, GE-D1-angle, GE-D1-a…; map: not running

### Packages (check_blueprint.py --ready packages)

- check_blueprint.py --ready packages exit 1

### Frozen, not yet accepted

| Node | Status | Package | Declaration | Fingerprint | Owner |
| --- | --- | --- | --- | --- | --- |
| GE-C1.2 | statement-frozen | closing | `GrassmannianYangyang.corollary12` | n1:00000000495c6e5f | unassigned |
| GE-D2-cover | statement-frozen | measures | `GrassmannianYangyang.orientationCover` | n1:000000000a7ace4a:0000000044ffb96a | unassigned |
| GE-D2-index | statement-frozen | jacobi | `GrassmannianYangyang.normalIndex` | n1:0000000042ea1da4:000000004f1d4f49 | unassigned |
| GE-L2.1 | sketched | measures | `GrassmannianYangyang.lemma21WeakLimitsClosedGraph` | n1:00000000033cdda3 | unassigned |
| GE-L2.3 | statement-frozen | jacobi | `GrassmannianYangyang.indexCriterion` | n1:00000000c63872fa | unassigned |
| GE-L2.4 | statement-frozen | jacobi | `GrassmannianYangyang.positiveJacobiSolutions` | n1:00000000b433ea2f | unassigned |
| GE-L2.5 | statement-frozen | jacobi | `GrassmannianYangyang.jacobiCotangentTransport` | n1:0000000019fd6da7 | unassigned |
| GE-P3.5 | statement-frozen | density | `GrassmannianYangyang.proposition35` | n1:00000000be9e3482 | unassigned |
| GE-P5.3 | statement-frozen | selection | `GrassmannianYangyang.proposition53` | n1:00000000fa227152 | unassigned |
| GE-S2-closed | formalized (mod ext: GE-X-morseIndex) | jacobi | `GrassmannianYangyang.closedNoConjugate` | n1:00000000d16fca03 | unassigned |
| GE-S2-cont | statement-frozen | measures | `GrassmannianYangyang.weakContinuityMeasures` | n1:0000000033c38e6d | unassigned |
| GE-S2-covector | statement-frozen | jacobi | `GrassmannianYangyang.covectorTransport` | n1:000000000676142e | unassigned |
| GE-S2-disint | statement-frozen | measures | `GrassmannianYangyang.disintegrationAdmissible` | n1:00000000b6bf7458 | unassigned |
| GE-S2-frame | formalized | jacobi | `GrassmannianYangyang.orientedFrameBrackets` | n1:0000000011ed97d5 | unassigned |
| GE-S2-generator | statement-frozen | measures | `GrassmannianYangyang.generatorInvariance` | n1:0000000084125604 | unassigned |
| GE-S2-graph | statement-frozen | measures | `GrassmannianYangyang.admissibleClosedGraph` | n1:0000000041af59d8 | unassigned |
| GE-S2-liouville | statement-frozen | measures | `GrassmannianYangyang.liouvilleMemAdmissible` | n1:0000000059e2c468 | unassigned |
| GE-S2-persist | formalized | jacobi | `GrassmannianYangyang.normalIndexPersistence` | n1:00000000c5eabb9e | unassigned |
| GE-S2-segment | formalized (mod ext: GE-X-morseIndex) | jacobi | `GrassmannianYangyang.conjugateDirection_iff_negativeIndex` | n1:000000006b48771d | unassigned |
| GE-S2-square | formalized | jacobi | `GrassmannianYangyang.normalIndex_eq_of_positive_jacobi` | n1:0000000099b361b2 | unassigned |
| GE-S2-weak | statement-frozen | measures | `GrassmannianYangyang.weakLimitsInvariant` | n1:0000000042f8a0f9 | unassigned |
| GE-S5-move | statement-frozen | selection | `GrassmannianYangyang.orbitPersistence` | n1:000000007575dedd | unassigned |
| GE-S6-C | statement-frozen | conclusion | `GrassmannianYangyang.residualLineEquidistributedOnComplement` | n1:00000000a063a957 | unassigned |
| GE-S6-GB | statement-frozen | conclusion | `GrassmannianYangyang.gaussBonnet` | n1:00000000393dccdc | unassigned |
| GE-S6-Hopf | statement-frozen | conclusion | `GrassmannianYangyang.hopfCurvature` | n1:000000002caa052e | unassigned |
| GE-S6-O | statement-frozen | conclusion | `GrassmannianYangyang.residualLineEquidistributedOnInterior` | n1:00000000c803fc51 | unassigned |
| GE-S6-dense | statement-frozen | conclusion | `GrassmannianYangyang.denseLineLifts` | n1:00000000a5718e1e | unassigned |
| GE-S6-empty | statement-frozen | conclusion | `GrassmannianYangyang.emptyInteriorOfNonnegativeEuler` | n1:00000000cbb814b0 | unassigned |
| GE-S6-flat | statement-frozen | conclusion | `GrassmannianYangyang.existsNonflatMetricInNeighborhood` | n1:00000000b9092cac | unassigned |
| GE-S6-glue | statement-frozen | conclusion | `GrassmannianYangyang.residualOfComplAndInterior` | n1:0000000064f119ea | unassigned |
| GE-S6-lower | statement-frozen | conclusion | `GrassmannianYangyang.existsUniformPeriodLowerBound` | n1:000000007b476250 | unassigned |
| GE-S6-sum | statement-frozen | conclusion | `GrassmannianYangyang.tendstoMarkedPeriodSum` | n1:00000000d68e722c | unassigned |
| GE-T1.1 | statement-frozen | main | `GrassmannianYangyang.theorem11` | n1:000000003c2782d0 | unassigned |
| GE-T1.3 | statement-frozen | main | `GrassmannianYangyang.theorem13` | n1:000000000fe2dab4 | unassigned |
| GE-T1.4 | statement-frozen | main | `GrassmannianYangyang.theorem14` | n1:0000000035db2f95 | unassigned |
| GE-X-liouville | statement-frozen | literature | `GrassmannianYangyang.externalLiouville` | n1:0000000087dae9ec | unassigned |
| GE-X-morseIndex | statement-frozen | literature | `GrassmannianYangyang.morseIndex` | n1:00000000a981ca77 | unassigned |

### Accepted and audited

- accepted (26): GE-D1-admissible, GE-D1-angle, GE-D1-area, GE-D1-base, GE-D1-curve, GE-D1-flow, GE-D1-jacobi, GE-D1-law, GE-D1-line, GE-D1-lines, GE-D1-liouville, GE-D1-metric, GE-D1-normal, GE-D1-orbit, GE-D1-orbitLaw, GE-D1-projected, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D1-sym, GE-D2-map, GE-D2-normalize, GE-D2-radial, GE-D2-ref, GE-D4-chi, GE-S6-average

### Sessions launched and not recorded as ended

From the event log; Orca's own list is `campaign_ops.py sessions`. 'finished': a completion or final_result is recorded for it.

- worker_routine · conclusion · Pilot GE-S6-average pinned API provenance · codex · ctx_75770efb1599 · since 12-13 20:40
- worker_routine · conclusion · Pilot GE-S6-average source indexing · codex · ctx_ee04cd446eaf · since 12-13 20:40
- lead · jacobi · Lead jacobi · - · ctx_ecf3b2e00f26 · since 12-13 21:24 · last claim 12-13 22:37
- lead · measures · Lead measures · antigravity · ctx_842d321192f9 · since 12-13 21:52 · last ready_for_review 12-13 22:37
- coordinator · main · Coordinator (chat) · claude · orca_session_id:780e853f-3455-4584-9749-1917388ad04a · since 12-13 21:54
- lead · conclusion · Lead conclusion · codex · ctx_58bf1285d338 · since 12-13 22:07 · last claim 12-13 22:40
- worker_hard · conclusion · Conclusion Worker Hopf · antigravity · ctx_a761265e06d1 · since 12-13 22:08 · last completion 12-13 22:13 · finished
- worker_routine · conclusion · Conclusion Worker Flatness · antigravity · ctx_acd153d0d9d9 · since 12-13 22:08 · last completion 12-13 22:13 · finished
- worker_routine · measures · measures-proof-cont-weak · antigravity · ctx_fa3892222b58 · since 12-13 22:40
- coordinator_assistant (1, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_ba7eaeba187d
- coordinator_review_assistant (1, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_7c0f5f592da1
- intake (1, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_6b3063b291d6
- math_orchestrator (3, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193
- reviewer (3, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_91f5356f21ee, ctx_92122155f376, ctx_27fdd043f0ee

### Recent status transitions

- 2026-12-13T22:36 GE-S6-O: statement-specified -> statement-frozen
- 2026-12-13T22:37 GE-S6-dense: statement-specified -> statement-frozen
- 2026-12-13T22:37 GE-S6-glue: statement-specified -> statement-frozen
- 2026-12-13T22:38 GE-S6-lower: statement-specified -> statement-frozen
- 2026-12-13T22:38 GE-S6-sum: statement-specified -> statement-frozen
- 2026-12-13T22:38 GE-S6-Hopf: statement-specified -> statement-frozen
- 2026-12-13T22:39 GE-S6-flat: statement-specified -> statement-frozen
- 2026-12-13T22:40 GE-L2.1: statement-frozen -> sketched

### Full builds and axiom checks

None.

### Owner

- No open owner question.
- Owner decision 2026-12-13T22:40: Claude launches now use the new account; the chat coordinator hands over to a successor chat coordinator before the old… ("把claude切换为phoenix1412logos@gmail.com这个账户 / 已经在跑的yli68@nd.edu的claude可能会遇到额度限制 你记得切换它们", Orca Home chat, relayed in msg_750d9b3ccae6)
- Owner decision 2026-12-13T22:40: Coordinator handles lead-unblocking requests (freezes, acceptances, blockers) first, each as one batch with one commit;… ("把1和2转告给coordinator", Orca Home chat, relayed in msg_7143bdf89f82)
- Owner decision 2026-12-13T22:40: Interim request queue: intake keeps '## Queue (coordinator, in order)' at the top of campaign/intake-ledger.md (tier 1 … ("如果是机械性判断这些请求优先级的话 可以写死代码 / intake可以用某个数据结构来处理 / 有没有临时的处理方案？", Orca Home chat, relayed in msg_a28f8b01a499)

### Recorded issues

- Blockers: 6 recorded; latest:
  - 2026-12-13T22:03 lead: GE-S2-frame now has a checked expansion. Its smooth overlap proof needs exactly two missing strict-library ol… (formalization_Yangyang/.lake/logs/jacobi/frame-proof-import-preflight.log)
  - 2026-12-13T22:13 lead: The three frozen index children need exact pinned strict proof imports. The read-only four-target preflight f… (formalization_Yangyang/.lake/logs/jacobi/index-child-import-preflight.log)
  - 2026-12-13T22:37 lead: Five-node scoped Jacobi integration at 307aca5e53b7 fails only config-pins, the already recorded Lake path-de… (campaign/reviews/jacobi-integration.json)
- Skill issues: 13 recorded; latest:
  - 2026-12-13T21:44 coordinator: Leads launched outside campaign_ops (by the previous coordinator, directly through Orca, with hand-recorded '…
  - 2026-12-13T22:05 coordinator: contribute --dispatch <follow-up> is refused when the original launch event has no session field (author_regi… (campaign/reviews/orchestrator-drafts-adoption.md)
  - 2026-12-13T22:18 lead: Report name probing imports both stale TauCeti.Analysis.Calculus.TangentCone.Basic and Mathlib.Analysis.Calcu… (formalization_Yangyang/.lake/logs/conclusion-flat-empty-check-names.log)
- Source requests: 0 recorded

<!-- END GENERATED FACTS -->

## Coordinator notes (hand-written)

- 2026-12-13 ~17:41 EST: handover 2 to a new chat coordinator (owner: Claude account switch). Read
  `campaign/checkpoints/coordinator.md` first: standing owner rules, live sessions, and the pending items in queue order.
- Done this session: geometry package accepted and its lead closed; conclusion lead launched; intake and both assistants
  launched; freezes of GE-S2-frame, GE-X-morseIndex, GE-X-liouville, GE-S6-GB, the jacobi index children and remaining
  four, the 8 measures and 8 conclusion statements; five jacobi proofs formalized; GE-S2-closed and GE-L2.1 sketched;
  orchestrator drafts through 6e6aa0d14 adopted (campaign/reviews/orchestrator-drafts-adoption.md).
- Not yet reviewed: orchestrator revisions 021e731b6..4d9d084b7.
