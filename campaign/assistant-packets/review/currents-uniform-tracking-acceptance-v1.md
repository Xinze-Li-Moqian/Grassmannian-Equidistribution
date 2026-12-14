# Uniform tracking acceptance intake

GE-S4-track — reviewer PASS conditional only on GE-X-morseTracking. The report name scan has seven exceptions for coordinator disposition.

I authored no target material. This review covers only GE-S4-track.

## 1. Receipt

The handoff digest and seven tracked claims match. The single unchecked linked axiom log outside Git matches locally and is non-blocking.

~~~text
$ shasum -a 256 campaign/reviews/currents-uniform-tracking-acceptance-v1.md
exit 0
2a2304323f2eedbf760889b8b5db4888a344a2d3de2c90a8e6eba5e07dac15f0  campaign/reviews/currents-uniform-tracking-acceptance-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/currents-uniform-tracking-acceptance-v1.md --strict
exit 1
ok        line 17: blueprint/nodes/GE-S4-track.md 64da119545b03e317f83c4e4a15f85ff487df0f8a80235d7b5f26c1f5cc76979
ok        line 18: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformHyperbolicTracking.lean e1f724bbe70c0267e9c78cab70f7e17256da85e124c4ae42a545f53c0be95059
ok        line 19: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniformHyperbolicTracking.lean bd99098b73e0d6911276787ea655ee01a539ced52654b18fd027f26f106f13ac
ok        line 20: campaign/reviews/currents-uniform-tracking-integration.json a0d7678e041289cdc233ff4cdff28963aa630ddddacaff14476db587ef284b61
ok        line 21: campaign/reviews/currents-lifted-endpoints-statement-v1.md 5eefd41e085b4fb306a60d523f80064f4a307eb26210646a35a0855676037007
ok        line 22: campaign/reviews/currents-lifted-endpoints-expansion-v1.md e8330412d3912df68506fb51e1d97def278bf48a8991e3b2653a066fd7dbea2e
ok        line 23: paper/sections/04-currents.tex d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8
unchecked line 28: formalization_Yangyang/.lake/logs/currents-GE-S4-track-linked-axioms.log a56b3ed99d3174a6d1a425f411836852f9db71409cce8a387cd41ad3c9055215 (not found at e0b393d3f96e)
check-receipt: 8 hash claims, 0 mismatches, 1 unchecked
~~~

~~~text
$ shasum -a 256 formalization_Yangyang/.lake/logs/currents-GE-S4-track-linked-axioms.log
exit 0
a56b3ed99d3174a6d1a425f411836852f9db71409cce8a387cd41ad3c9055215  formalization_Yangyang/.lake/logs/currents-GE-S4-track-linked-axioms.log
~~~

## 2. Candidate comparison

The committed diff was empty at intake. Only the verdict was appended. The frozen module, provider, manifest and other tracked inputs are unchanged.

~~~text
$ git rev-parse HEAD
exit 0
385382ec50fddbb6cc3fd9fe768fee450332887b
~~~

~~~text
$ git diff --stat e0b393d3f96e3c1b3a9daf015a9fb8bab4f1c5a9 HEAD -- blueprint/nodes/GE-S4-track.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformHyperbolicTracking.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniformHyperbolicTracking.lean campaign/reviews/currents-uniform-tracking-integration.json
exit 0
~~~

~~~text
$ git diff -U0 e0b393d3f96e3c1b3a9daf015a9fb8bab4f1c5a9 -- blueprint/nodes/GE-S4-track.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformHyperbolicTracking.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniformHyperbolicTracking.lean campaign/reviews/currents-uniform-tracking-integration.json
exit 0
diff --git a/blueprint/nodes/GE-S4-track.md b/blueprint/nodes/GE-S4-track.md
index a6ac6014f..7304a91a3 100644
--- a/blueprint/nodes/GE-S4-track.md
+++ b/blueprint/nodes/GE-S4-track.md
@@ -100,0 +101 @@ Candidate `GrassmannianYangyang.uniformHyperbolicTracking` uses a fixed auxiliar
+- 2026-12-14 | reviewer: ctx_b9fef256a2ef | scope: acceptance | verdict: pass | campaign/reviews/currents-uniform-tracking-acceptance-v1.md
~~~

~~~text
$ git diff --exit-code e0b393d3f96e3c1b3a9daf015a9fb8bab4f1c5a9 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformHyperbolicTracking.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniformHyperbolicTracking.lean campaign/reviews/currents-uniform-tracking-integration.json campaign/reviews/currents-lifted-endpoints-statement-v1.md campaign/reviews/currents-lifted-endpoints-expansion-v1.md paper/sections/04-currents.tex
exit 0
~~~

## 3. Review log

One matching acceptance PASS follows the existing statement and expansion entries.

~~~text
$ python3 -c 'import subprocess as sp
from pathlib import Path
def blob(rev,path):return sp.check_output(['"'"'git'"'"','"'"'show'"'"',rev+'"'"':'"'"'+path]) if rev else Path(path).read_bytes()
for path in ['"'"'blueprint/nodes/GE-S4-track.md'"'"']:
 old=blob('"'"'e0b393d3f96e3c1b3a9daf015a9fb8bab4f1c5a9'"'"',path)
 new=blob('"'"''"'"',path)
 line=b"- 2026-12-14 | reviewer: ctx_b9fef256a2ef | scope: acceptance | verdict: pass | campaign/reviews/currents-uniform-tracking-acceptance-v1.md\n"
 assert new in (old+line,old+b"\n"+line) and new.split(b'"'"'## Review log'"'"')[-1].count(line)==1,path
 print(path,'"'"'one new verdict, blank separators'"'"',len(new)-len(old)-len(line))'
exit 0
blueprint/nodes/GE-S4-track.md one new verdict, blank separators 0
~~~

## 4. Independence

Antigravity reviewer launch 4392 differs from the sole recorded node author, Codex. Other Antigravity work involved different targets.

~~~text
$ head -9 campaign/reviews/currents-uniform-tracking-acceptance-v1.md && grep -n independence_scope formalization.json && tail -4 blueprint/nodes/GE-S4-track.md && grep -iE 'conditional_on|morseTracking|proved' campaign/reviews/currents-uniform-tracking-integration.json | cut -c1-195 | head -8
exit 0
# Currents · Uniform tracking v1 — acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_7bdb7c8838f8`, Dispatch `ctx_b9fef256a2ef`, session `orca_session_id:dba90a30-6a49-4f9a-acc4-c9b36c3b6d18`, terminal `structworker_48653206-e822-4d0d-b993-c80707707bc1`, assigning lead Run `run_9f77944b8d22` (source lead `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).

## Per-node verdict

- `GE-S4-track` (`GrassmannianYangyang.uniformHyperbolicTracking`): **PASS** — **conditional on external stub `GE-X-morseTracking`** (proved modulo cited result frozen as `by sorry`; not complete and not eligible for audit while `GE-X-morseTracking` remains an external stub).

Reviewed under the single-active-node rule (`GE-S4-track` only).
95:      "independence_scope": "node",
## Review log
- 2026-12-13 | reviewer: ctx_db0dc52b99e9 | scope: statement | verdict: pass | campaign/reviews/currents-lifted-endpoints-statement-v1.md
- 2026-12-13 | reviewer: ctx_d1e76c50f872 | scope: expansion | verdict: pass | campaign/reviews/currents-lifted-endpoints-expansion-v1.md
- 2026-12-14 | reviewer: ctx_b9fef256a2ef | scope: acceptance | verdict: pass | campaign/reviews/currents-uniform-tracking-acceptance-v1.md
 "conditional_on": {
   "GE-X-morseTracking"
    "GE-S4-track formalized, conditional on external stub(s) GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete)",
    "conditional_on": {
      "GE-X-morseTracking"
    "GE-S4-track": "proved"
      "GrassmannianYangyang.Frozen.Paper.ExternalMorseTracking",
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
~~~

~~~text
$ python3 -c 'import json
events=[json.loads(l) for l in open('"'"'campaign/events.jsonl'"'"')]
workers={e.get('"'"'dispatch'"'"') for e in events if e.get('"'"'package'"'"')=='"'"'currents'"'"' and e.get('"'"'role'"'"','"'"''"'"').startswith('"'"'worker'"'"') and e.get('"'"'agent'"'"')!='"'"'codex'"'"'}
for i,e in enumerate(events,1):
 if e.get('"'"'dispatch'"'"') in workers or e.get('"'"'dispatch'"'"')=='"'"'ctx_b9fef256a2ef'"'"':print(i,e.get('"'"'agent'"'"'),e.get('"'"'dispatch'"'"'),e['"'"'at'"'"'],e['"'"'summary'"'"'][:130])'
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
4392 antigravity ctx_b9fef256a2ef 2026-12-14T05:07:46+00:00 launched currents-uniform-tracking-acceptance-review-v1
4416 None ctx_b9fef256a2ef 2026-12-14T05:10:36+00:00 GE-S4-track acceptance review PASS (conditional on external stub GE-X-morseTracking); report campaign/reviews/currents-uniform-tra
4418 None ctx_b9fef256a2ef 2026-12-14T05:10:46+00:00 accepted: campaign/reviews/currents-uniform-tracking-acceptance-v1.md (GE-S4-track conditional PASS, only GE-X-morseTracking)
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package currents --stage acceptance --contributors codex,antigravity --nodes GE-S4-track
exit 0
{"role": "reviewer", "agent": "antigravity", "model": "gemini-4-neon-medium", "effort": null, "fallback": null, "usage": "antigravity OK (max 50% (Claude and GPT models \u00b7 Weekly), 340s old)", "independence": {"scope": "node", "nodes": ["GE-S4-track"], "authors": ["codex"]}, "usage_windows": [{"window": "session", "usedPercent": 33, "resetsAt": 1797231245000}, {"window": "weekly", "usedPercent": 15, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Weekly", "usedPercent": 15, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Five Hour", "usedPercent": 33, "resetsAt": 1797231245000}, {"window": "Claude and GPT models \u00b7 Weekly", "usedPercent": 50, "resetsAt": 1797294591000}, {"window": "Claude and GPT models \u00b7 Five Hour", "usedPercent": 0, "resetsAt": null}]}
~~~

## 5. Blueprint and names

The read-only probe and manifest both identify GE-X-morseTracking as the sole external condition. The report scan resolved 24 of 31 names. The fallback failed on a TauCeti import collision.

- Lines 47 and 69 use divByZero, a checker warning for div_zero.
- Line 69 uses atBot and Filter.atBot for the dual of Filter.atTop. TauCeti.MetricCInfty is a scope for Bundle.ContMDiffRiemannianMetric.chartCInftyTopology.
- On the same line, orderedEnds is a local subtype in JointEndpointContinuity and exp_o denotes riemannianExp at o in universalCoverMinimization.
- TauCeti.Analysis.Calculus.TangentCon is truncated diagnostic text for the module TauCeti.Analysis.Calculus.TangentCone.Basic.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-track
exit 0
# GE-S4-track: GrassmannianYangyang.uniformHyperbolicTracking  [statement checked]
Statement inputs (recorded status): GE-D1-region audited, GE-D4-current audited, GE-D1-base audited, GE-D1-flow audited, GE-D1-metric audited, GE-D1-sphere audited
Conditional: conditional on external stub(s) GE-X-morseTracking (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/currents-uniform-tracking-acceptance-v1.md
exit 1
FAIL ../campaign/reviews/currents-uniform-tracking-acceptance-v1.md: 7 of 31 name(s) unresolved: divByZero (line 47); divByZero (line 69); atBot (line 69); TauCeti.MetricCInfty (line 69); orderedEnds (line 69); exp_o (line 69); TauCeti.Analysis.Calculus.TangentCon (line 69); divByZero (line 69); atBot (line 69); Filter.atBot (line 69); TauCeti.MetricCInfty (line 69); orderedEnds (line 69); exp_o (line 69)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-tf2e_tfi/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-tf2e_tfi/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 31 distinct name(s), 24 found in sources, 0 by Lean probe, 7 unresolved
~~~

~~~text
$ sed -n '44,48p' campaign/reviews/currents-uniform-tracking-integration.json && git grep -nE 'let orderedEnds|Function.Bijective .riemannianExp' e0b393d3f96e3c1b3a9daf015a9fb8bab4f1c5a9 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/JointEndpointContinuity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean && cd formalization_Yangyang && sed -n '38,44p' .lake/packages/mathlib/Mathlib/Order/Filter/AtTopBot/Defs.lean && sed -n '404p' .lake/packages/mathlib/Mathlib/Algebra/GroupWithZero/Basic.lean && sed -n '345,346p' .lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean && head -1 .lake/blueprint-check/report-names-tf2e_tfi/report-names.log
exit 0
 "conditional_on": {
  "GE-S4-track": [
   "GE-X-morseTracking"
  ]
 },
e0b393d3f96e3c1b3a9daf015a9fb8bab4f1c5a9:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/JointEndpointContinuity.lean:44:      let orderedEnds : Type := {ab : circle × circle // ab.1 ≠ ab.2}
e0b393d3f96e3c1b3a9daf015a9fb8bab4f1c5a9:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean:35:      (∀ x : X, Function.Bijective (riemannianExp 𝓘(ℝ, B) X x)) ∧
@[to_dual
/-- `atBot` is the filter representing the limit `→ -∞` on an ordered set.
It is generated by the collection of down-sets `{b | b ≤ a}`.
(The preorder need not have a bottom element for this to be well defined,
and indeed is trivial when a bottom element `x` exists, i.e., it coincides with `pure x`.) -/]
def atTop [Preorder α] : Filter α :=
  ⨅ a, 𝓟 (Ici a)
theorem div_zero (a : G₀) : a / 0 = 0 := by rw [div_eq_mul_inv, inv_zero, mul_zero]
scoped[TauCeti.MetricCInfty] attribute [instance]
  Bundle.ContMDiffRiemannianMetric.chartCInftyTopology
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-tf2e_tfi/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
~~~
