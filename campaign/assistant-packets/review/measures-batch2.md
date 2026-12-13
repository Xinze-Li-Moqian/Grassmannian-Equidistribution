# Measures · second statement batch

For paper coordinator Run `run_cef001381d97` · 2026-12-13 · intake handoff `msg_8cf38087cb80`. I authored neither target. This packet covers statement intake only.

- GE-S2-sheet — mechanically ready to freeze
- GE-L2.2 — mechanically ready to freeze

The report and verdict lines were committed at `4a6e87cda` during the audit. The final comparison verifies the committed material.

## 1. Strict receipt

The report matches the handoff SHA-256. All seven claims match the candidate, with no mismatches or unchecked entries.

~~~text
$ shasum -a 256 campaign/reviews/measures-statement-v1-batch2.md
exit 0
84ddf767af9ffcdfd98ff221c3991b66f5fc9f15ceb09b49f1aa90eea528a6b0  campaign/reviews/measures-statement-v1-batch2.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/measures-statement-v1-batch2.md --strict
exit 0
ok        line 17: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean b02db6b0bc925ba8b94126128327abaa1ecdf965758e13a7b91d29efe456403b
ok        line 18: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean 735b41f3c1a265c8cad92b70b14d5b05136439055aebc026b34ca385bbc0dae8
ok        line 19: blueprint/nodes/GE-S2-sheet.md 65c4db75308a25e52faaf7f2c9eb0fd33556fda8355e742958820ed72680ce56
ok        line 20: blueprint/nodes/GE-L2.2.md 228c107d379bb8fbf3207e46710afb5636f8b0578eaa56d59e754e6b194bb5e8
ok        line 21: overleaf/sections/02-preliminaries.tex b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376
ok        line 22: paper/sections/02-preliminaries.tex d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99
ok        line 23: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean 51faa953b035226cece86e2ec07caf65d8d1571330818ee5f4fd919f4211eb14
check-receipt: 7 hash claims, 0 mismatches, 0 unchecked
~~~

## 2. Candidate comparison

The candidate is an ancestor of the audited HEAD. The committed diff contains one added line per node. The working copy agrees with HEAD. Both frozen modules, the orientation cover dependency and both source files are unchanged.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor 504771b4cb0f7b0666c66f3cd1cdea07378344ae HEAD && git status --short -- campaign/reviews/measures-statement-v1-batch2.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean blueprint/nodes/GE-S2-sheet.md blueprint/nodes/GE-L2.2.md overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean
exit 0
4a6e87cda941e3fc9cc1b4230b8a33976a89dcc3
~~~

~~~text
$ git log -1 --oneline -- campaign/reviews/measures-statement-v1-batch2.md && git diff --exit-code 4a6e87cda -- campaign/reviews/measures-statement-v1-batch2.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean blueprint/nodes/GE-S2-sheet.md blueprint/nodes/GE-L2.2.md overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean
exit 0
4a6e87cda Record unedited measures-statement-v1-batch2 review (GE-S2-sheet PASS, GE-L2.2 PASS)
~~~

~~~text
$ git diff --stat 504771b4cb0f7b0666c66f3cd1cdea07378344ae HEAD -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean blueprint/nodes/GE-S2-sheet.md blueprint/nodes/GE-L2.2.md
exit 0
 blueprint/nodes/GE-L2.2.md     | 1 +
 blueprint/nodes/GE-S2-sheet.md | 1 +
 2 files changed, 2 insertions(+)
~~~

~~~text
$ git diff --stat 504771b4cb0f7b0666c66f3cd1cdea07378344ae -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean blueprint/nodes/GE-S2-sheet.md blueprint/nodes/GE-L2.2.md overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean
exit 0
 blueprint/nodes/GE-L2.2.md     | 1 +
 blueprint/nodes/GE-S2-sheet.md | 1 +
 2 files changed, 2 insertions(+)
~~~

~~~text
$ git diff --exit-code 504771b4cb0f7b0666c66f3cd1cdea07378344ae -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SheetLift.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationDoubleCover.lean overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean
exit 0
~~~

## 3. Review logs

Each node contains one matching verdict. The byte comparison rules out any other edits. The reviewer addresses the sheet probe’s division flag on line 59.

~~~text
$ python3 -c 'import pathlib,subprocess
line="- 2026-12-13 | reviewer: ctx_91f5356f21ee | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch2.md"
print(line)
for p in ['"'"'blueprint/nodes/GE-S2-sheet.md'"'"', '"'"'blueprint/nodes/GE-L2.2.md'"'"']:
 old=subprocess.check_output(["git","show","504771b4cb0f7b0666c66f3cd1cdea07378344ae:"+p])
 new=pathlib.Path(p).read_bytes()
 assert new==old+(line+"\n").encode()
 assert new.split(b"## Review log\n")[1].strip()==line.encode()
 print(p,"sole review entry, no other byte changes")'
exit 0
- 2026-12-13 | reviewer: ctx_91f5356f21ee | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch2.md
blueprint/nodes/GE-S2-sheet.md sole review entry, no other byte changes
blueprint/nodes/GE-L2.2.md sole review entry, no other byte changes
~~~

~~~text
$ grep -nE '^- Independence:|^\| GE-.*PASS|^1\. .*divByZero' campaign/reviews/measures-statement-v1-batch2.md
exit 0
7:- Independence: I authored nothing in the measures package, including the inputs reviewed here.
59:1. **Sheet-averaging integral formula.** For every probability μ and every f in C(S_ĝ, ℝ), with any right inverse s of Π: ∫ f dμ̂ = ∫ (f(s z) + f(τ s z))/2 dμ. This matches the source formula (see the section above). The `/ 2` is division by the literal `(2 : ℝ)`, so the divByZero flag is harmless. The integrals are Bochner integrals of bounded continuous functions on compact spaces against probability measures, so they are integrable and the junk value 0 never arises.
103:| GE-S2-sheet | `GrassmannianYangyang.orientationSheetLift` | PASS |
104:| GE-L2.2 | `GrassmannianYangyang.orientationDoubleCover` | PASS |
~~~

## 4. Independence

The reviewer used Claude and disclaimed authorship. The registered measures lead, workers and contributors used Antigravity or Codex. No contribution event names the reviewer.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="measures" and (e["kind"]=="contribution" or (e["summary"].startswith("launched") and (e.get("role")!="reviewer" or e.get("dispatch")=="ctx_91f5356f21ee"))):
  print(i,e["kind"],e["role"],e["dispatch"],e.get("agent"),e.get("evidence",e.get("review_nodes","")))'
exit 0
16 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md
48 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md
802 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md
813 lifecycle lead ctx_842d321192f9 antigravity
823 lifecycle worker_hard ctx_dfccc5590430 antigravity
827 lifecycle worker_routine ctx_423f07c4fb06 antigravity
909 lifecycle worker_hard ctx_a35806ec36fa codex
912 lifecycle worker_routine ctx_863f04a3ad6b codex
965 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md
1157 lifecycle reviewer ctx_91f5356f21ee claude ['GE-S2-sheet', 'GE-L2.2']
1187 lifecycle worker_routine ctx_fa3892222b58 antigravity
1191 lifecycle worker_routine ctx_b149e216ecd3 codex
~~~

## 5. Read-only probes

Both statements checked with accepted inputs. The name scan resolved all ten distinct names in the report.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-sheet
exit 0
# GE-S2-sheet: GrassmannianYangyang.orientationSheetLift  [statement checked]
Statement inputs (recorded status): GE-D2-cover accepted, GE-D1-area accepted, GE-D1-flow accepted, GE-D1-reverse accepted, GE-D1-admissible accepted, GE-D1-liouville accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-base accepted, GE-D1-normal accepted
Check that each of these is intended:
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-L2.2
exit 0
# GE-L2.2: GrassmannianYangyang.orientationDoubleCover  [statement checked]
Statement inputs (recorded status): GE-D2-cover accepted, GE-D1-admissible accepted, GE-D1-normal accepted, GE-D1-liouville accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-base accepted, GE-D1-area accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/measures-statement-v1-batch2.md
exit 0
OK ../campaign/reviews/measures-statement-v1-batch2.md: 10 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 10 distinct name(s), 10 found in sources, 0 by Lean probe, 0 unresolved
~~~
