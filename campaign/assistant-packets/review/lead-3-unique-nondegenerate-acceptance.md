# GE-L5.2 acceptance audit

Mechanically ready for conditional acceptance on GE-X-symplecticReturn alone. I authored no target material.

## 1. Receipt

The intake digest matches. All five claims passed, including the source PDF.

~~~text
$ shasum -a 256 campaign/reviews/lead-3-unique-nondegenerate-acceptance.md && git status --short -- campaign/reviews/lead-3-unique-nondegenerate-acceptance.md blueprint/nodes/GE-L5.2.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean campaign/reviews/lead-3-unique-nondegenerate-integration.json formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueNondegenerate.lean paper/main.pdf
exit 0
0c42b3c7967c98ab97e214443481b0018848d2b202478368bffc22692bb476ba  campaign/reviews/lead-3-unique-nondegenerate-acceptance.md
 M blueprint/nodes/GE-L5.2.md
?? campaign/reviews/lead-3-unique-nondegenerate-acceptance.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/lead-3-unique-nondegenerate-acceptance.md --strict
exit 0
ok        line 21: campaign/reviews/lead-3-unique-nondegenerate-integration.json fb448aeefb1347bad9a6c73dc87c1e56f56e4792c4386725ea36b0c0033fcbf4
ok        line 22: blueprint/nodes/GE-L5.2.md 1e5ffacead007442229c9963795a4a070ed44be943a29176a6d89d6aa48f293a
ok        line 23: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean 633c76319daae86d37b53638e3ec1471e361f9fdfb309d12761a6b66cec42734
ok        line 24: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueNondegenerate.lean 884fb2d9c9eccebb19c444de79b81c0089e0ae0af1320f09423946bdb561273f
ok        line 28: paper/main.pdf f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4
check-receipt: 5 hash claims, 0 mismatches, 0 unchecked
~~~

## 2. Candidate comparison

The manifest confirms the sole condition and matching fingerprints. The node, frozen module, provider and PDF match the integration revision. Only the verdict line changed after the candidate.

~~~text
$ git show 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d:campaign/reviews/lead-3-unique-nondegenerate-integration.json | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d["commit"],d["verdict"],d["conditional_on"]);print([x for x in d["checks"] if x["id"]=="fingerprints" or x["status"]!="PASS"])'
exit 0
09a72ffae5c73c4b9518fc872a16b04a82c4d915 PASS {'GE-L5.2': ['GE-X-symplecticReturn']}
[{'id': 'integration-baseline', 'status': 'SKIP', 'summary': 'no separately pinned library', 'findings': [], 'notes': [], 'details': {}}, {'id': 'fingerprints', 'status': 'PASS', 'summary': 'live fingerprints equal the recorded ones', 'findings': [], 'notes': [], 'details': {'GE-L5.2': {'recorded': 'n1:0000000042aea8c4', 'live': 'n1:0000000042aea8c4'}}}, {'id': 'consumer-uses', 'status': 'SKIP', 'summary': 'no definition and no declared consumer use among the checked nodes', 'findings': [], 'notes': [], 'details': {}}]
~~~

~~~text
$ git diff --stat 09a72ffae5c73c4b9518fc872a16b04a82c4d915 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d -- blueprint/nodes/GE-L5.2.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueNondegenerate.lean paper/main.pdf && git log -2 --oneline -- blueprint/nodes/GE-L5.2.md && head -4 blueprint/nodes/GE-L5.2.md
exit 0
09a72ffae geodesics: link GE-L5.2 to Provider.uniqueNondegenerate (formalized)
bfc2bce16 GE-L5.2: statement-frozen -> sketched (7d5e9e51f)
---
id: GE-L5.2
kind: lemma
status: formalized
~~~

~~~text
$ git rev-parse HEAD && git diff --stat 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d HEAD -- blueprint/nodes/GE-L5.2.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean campaign/reviews/lead-3-unique-nondegenerate-integration.json formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueNondegenerate.lean paper/main.pdf && git diff -U0 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d -- blueprint/nodes/GE-L5.2.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean campaign/reviews/lead-3-unique-nondegenerate-integration.json formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueNondegenerate.lean paper/main.pdf && git diff --exit-code 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean campaign/reviews/lead-3-unique-nondegenerate-integration.json formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueNondegenerate.lean paper/main.pdf
exit 0
7d03d614a09b486a495abfb2c76ab1dee11563ed
diff --git a/blueprint/nodes/GE-L5.2.md b/blueprint/nodes/GE-L5.2.md
index 45c9da137..94a2851c4 100644
--- a/blueprint/nodes/GE-L5.2.md
+++ b/blueprint/nodes/GE-L5.2.md
@@ -64,0 +65 @@ The provider `GrassmannianYangyang.Provider.uniqueNondegenerate` adapts the oute
+- 2026-12-14 | reviewer: ctx_6c56a84d0760 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-unique-nondegenerate-acceptance.md
~~~

## 3. Review log

One acceptance PASS matches the report and dispatch. Publication was pending at inspection.

~~~text
$ sed -n '/^## Review log/,$p' blueprint/nodes/GE-L5.2.md
exit 0
## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
- 2026-12-14 | reviewer: ctx_3878c0a90f0d | scope: expansion | verdict: pass | campaign/reviews/geodesics-periodic-expansion-v1.md
- 2026-12-14 | reviewer: ctx_6c56a84d0760 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-unique-nondegenerate-acceptance.md
~~~

## 4. Independence

Events 6028 and 6054 identify the Antigravity reviewer. No target contribution by the reviewer appears.

~~~text
$ head -8 campaign/reviews/lead-3-unique-nondegenerate-acceptance.md && grep -n independence_scope formalization.json && git show -s --format='%h %s' 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d
exit 0
# Acceptance Review: GE-L5.2 (geodesics, v1)

## Provenance and Independence

- **Reviewer:** Antigravity / Gemini 4 Neon (Medium) / effort default; role reviewer, stage acceptance
- **Session / Task / Dispatch / Terminal:** orca_session_id:944b39ca-b468-456d-bd97-94784a5f690d / task_030be6979e3f / ctx_6c56a84d0760 / structworker_54c65caf-787e-444c-8aa0-4cee26a18f59
- **Source lead reference:** task_80c9e7134526 / ctx_f4d29d705b5e (Lead 3, run:run_6736d41a99ff)
- **Date:** 2026-12-14
95:      "independence_scope": "node",
4cad56eb5 Publish GE-L5.2 scoped integration manifest
~~~

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if "GE-L5.2" in l and e.get("package")=="geodesics":print(i,e.get("dispatch"),e.get("agent"),e["kind"],e["summary"][:100])' && git log -3 --format="%h %s" -- blueprint/nodes/GE-L5.2.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean
exit 0
1483 ctx_e7ae844b6193 codex contribution Lean statement drafts
2138 None None queue_add Approve interface metadata for GE-S5-exist, GE-L5.1, GE-L5.2, GE-S5-axis
2139 None None decision Approved the Statement lead's metadata exactly as proposed in msg_d458b4ab964a for GE-S5-exist (clas
2215 ctx_e7ae844b6193 codex contribution Map original library reuse for geodesics at d727fcafbc
2243 ctx_8faa6c2760cb codex contribution freeze candidates
2287 ctx_859bf9102eea antigravity lifecycle launched geodesics-four-statement-v1
2345 ctx_859bf9102eea None final_result Independent statement review of GE-S5-exist (PASS), GE-L5.1 (PASS), GE-L5.2 (PASS), GE-S5-axis (PASS
2402 None None decision Published the statement review campaign/reviews/geodesics-four-statement-v1.md (ctx_859bf9102eea, PA
2418 None None decision Froze GE-L5.2 (fingerprint n1:0000000042aea8c4) after its independent statement review (ctx_859bf910
2433 None None queue_add Drop GE-D4-chi / Euler assumption from GE-S5-prime and GE-S5-iterate to match GE-L5.2
2752 None None decision Approved (a17) dropping the hypothesis surfaceEuler B M < 0, the SurfaceEuler import and GE-D4-chi f
3133 ctx_6657efe7d85c antigravity lifecycle launched geodesics-prime-statement-v3
5312 None None decision Non-degeneracy follows the paper: GE-L5.2 proof_inputs [GE-S5-match, GE-S5-periodic]; GE-S5-prime, G
5537 ctx_3878c0a90f0d antigravity lifecycle launched geodesics-periodic-expansion-v1
5562 ctx_3878c0a90f0d None final_result Expansion review geodesics-periodic-expansion-v1: GE-S5-periodic PASS, GE-L5.2 PASS (report sha256 2
5579 None None decision Published the expansion review campaign/reviews/geodesics-periodic-expansion-v1.md (ctx_3878c0a90f0d
5933 ctx_f4d29d705b5e None ready_for_review Lead 3 GE-L5.2 sketch compiles with both registered frozen dependencies. Canonical sketch check requ
5934 None None queue_add Lead 3: promote GE-L5.2 to sketched after canonical sketch gate (7d5e9e51f; awaits GE-S5-periodic li
6005 ctx_f4d29d705b5e None ready_for_review Lead 3 GE-L5.2 provider passes the normal rebuild with GE-S5-periodic linked and accepted. Request c
6006 None None queue_add Lead 3: link GE-L5.2 to Provider.uniqueNondegenerate g hg and promote to formalized cond. GE-X-sympl
6018 ctx_f4d29d705b5e None ready_for_review Lead 3 requests unchanged publication of the normal-build GE-L5.2 integration manifest for condition
6022 None None queue_add Lead 3: publish lead-3-unique-nondegenerate-integration.json unchanged as campaign/reviews/lead-3-un
6028 ctx_6c56a84d0760 antigravity lifecycle launched Lead 3: GE-L5.2 acceptance
6054 ctx_6c56a84d0760 None final_result GE-L5.2 v1 acceptance PASS (conditional on GE-X-symplecticReturn) at candidate 4cad56eb5c1eb0e321b1e
6056 ctx_f4d29d705b5e None ready_for_review Lead 3 requests publication and promotion of the independent GE-L5.2 acceptance PASS, conditional on
6058 None None queue_add Lead 3: publish lead-3-unique-nondegenerate-acceptance.md (sha256 0c42b3c7967c, check-receipt 5/5 ok
09a72ffae geodesics: link GE-L5.2 to Provider.uniqueNondegenerate (formalized)
bfc2bce16 GE-L5.2: statement-frozen -> sketched (7d5e9e51f)
7d5e9e51f Lead 3: sketch GE-L5.2 from matching and marked nondegeneracy
~~~

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="geodesics" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e.get("dispatch"),e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
11 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
44 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md []
801 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md []
915 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S4-Bonahon.md []
989 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S5-prime.md []
1014 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S5-prime.md []
1060 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S5-prime.md []
1483 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Geodesics.lean ['GE-D5-class', 'GE-D5-conformal', 'GE-L5.1', 'GE-L5.2', 'GE-S5-Fermi', 'GE-S5-axis', 'GE-S5-displacement', 'GE-S5-exist', 'GE-S5-iterate', 'GE-S5-match', 'GE-S5-periodic', 'GE-S5-prime', 'GE-S5-self', 'GE-S5-shrink']
1853 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalFamily.lean ['GE-D5-conformal']
1972 lifecycle reviewer ctx_f8ea137ea341 antigravity  ['GE-D5-conformal', 'GE-S1-generic']
2016 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Represents.lean ['GE-D5-class']
2150 lifecycle reviewer ctx_5a844ccc4a16 antigravity  ['GE-D5-class', 'GE-X-morseTracking']
2183 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IterateHyperbolic.lean ['GE-S5-iterate', 'GE-S5-prime']
2215 contribution math_orchestrator ctx_e7ae844b6193 codex campaign/reuse-map.md ['GE-D5-class', 'GE-D5-conformal', 'GE-L5.1', 'GE-L5.2', 'GE-S5-Fermi', 'GE-S5-axis', 'GE-S5-displacement', 'GE-S5-exist', 'GE-S5-iterate', 'GE-S5-match', 'GE-S5-periodic', 'GE-S5-prime', 'GE-S5-self', 'GE-S5-shrink']
2243 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClassMinimizer.lean ['GE-S5-exist', 'GE-L5.1', 'GE-L5.2', 'GE-S5-axis']
2277 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MatchClass.lean ['GE-S5-match', 'GE-S5-shrink', 'GE-S5-displacement']
2287 lifecycle reviewer ctx_859bf9102eea antigravity  ['GE-S5-exist', 'GE-L5.1', 'GE-L5.2', 'GE-S5-axis']
2380 lifecycle reviewer ctx_a222261f9c01 antigravity  ['GE-S5-match', 'GE-S5-shrink', 'GE-S5-displacement', 'GE-S5-iterate', 'GE-S5-prime']
3034 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean ['GE-S5-prime', 'GE-S5-iterate']
3041 lifecycle reviewer ctx_43b2811bf0ac antigravity  ['GE-S5-prime', 'GE-S5-iterate']
3046 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelfPairs.lean ['GE-S5-self']
3130 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean ['GE-S5-prime']
3133 lifecycle reviewer ctx_6657efe7d85c antigravity  ['GE-S5-prime']
4302 lifecycle lead ctx_ec6c245163d9 codex  []
4305 lifecycle worker_hard ctx_810214783b06 codex  []
4307 lifecycle worker_routine ctx_d8d7b24a5214 codex  []
4321 lifecycle lead ctx_e7f43c5d0ffd codex  []
4444 lifecycle reviewer ctx_e2b6a01c8108 antigravity  ['GE-S5-axis']
4548 lifecycle reviewer ctx_56412fd557a3 antigravity  ['GE-S5-axis']
4575 lifecycle reviewer ctx_50ef878602fe antigravity  ['GE-S5-displacement']
4615 lifecycle reviewer ctx_3db148c2cfd3 antigravity  ['GE-S5-displacement']
4771 lifecycle reviewer ctx_bc42a19d58d0 claude  ['GE-L5.1']
4792 lifecycle reviewer ctx_629253493e38 antigravity  ['GE-S5-exist']
4801 lifecycle reviewer ctx_3ded7c8c30ee antigravity  ['GE-S5-prime']
4805 lifecycle reviewer ctx_ef8b9a00f17e antigravity  ['GE-S5-shrink']
4808 lifecycle reviewer ctx_feac5ae5d578 claude  ['GE-S5-exist']
4856 lifecycle reviewer ctx_4ffc05e95680 antigravity  ['GE-S5-self', 'GE-S5-Fermi', 'GE-S5-smoothReturn']
4868 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean ['GE-S5-Fermi']
4869 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturn.lean ['GE-S5-smoothReturn']
4927 lifecycle reviewer ctx_4a74ea797a5c antigravity  ['GE-S5-smoothReturn']
4936 lifecycle reviewer ctx_d4c3e8042234 antigravity  ['GE-S5-self']
4950 lifecycle reviewer ctx_171a634cbfbf antigravity  ['GE-S5-Fermi']
5030 lifecycle reviewer ctx_c87c152a1345 claude  ['GE-S5-exist']
5083 lifecycle reviewer ctx_88acbf491bf5 claude  ['GE-S5-self']
5126 lifecycle reviewer ctx_da1930f88465 antigravity  ['GE-S5-match']
5132 lifecycle reviewer ctx_b8150a94c1c1 antigravity  ['GE-S5-Fermi']
5340 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicNondegenerate.lean ['GE-S5-periodic']
5405 lifecycle reviewer ctx_f5ace7c946d1 antigravity  ['GE-S5-periodic', 'GE-S5-periodicJacobi', 'GE-S5-periodicIndex', 'GE-S5-bumpIndex']
5416 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicJacobi.lean ['GE-S5-periodicJacobi']
5417 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicIndex.lean ['GE-S5-periodicIndex']
5418 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/BumpIndex.lean ['GE-S5-bumpIndex']
5522 lifecycle reviewer ctx_6db41a40c01f claude  ['GE-S5-shrink']
5537 lifecycle reviewer ctx_3878c0a90f0d antigravity  ['GE-S5-periodic', 'GE-L5.2']
5568 lifecycle reviewer ctx_6d7a44327257 antigravity  ['GE-S5-periodicJacobi', 'GE-S5-periodicIndex', 'GE-S5-bumpIndex']
5694 lifecycle reviewer ctx_eaa72e377035 claude  ['GE-S5-bumpIndex']
5771 lifecycle reviewer ctx_2d9ff44d6395 claude  ['GE-S5-periodicIndex']
5810 lifecycle reviewer ctx_08e628b3f11a claude  ['GE-S5-periodicJacobi']
5833 lifecycle reviewer ctx_c3d91f33db87 claude  ['GE-S5-match']
5963 lifecycle reviewer ctx_98dc1007e351 claude  ['GE-S5-periodic']
6028 lifecycle reviewer ctx_6c56a84d0760 antigravity  ['GE-L5.2']
~~~

~~~text
$ python3 -c 'import json
events=[json.loads(l) for l in open('"'"'campaign/events.jsonl'"'"')]
workers={e.get('"'"'dispatch'"'"') for e in events if e.get('"'"'package'"'"')=='"'"'geodesics'"'"' and e.get('"'"'role'"'"','"'"''"'"').startswith('"'"'worker'"'"') and e.get('"'"'agent'"'"')!='"'"'codex'"'"'}
for i,e in enumerate(events,1):
 if e.get('"'"'dispatch'"'"') in workers or e.get('"'"'dispatch'"'"')=='"'"'ctx_6c56a84d0760'"'"':print(i,e.get('"'"'agent'"'"'),e.get('"'"'dispatch'"'"'),e['"'"'at'"'"'],e['"'"'summary'"'"'][:130])'
exit 0
6028 antigravity ctx_6c56a84d0760 2026-12-14T09:03:56+00:00 launched Lead 3: GE-L5.2 acceptance
6054 None ctx_6c56a84d0760 2026-12-14T09:08:00+00:00 GE-L5.2 v1 acceptance PASS (conditional on GE-X-symplecticReturn) at candidate 4cad56eb5c1eb0e321b1ef1b027ddf2ac1459a8d; report sh
6057 antigravity ctx_6c56a84d0760 2026-12-14T09:08:42+00:00 released dispatch ctx_6c56a84d0760 (requested): released ctx_6c56a84d0760
~~~

## 5. Blueprint and names

The statement check passed. All 15 report names resolved in source.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-L5.2
exit 0
# GE-L5.2: GrassmannianYangyang.uniqueNondegenerate  [statement checked]
Statement inputs (recorded status): GE-D5-class accepted, GE-D1-region audited, GE-D2-return audited, GE-D1-metric audited, GE-D1-orbit audited, GE-D1-flow audited, GE-D1-base audited, GE-D1-sphere audited, GE-D1-reverse audited
Conditional: conditional on external stub(s) GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-3-unique-nondegenerate-acceptance.md
exit 0
OK ../campaign/reviews/lead-3-unique-nondegenerate-acceptance.md: 15 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 15 distinct name(s), 15 found in sources, 0 by Lean probe, 0 unresolved
~~~
