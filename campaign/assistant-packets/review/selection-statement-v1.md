# Selection · statement intake

Paper coordinator Run `run_cef001381d97` · 2026-12-13 · handoff `msg_6fc8c399c528`. I authored neither target.

- GE-S5-distinct — mechanically ready to freeze
- GE-S5-residual — mechanically ready to freeze

## 1. Receipt

All four candidate hashes match. The report in 9cb397126 and the working copy both match the handoff digest.

~~~text
$ shasum -a 256 campaign/reviews/selection-statement-v1.md
exit 0
89c1133bd0b0721be71cb734494b256bcfb0eb54c6feff9b45a8d650b2ebb796  campaign/reviews/selection-statement-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/selection-statement-v1.md --strict
exit 0
ok        line 17: blueprint/nodes/GE-S5-distinct.md 2a47a7d4d61cbd35b0932337ab0ed96ec459920fddb14729ddde730aebc1ede9
ok        line 18: blueprint/nodes/GE-S5-residual.md 496214468d5812c5c5b1c1b411985e5ae8929cbdce35deb08d9b7f2c18b5a1b0
ok        line 19: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean 50dd21b126b70a408fafeb005f63794da33d956d9819b951a13d8e52f7f824a9
ok        line 20: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean 0d46a4715d31965c092b7b7b080e6d482e36e601cbfe5343746e8e49801ab042
check-receipt: 4 hash claims, 0 mismatches, 0 unchecked
~~~

~~~text
$ git show 9cb397126:campaign/reviews/selection-statement-v1.md | shasum -a 256 && git diff --exit-code 9cb397126 -- campaign/reviews/selection-statement-v1.md blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean
exit 0
89c1133bd0b0721be71cb734494b256bcfb0eb54c6feff9b45a8d650b2ebb796  -
~~~

## 2. Candidate comparison

The published review adds one line to each node. Both modules remain unchanged.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor f826ce2801be191335a278c6ced442c8a26a2231 HEAD && git status --short -- campaign/reviews/selection-statement-v1.md blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean
exit 0
1691f155a725e38af08ca0bf670a1929515fc658
~~~

~~~text
$ git diff --stat f826ce2801be191335a278c6ced442c8a26a2231 HEAD -- blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean
exit 0
 blueprint/nodes/GE-S5-distinct.md | 1 +
 blueprint/nodes/GE-S5-residual.md | 1 +
 2 files changed, 2 insertions(+)
~~~

~~~text
$ git diff --stat f826ce2801be191335a278c6ced442c8a26a2231 -- blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean
exit 0
 blueprint/nodes/GE-S5-distinct.md | 1 +
 blueprint/nodes/GE-S5-residual.md | 1 +
 2 files changed, 2 insertions(+)
~~~

~~~text
$ git diff --exit-code f826ce2801be191335a278c6ced442c8a26a2231 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean
exit 0
~~~

## 3. Review logs

Both verdict lines match the Dispatch, path and statement scope exactly. The reviewer addresses the residual statement’s division warning on line 34.

~~~text
$ python3 -c 'import pathlib,subprocess
line="- 2026-12-13 | reviewer: ctx_53f28653138d | scope: statement | verdict: pass | campaign/reviews/selection-statement-v1.md"
print(line)
for p in ['"'"'blueprint/nodes/GE-S5-distinct.md'"'"', '"'"'blueprint/nodes/GE-S5-residual.md'"'"']:
 old=subprocess.check_output(["git","show","f826ce2801be191335a278c6ced442c8a26a2231:"+p])
 new=pathlib.Path(p).read_bytes()
 assert new==old+(line+"\n").encode()
 assert new.split(b"## Review log\n")[1].strip()==line.encode()
 print(p,"sole review entry, no other byte changes")'
exit 0
- 2026-12-13 | reviewer: ctx_53f28653138d | scope: statement | verdict: pass | campaign/reviews/selection-statement-v1.md
blueprint/nodes/GE-S5-distinct.md sole review entry, no other byte changes
blueprint/nodes/GE-S5-residual.md sole review entry, no other byte changes
~~~

~~~text
$ grep -nE "Independence:|^### .*PASS|divByZero|natSub" campaign/reviews/selection-statement-v1.md
exit 0
6:- Independence: I authored nothing in the `selection` package (recorded authors are `codex/gpt-6.3-astra`). I wrote no proof, proof scratch, or compiler proof experiment.
29:   - Complete unelided elaborated type printed: zero elisions (`⋯`), no printer failure or fallback marker, no Lean semantic warnings (`divByZero`, `natSub`, etc.).
34:   - Checker warning `divByZero: x / 0 = 0`: occurs only at `1 / ((↑n : ℝ) + 1)` for `n : ℕ`. Since `(↑n : ℝ) + 1 ≥ 1 > 0`, the denominator is never zero; intended and safe.
48:### `GE-S5-distinct` (`GrassmannianYangyang.distinctOrbitImages`): PASS
63:### `GE-S5-residual` (`GrassmannianYangyang.residualApproximation`): PASS
~~~

## 4. Independence

Event 1649 records both targets under a Codex contributor. All other recorded contributors also used Codex. The Antigravity reviewer disclaims authorship and has no contribution event.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="selection" and (e["kind"]=="contribution" or (e["summary"].startswith("launched") and (e.get("role")!="reviewer" or e.get("dispatch")=="ctx_53f28653138d"))):
  print(i,e["kind"],e["role"],e["dispatch"],e.get("agent"),e.get("evidence",e.get("review_nodes","")))'
exit 0
17 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md
28 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem11.lean
49 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md
803 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md
916 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S4-Bonahon.md
986 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S5-move.md
1062 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S5-limit.md
1553 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Selection.lean
1649 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean
1657 lifecycle reviewer ctx_53f28653138d antigravity
~~~

~~~text
$ sed -n "1649p" campaign/events.jsonl
exit 0
{"at": "2026-12-13T23:43:11+00:00", "kind": "contribution", "summary": "freeze candidates", "package": "selection", "evidence": "formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean", "evidence_sha256": "50dd21b126b70a408fafeb005f63794da33d956d9819b951a13d8e52f7f824a9", "nodes": ["GE-S5-distinct", "GE-S5-residual"], "role": "coordinator_assistant", "agent": "codex", "model": "gpt-6.3-astra", "effort": "medium", "dispatch": "ctx_8faa6c2760cb", "task": "task_318e86c786c2"}
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package selection --stage statement --contributors codex --nodes GE-S5-distinct GE-S5-residual
exit 0
{"role": "reviewer", "agent": "antigravity", "model": "gemini-4-neon-medium", "effort": null, "fallback": null, "usage": "antigravity OK (max 50% (Claude and GPT models \u00b7 Weekly), 76s old)", "independence": {"scope": "node", "nodes": ["GE-S5-distinct", "GE-S5-residual"], "authors": ["codex"]}, "usage_windows": [{"window": "session", "usedPercent": 9, "resetsAt": 1797213245000}, {"window": "weekly", "usedPercent": 3, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Weekly", "usedPercent": 3, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Five Hour", "usedPercent": 9, "resetsAt": 1797213245000}, {"window": "Claude and GPT models \u00b7 Weekly", "usedPercent": 50, "resetsAt": 1797294591000}, {"window": "Claude and GPT models \u00b7 Five Hour", "usedPercent": 0, "resetsAt": null}]}
~~~

## 5. Read-only probes

Both statement probes passed. The residual proof remains conditional on the listed stubs. The name scan exited 1. Ten names resolved in source. The two remaining tokens on line 29 are probe warning labels. divByZero denotes HDiv.hDiv and natSub denotes HSub.hSub on Nat. The probe source confirms both, so neither indicates a missing declaration. The fallback import failed on a duplicate declaration.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S5-distinct
exit 0
# GE-S5-distinct: GrassmannianYangyang.distinctOrbitImages  [statement checked]
Statement inputs (recorded status): GE-D1-sym accepted, GE-D1-liouville accepted, GE-D1-base accepted, GE-D1-flow accepted, GE-D1-metric accepted, GE-D1-orbit accepted, GE-D1-reverse accepted, GE-D1-sphere accepted, GE-D1-region accepted, GE-D4-chi accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S5-residual
exit 0
# GE-S5-residual: GrassmannianYangyang.residualApproximation  [statement checked]
Statement inputs (recorded status): GE-D1-region accepted, GE-D2-ref accepted, GE-D1-liouville accepted, GE-D4-chi accepted, GE-D1-metric accepted, GE-D1-orbit accepted, GE-D1-sphere accepted, GE-D2-radial accepted
Conditional: conditional on external stub(s) GE-S4-Bonahon, GE-S6-GB, GE-X-greenLine, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-primeReturnPerturbation, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
Check that each of these is intended:
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/selection-statement-v1.md
exit 1
FAIL ../campaign/reviews/selection-statement-v1.md: 2 of 12 name(s) unresolved: divByZero (line 29); natSub (line 29)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-5aailrog/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-5aailrog/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 12 distinct name(s), 10 found in sources, 0 by Lean probe, 2 unresolved
~~~

~~~text
$ grep -nE "divByZero|natSub" /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/BlueprintProbe.lean.in && grep -n "^statement_inputs:" blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md
exit 0
377:    if c == ``HSub.hSub && ty == ``Nat then acc := acc.insert `natSub
379:    if c == ``HDiv.hDiv && ty != ``Nat && ty != ``Int then acc := acc.insert `divByZero
blueprint/nodes/GE-S5-distinct.md:7:statement_inputs: [GE-D1-sym, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-orbit, GE-D1-reverse, GE-D1-sphere, GE-D1-region, GE-D4-chi]
blueprint/nodes/GE-S5-residual.md:7:statement_inputs: [GE-D1-region, GE-D2-ref, GE-D1-liouville, GE-D4-chi, GE-D1-metric, GE-D1-orbit, GE-D1-sphere, GE-D2-radial]
~~~

~~~text
$ head -1 formalization_Yangyang/.lake/blueprint-check/report-names-5aailrog/report-names.log
exit 0
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-5aailrog/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
~~~
