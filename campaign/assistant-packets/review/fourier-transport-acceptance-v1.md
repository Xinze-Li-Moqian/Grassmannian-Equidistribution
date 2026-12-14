# GE-S2-Fourier transport acceptance

Mechanically ready for conditional acceptance only. Commit 41501f1ed published the report and recorded acceptance conditional on GE-X-blpExpansion and GE-X-blpSmoothProjection. Both external stubs remain outstanding. I authored no target material.

## 1. Receipt

All 11 candidate SHA-256 values match. Strict checking exited 1 because it read two commit prefixes on line 36 as manifest digests. Git confirms 7891e21202a7 links the provider and 22977b93ac36 freezes the statement. The candidate adds only the manifest, whose digest matches line 28.

~~~text
$ shasum -a 256 campaign/reviews/fourier-transport-acceptance-v1.md && git status --short -- campaign/reviews/fourier-transport-acceptance-v1.md blueprint/nodes/GE-S2-Fourier.md
exit 0
21e80a9e49cd93b09063c53453a98b0411c7c74ba239a1f2597dea156ec7d33b  campaign/reviews/fourier-transport-acceptance-v1.md
 M blueprint/nodes/GE-S2-Fourier.md
?? campaign/reviews/fourier-transport-acceptance-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/fourier-transport-acceptance-v1.md --strict
exit 1
ok        line 19: blueprint/nodes/GE-S2-Fourier.md 0d9700f695ce9191c4b4411b6221112fb9d100a51ef62f3d78c8f7250b82bb67
ok        line 20: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean 39a27804ffa403976b8b16891e4676de3e7e72809e7475020af889607a7d5378
ok        line 21: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean bfdbd645384b3785d54afde2c6e75555a1c260628690e068b154fc1d19e1093c
ok        line 22: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean 9a7f95ac50e1301e81d1939aa6615cb5a5fd8692eb6fe11527b660ebb1fe5c39
ok        line 23: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean 53eb9f8d8b42debd046d92a4a5fb61b320c4632325fd61b9eac613a26d1329d6
ok        line 24: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean 135d735f7d50cdc471ecd98afa61ab5aaef0d07fcdf7e3d709a36b299a026bdb
ok        line 25: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean b0f6b6290d485a97c4bcf1dba4fb85f156bcadb452173e4d227ad7dd5ce156c3
ok        line 26: overleaf/sections/02-preliminaries.tex b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376
ok        line 27: paper/sections/02-preliminaries.tex d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99
ok        line 28: campaign/reviews/fourier-transport-integration.json d46e0df9742d80af529f4171e5ce592814fbad2ae27f5745dea5abd414711fea
ok        line 29: campaign/reviews/fourier-rules-statement-v1.md 8970719c90823835babe8c99cbf9cc3082a24fc62d67e9444c5372594b8bdffc
MISMATCH  line 36: campaign/reviews/fourier-transport-integration.json 7891e21202a7 (d46e0df9742d80af529f4171e5ce592814fbad2ae27f5745dea5abd414711fea)
MISMATCH  line 36: campaign/reviews/fourier-transport-integration.json 22977b93ac36 (d46e0df9742d80af529f4171e5ce592814fbad2ae27f5745dea5abd414711fea)
check-receipt: 13 hash claims, 2 mismatches, 0 unchecked
~~~

~~~text
$ sed -n '36p' campaign/reviews/fourier-transport-acceptance-v1.md && git show -s --format='%H %s' 7891e21202a7 22977b93ac36 && git show --stat --oneline 78b261e611847be8135f451eaf169333168e5dc8 && git show 78b261e611847be8135f451eaf169333168e5dc8:campaign/reviews/fourier-transport-integration.json | shasum -a 256 && git diff --exit-code 7891e21202a7 78b261e611847be8135f451eaf169333168e5dc8 -- blueprint/nodes/GE-S2-Fourier.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean
exit 0
- `campaign/reviews/fourier-transport-integration.json` (commit `7891e21202a7…`, verdict PASS). Its `node-gates` log line reads: `OK   GE-S2-Fourier: proved, conditional on external stub(s) GE-X-blpExpansion, GE-X-blpSmoothProjection (...)`, plus `WARN GE-S2-Fourier: reviewer confirms intended Lean meaning of divByZero`. Its `freeze-to-current` check reports freeze commit `22977b93ac36…` and frozen-module changes limited to "imports its provider" and "body links the provider". Candidate 78b261e6 adds only the manifest itself, so the Lean and node bytes are those of 7891e212.
7891e21202a79609c2eeaa632de6f0ed9ac43924 a139: GE-S2-Fourier proof_inputs += GE-D1-liouville (cross-package, audited); link Provider.transportModes; sketched, formalized (conditional on GE-X-blpExpansion, GE-X-blpSmoothProjection)
22977b93ac366056e34e6920b8478552d4cc71cf Freeze GE-S2-Fourier after its independent statement review (ctx_250e214686f5, campaign/reviews/fourier-rules-statement-v1.md)
78b261e61 Lead 7: add GE-S2-Fourier passing integration manifest
 .../reviews/fourier-transport-integration.json     | 402 +++++++++++++++++++++
 1 file changed, 402 insertions(+)
d46e0df9742d80af529f4171e5ce592814fbad2ae27f5745dea5abd414711fea  -
~~~

## 2. Candidate comparison

During intake the report was untracked. Its published digest matches the handoff. Only the verdict and acceptance status changed in the node. All cited modules and other candidate inputs are unchanged.

~~~text
$ git rev-parse HEAD && git diff --stat 78b261e611847be8135f451eaf169333168e5dc8 HEAD -- blueprint/nodes/GE-S2-Fourier.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/reviews/fourier-transport-integration.json campaign/reviews/fourier-rules-statement-v1.md && git diff -U0 78b261e611847be8135f451eaf169333168e5dc8 -- blueprint/nodes/GE-S2-Fourier.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/reviews/fourier-transport-integration.json campaign/reviews/fourier-rules-statement-v1.md && git diff --exit-code 78b261e611847be8135f451eaf169333168e5dc8 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/reviews/fourier-transport-integration.json campaign/reviews/fourier-rules-statement-v1.md
exit 0
b793e1f7728134f08f32a0fc13ef185f0f81b1ec
diff --git a/blueprint/nodes/GE-S2-Fourier.md b/blueprint/nodes/GE-S2-Fourier.md
index 31b419cd9..ba66064a3 100644
--- a/blueprint/nodes/GE-S2-Fourier.md
+++ b/blueprint/nodes/GE-S2-Fourier.md
@@ -4 +4 @@ kind: step
-status: formalized
+status: accepted
@@ -81,0 +82 @@ The displayed projection identity is the general interface. The positive-mode Sz
+- 2026-12-14 | reviewer: ctx_274e41bae513 | scope: acceptance | verdict: pass | campaign/reviews/fourier-transport-acceptance-v1.md
~~~

~~~text
$ git show 41501f1ed:campaign/reviews/fourier-transport-acceptance-v1.md | shasum -a 256 && git diff --stat 78b261e611847be8135f451eaf169333168e5dc8 HEAD -- blueprint/nodes/GE-S2-Fourier.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/reviews/fourier-transport-integration.json campaign/reviews/fourier-rules-statement-v1.md && git diff -U0 78b261e611847be8135f451eaf169333168e5dc8 41501f1ed -- blueprint/nodes/GE-S2-Fourier.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/reviews/fourier-transport-integration.json campaign/reviews/fourier-rules-statement-v1.md && git diff --exit-code 41501f1ed -- blueprint/nodes/GE-S2-Fourier.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/reviews/fourier-transport-integration.json campaign/reviews/fourier-rules-statement-v1.md campaign/reviews/fourier-transport-acceptance-v1.md
exit 0
21e80a9e49cd93b09063c53453a98b0411c7c74ba239a1f2597dea156ec7d33b  -
 blueprint/nodes/GE-S2-Fourier.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
diff --git a/blueprint/nodes/GE-S2-Fourier.md b/blueprint/nodes/GE-S2-Fourier.md
index 31b419cd9..ba66064a3 100644
--- a/blueprint/nodes/GE-S2-Fourier.md
+++ b/blueprint/nodes/GE-S2-Fourier.md
@@ -4 +4 @@ kind: step
-status: formalized
+status: accepted
@@ -81,0 +82 @@ The displayed projection identity is the general interface. The positive-mode Sz
+- 2026-12-14 | reviewer: ctx_274e41bae513 | scope: acceptance | verdict: pass | campaign/reviews/fourier-transport-acceptance-v1.md
~~~

## 3. Review log

Exactly one acceptance PASS names the reviewer dispatch and report after the statement entry.

~~~text
$ sed -n '/^## Review log/,$p' blueprint/nodes/GE-S2-Fourier.md
exit 0
## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
- 2026-12-14 | reviewer: ctx_274e41bae513 | scope: acceptance | verdict: pass | campaign/reviews/fourier-transport-acceptance-v1.md
~~~

## 4. Independence and conditions

Launch 4624 identifies Claude. Recorded node contributions including 1421, 2217 and 2497 are from Codex. No target authorship appears for the reviewer. The manifest lists exactly the two reported conditions.

~~~text
$ head -12 campaign/reviews/fourier-transport-acceptance-v1.md && grep -n independence_scope formalization.json && git show 78b261e611847be8135f451eaf169333168e5dc8:campaign/reviews/fourier-transport-integration.json | grep -A5 'conditional_on' | head -6
exit 0
# Acceptance review: fourier / GE-S2-Fourier (transport modes)

- Reviewer: Dispatch `ctx_274e41bae513`, Task `task_cbe6954805c8`, Orca session `orca_session_id:f5aadd91-efb8-437c-94ff-2269d082b167` (terminal env `structworker_2571ad94-f516-433e-8cd5-736413c57cc2`); claude / claude-opus-5-5 / medium; role reviewer, stage acceptance. I authored nothing in the fourier package, its inputs or its stubs.
- Assigning lead: Lead 7 (review Run `run:run_725f39f66e37`); paper coordinator Run `run:run_cef001381d97`.
- Date: 2026-12-14
- Candidate: `78b261e611847be8135f451eaf169333168e5dc8` (branch formalize-thm11). Working tree shows no diff against the candidate for `blueprint/nodes/GE-S2-Fourier.md` or `formalization_Yangyang/GrassmannianYangyang/` (`git diff --quiet` exit 0).

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S2-Fourier | **PASS, conditional on external stubs GE-X-blpExpansion and GE-X-blpSmoothProjection only** (not complete; not auditable while either stub remains) |
95:      "independence_scope": "node",
 "conditional_on": {
  "GE-S2-Fourier": [
   "GE-X-blpExpansion",
   "GE-X-blpSmoothProjection"
  ]
 },
~~~

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="fourier" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e.get("dispatch"),e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
10 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
43 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md []
800 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md []
1053 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-D2-mode.md []
1421 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Fourier.lean ['GE-L2.6', 'GE-L2.7', 'GE-L2.9', 'GE-S2-Fourier', 'GE-S2-Szego', 'GE-S2-WF-X', 'GE-S2-WF-local', 'GE-S2-WF-map', 'GE-S2-abel', 'GE-S2-gap', 'GE-S2-low']
1474 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Fourier.lean ['GE-D2-mode', 'GE-D2-wave']
1883 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean ['GE-D2-mode']
2009 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticWaveFront.lean ['GE-D2-wave']
2051 lifecycle reviewer ctx_a87d63136a35 antigravity  ['GE-D2-mode', 'GE-D2-wave']
2217 contribution math_orchestrator ctx_e7ae844b6193 codex campaign/reuse-map.md ['GE-D2-mode', 'GE-D2-wave', 'GE-L2.6', 'GE-L2.7', 'GE-L2.9', 'GE-S2-Fourier', 'GE-S2-Szego', 'GE-S2-WF-X', 'GE-S2-WF-local', 'GE-S2-WF-map', 'GE-S2-abel', 'GE-S2-gap', 'GE-S2-low']
2385 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveModes.lean ['GE-L2.6', 'GE-S2-Szego', 'GE-S2-abel', 'GE-S2-low']
2429 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Characteristic.lean ['GE-S2-WF-X', 'GE-S2-WF-local', 'GE-S2-WF-map']
2469 lifecycle reviewer ctx_5dd555bf6c72 antigravity  ['GE-L2.6', 'GE-S2-Szego', 'GE-S2-abel', 'GE-S2-low']
2497 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRules.lean ['GE-L2.9', 'GE-L2.7', 'GE-S2-Fourier', 'GE-S2-gap']
2531 lifecycle reviewer ctx_40dcd2d61c14 antigravity  ['GE-S2-WF-X', 'GE-S2-WF-local', 'GE-S2-WF-map']
3029 lifecycle reviewer ctx_250e214686f5 antigravity  ['GE-L2.9', 'GE-L2.7', 'GE-S2-Fourier', 'GE-S2-gap']
4303 lifecycle lead ctx_b954643b78ba antigravity  []
4322 lifecycle lead ctx_c7d0b222b5f9 antigravity  []
4417 lifecycle reviewer ctx_130eb58ebffe claude  ['GE-D2-mode']
4515 lifecycle reviewer ctx_fe6e621ee994 claude  ['GE-S2-WF-local']
4624 lifecycle reviewer ctx_274e41bae513 claude  ['GE-S2-Fourier']
~~~

~~~text
$ python3 -c 'import json
events=[json.loads(l) for l in open('"'"'campaign/events.jsonl'"'"')]
workers={e.get('"'"'dispatch'"'"') for e in events if e.get('"'"'package'"'"')=='"'"'fourier'"'"' and e.get('"'"'role'"'"','"'"''"'"').startswith('"'"'worker'"'"') and e.get('"'"'agent'"'"')!='"'"'codex'"'"'}
for i,e in enumerate(events,1):
 if e.get('"'"'dispatch'"'"') in workers or e.get('"'"'dispatch'"'"')=='"'"'ctx_274e41bae513'"'"':print(i,e.get('"'"'agent'"'"'),e.get('"'"'dispatch'"'"'),e['"'"'at'"'"'],e['"'"'summary'"'"'][:130])'
exit 0
4624 claude ctx_274e41bae513 2026-12-14T05:45:49+00:00 launched Lead 7: fourier GE-S2-Fourier acceptance
4642 None ctx_274e41bae513 2026-12-14T05:50:09+00:00 GE-S2-Fourier acceptance PASS, conditional on external stubs GE-X-blpExpansion and GE-X-blpSmoothProjection only; candidate 78b261
4644 None ctx_274e41bae513 2026-12-14T05:50:42+00:00 accepted: campaign/reviews/fourier-transport-acceptance-v1.md
~~~

## 5. Blueprint and names

The transition warning cleared after publication. Both probes exited 0. The reviewer addresses divByZero in F2. The name check exited 1 with 12 of 15 resolved. Line 37 identifies the working directory formalization_Yangyang. Line 62 quotes tactic syntax native_decide, registered as nativeDecide in Init/Tactics.lean. Line 95 names the manifest key not_covered. These three flags are nonblocking.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-Fourier
exit 0
WARN GE-S2-Fourier: status accepted was set outside --set-status (last logged formalized); the history misses this transition
# GE-S2-Fourier: GrassmannianYangyang.transportModes  [statement checked]
Statement inputs (recorded status): GE-D2-mode accepted, GE-D1-flow audited, GE-D1-metric audited, GE-D1-sphere audited
Conditional: conditional on external stub(s) GE-X-blpExpansion, GE-X-blpSmoothProjection (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-Fourier
exit 0
# GE-S2-Fourier: GrassmannianYangyang.transportModes  [statement checked]
Statement inputs (recorded status): GE-D2-mode accepted, GE-D1-flow audited, GE-D1-metric audited, GE-D1-sphere audited
Conditional: conditional on external stub(s) GE-X-blpExpansion, GE-X-blpSmoothProjection (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/fourier-transport-acceptance-v1.md
exit 1
FAIL ../campaign/reviews/fourier-transport-acceptance-v1.md: 3 of 15 name(s) unresolved: formalization_Yangyang (line 37); native_decide (line 62); not_covered (line 95)
FAIL check-names: 1 file(s), 15 distinct name(s), 11 found in sources, 1 by Lean probe, 3 unresolved
~~~

~~~text
$ sed -n '37p;55,57p;62p;95p' campaign/reviews/fourier-transport-acceptance-v1.md && test -d formalization_Yangyang && grep -n 'not_covered' campaign/reviews/fourier-transport-integration.json && cd formalization_Yangyang && rg -n 'native_decide' "$(lean --print-prefix)/src/lean/Init/Tactics.lean" | head -5
exit 0
- I reran `check_blueprint.py --root ../blueprint --review GE-S2-Fourier` (from `formalization_Yangyang`, exit 0): `[statement checked]`, with the elaborated statement printed and `divByZero: x / 0 = 0` listed for confirmation.
### F2. divByZero warning: intended, PASS

The only division is `/(2 : ℂ)` in the definition of η (the `--review` print shows the literal `(2 : ℂ)`). The divisor is a nonzero constant, so the `x / 0 = 0` convention never fires, and the Lean meaning equals the mathematical η±=(X∓iH)/2.
- The provider imports exactly these frozen stubs plus `Frozen/Paper/OrientedFrameBrackets` (GE-S2-frame, audited and proved) and library modules. `grep` of the provider finds no `sorry`, `admit`, `axiom` or `native_decide`. The checker's `proved, conditional on external stub(s) GE-X-blpExpansion, GE-X-blpSmoothProjection` names exactly this pair.
- Package nodes other than GE-S2-Fourier were not reviewed; they are listed under `not_covered` in the manifest.
7: "not_covered": [
1438:  The instance is only evaluated once. The `native_decide` tactic is a synonym for `decide +native`. -/
1520:`native_decide` is a synonym for `decide +native`.
1531:example : (List.range 1000).length = 1000 := by native_decide
1534:syntax (name := nativeDecide) "native_decide" optConfig : tactic
~~~
