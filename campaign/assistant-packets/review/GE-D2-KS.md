# GE-D2-KS · statement intake

Paper coordinator Run `run_cef001381d97` · 2026-12-13 · intake handoff `msg_732d303582c8`. I authored no part of this target.

**GE-D2-KS — mechanically ready to freeze**

## 1. Receipt

The shared report matches the supplied digest at 4aa80e47e and in the working tree. All four candidate hashes match. This packet covers GE-D2-KS only. GE-D2-jet received FAIL in the same report and is excluded from this freeze.

~~~text
$ git show 4aa80e47ee85aa43df4b5605f05849d42d68e99e:campaign/reviews/dynamics-ks-jet-statement-v1.md | shasum -a 256 && shasum -a 256 campaign/reviews/dynamics-ks-jet-statement-v1.md && git show d0100cad0b4afeda03c671f3a8a3f8608d37c590:blueprint/nodes/GE-D2-KS.md | shasum -a 256
exit 0
213cf075096d931d16f58230f22222958a0e0d8e54f7ff6dc64d5539bc3c3a88  -
213cf075096d931d16f58230f22222958a0e0d8e54f7ff6dc64d5539bc3c3a88  campaign/reviews/dynamics-ks-jet-statement-v1.md
2ae6ba40f251a74efe0ee8a76da219a87f623f1ecb74d60eb2334fea4b4b1f59  -
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/dynamics-ks-jet-statement-v1.md --strict
exit 0
ok        line 11: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean a6107877779c367e32d8232e07b1aca74d6cfbc66e987651efd7f4063270c7cd
ok        line 12: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericJets.lean 4b0928641a316a0babe6852fcb7e0c4ee64a189484ea1f1100de1cbfecb2bf34
ok        line 13: blueprint/nodes/GE-D2-KS.md 2ae6ba40f251a74efe0ee8a76da219a87f623f1ecb74d60eb2334fea4b4b1f59
ok        line 14: blueprint/nodes/GE-D2-jet.md 10048b392a398ed0b060f4bb95b433428ad0249c2ac2dee4b66641783fd9e0aa
check-receipt: 4 hash claims, 0 mismatches, 0 unchecked
~~~

## 2. Candidate comparison

The KS module is unchanged from d0100cad0. The KS node gained exactly one verdict line. The working module, node and report match the published review commit.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor d0100cad0b4afeda03c671f3a8a3f8608d37c590 4aa80e47ee85aa43df4b5605f05849d42d68e99e && git merge-base --is-ancestor 4aa80e47ee85aa43df4b5605f05849d42d68e99e HEAD && git status --short -- blueprint/nodes/GE-D2-KS.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean campaign/reviews/dynamics-ks-jet-statement-v1.md
exit 0
c1fc842b3e47b45b171a4f4fc723130cf0380abf
~~~

~~~text
$ git diff --stat d0100cad0b4afeda03c671f3a8a3f8608d37c590 HEAD -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean blueprint/nodes/GE-D2-KS.md
exit 0
 blueprint/nodes/GE-D2-KS.md | 1 +
 1 file changed, 1 insertion(+)
~~~

~~~text
$ git diff -U0 d0100cad0b4afeda03c671f3a8a3f8608d37c590 4aa80e47ee85aa43df4b5605f05849d42d68e99e -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean blueprint/nodes/GE-D2-KS.md
exit 0
diff --git a/blueprint/nodes/GE-D2-KS.md b/blueprint/nodes/GE-D2-KS.md
index 49405a75e..61f5dc3ca 100644
--- a/blueprint/nodes/GE-D2-KS.md
+++ b/blueprint/nodes/GE-D2-KS.md
@@ -87,0 +88 @@ end
+- 2026-12-13 | reviewer: ctx_fcb2a0432fd8 | scope: statement | verdict: pass | campaign/reviews/dynamics-ks-jet-statement-v1.md
~~~

~~~text
$ git diff --exit-code 4aa80e47ee85aa43df4b5605f05849d42d68e99e -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean blueprint/nodes/GE-D2-KS.md campaign/reviews/dynamics-ks-jet-statement-v1.md
exit 0
~~~

## 3. Review log

The sole KS verdict matches the report, reviewer Dispatch and path.

~~~text
$ sed -n '/^## Review log/,$p' blueprint/nodes/GE-D2-KS.md && grep -nE 'PASS|FAIL|No authorship' campaign/reviews/dynamics-ks-jet-statement-v1.md
exit 0
## Review log
- 2026-12-13 | reviewer: ctx_fcb2a0432fd8 | scope: statement | verdict: pass | campaign/reviews/dynamics-ks-jet-statement-v1.md
3:GE-D2-KS v1 — PASS
4:GE-D2-jet v1 — FAIL
6:Independent reviewer Codex / gpt-6.3-astra / medium, task_1616b97d7ec1, ctx_fcb2a0432fd8, orca_session_id:9c2c3c4a-896b-4183-9a90-7c4d232491a1 in run_8534826cb7b3. Assigning dynamics lead Antigravity, source task_a6897fe1dc43 / ctx_dad8d2deef0d in run_cef001381d97. No authorship or proof contribution.
~~~

## 4. Independence

The candidate and current configuration use node-level independence. The resolver identifies Antigravity as the sole author agent for KS and selects Codex. The two package-wide Codex contributions are from other Dispatches and have no KS node attribution. The reviewer disclaims authorship.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="dynamics" and (e["kind"]=="contribution" or (e["summary"].startswith("launched") and (e.get("role")!="reviewer" or e.get("dispatch")=="ctx_fcb2a0432fd8"))):
  print(i,e["kind"],e["role"],e["dispatch"],e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
9 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
1052 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-D2-return.md []
1347 lifecycle lead ctx_dad8d2deef0d antigravity  []
1355 lifecycle worker_hard ctx_e3b7872dbbc4 antigravity  []
1357 lifecycle worker_routine ctx_0aab5ab10b7c antigravity  []
1575 lifecycle reviewer ctx_fcb2a0432fd8 codex  ['GE-D2-KS', 'GE-D2-jet']
~~~

~~~text
$ git show d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization.json | grep independence_scope && grep independence_scope formalization.json
exit 0
      "independence_scope": "node",
      "independence_scope": "node",
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package dynamics --stage statement --contributors antigravity,codex --nodes GE-D2-KS
exit 0
{"role": "reviewer", "agent": "codex", "model": "gpt-6.3-astra", "effort": "medium", "fallback": null, "usage": "codex OK (max 8% (weekly), 247s old)", "independence": {"scope": "node", "nodes": ["GE-D2-KS"], "authors": ["antigravity"]}, "usage_windows": [{"window": "weekly", "usedPercent": 8, "resetsAt": 1797684687000}]}
~~~

## 5. Read-only probes

The statement checked and its downstream consumer block elaborated. The name scan exited 0 but extracted zero names. I therefore checked the frozen abbreviation and the cited KS definitions directly in the candidate sources.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-D2-KS
exit 0
# GE-D2-KS: GrassmannianYangyang.KupkaSmale  [statement checked]
Statement inputs (recorded status): GE-D2-return statement-frozen, GE-D1-flow accepted, GE-D1-metric accepted
GE-D2-KS: 1 consumer-use block(s) elaborate downstream (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/consumer-uses-roq3mpfn/consumer-uses.log)
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/dynamics-ks-jet-statement-v1.md
exit 0
OK ../campaign/reviews/dynamics-ks-jet-statement-v1.md: 0 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved
~~~

~~~text
$ git grep -nE "^(namespace |abbrev KupkaSmale|def (KupkaSmale|Nonresonant|TransverseIntersections|StableGerm|transverse|HasTransverseHomoclinic))" d0100cad0b4afeda03c671f3a8a3f8608d37c590 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean formalization/GrassmannianEquidistribution/Dynamics/Flow/Asymptotic.lean formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean
exit 0
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Dynamics/Flow/Asymptotic.lean:13:namespace GrassmannianEquidistribution
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Dynamics/Flow/Asymptotic.lean:72:def StableGerm (φ : Flow ℝ N) (p : N) (c : ℝ → N) : Prop :=
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:18:namespace GrassmannianEquidistribution.SmoothMetric
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:30:def transverse (p q z : g.Sphere) : Prop :=
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:33:def HasTransverseHomoclinic (p : g.Sphere) : Prop :=
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:18:namespace GrassmannianEquidistribution.SmoothMetric
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:37:def Nonresonant : Prop :=
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:42:def TransverseIntersections : Prop :=
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:48:def KupkaSmale : Prop := g.Nonresonant ∧ g.TransverseIntersections
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean:12:namespace GrassmannianYangyang
d0100cad0b4afeda03c671f3a8a3f8608d37c590:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/KupkaSmale.lean:26:abbrev KupkaSmale
~~~
