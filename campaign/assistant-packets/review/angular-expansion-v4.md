# Angular expansion v4 mechanical audit

I authored no target material. The mixed verdicts published at 0f62450da match the report. The automated name scan has seven exceptions listed below.

GE-S4-short — not ready: reviewer FAIL S1. Step 2 does not justify why the two lines have distinct ranges.

GE-S4-first — reviewer PASS. Q1, Q2 and N2 were cleared. F1 concerns stale outline notation.

GE-P4.3 — reviewer PASS. P1 is a non-blocking citation correction.

## 1. Receipt

All three candidate hashes match. The published and intake report digests agree.

~~~text
$ shasum -a 256 campaign/reviews/angular-expansion-v4.md
exit 0
bb44f6b7276c297bd01704352305da13721ab9364343f23022ed132104d24708  campaign/reviews/angular-expansion-v4.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/angular-expansion-v4.md --strict
exit 0
ok        line 11: blueprint/nodes/GE-S4-short.md 7e6d057a1c772a4677d040a6793b84f6c90eb50b1ce4485907e904a993d47ef7
ok        line 12: blueprint/nodes/GE-S4-first.md ec2c0c3bdcc33aedeaf45127ceaba3d5629eb56081d06db37b831c41b1b0132b
ok        line 13: blueprint/nodes/GE-P4.3.md 21aa9ae81a4ba282117b9b321885f5f130219b99dddcc9db7e24ce31933e8809
check-receipt: 3 hash claims, 0 mismatches, 0 unchecked
~~~

~~~text
$ git show 0f62450da:campaign/reviews/angular-expansion-v4.md | shasum -a 256 && git diff --exit-code 2e490b74c2029420caa974160ffc06c95c80c107 0f62450da -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean
exit 0
bb44f6b7276c297bd01704352305da13721ab9364343f23022ed132104d24708  -
~~~

## 2. Candidate comparison

Only the three verdict lines changed. All three frozen modules match the candidate.

~~~text
$ git rev-parse HEAD
exit 0
0f62450dae48e5de5f5d87fd6d75cdefd71bdd28
~~~

~~~text
$ git diff --stat 2e490b74c2029420caa974160ffc06c95c80c107 HEAD -- blueprint/nodes/GE-S4-short.md blueprint/nodes/GE-S4-first.md blueprint/nodes/GE-P4.3.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean
exit 0
 blueprint/nodes/GE-P4.3.md     | 1 +
 blueprint/nodes/GE-S4-first.md | 1 +
 blueprint/nodes/GE-S4-short.md | 1 +
 3 files changed, 3 insertions(+)
~~~

~~~text
$ git diff -U0 2e490b74c2029420caa974160ffc06c95c80c107 -- blueprint/nodes/GE-S4-short.md blueprint/nodes/GE-S4-first.md blueprint/nodes/GE-P4.3.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean
exit 0
diff --git a/blueprint/nodes/GE-P4.3.md b/blueprint/nodes/GE-P4.3.md
index b2e308df6..d239a17c5 100644
--- a/blueprint/nodes/GE-P4.3.md
+++ b/blueprint/nodes/GE-P4.3.md
@@ -87,0 +88 @@ Original proof ingredients in `formalization/GrassmannianEquidistribution/Paper/
+- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v4.md
diff --git a/blueprint/nodes/GE-S4-first.md b/blueprint/nodes/GE-S4-first.md
index 6f3bbdc90..af5fa9188 100644
--- a/blueprint/nodes/GE-S4-first.md
+++ b/blueprint/nodes/GE-S4-first.md
@@ -80,0 +81 @@ Frozen target v2 (`a105`) `GrassmannianYangyang.angularLowerBound` in `formaliza
+- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v4.md
diff --git a/blueprint/nodes/GE-S4-short.md b/blueprint/nodes/GE-S4-short.md
index 2db60c253..8b6cf629e 100644
--- a/blueprint/nodes/GE-S4-short.md
+++ b/blueprint/nodes/GE-S4-short.md
@@ -99,0 +100 @@ Frozen target v2 (`a105`) `GrassmannianYangyang.shortIdentity` in `formalization
+- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v4.md
~~~

~~~text
$ git diff --exit-code 2e490b74c2029420caa974160ffc06c95c80c107 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean
exit 0
~~~

## 3. Review logs

One matching expansion verdict per node. Earlier first failures remain in its history.

~~~text
$ python3 -c 'import subprocess as sp
from pathlib import Path
def blob(rev,path):return sp.check_output(['"'"'git'"'"','"'"'show'"'"',rev+'"'"':'"'"'+path]) if rev else Path(path).read_bytes()
for path in ['"'"'blueprint/nodes/GE-S4-short.md'"'"', '"'"'blueprint/nodes/GE-S4-first.md'"'"', '"'"'blueprint/nodes/GE-P4.3.md'"'"']:
 old=blob('"'"'2e490b74c2029420caa974160ffc06c95c80c107'"'"',path)
 new=blob('"'"'0f62450da'"'"',path)
 line=b"- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: "+(b"fail" if "S4-short" in path else b"pass")+b" | campaign/reviews/angular-expansion-v4.md\n"
 assert new in (old+line,old+b"\n"+line) and new.split(b'"'"'## Review log'"'"')[-1].count(line)==1,path
 print(path,'"'"'one new verdict, blank separators'"'"',len(new)-len(old)-len(line))'
exit 0
blueprint/nodes/GE-S4-short.md one new verdict, blank separators 0
blueprint/nodes/GE-S4-first.md one new verdict, blank separators 0
blueprint/nodes/GE-P4.3.md one new verdict, blank separators 0
~~~

~~~text
$ head -9 campaign/reviews/angular-expansion-v4.md && grep -n independence_scope formalization.json && sed -n '19,23p;66p;95p' campaign/reviews/angular-expansion-v4.md && grep 'scope: expansion' blueprint/nodes/GE-S4-short.md blueprint/nodes/GE-S4-first.md blueprint/nodes/GE-P4.3.md
exit 0
# angular expansion review v4: GE-S4-short, GE-S4-first, GE-P4.3

## Provenance

- **Reviewer:** Dispatch `ctx_2b1739e0002f`, Task `task_d2a9234775bf`.
  - Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage expansion.
  - `$ORCA_TERMINAL_HANDLE` reads `structworker_555e9c27-7f29-449e-9134-4a08d936ff88`, which is not a `term_…` handle, so the Review log lines use the Dispatch id.
  - I authored nothing in package angular and supplied no proof contribution.
- **Candidate commit:** `2e490b74c2029420caa974160ffc06c95c80c107`. The main checkout HEAD is `3502a0b6b00eb69cc6ec9b1deccb8f0bf5c69225`.
95:      "independence_scope": "node",
| Node | Verdict | Blocking findings |
| --- | --- | --- |
| GE-S4-short | **FAIL** | S1 |
| GE-S4-first | **PASS** | none (F1 is a nit) |
| GE-P4.3 | **PASS** | none (P1 is a nit) |
**S1 (blocking): Step 2's claim `range c₁ ≠ range c₂` is not justified as written.**
- **Q1 (v3, blocking): resolved.**
blueprint/nodes/GE-S4-short.md:- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v4.md
blueprint/nodes/GE-S4-first.md:- 2026-12-13 | reviewer: ctx_0c63ab00f792 | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v2.md
blueprint/nodes/GE-S4-first.md:- 2026-12-13 | reviewer: ctx_43bdb77074ad | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v3.md
blueprint/nodes/GE-S4-first.md:- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v4.md
blueprint/nodes/GE-P4.3.md:- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v4.md
~~~

## 4. Independence

Claude reviewer launch 4142 is distinct from the Codex and Antigravity authors. No target authorship by the reviewer was identified.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="angular" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e.get("dispatch"),e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
3 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
795 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md []
1059 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S4-first.md []
1509 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Angular.lean ['GE-P4.3', 'GE-S4-bigon', 'GE-S4-diff', 'GE-S4-fatou', 'GE-S4-first', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-max', 'GE-S4-short', 'GE-S4-sine']
1678 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean ['GE-S4-bigon', 'GE-S4-diff', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-sine']
1802 lifecycle reviewer ctx_534e4deb1cf6 antigravity  ['GE-S4-bigon', 'GE-S4-diff', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-sine']
1864 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean ['GE-S4-bigon', 'GE-S4-frame']
1973 lifecycle reviewer ctx_5850d6ea4704 antigravity  ['GE-S4-bigon', 'GE-S4-frame']
2229 contribution math_orchestrator ctx_e7ae844b6193 codex campaign/reuse-map.md ['GE-P4.3', 'GE-S4-bigon', 'GE-S4-diff', 'GE-S4-fatou', 'GE-S4-first', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-max', 'GE-S4-short', 'GE-S4-sine']
3008 lifecycle lead ctx_45ed61a6f73b antigravity  []
3031 lifecycle worker_hard ctx_d9e970fcffd4 codex  []
3039 lifecycle worker_hard ctx_61774e2227e3 antigravity  []
3272 lifecycle reviewer ctx_c3792182e845 claude  ['GE-S4-max', 'GE-S4-fatou', 'GE-S4-short', 'GE-S4-first']
3293 lifecycle reviewer ctx_703328e9863c claude  ['GE-S4-bigon', 'GE-S4-jac', 'GE-S4-frame', 'GE-S4-diff']
3489 lifecycle worker_hard ctx_1e900ca2e852 codex  []
3497 lifecycle worker_hard ctx_66dc971ebca3 antigravity  []
3536 lifecycle reviewer ctx_0c63ab00f792 claude  ['GE-S4-max', 'GE-S4-fatou', 'GE-S4-first']
3744 lifecycle worker_hard ctx_6c8036da0e54 codex  []
3779 lifecycle reviewer ctx_43bdb77074ad claude  ['GE-S4-max', 'GE-S4-first']
3901 lifecycle worker_hard ctx_1377ecc27147 antigravity  []
4009 lifecycle reviewer ctx_014c138374af claude  ['GE-P4.3', 'GE-S4-short', 'GE-S4-first']
4026 lifecycle reviewer ctx_7328e0897388 claude  ['GE-S4-sine', 'GE-S4-bigon', 'GE-S4-jac', 'GE-S4-fatou', 'GE-S4-frame', 'GE-S4-diff', 'GE-S4-max']
4142 lifecycle reviewer ctx_2b1739e0002f claude  ['GE-S4-short', 'GE-S4-first', 'GE-P4.3']
~~~

~~~text
$ python3 -c 'import json
events=[json.loads(l) for l in open('"'"'campaign/events.jsonl'"'"')]
workers={e.get('"'"'dispatch'"'"') for e in events if e.get('"'"'package'"'"')=='"'"'angular'"'"' and e.get('"'"'role'"'"','"'"''"'"').startswith('"'"'worker'"'"') and e.get('"'"'agent'"'"')!='"'"'codex'"'"'}
for i,e in enumerate(events,1):
 if e.get('"'"'dispatch'"'"') in workers or e.get('"'"'dispatch'"'"')=='"'"'ctx_2b1739e0002f'"'"':print(i,e.get('"'"'agent'"'"'),e.get('"'"'dispatch'"'"'),e['"'"'at'"'"'],e['"'"'summary'"'"'][:130])'
exit 0
3039 antigravity ctx_61774e2227e3 2026-12-14T02:41:43+00:00 launched angular-prep-frame-diff
3127 None ctx_61774e2227e3 2026-12-14T02:50:57+00:00 accepted: campaign/worker-reports/angular-prep-frame-diff.md
3497 antigravity ctx_66dc971ebca3 2026-12-14T03:21:27+00:00 launched angular-proof-frame
3744 codex ctx_6c8036da0e54 2026-12-14T03:44:52+00:00 launched angular-proof-fatou
3806 None ctx_6c8036da0e54 2026-12-14T03:53:17+00:00 GE-S4-fatou provider GrassmannianYangyang.Provider.crossingFatou in GrassmannianYangyang.Provider.Paper.CrossingFatou proved by co
3823 None ctx_6c8036da0e54 2026-12-14T03:54:30+00:00 accepted: GE-S4-fatou proved in Provider/Paper/CrossingFatou.lean (9631bf77f0dab1109dcaab45be99428105d47c0b, sha256 4cd57034f5b91f
3901 antigravity ctx_1377ecc27147 2026-12-14T04:01:29+00:00 launched angular-proof-max
3931 None ctx_66dc971ebca3 2026-12-14T04:06:04+00:00 Proved GE-S4-frame (GrassmannianYangyang.Provider.angularFrameError) in formalization_Yangyang/GrassmannianYangyang/Provider/Paper
3986 None ctx_1377ecc27147 2026-12-14T04:15:53+00:00 Proved GE-S4-max (GrassmannianYangyang.Provider.angularMaximum) natively in formalization_Yangyang/GrassmannianYangyang/Provider/P
4142 claude ctx_2b1739e0002f 2026-12-14T04:36:14+00:00 launched angular-expansion-v4
4200 None ctx_2b1739e0002f 2026-12-14T04:43:37+00:00 angular-expansion-v4: GE-S4-short FAIL (S1: range c1 != range c2 unjustified; needs injectivity/properness of lifted lines from GE
4203 claude ctx_2b1739e0002f 2026-12-14T04:44:11+00:00 released dispatch ctx_2b1739e0002f (requested): released ctx_2b1739e0002f
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package angular --stage expansion --contributors codex,antigravity --nodes GE-S4-short GE-S4-first GE-P4.3
exit 0
{"role": "reviewer", "agent": "claude", "model": "claude-opus-5-5", "effort": "medium", "fallback": null, "usage": "claude OK (max 82% (weekly), 8s old)", "independence": {"scope": "node", "nodes": ["GE-S4-short", "GE-S4-first", "GE-P4.3"], "authors": ["codex", "antigravity"]}, "usage_windows": [{"window": "session", "usedPercent": 16, "resetsAt": 1797237000397}, {"window": "weekly", "usedPercent": 82, "resetsAt": 1797328800397}]}
~~~

## 5. Blueprint and names

All three no-build probes passed from formalization_Yangyang, including short. The report scan resolved 33 of 40 names and the fallback failed on a TauCeti import collision.

- deck_disk is the local disk action in short Step 1. isLine is a local predicate in transverseDisintegration. pBase is the local baseProjection g in ShortIdentity and AngularRigidity.
- ENNReal.toReal_coe is the incorrect name quoted in P1. The pinned theorem is ENNReal.coe_toReal.
- csInf_le and le_csInf are generated from le_csSup and csSup_le by to_dual. Tendsto.liminf_eq refers to Filter.Tendsto.liminf_eq, the dual of Filter.Tendsto.limsup_eq.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-short
exit 0
# GE-S4-short: GrassmannianYangyang.shortIdentity  [statement checked]
Statement inputs (recorded status): GE-D4-intersection audited, GE-D4-push audited, GE-D1-area audited, GE-D1-metric audited, GE-D1-sphere audited, GE-D1-base audited, GE-D1-flow audited, GE-D1-reverse audited, GE-D1-region audited, GE-D4-chi audited, GE-D4-current audited
Conditional: conditional on external stub(s) GE-S6-GB, GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-first
exit 0
# GE-S4-first: GrassmannianYangyang.angularLowerBound  [statement checked]
Statement inputs (recorded status): GE-D4-push audited, GE-D4-intersection audited, GE-D1-area audited, GE-D1-metric audited, GE-D1-sphere audited, GE-D1-base audited, GE-D1-flow audited, GE-D1-reverse audited, GE-D1-region audited, GE-D4-chi audited, GE-D4-current audited
Conditional: conditional on external stub(s) GE-S6-GB, GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-P4.3
exit 0
# GE-P4.3: GrassmannianYangyang.angularRigidity  [statement checked]
Statement inputs (recorded status): GE-D4-intersection audited, GE-D4-push audited, GE-D4-L audited, GE-D4-mass audited, GE-D1-area audited, GE-D1-metric audited, GE-D1-sphere audited, GE-D1-base audited, GE-D1-flow audited, GE-D1-reverse audited, GE-D1-region audited, GE-D4-chi audited, GE-D4-current audited
Conditional: conditional on external stub(s) GE-S6-GB, GE-X-liouville, GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/angular-expansion-v4.md
exit 1
FAIL ../campaign/reviews/angular-expansion-v4.md: 7 of 40 name(s) unresolved: deck_disk (line 73); isLine (line 74); deck_disk (line 83); ENNReal.toReal_coe (line 137); pBase (line 143); csInf_le (line 145); le_csInf (line 145); Tendsto.liminf_eq (line 145); ENNReal.toReal_coe (line 146); deck_disk (line 160); isLine (line 160); pBase (line 160); ENNReal.toReal_coe (line 161); csInf_le (line 162); le_csInf (line 162); Tendsto.liminf_eq (line 162)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-83gh1poz/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-83gh1poz/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 40 distinct name(s), 33 found in sources, 0 by Lean probe, 7 unresolved
~~~

~~~text
$ head -1 formalization_Yangyang/.lake/blueprint-check/report-names-83gh1poz/report-names.log
exit 0
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-83gh1poz/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
~~~

~~~text
$ git show 2e490b74c2029420caa974160ffc06c95c80c107:blueprint/nodes/GE-S4-short.md | grep -oE '.{0,65}deck_disk.{0,80}' && git show 2e490b74c2029420caa974160ffc06c95c80c107:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean | grep 'let isLine'
exit 0
e (δ • x)).val ∈ disk` and `e` is surjective onto `disk`) gives `deck_disk : FundamentalGroup M o →* (disk ≃ₜ disk)` satisfying `GE-S4-lift` (`Grassmannia
      let isLine : paths → Prop := fun c ↦ ∃ z : UnitSphere g, ∀ t : ℝ,
~~~

~~~text
$ git grep -nE 'deck_disk|let (isLine|pBase)' 2e490b74c2029420caa974160ffc06c95c80c107 -- blueprint/nodes/GE-S4-short.md blueprint/nodes/GE-S4-first.md blueprint/nodes/GE-P4.3.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean | cut -c1-215 | head -12 && cd formalization_Yangyang/.lake/packages/mathlib/Mathlib && sed -n '295p' Basic/ENNReal/Basic.lean && sed -n '102,108p' Order/ConditionallyCompleteLattice/Basic.lean && sed -n '158,162p' Topology/Order/LiminfLimsup.lean && sed -n '231p' Probability/Kernel/WithDensity.lean
exit 0
2e490b74c2029420caa974160ffc06c95c80c107:blueprint/nodes/GE-S4-short.md:41:Justification: Unfolding `(endpointCurrent g p hp).2.2 ν α.val` supplies a sigma-finite measure `τ : Measure C(ℝ, disk)` and measurable `end
2e490b74c2029420caa974160ffc06c95c80c107:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean:58:    let pBase : S → M := baseProjection g
2e490b74c2029420caa974160ffc06c95c80c107:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean:54:    let pBase : S → M := baseProjection g
@[simp, basify_simp] theorem coe_toReal (r : ℝ≥0) : (r : ℝ≥0∞).toReal = r := rfl
@[to_dual csInf_le]
theorem le_csSup (h₁ : BddAbove s) (h₂ : a ∈ s) : a ≤ sSup s :=
  (isLUB_csSup (nonempty_of_mem h₂) h₁).1 h₂

@[to_dual le_csInf]
theorem csSup_le (h₁ : s.Nonempty) (h₂ : ∀ b ∈ s, b ≤ a) : sSup s ≤ a :=
  (isLUB_csSup h₁ ⟨a, h₂⟩).2 h₂
/-- If a function has a limit, then its limsup coincides with its limit. -/
@[to_dual /-- If a function has a limit, then its liminf coincides with its limit. -/]
theorem Filter.Tendsto.limsup_eq {f : Filter β} {u : β → α} {a : α} [NeBot f]
    (h : Tendsto u f (𝓝 a)) : limsup u f = a :=
  limsSup_eq_of_le_nhds h
    refine (Filter.Tendsto.liminf_eq ?_).symm
~~~
