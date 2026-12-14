# Analytic bridges · v1 statement intake

Paper coordinator Run `run_cef001381d97` · handoff `msg_44a5a43ec6d2`. I authored none of the targets.

- GE-P3.4 — mechanically ready to freeze
- GE-S3-stable — mechanically ready to freeze
- GE-S3-transverse — mechanically ready to freeze
- GE-S3-factor — mechanically ready to freeze

## 1. Receipt

All nine claims match, including the source PDF, four nodes and four frozen modules. The report matches the handoff digest.

~~~text
$ shasum -a 256 campaign/reviews/analytic-bridges-statement-v1.md
exit 0
c1e9559cf68cc4aade321d57ca7659f717f7809a233308c7d3a141f1e7df9b75  campaign/reviews/analytic-bridges-statement-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/analytic-bridges-statement-v1.md --strict
exit 0
ok        line 12: paper/main.pdf f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4
ok        line 20: blueprint/nodes/GE-P3.4.md eb2ad4fbd42304fb213d9fca03b775535aeec800fd5f40270cca77cf11a2b422
ok        line 21: blueprint/nodes/GE-S3-stable.md 9cff4ec40a21cad3d364ea2d60c9faae2fd36aa6a4fa1d2b9a7fdde42d8d32e0
ok        line 22: blueprint/nodes/GE-S3-transverse.md 42b5cd0b800635faf73a0fb00e621e67a1a22f286d0b28d61562482870f61669
ok        line 23: blueprint/nodes/GE-S3-factor.md 320a43939dee968765298cb1eb4a3fde381f708f6b6f8f9da5ba705c6419dc2a
ok        line 24: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean 2c331d488da264daa7a748eeec26947fb713f4ff0fd994dcec23d44ea396eb27
ok        line 25: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean 58d89df1cd23f1166adf743600396050219231d3b5dae024d9a67f9c3642c139
ok        line 26: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean fd1806b20dd23fa866135d9505569fce5a3527b3a974ace1b550b55ccda65372
ok        line 27: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean b8327105c662185206fddc71344aec246e622b43d324d09665fe824e4d79eb00
check-receipt: 9 hash claims, 0 mismatches, 0 unchecked
~~~

## 2. Candidate comparison

HEAD matched the candidate across all eight target paths. The working tree added one blank separator and one verdict per node. The extra blank line exceeds the literal one-line allowance. I treated it as cosmetic under the GE-D2-map disposition. No module changed.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor accd02dcce129a0ccc0df8da8befced8cb3e246f HEAD && git status --short -- campaign/reviews/analytic-bridges-statement-v1.md blueprint/nodes/GE-P3.4.md blueprint/nodes/GE-S3-stable.md blueprint/nodes/GE-S3-transverse.md blueprint/nodes/GE-S3-factor.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean
exit 0
7c218789113f1a7e01c4ac4f37954a3e8c2437a5
 M blueprint/nodes/GE-P3.4.md
 M blueprint/nodes/GE-S3-factor.md
 M blueprint/nodes/GE-S3-stable.md
 M blueprint/nodes/GE-S3-transverse.md
?? campaign/reviews/analytic-bridges-statement-v1.md
~~~

~~~text
$ git diff --stat accd02dcce129a0ccc0df8da8befced8cb3e246f HEAD -- blueprint/nodes/GE-P3.4.md blueprint/nodes/GE-S3-stable.md blueprint/nodes/GE-S3-transverse.md blueprint/nodes/GE-S3-factor.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean
exit 0
~~~

~~~text
$ git diff -U0 accd02dcce129a0ccc0df8da8befced8cb3e246f -- blueprint/nodes/GE-P3.4.md blueprint/nodes/GE-S3-stable.md blueprint/nodes/GE-S3-transverse.md blueprint/nodes/GE-S3-factor.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean
exit 0
diff --git a/blueprint/nodes/GE-P3.4.md b/blueprint/nodes/GE-P3.4.md
index 00e40bd90..03366e4e2 100644
--- a/blueprint/nodes/GE-P3.4.md
+++ b/blueprint/nodes/GE-P3.4.md
@@ -89,0 +90,2 @@ Registered scope of the proposed route includes `ExternalInputs.abbondandoloMaje
+
+- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
diff --git a/blueprint/nodes/GE-S3-factor.md b/blueprint/nodes/GE-S3-factor.md
index 42c9f61bf..92d243190 100644
--- a/blueprint/nodes/GE-S3-factor.md
+++ b/blueprint/nodes/GE-S3-factor.md
@@ -69,0 +70,2 @@ Strict library implementation for the indicated claim or its stated specializati
+
+- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
diff --git a/blueprint/nodes/GE-S3-stable.md b/blueprint/nodes/GE-S3-stable.md
index 8d8613abd..2dd07b03b 100644
--- a/blueprint/nodes/GE-S3-stable.md
+++ b/blueprint/nodes/GE-S3-stable.md
@@ -71,0 +72,2 @@ Relative to registered literature inputs.
+
+- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
diff --git a/blueprint/nodes/GE-S3-transverse.md b/blueprint/nodes/GE-S3-transverse.md
index 1455bb1ed..943e3d779 100644
--- a/blueprint/nodes/GE-S3-transverse.md
+++ b/blueprint/nodes/GE-S3-transverse.md
@@ -73,0 +74,2 @@ Relative to registered literature inputs.
+
+- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
~~~

~~~text
$ grep -n 'blank line' campaign/assistant-packets/review/coordinator-disposition-2026-12-13.md
exit 0
13:- GE-D2-map review edit added one blank line before its verdict line in the node's Review log. Cosmetic. No action.
~~~

## 3. Review logs

The byte comparison confirms the sole statement PASS in each working log with exact Dispatch and path.

~~~text
$ python3 -c 'from pathlib import Path
from subprocess import check_output
line=b"- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md\n"
print(line.decode().strip())
for path in ['"'"'blueprint/nodes/GE-P3.4.md'"'"', '"'"'blueprint/nodes/GE-S3-stable.md'"'"', '"'"'blueprint/nodes/GE-S3-transverse.md'"'"', '"'"'blueprint/nodes/GE-S3-factor.md'"'"']:
 old=check_output(["git","show","accd02dcce129a0ccc0df8da8befced8cb3e246f:"+path])
 new=Path(path).read_bytes()
 assert new==old+b"\n"+line and new.split(b"## Review log")[-1].strip()==line.strip(),path
 print(path,"one blank separator and sole verdict")'
exit 0
- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
blueprint/nodes/GE-P3.4.md one blank separator and sole verdict
blueprint/nodes/GE-S3-stable.md one blank separator and sole verdict
blueprint/nodes/GE-S3-transverse.md one blank separator and sole verdict
blueprint/nodes/GE-S3-factor.md one blank separator and sole verdict
~~~

~~~text
$ sed -n '5,9p;33,36p' campaign/reviews/analytic-bridges-statement-v1.md
exit 0
- **Package**: `analytic`
- **Stage / Scope**: `statement` (pre-freeze independent review)
- **Reviewer**: `ctx_c76aff2037d2` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_8cd6ad0d8e4d`, Dispatch `ctx_c76aff2037d2`, Orca session `orca_session_id:838db342-623f-4d92-aded-8ba1ff0ba49c`, terminal handle `structworker_10a0c015-3c35-44f0-bd93-30407aff7073`)
- **Independence**: Confirmed. Package contributors recorded in launches are `codex` (`codex/gpt-6.3-astra`); this reviewer authored nothing in `analytic`.
- **Candidate commit**: `accd02dcce129a0ccc0df8da8befced8cb3e246f` (*Prepare analytic statement candidates for review* on `formalize-thm11`). Verified `git diff accd02dcce129a0ccc0df8da8befced8cb3e246f` was empty on all 8 target node and Lean files prior to appending review log lines.
| `GE-P3.4` | `GrassmannianYangyang.analyticRigidity` | **PASS** | Faithful to `prop:analytic` (`overleaf/sections/03-conjugate-points.tex:93-98`, `paper/sections/03-conjugate-points.tex:159-164`); closed connected oriented real-analytic surface, real-analytic metric, hyperbolic `MarkedOrbit` with negative smooth compactly supported `normalIndex` variation and off-orbit `HasTransverseHomoclinic`, concluding `admissible g = {liouville g}`; directly matches consumer `GE-S3-descend`. |
| `GE-S3-stable` | `GrassmannianYangyang.stableChart` | **PASS** | Faithful to `paper/sections/03-conjugate-points.tex:176-181`; given real-analytic `g` and hyperbolic `MarkedOrbit a`, produces a `FlowCoordinates` chart `e` satisfying `ReturnChart`, `AnalyticAt` Poincaré return (with `e.poincare a.period 0 = 0` by `FlowCoordinates.poincare_zero`), `ContMDiffAt ... ω` slice into `TangentBundle`, and a radius `r > 0` where `trappedStable (e.poincare a.period) r ↔ x.2 = 0` near `0`; matches consumer `GE-S3-transverse` verbatim. |
| `GE-S3-transverse` | `GrassmannianYangyang.crossings` | **PASS** | Faithful to `paper/sections/03-conjugate-points.tex:186-192`; takes the exact chart `e` and witnesses `he` from `GE-S3-stable` together with `HasTransverseHomoclinic`, and produces an injective sequence `x : ℕ → ℝ` tending to `0` with `x n ≠ 0` and `C^1` transverse arcs `c` (`c 0 = (x n, 0)`, `(deriv c 0).2 ≠ 0`) lying in the global unstable manifold (`Approaches ... atBot`); allows negative multipliers and feeds `GE-S3-factor` in `GE-P3.4`. |
| `GE-S3-factor` | `GrassmannianYangyang.zeroGerm` | **PASS** | Faithful to `paper/sections/03-conjugate-points.tex:181-193`; complex-valued real-analytic germ `f : ℝ × ℝ → ℂ` at `0` vanishing along `y = 0` near `0` and with off-axis zeros accumulating at a punctured-neighborhood frequent set of `(x, 0)` vanishes in a neighborhood of `0`; strictly accommodates transverse crossing arcs from `GE-S3-transverse` and matches `GE-P3.4`. |
~~~

## 4. Independence

All analytic contribution events list Codex. Event 2401 assigns Antigravity to the four nodes. The reviewer disclaims authorship and has no contribution event. The resolver confirms Codex as the only author agent.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="analytic" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e["dispatch"],e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
2 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
39 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md []
1054 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S3-realize.md []
1588 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Analytic.lean ['GE-L3.3', 'GE-P3.4', 'GE-S3-clear', 'GE-S3-cone', 'GE-S3-continue', 'GE-S3-cut', 'GE-S3-factor', 'GE-S3-positive', 'GE-S3-realize', 'GE-S3-saturate', 'GE-S3-stable', 'GE-S3-transverse']
1820 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S3-cone.md ['GE-S3-cone', 'GE-L3.3', 'GE-S3-realize']
2159 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean ['GE-P3.4']
2225 contribution math_orchestrator ctx_e7ae844b6193 codex campaign/reuse-map.md ['GE-L3.3', 'GE-P3.4', 'GE-S3-clear', 'GE-S3-cone', 'GE-S3-continue', 'GE-S3-cut', 'GE-S3-factor', 'GE-S3-positive', 'GE-S3-realize', 'GE-S3-saturate', 'GE-S3-stable', 'GE-S3-transverse']
2241 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean ['GE-S3-factor', 'GE-S3-stable', 'GE-S3-transverse']
2401 lifecycle reviewer ctx_c76aff2037d2 antigravity  ['GE-P3.4', 'GE-S3-stable', 'GE-S3-transverse', 'GE-S3-factor']
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package analytic --stage statement --contributors codex --nodes GE-P3.4 GE-S3-stable GE-S3-transverse GE-S3-factor
exit 0
{"role": "reviewer", "agent": "antigravity", "model": "gemini-4-neon-medium", "effort": null, "fallback": null, "usage": "antigravity OK (max 50% (Claude and GPT models \u00b7 Weekly), 198s old)", "independence": {"scope": "node", "nodes": ["GE-P3.4", "GE-S3-stable", "GE-S3-transverse", "GE-S3-factor"], "authors": ["codex"]}, "usage_windows": [{"window": "session", "usedPercent": 19, "resetsAt": 1797213245000}, {"window": "weekly", "usedPercent": 6, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Weekly", "usedPercent": 6, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Five Hour", "usedPercent": 19, "resetsAt": 1797213245000}, {"window": "Claude and GPT models \u00b7 Weekly", "usedPercent": 50, "resetsAt": 1797294591000}, {"window": "Claude and GPT models \u00b7 Five Hour", "usedPercent": 0, "resetsAt": null}]}
~~~

## 5. Read-only probes

All four statement checks passed. GE-P3.4, GE-S3-stable and GE-S3-transverse retain the external proof dependencies listed below. All 26 report names resolved in source.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-P3.4
exit 0
# GE-P3.4: GrassmannianYangyang.analyticRigidity  [statement checked]
Statement inputs (recorded status): GE-D2-index audited, GE-D2-KS statement-frozen, GE-D1-admissible audited, GE-D1-liouville audited, GE-D1-metric audited, GE-D1-orbit audited, GE-D2-return statement-frozen, GE-D1-sphere audited, GE-D1-flow audited
Conditional: conditional on external stub(s) GE-T2.10, GE-X-abbondandoloMajer, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-swCriterion, GE-X-swOperator, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S3-stable
exit 0
# GE-S3-stable: GrassmannianYangyang.stableChart  [statement checked]
Statement inputs (recorded status): GE-D2-return statement-frozen, GE-D2-KS statement-frozen, GE-D1-metric audited, GE-D1-orbit audited, GE-D1-flow audited, GE-D1-sphere audited
Conditional: conditional on external stub(s) GE-X-abbondandoloMajer, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S3-transverse
exit 0
# GE-S3-transverse: GrassmannianYangyang.crossings  [statement checked]
Statement inputs (recorded status): GE-D2-KS statement-frozen, GE-D1-metric audited, GE-D1-orbit audited, GE-D2-return statement-frozen, GE-D1-flow audited, GE-D1-sphere audited
Conditional: conditional on external stub(s) GE-X-abbondandoloMajer, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S3-factor
exit 0
# GE-S3-factor: GrassmannianYangyang.zeroGerm  [statement checked]
Statement inputs (recorded status): none
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/analytic-bridges-statement-v1.md
exit 0
OK ../campaign/reviews/analytic-bridges-statement-v1.md: 26 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 26 distinct name(s), 26 found in sources, 0 by Lean probe, 0 unresolved
~~~

## Final comparison

The report and verdicts awaited publication at the final check. Intake reported exit 3 on the advance-due lock. I did not run publication or alter the lock.

~~~text
$ git rev-parse HEAD && shasum -a 256 campaign/reviews/analytic-bridges-statement-v1.md && git status --short -- campaign/reviews/analytic-bridges-statement-v1.md blueprint/nodes/GE-P3.4.md blueprint/nodes/GE-S3-stable.md blueprint/nodes/GE-S3-transverse.md blueprint/nodes/GE-S3-factor.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean && git diff --stat accd02dcce129a0ccc0df8da8befced8cb3e246f -- blueprint/nodes/GE-P3.4.md blueprint/nodes/GE-S3-stable.md blueprint/nodes/GE-S3-transverse.md blueprint/nodes/GE-S3-factor.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean && git diff --exit-code accd02dcce129a0ccc0df8da8befced8cb3e246f -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean
exit 0
773f69f35dfc812552fcb9741f646e7ab22757bd
c1e9559cf68cc4aade321d57ca7659f717f7809a233308c7d3a141f1e7df9b75  campaign/reviews/analytic-bridges-statement-v1.md
 M blueprint/nodes/GE-P3.4.md
 M blueprint/nodes/GE-S3-factor.md
 M blueprint/nodes/GE-S3-stable.md
 M blueprint/nodes/GE-S3-transverse.md
?? campaign/reviews/analytic-bridges-statement-v1.md
 blueprint/nodes/GE-P3.4.md          | 2 ++
 blueprint/nodes/GE-S3-factor.md     | 2 ++
 blueprint/nodes/GE-S3-stable.md     | 2 ++
 blueprint/nodes/GE-S3-transverse.md | 2 ++
 4 files changed, 8 insertions(+)
~~~
