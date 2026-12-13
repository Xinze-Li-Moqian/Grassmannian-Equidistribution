<!-- BEGIN GENERATED FACTS: campaign_ops.py status writes this block; edits inside it are lost -->
## Facts from records

As of event 1427 (2026-12-13T23:15:22+00:00), main 551e46abd323. Regenerate with `campaign_ops.py status`; durable detail is in the records named here.

- Phase 1: recorded 2026-12-13T21:21 at 4d31009c15c0 (blueprint complete: 236 nodes, 536 inventory items (78 excluded) at 4d31009c15c0); still holds
- Nodes: 237 (statement-specified 172, statement-frozen 14, sketched 3, formalized 16, accepted 32)
- Accepted or audited by kind: definition 26, step 6; source-facing non-definition nodes accepted or audited: 6 of 175 (external stubs excluded)
- Open external obligations (cited results frozen as `by sorry` stubs; results using them are conditional): 21; frozen 3 (GE-S6-GB, GE-X-liouville, GE-X-morseIndex); not yet frozen 18 (GE-S4-Bonahon, GE-T2.10, GE-T2.11, GE-T2.8, GE-X-abbondandoloMajer, ...)
- Conditional results (formalized or accepted, proved modulo external stubs; not complete): 6 (formalized 4, accepted 2)
- Main and constitutional results proved: GE-D1-admissible accepted; GE-D1-base accepted; GE-D1-flow accepted; GE-D1-law accepted; GE-D1-line accepted; GE-D1-lines accepted; GE-D1-liouville accepted; GE-D1-metric accepted; GE-D1-normal accepted; GE-D1-orbit accepted; GE-D1-projected accepted; GE-D1-region accepted; GE-D1-reverse accepted; GE-D1-sphere accepted; GE-D1-sym accepted; GE-D2-radial accepted; GE-D2-ref accepted; GE-D4-chi accepted; GE-S2-closed accepted, conditional on GE-X-morseIndex (not complete)
- Open doubts: 0 line(s) on 0 node(s)
- Ready queues (check_blueprint.py --ready): statements 0; freeze 58 (GE-C3.2, GE-C6.1, GE-D2-mode, GE-D2-return, GE-D2-wave, ...); sketch 1 (GE-S2-covector); prove 0
- Leads active (launched, no end recorded): 4 of max_leads 4; allocation: q1213-180128 (approved (cumulative) geometry, jacobi, measures, conclusion, dynamics): "Owner decision relayed in msg_d7f313cc92a7: 'launch a fourth lead now ... You choose the package by dependency readines…"
- Digest: 1427 event(s) since the last `digest --mark`, 94 decision item(s)
- Watcher: running (pid 36536); map: running (pid 26510, port 8765, host 127.0.0.1)

### Packages (check_blueprint.py --ready packages)

- 1. measures: lead-ready no, to specify 0, inputs frozen 100% of 12, unlocks 70, main; whole-package ready yes
- 2. dynamics: lead-ready yes, to specify 0, inputs frozen 71% of 7, unlocks 46, main; ready GE-D2-return, GE-S2-period; whole-package ready no; deferred inputs GE-X-contrerasOliveira, GE-X-symplecticReturn
- 3. conclusion: lead-ready yes, to specify 0, inputs frozen 92% of 25, unlocks 40, main; ready GE-S6-hopfIndex; whole-package ready no; deferred inputs GE-D5-conformal, GE-S1-generic
- 4. jacobi: lead-ready yes, to specify 0, inputs frozen 100% of 10, unlocks 38, main; ready GE-S2-covector; whole-package ready yes
- 5. fourier: lead-ready yes, to specify 0, inputs frozen 67% of 12, unlocks 35, main; ready GE-D2-mode, GE-D2-wave; whole-package ready no; deferred inputs GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-swCriterion (+1)
- 6. currents: lead-ready yes, to specify 0, inputs frozen 74% of 19, unlocks 31, main; ready GE-D4-current, GE-D4-mass, GE-S4-hyp (+1); whole-package ready no; deferred inputs GE-D5-class, GE-D5-conformal, GE-L5.1 (+2)
- 7. geodesics: lead-ready yes, to specify 0, inputs frozen 58% of 12, unlocks 29, main; ready GE-D5-class, GE-D5-conformal, GE-S5-self; whole-package ready no; deferred inputs GE-D2-return, GE-S4-min, GE-X-greenLine (+2)
- 8. support: lead-ready yes, to specify 0, inputs frozen 83% of 23, unlocks 12, main; ready GE-C3.2, GE-L3.1, GE-S3-cluster (+2); whole-package ready no; deferred inputs GE-D2-mode, GE-L2.6, GE-L2.7 (+1)
- 9. angular: lead-ready yes, to specify 0, inputs frozen 43% of 14, unlocks 9, main; ready GE-S4-bigon, GE-S4-diff, GE-S4-frame (+2); whole-package ready no; deferred inputs GE-D4-L, GE-D4-intersection, GE-D4-mass (+5)
- 10. cycles: lead-ready no, to specify 0, inputs frozen 0% of 2, unlocks 8, main; whole-package ready no; blocking GE-D2-jet, GE-D2-return
- 11. density: lead-ready yes, to specify 0, inputs frozen 53% of 32, unlocks 8, main; ready GE-P3.5, GE-S3-Gdelta, GE-S3-approx (+4); whole-package ready no; deferred inputs GE-C3.2, GE-D2-KS, GE-D2-jet (+12)
- 12. analytic: lead-ready yes, to specify 0, inputs frozen 42% of 19, unlocks 7, main; ready GE-S3-factor; whole-package ready no; deferred inputs GE-D2-KS, GE-D2-mode, GE-D2-return (+8)
- 13. main: lead-ready yes, to specify 0, inputs frozen 83% of 30, unlocks 7, main; ready GE-S1-curves, GE-S1-disk, GE-S1-even (+6); whole-package ready no; deferred inputs GE-S3-Gdelta, GE-S3-project, GE-S5-distinct (+2)
- 14. selection: lead-ready yes, to specify 0, inputs frozen 44% of 34, unlocks 5, main; ready GE-P5.3, GE-S5-distinct, GE-S5-move (+1); whole-package ready no; deferred inputs GE-D2-return, GE-D4-L, GE-D4-curve (+16)
- 15. closing: lead-ready yes, to specify 0, inputs frozen 88% of 8, unlocks 0; ready GE-C1.2, GE-S1-approx, GE-S1-directions (+2); whole-package ready no; deferred inputs GE-S3-baire
- 16. special: lead-ready yes, to specify 0, inputs frozen 81% of 21, unlocks 0; ready GE-C6.1, GE-R6.2, GE-S1-nonpositive (+9); whole-package ready no; deferred inputs GE-D2-mode, GE-S2-Fourier, GE-S2-low (+1)
- done: geometry
- external only: literature

### Frozen, not yet accepted

| Node | Status | Package | Declaration | Fingerprint | Owner |
| --- | --- | --- | --- | --- | --- |
| GE-C1.2 | statement-frozen | closing | `GrassmannianYangyang.corollary12` | n1:00000000495c6e5f | unassigned |
| GE-D2-index | formalized | jacobi | `GrassmannianYangyang.normalIndex` | n1:0000000042ea1da4:000000004f1d4f49 | unassigned |
| GE-L2.1 | formalized (mod ext: GE-X-liouville) | measures | `GrassmannianYangyang.lemma21WeakLimitsClosedGraph` | n1:00000000033cdda3 | unassigned |
| GE-L2.2 | formalized | measures | `GrassmannianYangyang.orientationDoubleCover` | n1:000000007d61133b | unassigned |
| GE-L2.3 | formalized (mod ext: GE-X-morseIndex) | jacobi | `GrassmannianYangyang.indexCriterion` | n1:00000000c63872fa | unassigned |
| GE-L2.4 | formalized (mod ext: GE-X-morseIndex) | jacobi | `GrassmannianYangyang.positiveJacobiSolutions` | n1:00000000b433ea2f | unassigned |
| GE-L2.5 | sketched | jacobi | `GrassmannianYangyang.jacobiCotangentTransport` | n1:0000000019fd6da7 | unassigned |
| GE-P3.5 | statement-frozen | density | `GrassmannianYangyang.proposition35` | n1:00000000be9e3482 | unassigned |
| GE-P5.3 | statement-frozen | selection | `GrassmannianYangyang.proposition53` | n1:00000000fa227152 | unassigned |
| GE-S2-cont | formalized | measures | `GrassmannianYangyang.weakContinuityMeasures` | n1:0000000033c38e6d | unassigned |
| GE-S2-covector | statement-frozen | jacobi | `GrassmannianYangyang.covectorTransport` | n1:000000000676142e | unassigned |
| GE-S2-disint | formalized | measures | `GrassmannianYangyang.disintegrationAdmissible` | n1:00000000b6bf7458 | unassigned |
| GE-S2-generator | formalized | measures | `GrassmannianYangyang.generatorInvariance` | n1:0000000084125604 | unassigned |
| GE-S2-graph | formalized | measures | `GrassmannianYangyang.admissibleClosedGraph` | n1:0000000041af59d8 | unassigned |
| GE-S2-liouville | formalized (mod ext: GE-X-liouville) | measures | `GrassmannianYangyang.liouvilleMemAdmissible` | n1:0000000059e2c468 | unassigned |
| GE-S2-sheet | formalized | measures | `GrassmannianYangyang.orientationSheetLift` | n1:00000000afdba62f | unassigned |
| GE-S2-weak | formalized | measures | `GrassmannianYangyang.weakLimitsInvariant` | n1:0000000042f8a0f9 | unassigned |
| GE-S5-move | statement-frozen | selection | `GrassmannianYangyang.orbitPersistence` | n1:000000007575dedd | unassigned |
| GE-S6-C | statement-frozen | conclusion | `GrassmannianYangyang.residualLineEquidistributedOnComplement` | n1:00000000a063a957 | unassigned |
| GE-S6-GB | statement-frozen | conclusion | `GrassmannianYangyang.gaussBonnet` | n1:00000000393dccdc | unassigned |
| GE-S6-Hopf | statement-frozen | conclusion | `GrassmannianYangyang.hopfCurvature` | n1:000000002caa052e | unassigned |
| GE-S6-O | sketched | conclusion | `GrassmannianYangyang.residualLineEquidistributedOnInterior` | n1:00000000c803fc51 | unassigned |
| GE-S6-dense | formalized | conclusion | `GrassmannianYangyang.denseLineLifts` | n1:00000000a5718e1e | unassigned |
| GE-S6-empty | sketched | conclusion | `GrassmannianYangyang.emptyInteriorOfNonnegativeEuler` | n1:00000000cbb814b0 | unassigned |
| GE-S6-flat | statement-frozen | conclusion | `GrassmannianYangyang.existsNonflatMetricInNeighborhood` | n1:00000000b9092cac | unassigned |
| GE-S6-glue | formalized | conclusion | `GrassmannianYangyang.residualOfComplAndInterior` | n1:0000000064f119ea | unassigned |
| GE-S6-lower | formalized | conclusion | `GrassmannianYangyang.existsUniformPeriodLowerBound` | n1:000000007b476250 | unassigned |
| GE-S6-sum | formalized | conclusion | `GrassmannianYangyang.tendstoMarkedPeriodSum` | n1:00000000d68e722c | unassigned |
| GE-T1.1 | statement-frozen | main | `GrassmannianYangyang.theorem11` | n1:000000003c2782d0 | unassigned |
| GE-T1.3 | statement-frozen | main | `GrassmannianYangyang.theorem13` | n1:000000000fe2dab4 | unassigned |
| GE-T1.4 | statement-frozen | main | `GrassmannianYangyang.theorem14` | n1:0000000035db2f95 | unassigned |
| GE-X-liouville | statement-frozen | literature | `GrassmannianYangyang.externalLiouville` | n1:0000000087dae9ec | unassigned |
| GE-X-morseIndex | statement-frozen | literature | `GrassmannianYangyang.morseIndex` | n1:00000000a981ca77 | unassigned |

### Accepted and audited

- accepted (32): GE-D1-admissible, GE-D1-angle, GE-D1-area, GE-D1-base, GE-D1-curve, GE-D1-flow, GE-D1-jacobi, GE-D1-law, GE-D1-line, GE-D1-lines, GE-D1-liouville, GE-D1-metric, GE-D1-normal, GE-D1-orbit, GE-D1-orbitLaw, GE-D1-projected, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D1-sym, GE-D2-cover, GE-D2-map, GE-D2-normalize, GE-D2-radial, GE-D2-ref, GE-D4-chi, GE-S2-closed [mod ext: GE-X-morseIndex], GE-S2-frame, GE-S2-persist, GE-S2-segment [mod ext: GE-X-morseIndex], GE-S2-square, GE-S6-average

### Sessions launched and not recorded as ended

From the event log; Orca's own list is `campaign_ops.py sessions`. 'finished': a completion or final_result is recorded for it.

- worker_routine · conclusion · Pilot GE-S6-average pinned API provenance · codex · ctx_75770efb1599 · since 12-13 20:40
- worker_routine · conclusion · Pilot GE-S6-average source indexing · codex · ctx_ee04cd446eaf · since 12-13 20:40
- lead · jacobi · Lead jacobi · - · ctx_ecf3b2e00f26 · since 12-13 21:24 · last claim 12-13 23:08
- lead · measures · Lead measures · antigravity · ctx_842d321192f9 · since 12-13 21:52 · last ready_for_review 12-13 23:00
- coordinator · main · Coordinator (chat) · claude · orca_session_id:780e853f-3455-4584-9749-1917388ad04a · since 12-13 21:54
- lead · conclusion · Lead conclusion · codex · ctx_58bf1285d338 · since 12-13 22:07 · last claim 12-13 23:13
- coordinator · main · Coordinator (chat, phoenix account) · claude · orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb · since 12-13 22:45
- lead · dynamics · Lead dynamics · antigravity · ctx_dad8d2deef0d · since 12-13 23:02 · last claim 12-13 23:12
- worker_hard · dynamics · dynamics-return-ks-jet-prepare · antigravity · ctx_e3b7872dbbc4 · since 12-13 23:04 · last completion 12-13 23:10 · finished
- worker_routine · dynamics · dynamics-lift-homoclinic-prepare · antigravity · ctx_0aab5ab10b7c · since 12-13 23:04 · last completion 12-13 23:07 · finished
- worker_hard · jacobi · jacobi-covector-proof · codex · ctx_2bbd1a3d160b · since 12-13 23:08
- coordinator_assistant (1, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_ba7eaeba187d
- coordinator_review_assistant (1, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_7c0f5f592da1
- intake (1, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_6b3063b291d6
- math_orchestrator (3, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193
- reviewer (2, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_ddebb33b4bd6, ctx_e2f8c2e83136

### Recent status transitions

- 2026-12-13T23:05 GE-L2.2: sketched -> formalized
- 2026-12-13T23:05 GE-S2-liouville: statement-frozen -> sketched
- 2026-12-13T23:06 GE-S2-liouville: sketched -> formalized
- 2026-12-13T23:06 GE-L2.1: sketched -> formalized
- 2026-12-13T23:06 GE-S6-O: statement-frozen -> sketched
- 2026-12-13T23:07 GE-S6-empty: statement-frozen -> sketched
- 2026-12-13T23:07 GE-D2-index: statement-frozen -> formalized
- 2026-12-13T23:07 GE-L2.5: statement-frozen -> sketched

### Full builds and axiom checks

- 20261213T2305Z-96171ad8: submitted, no result fetched yet (remote_verify.py fetch)

### Owner

- No open owner question.
- Owner decision 2026-12-13T23:08: The math_orchestrator writes draft Lean statements for every statement-specified node (drafts only: no status change, n… ("assign it to write draft Lean statements for every node still at statement-specified (about 173), now. Drafts only, not…", msg_373299b4d2e0 (relay))
- Owner decision 2026-12-13T23:10: Release the finished sessions: conclusion prepare workers ctx_a761265e06d1 and ctx_acd153d0d9d9, the coordinator assist… ("Also release these finished sessions, idle 26-42 min: c6573759 and e567553b (conclusion prepare workers, done), dc68929…", msg_95250f3389a7 (relay))
- Owner decision 2026-12-13T23:10: Lead launches always use --keep-open. If Orca closes the dynamics lead (launched without it), relaunch it at once with … ("If Orca closes the dynamics lead, relaunch it at once with --keep-open ... without asking again, and record it. Future …", msg_149edd40de2c (relay))

### Recorded issues

- Blockers: 10 recorded; latest:
  - 2026-12-13T23:02 lead: Bounded integration for four formalized conclusion proofs passes all proof checks. Pending shared config chan… (formalization_Yangyang/.lake/logs/conclusion-four-integration-initial.json)
  - 2026-12-13T23:11 lead: Jacobi index integration of GE-D2-index, GE-L2.3 and GE-L2.4 failed only on the known config-pins path-depend… (campaign/reviews/jacobi-index-integration.json)
  - 2026-12-13T23:11 -: Awaiting coordinator statement_inputs edge additions (starting with GE-S2-period +[GE-D1-flow, GE-D1-metric, … (campaign/checkpoints/lead-dynamics.md)
- Skill issues: 14 recorded; latest:
  - 2026-12-13T22:05 coordinator: contribute --dispatch <follow-up> is refused when the original launch event has no session field (author_regi… (campaign/reviews/orchestrator-drafts-adoption.md)
  - 2026-12-13T22:18 lead: Report name probing imports both stale TauCeti.Analysis.Calculus.TangentCone.Basic and Mathlib.Analysis.Calcu… (formalization_Yangyang/.lake/logs/conclusion-flat-empty-check-names.log)
  - 2026-12-13T22:43 -: GE-S2-graph --lean blocked before probe by 27 unrelated constitutional launch review errors. Direct check_blu…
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
