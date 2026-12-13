# Measures · first statement batch

Prepared for paper coordinator Run `run_cef001381d97` by Dispatch `ctx_638567d05962`, 2026-12-13. I authored none of the targets. This packet covers statement intake only.

## Readiness

All eight modules match the candidate. Each node gained exactly its statement verdict. The report name scan has exceptions detailed below. They concern evidence citations and notation. No target declaration failed its statement probe.

- GE-D2-cover — mechanically ready to freeze
- GE-S2-liouville — mechanically ready to freeze
- GE-S2-cont — mechanically ready to freeze
- GE-S2-weak — mechanically ready to freeze
- GE-S2-graph — mechanically ready to freeze
- GE-S2-disint — mechanically ready to freeze
- GE-S2-generator — mechanically ready to freeze
- GE-L2.1 — mechanically ready to freeze

## 1. Receipt

The report in ed729a88f and the working copy match the supplied SHA-256. Strict checking recognized zero claims because the report lists 16-digit prefixes. Direct hashing of all eight candidate blobs verifies every reported prefix.

~~~text
$ git show ed729a88f:campaign/reviews/measures-statement-v1-batch1.md | shasum -a 256 && shasum -a 256 campaign/reviews/measures-statement-v1-batch1.md
exit 0
a81fc8016c516d227e405d34d0069a52f413dfe992c0b1ce5b6549d299a7db93  -
a81fc8016c516d227e405d34d0069a52f413dfe992c0b1ce5b6549d299a7db93  campaign/reviews/measures-statement-v1-batch1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/measures-statement-v1-batch1.md --strict
exit 0
check-receipt: 0 hash claims, 0 mismatches, 0 unchecked
~~~

~~~text
$ python3 -c 'import re,hashlib,subprocess
rows=re.findall(r"^\| (GE-\S+) \| `(Frozen/\S+lean)` \| `([a-f0-9]+)`",open("campaign/reviews/measures-statement-v1-batch1.md").read(),re.M)
assert len(rows)==8
for n,m,h in rows:
 b=subprocess.check_output(["git","show","7f021187aa1940e3fa814afad3e71122a1b3128c:formalization_Yangyang/GrassmannianYangyang/"+m])
 s=hashlib.sha256(b).hexdigest()
 print(n,m,h,s)
 assert s.startswith(h)'
exit 0
GE-D2-cover Frozen/Paper/OrientationCover.lean 51faa953b035226c 51faa953b035226cece86e2ec07caf65d8d1571330818ee5f4fd919f4211eb14
GE-S2-liouville Frozen/Paper/LiouvilleAdmissible.lean e0b56ec74a1397dd e0b56ec74a1397dd8fb5b2fb28f1a1014d06bfa3a1c0f1fab6b573d6a59624a8
GE-S2-cont Frozen/Paper/WeakContinuity.lean ba6c35ad0c5c29c5 ba6c35ad0c5c29c5bbc2c9954e2ec6b78136facc9226ac4ea04194ad7ad9d5bc
GE-S2-weak Frozen/Paper/WeakLimits.lean f656eef6f13d7fc5 f656eef6f13d7fc5258e2d06c866da47c26f52ecfad9ae6ea34e02b61b605955
GE-S2-graph Frozen/Paper/ClosedGraph.lean e0b3a3e707f90253 e0b3a3e707f90253ded8c57f80384941d29d1282b50a50714efdaaaf52e434e7
GE-S2-disint Frozen/Paper/Disintegration.lean da71036b32a1b85d da71036b32a1b85df344491842e72bcdb7fdc5a9eae23d86e1d4af578a4bb116
GE-S2-generator Frozen/Paper/GeneratorInvariance.lean 063ca3129171f992 063ca3129171f9921f9e3a0adf7e6a950720620ca5a275ad2603d17d8f9b714c
GE-L2.1 Frozen/Paper/Lemma21.lean 378c3a3f45aa0733 378c3a3f45aa07338ec00481f0ff8b22163bde1c9fd7b32cade04812d7b43491
~~~

## 2. Candidate comparison

The coordinator’s e8e205364 edits predate the candidate. Only ed729a88f touched these paths between candidate and audit. No frozen module changed. The working tree matches the audited paths at HEAD.

~~~text
$ git rev-parse HEAD
exit 0
638b2d58ba3881cd3382053440cf4aacda1e1b0c
~~~

~~~text
$ git merge-base --is-ancestor e8e205364 7f021187aa1940e3fa814afad3e71122a1b3128c && git merge-base --is-ancestor 7f021187aa1940e3fa814afad3e71122a1b3128c ed729a88f && git merge-base --is-ancestor ed729a88f HEAD
exit 0
~~~

~~~text
$ git diff --stat 7f021187aa1940e3fa814afad3e71122a1b3128c HEAD -- blueprint/nodes/GE-D2-cover.md blueprint/nodes/GE-S2-liouville.md blueprint/nodes/GE-S2-cont.md blueprint/nodes/GE-S2-weak.md blueprint/nodes/GE-S2-graph.md blueprint/nodes/GE-S2-disint.md blueprint/nodes/GE-S2-generator.md blueprint/nodes/GE-L2.1.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGraph.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeneratorInvariance.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma21.lean
exit 0
 blueprint/nodes/GE-D2-cover.md     | 1 +
 blueprint/nodes/GE-L2.1.md         | 1 +
 blueprint/nodes/GE-S2-cont.md      | 1 +
 blueprint/nodes/GE-S2-disint.md    | 1 +
 blueprint/nodes/GE-S2-generator.md | 1 +
 blueprint/nodes/GE-S2-graph.md     | 1 +
 blueprint/nodes/GE-S2-liouville.md | 1 +
 blueprint/nodes/GE-S2-weak.md      | 1 +
 8 files changed, 8 insertions(+)
~~~

~~~text
$ git log --oneline 7f021187aa1940e3fa814afad3e71122a1b3128c..HEAD -- blueprint/nodes/GE-D2-cover.md blueprint/nodes/GE-S2-liouville.md blueprint/nodes/GE-S2-cont.md blueprint/nodes/GE-S2-weak.md blueprint/nodes/GE-S2-graph.md blueprint/nodes/GE-S2-disint.md blueprint/nodes/GE-S2-generator.md blueprint/nodes/GE-L2.1.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGraph.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeneratorInvariance.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma21.lean
exit 0
ed729a88f Record the measures batch-1 statement review (PASS x8)
~~~

~~~text
$ git diff --exit-code HEAD -- blueprint/nodes/GE-D2-cover.md blueprint/nodes/GE-S2-liouville.md blueprint/nodes/GE-S2-cont.md blueprint/nodes/GE-S2-weak.md blueprint/nodes/GE-S2-graph.md blueprint/nodes/GE-S2-disint.md blueprint/nodes/GE-S2-generator.md blueprint/nodes/GE-L2.1.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGraph.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeneratorInvariance.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma21.lean campaign/reviews/measures-statement-v1-batch1.md
exit 0
~~~

~~~text
$ git diff --exit-code 638b2d58b -- blueprint/nodes/GE-D2-cover.md blueprint/nodes/GE-S2-liouville.md blueprint/nodes/GE-S2-cont.md blueprint/nodes/GE-S2-weak.md blueprint/nodes/GE-S2-graph.md blueprint/nodes/GE-S2-disint.md blueprint/nodes/GE-S2-generator.md blueprint/nodes/GE-L2.1.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGraph.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeneratorInvariance.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma21.lean campaign/reviews/measures-statement-v1-batch1.md
exit 0
~~~

## 3. Review logs

Each log contains one matching verdict. A byte comparison also checks that the entire change is the appended line.

~~~text
$ grep -E '^- Independence:|^\| GE-.*PASS' campaign/reviews/measures-statement-v1-batch1.md
exit 0
- Independence: I authored nothing in the measures package. I wrote no proof, proof scratch or compiler proof experiment.
| GE-D2-cover | PASS |
| GE-S2-liouville | PASS |
| GE-S2-cont | PASS (consumer check: only spray and radial-flow continuity needed) |
| GE-S2-weak | PASS |
| GE-S2-graph | PASS |
| GE-S2-disint | PASS |
| GE-S2-generator | PASS (consistent with `59d0375b9`, `Integrable` hypothesis present) |
| GE-L2.1 | PASS |
~~~

~~~text
$ python3 -c 'import subprocess
line="- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md"
print(line)
for p in "blueprint/nodes/GE-D2-cover.md blueprint/nodes/GE-S2-liouville.md blueprint/nodes/GE-S2-cont.md blueprint/nodes/GE-S2-weak.md blueprint/nodes/GE-S2-graph.md blueprint/nodes/GE-S2-disint.md blueprint/nodes/GE-S2-generator.md blueprint/nodes/GE-L2.1.md".split():
 old,new=[subprocess.check_output(["git","show",rev+":"+p]) for rev in ["7f021187aa1940e3fa814afad3e71122a1b3128c","HEAD"]]
 log=new.decode().split("## Review log\n")[1].strip().splitlines()
 assert log==[line] and new==old+(line+"\n").encode(),p
 print(p,"sole matching verdict, no other byte changes")'
exit 0
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
blueprint/nodes/GE-D2-cover.md sole matching verdict, no other byte changes
blueprint/nodes/GE-S2-liouville.md sole matching verdict, no other byte changes
blueprint/nodes/GE-S2-cont.md sole matching verdict, no other byte changes
blueprint/nodes/GE-S2-weak.md sole matching verdict, no other byte changes
blueprint/nodes/GE-S2-graph.md sole matching verdict, no other byte changes
blueprint/nodes/GE-S2-disint.md sole matching verdict, no other byte changes
blueprint/nodes/GE-S2-generator.md sole matching verdict, no other byte changes
blueprint/nodes/GE-L2.1.md sole matching verdict, no other byte changes
~~~

## 4. Independence

The measures events identify Claude as the reviewer. The lead, workers and draft contributors used Antigravity or Codex. The reviewer disclaims authorship above, and no package contribution is attributed to that Dispatch.

~~~text
$ python3 -c 'import json
for k,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="measures" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(k,e["kind"],e["role"],e["dispatch"],e.get("agent"),e.get("evidence",e.get("review_nodes","")))'
exit 0
16 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md
48 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md
802 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md
813 lifecycle lead ctx_842d321192f9 antigravity
823 lifecycle worker_hard ctx_dfccc5590430 antigravity
827 lifecycle worker_routine ctx_423f07c4fb06 antigravity
909 lifecycle worker_hard ctx_a35806ec36fa codex
912 lifecycle worker_routine ctx_863f04a3ad6b codex
942 lifecycle reviewer ctx_96513bc5d4e0 claude ['GE-D2-cover', 'GE-S2-liouville', 'GE-S2-cont', 'GE-S2-weak', 'GE-S2-graph', 'GE-S2-disint', 'GE-S2-generator', 'GE-L2.1']
965 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md
~~~

## 5. Read-only statement and report checks

Each probe exited 0 and reported accepted statement inputs. GE-S2-liouville and GE-L2.1 carry the checker’s separate proof dependency notice for GE-X-liouville.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-D2-cover
exit 0
# GE-D2-cover: GrassmannianYangyang.orientationCover  [statement checked]
Statement inputs (recorded status): GE-D1-metric accepted, GE-D1-sphere accepted
GE-D2-cover: 1 consumer-use block(s) elaborate downstream (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/consumer-uses-63s7sqwi/consumer-uses.log)
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-liouville
exit 0
# GE-S2-liouville: GrassmannianYangyang.liouvilleMemAdmissible  [statement checked]
Statement inputs (recorded status): GE-D1-admissible accepted, GE-D1-liouville accepted, GE-D1-metric accepted, GE-D1-sphere accepted
Conditional: conditional on external stub(s) GE-X-liouville (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-cont
exit 0
# GE-S2-cont: GrassmannianYangyang.weakContinuityMeasures  [statement checked]
Statement inputs (recorded status): GE-D1-normal accepted, GE-D1-area accepted, GE-D1-liouville accepted, GE-D2-radial accepted, GE-D1-flow accepted, GE-D1-metric accepted, GE-D1-sphere accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-weak
exit 0
# GE-S2-weak: GrassmannianYangyang.weakLimitsInvariant  [statement checked]
Statement inputs (recorded status): GE-D1-flow accepted, GE-D1-reverse accepted, GE-D1-base accepted, GE-D2-radial accepted, GE-D1-metric accepted, GE-D1-sphere accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-graph
exit 0
# GE-S2-graph: GrassmannianYangyang.admissibleClosedGraph  [statement checked]
Statement inputs (recorded status): GE-D1-admissible accepted, GE-D2-radial accepted, GE-D1-metric accepted, GE-D1-sphere accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-disint
exit 0
# GE-S2-disint: GrassmannianYangyang.disintegrationAdmissible  [statement checked]
Statement inputs (recorded status): GE-D1-admissible accepted, GE-D1-angle accepted, GE-D1-normal accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-base accepted, GE-D1-reverse accepted, GE-D1-area accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-generator
exit 0
# GE-S2-generator: GrassmannianYangyang.generatorInvariance  [statement checked]
Statement inputs (recorded status): GE-D1-flow accepted, GE-D2-radial accepted, GE-D1-metric accepted, GE-D1-sphere accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-L2.1
exit 0
# GE-L2.1: GrassmannianYangyang.lemma21WeakLimitsClosedGraph  [statement checked]
Statement inputs (recorded status): GE-D1-admissible accepted, GE-D1-liouville accepted, GE-D2-radial accepted, GE-D1-flow accepted, GE-D1-base accepted, GE-D1-reverse accepted, GE-D1-metric accepted, GE-D1-sphere accepted
Conditional: conditional on external stub(s) GE-X-liouville (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/measures-statement-v1-batch1.md
exit 1
FAIL ../campaign/reviews/measures-statement-v1-batch1.md: 10 of 31 name(s) unresolved: GrassmannianEquidistribution.OrientationLift (line 36); OrientationCoverData (line 36); measureLift (line 36); orientationSheetLift (line 36); liouville_mem_admissible (line 36); TauCeti.MetricCInfty (line 37); GrassmannianEquidistribution.Surface (line 37); integral_disintegrate (line 37); SmoothOnSphere (line 37); dA_g (line 132)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-z47t716x/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-z47t716x/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 31 distinct name(s), 21 found in sources, 0 by Lean probe, 10 unresolved
~~~

~~~text
$ head -1 formalization_Yangyang/.lake/blueprint-check/report-names-z47t716x/report-names.log
exit 0
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-z47t716x/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
~~~

### Report name exceptions

The scan exited 1. Nine flagged spans quote earlier preparation issues on lines 36–37. The tenth is area notation on line 132. The fallback import encountered a duplicate declaration. The following are likely referents, with the relevant source lines below. I treated these exceptions as non-blocking for the eight statements, consistent with the coordinator’s citation disposition. The report itself still fails the literal name check.

| Report span | Likely referent |
| --- | --- |
| `GrassmannianEquidistribution.OrientationLift` | Namespace containing `GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted`. |
| `OrientationCoverData` | Proposed structure. The actual tuple is returned by `GrassmannianYangyang.orientationCover`. |
| `measureLift` | Proposed field implemented by `GrassmannianEquidistribution.TwoSheeted.lift` applied to `OrientationLift.sphereTwoSheeted g`. |
| `orientationSheetLift` | Proposed GE-S2-sheet theorem outside this batch. Corresponding results include `GrassmannianEquidistribution.OrientationLift.lift_integral` and `GrassmannianEquidistribution.OrientationLift.lift_admissible`. |
| `liouville_mem_admissible` | `GrassmannianYangyang.liouvilleMemAdmissible`. |
| `TauCeti.MetricCInfty` | Scope enabling `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology` and `t2Space_chartCk`. |
| `GrassmannianEquidistribution.Surface` | Namespace containing `GrassmannianEquidistribution.Surface.integral_flowDerivative_zero`. |
| `integral_disintegrate` | `GrassmannianEquidistribution.SmoothMetric.integral_disintegrate_admissible`. |
| `SmoothOnSphere` | Proposed predicate. `GrassmannianYangyang.generatorInvariance` uses explicit `ContMDiff` hypotheses on ambient test functions. |
| `dA_g` | Area notation corresponding to `GrassmannianYangyang.area g`. |

~~~text
$ git grep -nE "^namespace GrassmannianEquidistribution.(Surface|OrientationLift)|^theorem (integral_disintegrate_admissible|integral_flowDerivative_zero|sphereTwoSheeted|lift_integral|lift_admissible)|^def lift |^abbrev (area$|orientationCover)|ContMDiff .*∞ F|^theorem liouvilleMemAdmissible" 7f021187aa1940e3fa814afad3e71122a1b3128c -- formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakContinuity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/WeakLimits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGraph.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Disintegration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeneratorInvariance.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Lemma21.lean
exit 0
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean:68:def lift (h : TwoSheeted p d) (μ : ProbabilityMeasure Y) : ProbabilityMeasure X :=
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:52:theorem integral_disintegrate_admissible (h : μ ∈ g.admissible) {E : Type*}
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:12:namespace GrassmannianEquidistribution.OrientationLift
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:39:theorem sphereTwoSheeted : TwoSheeted (sphereProjection g) (sphereDeck g) := by
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:15:namespace GrassmannianEquidistribution.OrientationLift
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:43:theorem lift_integral (μ : ProbabilityMeasure g.Sphere) (f : C((gu).Sphere, ℝ))
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:52:theorem lift_admissible {μ : ProbabilityMeasure g.Sphere} (h : μ ∈ g.admissible) :
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean:20:namespace GrassmannianEquidistribution.Surface
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean:72:theorem integral_flowDerivative_zero {μ : Measure SM} [IsFiniteMeasure μ]
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Area.lean:17:abbrev area
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeneratorInvariance.lean:35:          ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeneratorInvariance.lean:42:        ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeneratorInvariance.lean:47:        ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean:20:theorem liouvilleMemAdmissible
7f021187aa1940e3fa814afad3e71122a1b3128c:formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean:24:abbrev orientationCover
~~~

~~~text
$ sed -n "345,349p" formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean
exit 0
scoped[TauCeti.MetricCInfty] attribute [instance]
  Bundle.ContMDiffRiemannianMetric.chartCInftyTopology

scoped[TauCeti.MetricCInfty] attribute [instance]
  Bundle.ContMDiffRiemannianMetric.t2Space_chartCk
~~~
