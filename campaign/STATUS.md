<!-- BEGIN GENERATED FACTS: campaign_ops.py status writes this block; edits inside it are lost -->
## Facts from records

As of event 822 (2026-12-13T21:53:52+00:00), main 77ec1c943a88. Regenerate with `campaign_ops.py status`; durable detail is in the records named here.

- Phase 1: recorded 2026-12-13T21:21 at 4d31009c15c0 (blueprint complete: 236 nodes, 536 inventory items (78 excluded) at 4d31009c15c0); still holds
- Nodes: 236 (statement-specified 201, statement-frozen 16, accepted 19)
- Accepted or audited by kind: definition 18, step 1; source-facing non-definition nodes accepted or audited: 1 of 174 (external stubs excluded)
- Open external obligations (cited results frozen as `by sorry` stubs; results using them are conditional): 21; frozen 0; not yet frozen 21 (GE-S4-Bonahon, GE-S6-GB, GE-T2.10, GE-T2.11, GE-T2.8, ...)
- Main and constitutional results proved: GE-D1-admissible accepted; GE-D1-base accepted; GE-D1-flow accepted; GE-D1-law accepted; GE-D1-line accepted; GE-D1-lines accepted; GE-D1-liouville accepted; GE-D1-metric accepted; GE-D1-normal accepted; GE-D1-orbit accepted; GE-D1-projected accepted; GE-D1-region accepted; GE-D1-reverse accepted; GE-D1-sphere accepted; GE-D1-sym accepted; GE-D2-radial accepted; GE-D2-ref accepted; GE-D4-chi accepted
- Open doubts: 2 line(s) on 2 node(s); on frozen or later nodes: GE-S5-move, GE-T1.4
- Ready queues (check_blueprint.py --ready): statements 0; freeze 79 (GE-C3.2, GE-C6.1, GE-D2-cover, GE-D2-map, GE-D2-mode, ...); sketch 0; prove 0
- Leads active (launched, no end recorded): 3 of max_leads 3; allocation: q1213-165026 (approved (cumulative) geometry, jacobi, measures): "1) Approve measures"
- Digest: 822 event(s) since the last `digest --mark`, 31 decision item(s)
- Watcher: not running; map: not running

### Packages (check_blueprint.py --ready packages)

- 1. geometry: lead-ready yes, to specify 0, inputs frozen 100% of 0, unlocks 197, main; ready GE-D2-map; whole-package ready yes
- 2. measures: lead-ready yes, to specify 0, inputs frozen 92% of 12, unlocks 69, main; ready GE-D2-cover, GE-L2.1, GE-S2-cont (+5); whole-package ready no; deferred inputs GE-X-liouville
- 3. dynamics: lead-ready yes, to specify 0, inputs frozen 40% of 5, unlocks 46, main; ready GE-D2-return; whole-package ready no; deferred inputs GE-D2-cover, GE-X-contrerasOliveira, GE-X-symplecticReturn
- 4. conclusion: lead-ready yes, to specify 0, inputs frozen 72% of 18, unlocks 40, main; ready GE-S6-C, GE-S6-O, GE-S6-dense (+4); whole-package ready no; deferred inputs GE-D2-cover, GE-D5-conformal, GE-S1-generic (+2)
- 5. jacobi: lead-ready yes, to specify 0, inputs frozen 90% of 10, unlocks 37, main; ready GE-L2.3, GE-L2.4, GE-L2.5 (+5); whole-package ready no; deferred inputs GE-X-morseIndex
- 6. fourier: lead-ready yes, to specify 0, inputs frozen 33% of 12, unlocks 35, main; ready GE-D2-mode, GE-D2-wave; whole-package ready no; deferred inputs GE-S2-disint, GE-S2-frame, GE-S2-generator (+5)
- 7. currents: lead-ready yes, to specify 0, inputs frozen 47% of 19, unlocks 31, main; ready GE-D4-current, GE-D4-mass, GE-S4-hyp (+1); whole-package ready no; deferred inputs GE-D2-cover, GE-D5-class, GE-D5-conformal (+7)
- 8. geodesics: lead-ready yes, to specify 0, inputs frozen 58% of 12, unlocks 29, main; ready GE-D5-class, GE-D5-conformal, GE-S5-self; whole-package ready no; deferred inputs GE-D2-return, GE-S4-min, GE-X-greenLine (+2)
- 9. support: lead-ready yes, to specify 0, inputs frozen 48% of 23, unlocks 12, main; ready GE-C3.2, GE-L3.1, GE-S3-cluster (+1); whole-package ready no; deferred inputs GE-D2-cover, GE-D2-mode, GE-L2.2 (+9)
- 10. angular: lead-ready yes, to specify 0, inputs frozen 36% of 14, unlocks 9, main; ready GE-S4-bigon, GE-S4-diff, GE-S4-frame (+2); whole-package ready no; deferred inputs GE-D4-L, GE-D4-intersection, GE-D4-mass (+6)
- 11. cycles: lead-ready no, to specify 0, inputs frozen 0% of 2, unlocks 8, main; whole-package ready no; blocking GE-D2-jet, GE-D2-return
- 12. density: lead-ready yes, to specify 0, inputs frozen 31% of 32, unlocks 8, main; ready GE-P3.5, GE-S3-Gdelta, GE-S3-baire (+2); whole-package ready no; deferred inputs GE-C3.2, GE-D2-KS, GE-D2-cover (+19)
- 13. analytic: lead-ready yes, to specify 0, inputs frozen 26% of 19, unlocks 7, main; ready GE-S3-factor; whole-package ready no; deferred inputs GE-D2-KS, GE-D2-mode, GE-D2-return (+11)
- 14. main: lead-ready yes, to specify 0, inputs frozen 67% of 30, unlocks 7, main; ready GE-S1-curves, GE-S1-disk, GE-S1-even (+6); whole-package ready no; deferred inputs GE-S2-cont, GE-S3-Gdelta, GE-S3-project (+7)
- 15. selection: lead-ready yes, to specify 0, inputs frozen 39% of 33, unlocks 5, main; ready GE-P5.3, GE-S5-distinct, GE-S5-move (+1); whole-package ready no; deferred inputs GE-D2-return, GE-D4-L, GE-D4-curve (+17)
- 16. closing: lead-ready yes, to specify 0, inputs frozen 88% of 8, unlocks 0; ready GE-C1.2, GE-S1-approx, GE-S1-directions (+2); whole-package ready no; deferred inputs GE-S3-baire
- 17. special: lead-ready yes, to specify 0, inputs frozen 67% of 21, unlocks 0; ready GE-C6.1, GE-R6.2, GE-S1-nonpositive (+9); whole-package ready no; deferred inputs GE-D2-mode, GE-L2.2, GE-S2-Fourier (+4)
- external only: literature

### Frozen, not yet accepted

| Node | Status | Package | Declaration | Fingerprint | Owner |
| --- | --- | --- | --- | --- | --- |
| GE-C1.2 | statement-frozen | closing | `GrassmannianYangyang.corollary12` | n1:00000000495c6e5f | unassigned |
| GE-D1-angle | statement-frozen | geometry | `GrassmannianYangyang.angularLaw` | n1:00000000066c93e2:00000000c4986acb | unassigned |
| GE-D1-area | statement-frozen | geometry | `GrassmannianYangyang.area` | n1:000000007acc4aa7:000000006a21289c | unassigned |
| GE-D1-curve | statement-frozen | geometry | `GrassmannianYangyang.IsClosedGeodesic` | n1:00000000ddc699f2:000000007e2bb9c5 | unassigned |
| GE-D1-jacobi | statement-frozen | geometry | `GrassmannianYangyang.HasConjugatePoints` | n1:00000000e50658e8:00000000ee197974 | unassigned |
| GE-D1-orbitLaw | statement-frozen | geometry | `GrassmannianYangyang.orbitProbability` | n1:0000000085784cdb:0000000061f9a6f3 | unassigned |
| GE-D2-index | statement-frozen | jacobi | `GrassmannianYangyang.normalIndex` | n1:0000000042ea1da4:000000004f1d4f49 | unassigned |
| GE-D2-normalize | statement-frozen | geometry | `GrassmannianYangyang.normalizeVector` | n1:0000000062563948:00000000e30daf8f | unassigned |
| GE-P3.5 | statement-frozen | density | `GrassmannianYangyang.proposition35` | n1:00000000be9e3482 | unassigned |
| GE-P5.3 | statement-frozen | selection | `GrassmannianYangyang.proposition53` | n1:00000000fa227152 | unassigned |
| GE-S2-closed | statement-frozen | jacobi | `GrassmannianYangyang.closedNoConjugate` | n1:00000000d16fca03 | unassigned |
| GE-S5-move | statement-frozen | selection | `GrassmannianYangyang.orbitPersistence` | n1:000000007575dedd | unassigned |
| GE-S6-empty | statement-frozen | conclusion | `GrassmannianYangyang.emptyInteriorOfNonnegativeEuler` | n1:00000000cbb814b0 | unassigned |
| GE-T1.1 | statement-frozen | main | `GrassmannianYangyang.theorem11` | n1:000000003c2782d0 | unassigned |
| GE-T1.3 | statement-frozen | main | `GrassmannianYangyang.theorem13` | n1:000000000fe2dab4 | unassigned |
| GE-T1.4 | statement-frozen | main | `GrassmannianYangyang.theorem14` | n1:0000000035db2f95 | unassigned |

### Accepted and audited

- accepted (19): GE-D1-admissible, GE-D1-base, GE-D1-flow, GE-D1-law, GE-D1-line, GE-D1-lines, GE-D1-liouville, GE-D1-metric, GE-D1-normal, GE-D1-orbit, GE-D1-projected, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D1-sym, GE-D2-radial, GE-D2-ref, GE-D4-chi, GE-S6-average

### Sessions launched and not recorded as ended

From the event log; Orca's own list is `campaign_ops.py sessions`. 'finished': a completion or final_result is recorded for it.

- worker_routine · conclusion · Pilot GE-S6-average pinned API provenance · codex · ctx_75770efb1599 · since 12-13 20:40
- worker_routine · conclusion · Pilot GE-S6-average source indexing · codex · ctx_ee04cd446eaf · since 12-13 20:40
- lead · geometry · Lead geometry · - · ctx_aa1c6a9af310 · since 12-13 21:24 · last ready_for_review 12-13 21:52
- lead · jacobi · Lead jacobi · - · ctx_ecf3b2e00f26 · since 12-13 21:24 · last ready_for_review 12-13 21:52
- worker_routine · jacobi · jacobi-persistence-closure-prepare · antigravity · ctx_301437f107f3 · since 12-13 21:45
- worker_hard · geometry · geometry-radial-codomain-api · antigravity · ctx_31f10fc93855 · since 12-13 21:46
- worker_routine · geometry · geometry-oriented-orbit-consumer · codex · ctx_34f0b3dad516 · since 12-13 21:46
- worker_hard · jacobi · jacobi-local-first-integral-prepare · codex · ctx_b81a0c79616f · since 12-13 21:46
- lead · measures · Lead measures · antigravity · ctx_842d321192f9 · since 12-13 21:52
- math_orchestrator (3, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193
- reviewer (11, usually finished without a recorded end; check with `campaign_ops.py sessions`): ctx_3a175dae2004, ctx_84c95408af2d, ctx_f584031e5540, ctx_e8516d19bcfd, ctx_848429e196ad, ctx_9b788ceac6d7, ctx_e9d0dea4e57a, ctx_44b5648dadaf, ctx_822f0ef4ad4f, ctx_3014a426f9a7, ctx_d29a13c8a1ef

### Recent status transitions

- 2026-12-13T21:47 GE-D2-normalize: statement-specified -> statement-frozen
- 2026-12-13T21:48 GE-D1-angle: statement-specified -> statement-frozen
- 2026-12-13T21:48 GE-D1-area: statement-specified -> statement-frozen
- 2026-12-13T21:49 GE-D1-curve: statement-specified -> statement-frozen
- 2026-12-13T21:50 GE-D1-jacobi: statement-specified -> statement-frozen
- 2026-12-13T21:50 GE-D1-orbitLaw: statement-specified -> statement-frozen
- 2026-12-13T21:53 GE-D2-index: statement-specified -> statement-frozen
- 2026-12-13T21:53 GE-D2-normalize: statement-frozen -> formalized

### Full builds and axiom checks

None.

### Owner

- No open owner question.
- Owner decision 2026-12-13T21:40: Owner: leads and workers also use antigravity Gemini Neon, especially when Codex weekly usage is high. lead, worker_har… ("lead和worker也要用agy neon，尤其是当codex的周额度用的比较多的时候", Orca Home chat, 2026-12-13)
- Owner decision 2026-12-13T21:50: Third lead: budgets.max_leads raised from 2 to 3. The relay checked iMac resources at 16:42 EST (73% memory free). The … ("内存和CPU充足的情况下 可以再派多一个lead / 派出第三个", Orca Home chat, 2026-12-13 (relayed in msg_efe424c240bd and msg_ca26a108d33e))
- Owner decision 2026-12-13T21:53: The coordinator moves to an Orca chat session launched with campaign_ops launch --role coordinator --standalone --surfa… ("coordinator要用chat / Patch the skill to allow a chat coordinator, then hand over", Orca Home chat and the campaign's Orca item, 2026-12-13 (relayed in msg_c2be6394c869))

### Recorded issues

- Blockers: 2 recorded; latest:
  - 2026-12-13T20:59 lead: GE-S6-average proof candidate de5ed35fcd28bce1da45bce24220c576ad15b9e1 mechanically passes, but the acceptanc… (/Users/yli68/orca/workspaces/Grassmannian-Equidistribution/pilot-ge-s6-average/formalization_Yangyang/.lake/logs/pilot-ge-s6-average-acceptance-launch.log)
  - 2026-12-13T21:30 lead: Jacobi source nodes are specified. GE-D2-index is blocked by GE-D1-jacobi and GE-S2-frame by GE-D1-angle; bot… (campaign/worker-reports/jacobi-lead-frontier.md)
- Skill issues: 11 recorded; latest:
  - 2026-12-13T21:35 lead: Generated root-level briefs report existing frozen Lean modules and toolchain pins as missing because the bri… (campaign/briefs/geometry-statement-v1-batch1.md)
  - 2026-12-13T21:39 coordinator: skillcommon.send_mail sends to the owner relay without --type. The relay here is an Orca bot (Math Verificati…
  - 2026-12-13T21:44 coordinator: Leads launched outside campaign_ops (by the previous coordinator, directly through Orca, with hand-recorded '…
- Source requests: 0 recorded

<!-- END GENERATED FACTS -->

## Coordinator notes (hand-written)

- 2026-12-13 ~17:05 EST: the terminal coordinator hands over to a chat coordinator (owner decision). Read
  `campaign/checkpoints/coordinator.md` first. It lists live leads, the relay workaround (`--type` for the bot relay), the
  owner decision to keep the two old leads (q1213-164441), and next steps.
- Pilot GE-S6-average accepted. Leads staffed: geometry and jacobi (old, kept); measures (new, Neon high).
- Waiting on: the GE-D2-map statement review; the measures team; adoption of the orchestrator drafts 59d0375b9..704bdfd77.
