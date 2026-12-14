# Tracking limits acceptance audit

GE-S4-trackLimits — unconditional PASS published at cd1d393ce3a8 and acceptance verified at e0a769f18eab.

I authored no target material. Two report name exceptions are documented below.

## 1. Receipt

Eight committed hashes match. The sole unchecked axiom log outside Git matches locally and is non-blocking. The published and working report digests agree.

~~~text
$ shasum -a 256 campaign/reviews/currents-tracking-limits-acceptance-v1.md && git show cd1d393ce3a8:campaign/reviews/currents-tracking-limits-acceptance-v1.md | shasum -a 256
exit 0
05ce05be94403b4bd6a80526a6a78fcd9935254e19f17a0227b46c3138a4e81b  campaign/reviews/currents-tracking-limits-acceptance-v1.md
05ce05be94403b4bd6a80526a6a78fcd9935254e19f17a0227b46c3138a4e81b  -
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/currents-tracking-limits-acceptance-v1.md --strict
exit 1
ok        line 27: blueprint/nodes/GE-S4-trackLimits.md 5b7044fdfe2a8a759aded7b4c7220f1efe8f1f8947751fb9ad3c3f21a8883656
ok        line 28: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean 57ebe3b8d8322367d0dba1680b3cfc15a69254fbf93fbcc60be65c09bf6aea33
ok        line 29: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean 904482aae17081ba6cb090f756a2e7a48aa0d08300507db9eacf3c954d6e9ad6
ok        line 30: blueprint/nodes/GE-S4-diskGeometry.md 294b58f6028097a631f9a679fa9c60ba8a34c4154f5f041c0ed505522d695404
ok        line 31: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean fdd995854c574a87a9f28e6bd46495cfdfca6b547960afa84a63d50b545216e5
ok        line 32: campaign/reviews/currents-tracking-limits-integration.json 97584e91511b6ed97832e24af549232638ac00efdf333723d2024c6ee0fada3f
ok        line 33: campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md 13baa56005fd447498bb3f8f54d63f3224b7201bca942d173f2250ca89372750
ok        line 34: campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md 53cd44d42a8900a72b884ab112731ae051cb005ffc604b43b86c74eb7c9f7aa0
unchecked line 39: formalization_Yangyang/.lake/logs/currents-GE-S4-trackLimits-linked-axioms.log 0e8ea8744f9d0da93fecd90bd7721b242183ea989efec40b2c49c31d4378cc94 (not found at e607df849379)
check-receipt: 9 hash claims, 0 mismatches, 1 unchecked
~~~

~~~text
$ shasum -a 256 formalization_Yangyang/.lake/logs/currents-GE-S4-trackLimits-linked-axioms.log
exit 0
0e8ea8744f9d0da93fecd90bd7721b242183ea989efec40b2c49c31d4378cc94  formalization_Yangyang/.lake/logs/currents-GE-S4-trackLimits-linked-axioms.log
~~~

## 2. Publication and acceptance

Publication added one verdict. Acceptance changed only status from formalized to accepted. The frozen and provider modules, integration manifest and cited evidence are unchanged.

~~~text
$ git rev-parse HEAD
exit 0
e0a769f18eabc341fde6ffd59bdfc75ba2283e07
~~~

~~~text
$ git diff --stat e607df8493799a9abf849e56e042b31c2d40d3b1 HEAD -- blueprint/nodes/GE-S4-trackLimits.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean blueprint/nodes/GE-S4-diskGeometry.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean campaign/reviews/currents-tracking-limits-integration.json campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md
exit 0
 blueprint/nodes/GE-S4-trackLimits.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
~~~

~~~text
$ git diff -U0 e607df8493799a9abf849e56e042b31c2d40d3b1 cd1d393ce3a8 -- blueprint/nodes/GE-S4-trackLimits.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean blueprint/nodes/GE-S4-diskGeometry.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean campaign/reviews/currents-tracking-limits-integration.json campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md && git diff -U0 cd1d393ce3a8 e0a769f18eab -- blueprint/nodes/GE-S4-trackLimits.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean blueprint/nodes/GE-S4-diskGeometry.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean campaign/reviews/currents-tracking-limits-integration.json campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md campaign/reviews/currents-tracking-limits-acceptance-v1.md
exit 0
diff --git a/blueprint/nodes/GE-S4-trackLimits.md b/blueprint/nodes/GE-S4-trackLimits.md
index f9d81cf25..2a3cdf47b 100644
--- a/blueprint/nodes/GE-S4-trackLimits.md
+++ b/blueprint/nodes/GE-S4-trackLimits.md
@@ -68,0 +69 @@ None.
+- 2026-12-14 | reviewer: ctx_2a059f5e8d0d | scope: acceptance | verdict: pass | campaign/reviews/currents-tracking-limits-acceptance-v1.md
diff --git a/blueprint/nodes/GE-S4-trackLimits.md b/blueprint/nodes/GE-S4-trackLimits.md
index 2a3cdf47b..bd0588b15 100644
--- a/blueprint/nodes/GE-S4-trackLimits.md
+++ b/blueprint/nodes/GE-S4-trackLimits.md
@@ -4 +4 @@ kind: step
-status: formalized
+status: accepted
~~~

~~~text
$ git diff --exit-code e607df8493799a9abf849e56e042b31c2d40d3b1 e0a769f18eab -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TrackLimits.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TrackLimits.lean blueprint/nodes/GE-S4-diskGeometry.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean campaign/reviews/currents-tracking-limits-integration.json campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md
exit 0
~~~

## 3. Review log

One matching acceptance PASS follows the earlier statement and expansion entries.

~~~text
$ python3 -c 'import subprocess as sp
from pathlib import Path
def blob(rev,path):return sp.check_output(['"'"'git'"'"','"'"'show'"'"',rev+'"'"':'"'"'+path]) if rev else Path(path).read_bytes()
for path in ['"'"'blueprint/nodes/GE-S4-trackLimits.md'"'"']:
 old=blob('"'"'e607df8493799a9abf849e56e042b31c2d40d3b1'"'"',path)
 new=blob('"'"'cd1d393ce3a8'"'"',path)
 line=b"- 2026-12-14 | reviewer: ctx_2a059f5e8d0d | scope: acceptance | verdict: pass | campaign/reviews/currents-tracking-limits-acceptance-v1.md\n"
 assert new in (old+line,old+b"\n"+line) and new.split(b'"'"'## Review log'"'"')[-1].count(line)==1,path
 print(path,'"'"'one new verdict, blank separators'"'"',len(new)-len(old)-len(line))'
exit 0
blueprint/nodes/GE-S4-trackLimits.md one new verdict, blank separators 0
~~~

## 4. Independence

Antigravity reviewer launch 4512 differs from the sole recorded node author, Codex. No reviewer contribution to this node was identified.

~~~text
$ head -16 campaign/reviews/currents-tracking-limits-acceptance-v1.md && grep -n independence_scope formalization.json && git show e0a769f18eab:blueprint/nodes/GE-S4-trackLimits.md | tail -4 && git show e607df8493799a9abf849e56e042b31c2d40d3b1:campaign/reviews/currents-tracking-limits-integration.json | grep -iE 'conditional_on|proved' | cut -c1-195 | head -6
exit 0
# Currents · Tracking limits acceptance review v1

## Provenance

- **Date**: 2026-12-14
- **Reviewer identity**: Dispatch `ctx_2a059f5e8d0d` (Task `task_b7d953d05e13`, Orca session `orca_session_id:b8ecdf68-7f8d-45a6-8a51-c08f0fcd30b0`, terminal handle `structworker_354870f8-8a6d-4582-bbb6-62662fe5d743`)
- **Configuration**: `antigravity` / Gemini 4 Neon (Medium) / `default`, role `reviewer`, stage `acceptance`
- **Independence**: Authored nothing in `currents` (contributors recorded as `codex`; Lead 1 Run `run:run_9f77944b8d22`, source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`).
- **Package**: `currents` (one-active-node review: `GE-S4-trackLimits` only)
- **Delivery**: Assigning lead via Task `task_b7d953d05e13` (`run:run_9f77944b8d22`), and independent immutable copy to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-Node Verdict

| Node | Declaration | Scope | Conditional on | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S4-trackLimits` | `GrassmannianYangyang.trackLimits` (`n1:00000000a404ab6a`) | `acceptance` | none (unconditional) | **PASS** |
95:      "independence_scope": "node",
## Review log
- 2026-12-13 | reviewer: ctx_57943116ca52 | scope: statement | verdict: pass | campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md
- 2026-12-13 | reviewer: ctx_7d1b8f68b3f4 | scope: expansion | verdict: pass | campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md
- 2026-12-14 | reviewer: ctx_2a059f5e8d0d | scope: acceptance | verdict: pass | campaign/reviews/currents-tracking-limits-acceptance-v1.md
 "conditional_on": {},
    "GE-S4-trackLimits": "proved"
~~~

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="currents" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e.get("dispatch"),e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
6 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
41 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md []
797 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md []
917 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S4-Bonahon.md []
963 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S4-Bonahon.md []
1058 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-D4-current.md []
1463 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Currents.lean ['GE-D4-L', 'GE-D4-current', 'GE-D4-curve', 'GE-D4-intersection', 'GE-D4-length', 'GE-D4-mass', 'GE-D4-push', 'GE-L4.1', 'GE-L4.2', 'GE-S4-Bonahon', 'GE-S4-actual', 'GE-S4-axes', 'GE-S4-count', 'GE-S4-crofton', 'GE-S4-density', 'GE-S4-densityAngle', 'GE-S4-diverge', 'GE-S4-domain', 'GE-S4-end', 'GE-S4-hyp', 'GE-S4-lift', 'GE-S4-linked', 'GE-S4-local', 'GE-S4-min', 'GE-S4-orbit', 'GE-S4-pair', 'GE-S4-radon', 'GE-S4-tangent', 'GE-S4-test', 'GE-S4-track']
1632 lifecycle lead ctx_ba9c3ab674ba codex  []
1639 lifecycle worker_hard ctx_378b15762102 codex  []
1643 lifecycle worker_routine ctx_0f80155b9101 codex  []
1732 lifecycle reviewer ctx_da88faa6f78e antigravity  ['GE-D4-current', 'GE-S4-hyp']
1796 lifecycle reviewer ctx_eefd31081690 antigravity  ['GE-D4-mass', 'GE-S4-min']
1975 lifecycle reviewer ctx_5515baebf83f antigravity  ['GE-S4-hyp']
2018 lifecycle reviewer ctx_22f2fcac1d34 antigravity  ['GE-D4-push', 'GE-D4-intersection']
2030 lifecycle reviewer ctx_26bc048c059e antigravity  ['GE-S4-min']
2131 lifecycle reviewer ctx_db0dc52b99e9 antigravity  ['GE-S4-diverge', 'GE-S4-end', 'GE-S4-track']
2197 contribution math_orchestrator ctx_e7ae844b6193 codex campaign/reuse-map.md ['GE-D4-L', 'GE-D4-current', 'GE-D4-curve', 'GE-D4-intersection', 'GE-D4-length', 'GE-D4-mass', 'GE-D4-push', 'GE-L4.1', 'GE-L4.2', 'GE-S4-Bonahon', 'GE-S4-actual', 'GE-S4-axes', 'GE-S4-count', 'GE-S4-crofton', 'GE-S4-density', 'GE-S4-densityAngle', 'GE-S4-disk', 'GE-S4-diskBoundary', 'GE-S4-diverge', 'GE-S4-domain', 'GE-S4-end', 'GE-S4-hyp', 'GE-S4-lift', 'GE-S4-linked', 'GE-S4-local', 'GE-S4-min', 'GE-S4-orbit', 'GE-S4-pair', 'GE-S4-radon', 'GE-S4-tangent', 'GE-S4-test', 'GE-S4-track']
2204 lifecycle reviewer ctx_0739bbc561ba antigravity  ['GE-S4-min']
2251 lifecycle reviewer ctx_e5459aab2bb6 antigravity  ['GE-D4-curve']
2695 lifecycle reviewer ctx_6fa366994eec antigravity  ['GE-S4-disk']
2713 lifecycle reviewer ctx_7c61c04af67c antigravity  ['GE-D4-L']
2773 lifecycle reviewer ctx_7168a0e2f220 antigravity  ['GE-D4-length']
2867 lifecycle reviewer ctx_d7a69267d556 antigravity  ['GE-S4-crofton']
2956 lifecycle worker_hard ctx_0c3aa5c6365d antigravity  []
3177 lifecycle reviewer ctx_3413e124d64d antigravity  ['GE-S4-crofton']
3193 lifecycle reviewer ctx_214295c735f2 antigravity  ['GE-L4.1', 'GE-L4.2', 'GE-S4-orbit']
3435 lifecycle reviewer ctx_508d9bdbe1d6 antigravity  ['GE-D4-current', 'GE-D4-push', 'GE-D4-intersection', 'GE-D4-curve', 'GE-D4-L', 'GE-D4-length', 'GE-D4-mass', 'GE-S4-diskBoundary']
3574 lifecycle reviewer ctx_d1e76c50f872 antigravity  ['GE-S4-track', 'GE-S4-end', 'GE-S4-diverge']
3633 lifecycle reviewer ctx_18997eaa4934 claude  ['GE-S4-disk', 'GE-S4-hyp']
3714 lifecycle reviewer ctx_1fb1504e6d65 antigravity  ['GE-S4-lift', 'GE-S4-domain', 'GE-S4-actual', 'GE-S4-densityAngle', 'GE-S4-linked', 'GE-S4-radon', 'GE-S4-test', 'GE-S4-count', 'GE-S4-local']
3721 lifecycle reviewer ctx_75df0eeb10e7 antigravity  ['GE-S4-end']
3841 lifecycle reviewer ctx_6270689aa859 antigravity  ['GE-S4-coverComparison', 'GE-S4-diskGeometry', 'GE-S4-tangent']
3862 lifecycle reviewer ctx_df5ab130845d antigravity  ['GE-S4-lift', 'GE-S4-domain', 'GE-S4-radon', 'GE-S4-crofton']
3932 lifecycle reviewer ctx_cbc90a4da3ad antigravity  ['GE-S4-pair', 'GE-S4-axes', 'GE-S4-density']
3936 lifecycle reviewer ctx_2e8edb3cee52 antigravity  ['GE-S4-coverComparison', 'GE-S4-diskGeometry', 'GE-S4-lift', 'GE-L4.1', 'GE-L4.2', 'GE-S4-actual', 'GE-S4-densityAngle', 'GE-S4-local', 'GE-S4-test', 'GE-S4-tangent']
4010 lifecycle reviewer ctx_373ec3301142 antigravity  ['GE-S4-test', 'GE-S4-count', 'GE-S4-linked', 'GE-S4-axes', 'GE-S4-orbit']
4044 lifecycle reviewer ctx_57943116ca52 antigravity  ['GE-S4-trackLimits', 'GE-S4-diskBoundary']
4131 lifecycle reviewer ctx_7d1b8f68b3f4 antigravity  ['GE-S4-trackLimits']
4139 lifecycle worker_hard ctx_85432708f346 codex  []
4161 lifecycle worker_hard ctx_0f4bd394f871 antigravity  []
4208 lifecycle worker_hard ctx_90a9455a1afc codex  []
4271 lifecycle reviewer ctx_68b538106d9c antigravity  ['GE-S4-coverComparison']
4284 lifecycle worker_hard ctx_a5d51c53cd4e antigravity  []
4392 lifecycle reviewer ctx_b9fef256a2ef antigravity  ['GE-S4-track']
4456 lifecycle reviewer ctx_852d9d991ad9 antigravity  ['GE-S4-diskGeometry']
4512 lifecycle reviewer ctx_2a059f5e8d0d antigravity  ['GE-S4-trackLimits']
~~~

~~~text
$ python3 -c 'import json
events=[json.loads(l) for l in open('"'"'campaign/events.jsonl'"'"')]
workers={e.get('"'"'dispatch'"'"') for e in events if e.get('"'"'package'"'"')=='"'"'currents'"'"' and e.get('"'"'role'"'"','"'"''"'"').startswith('"'"'worker'"'"') and e.get('"'"'agent'"'"')!='"'"'codex'"'"'}
for i,e in enumerate(events,1):
 if e.get('"'"'dispatch'"'"') in workers or e.get('"'"'dispatch'"'"')=='"'"'ctx_2a059f5e8d0d'"'"':print(i,e.get('"'"'agent'"'"'),e.get('"'"'dispatch'"'"'),e['"'"'at'"'"'],e['"'"'summary'"'"'][:130])'
exit 0
2956 antigravity ctx_0c3aa5c6365d 2026-12-14T02:25:29+00:00 launched Currents · Disk Mobius isometry calculation
2961 None ctx_0c3aa5c6365d 2026-12-14T02:29:28+00:00 Proved GrassmannianYangyang.Internal.diskMobiusGeometry in formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDi
2967 None ctx_0c3aa5c6365d 2026-12-14T02:29:46+00:00 accepted: campaign/worker-reports/currents-disk-mobius-proof-v1.md
3010 antigravity ctx_0c3aa5c6365d 2026-12-14T02:39:11+00:00 cleanup verified released ctx_0c3aa5c6365d
4161 antigravity ctx_0f4bd394f871 2026-12-14T04:39:36+00:00 launched currents-common-cutoff-proof-v1
4284 antigravity ctx_a5d51c53cd4e 2026-12-14T04:53:53+00:00 launched currents-local-lift-convergence-proof-v1
4306 None ctx_a5d51c53cd4e 2026-12-14T05:00:20+00:00 Proved GE-S4-local (GrassmannianYangyang.Provider.localLiftConvergence) in formalization_Yangyang/GrassmannianYangyang/Provider/Pa
4309 None ctx_a5d51c53cd4e 2026-12-14T05:00:42+00:00 accepted: campaign/worker-reports/currents-local-lift-convergence-proof-v1.md. Full provider compiles and lints; retain for the na
4330 None ctx_0f4bd394f871 2026-12-14T05:02:58+00:00 released claim GE-S4-test
4512 antigravity ctx_2a059f5e8d0d 2026-12-14T05:21:54+00:00 launched Lead 1 tracking limits acceptance v1
4518 None ctx_2a059f5e8d0d 2026-12-14T05:24:28+00:00 Independent acceptance review of GE-S4-trackLimits (v1, candidate e607df8493799a9abf849e56e042b31c2d40d3b1): PASS (unconditional).
4521 None ctx_2a059f5e8d0d 2026-12-14T05:24:52+00:00 accepted: campaign/reviews/currents-tracking-limits-acceptance-v1.md (GE-S4-trackLimits unconditional PASS)
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package currents --stage acceptance --contributors codex,antigravity --nodes GE-S4-trackLimits
exit 0
{"role": "reviewer", "agent": "antigravity", "model": "gemini-4-neon-medium", "effort": null, "fallback": null, "usage": "antigravity OK (max 50% (Claude and GPT models \u00b7 Weekly), 117s old)", "independence": {"scope": "node", "nodes": ["GE-S4-trackLimits"], "authors": ["codex"]}, "usage_windows": [{"window": "session", "usedPercent": 38, "resetsAt": 1797231245000}, {"window": "weekly", "usedPercent": 16, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Weekly", "usedPercent": 16, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Five Hour", "usedPercent": 38, "resetsAt": 1797231245000}, {"window": "Claude and GPT models \u00b7 Weekly", "usedPercent": 50, "resetsAt": 1797294591000}, {"window": "Claude and GPT models \u00b7 Five Hour", "usedPercent": 0, "resetsAt": null}]}
~~~

## 5. Blueprint and names

The node probe passed and the manifest records no external conditions. The report scan resolved 24 of 26 names. Lines 61, 89 and 91 use Filter.atBot, generated by to_dual from Filter.atTop. Line 61 quotes the checker warning divByZero for div_zero. The fallback encountered a TauCeti import collision.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-trackLimits
exit 0
# GE-S4-trackLimits: GrassmannianYangyang.trackLimits  [statement checked]
Statement inputs (recorded status): none
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/currents-tracking-limits-acceptance-v1.md
exit 1
FAIL ../campaign/reviews/currents-tracking-limits-acceptance-v1.md: 2 of 26 name(s) unresolved: atBot (line 61); divByZero (line 61); atBot (line 89); atBot (line 91)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-oh8oqrwe/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-oh8oqrwe/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 26 distinct name(s), 24 found in sources, 0 by Lean probe, 2 unresolved
~~~

~~~text
$ cd formalization_Yangyang && sed -n '38,44p' .lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Defs.lean && sed -n '404p' .lake/packages/mathlib/Mathlib/Algebra/GroupWithZero/Basic.lean && head -1 .lake/blueprint-check/report-names-oh8oqrwe/report-names.log
exit 0
@[to_dual
/-- `atBot` is the filter representing the limit `→ -∞` on an ordered set.
It is generated by the collection of down-sets `{b | b ≤ a}`.
(The preorder need not have a bottom element for this to be well defined,
and indeed is trivial when a bottom element `x` exists, i.e., it coincides with `pure x`.) -/]
def atTop [Preorder α] : Filter α :=
  ⨅ a, 𝓟 (Ici a)
theorem div_zero (a : G₀) : a / 0 = 0 := by rw [div_eq_mul_inv, inv_zero, mul_zero]
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-oh8oqrwe/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
~~~
