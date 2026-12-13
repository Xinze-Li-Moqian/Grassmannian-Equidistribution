# Jacobi index · acceptance intake

Paper coordinator Run `run_cef001381d97` · 2026-12-13 · intake handoff `msg_9313649ff03b`. I authored none of these targets. The independent review and integration manifest supply the proof evidence. No build or proof audit was rerun.

Under the coordinator’s recorded path-dependency disposition, these are the mechanical results. The original integration verdict remains FAIL. At the audited HEAD the report was untracked and the verdict lines were uncommitted. Include those verified bytes in publication.

- GE-D2-index — mechanically ready for acceptance, unconditional
- GE-L2.3 — mechanically ready for acceptance, conditional only on GE-X-morseIndex
- GE-L2.4 — mechanically ready for acceptance, conditional only on GE-X-morseIndex

## 1. Strict receipt

Sixteen candidate hashes match. The sole unchecked claim on line 39 is the later manifest. Its working copy and blob at ee8788a3a50f both match the reported digest. The report matches the handoff hash.

~~~text
$ shasum -a 256 campaign/reviews/jacobi-index-acceptance.md campaign/reviews/jacobi-index-integration.json && git show ee8788a3a50f:campaign/reviews/jacobi-index-integration.json | shasum -a 256
exit 0
0c616eb430478d401a816c3b885d8c64a009a532210b4d7a06bdc80730a635a7  campaign/reviews/jacobi-index-acceptance.md
56247b07c0fa08efa981f58210ba379e19719b8c12cbd605305832726930dc6c  campaign/reviews/jacobi-index-integration.json
56247b07c0fa08efa981f58210ba379e19719b8c12cbd605305832726930dc6c  -
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/jacobi-index-acceptance.md --strict
exit 1
ok        line 20: blueprint/nodes/GE-D2-index.md 164124683b4125b3ed4edd85509995e5570f56292a967e0ef865d5fe09f95a7a
ok        line 21: blueprint/nodes/GE-L2.3.md 73b3547e0d98b35391160026b0e9844efca42e50bceb04eda0d8150fdc0c2a2d
ok        line 22: blueprint/nodes/GE-L2.4.md 85fc8d6fc0cd4e4c7e73a3bea2fe276963deceef6dec96796e8bf16c0f938ee0
ok        line 23: blueprint/nodes/GE-X-morseIndex.md 1473417f95f2274524bb8f49727f50a7d7ee29428778b7b517b0b51567b748db
ok        line 24: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean e958827241f46d29f52d57dc2d69978ffe319b65713c201cfb77413a9c1f2ac5
ok        line 25: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IndexCriterion.lean c9656e2e15b31a3b114e1e13833c0d00d1328bf8d9fd84adae5c1325ede9dc21
ok        line 26: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IndexCriterion.lean 3a69767b21dcbf8a332abc5d1f84de31c3dd116e7c16aca3df444a2d5c342a18
ok        line 27: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.lean a73808ce059992a20755a2ab7a2ca9c757722210eb43ee608ff909b54ddab6a3
ok        line 28: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiSolutions.lean 749903e98636eeb9aee33a2593207122183fec3f49bad7ec891536e5c798d64a
ok        line 29: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean 15d9a948a06d22b70eb3e0cbb2cbf119707a494e9533a584625e0a24c391ce98
ok        line 30: formalization_Yangyang/lakefile.toml 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3
ok        line 31: formalization_Yangyang/lake-manifest.json fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44
ok        line 32: overleaf/sections/02-preliminaries.tex b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376
ok        line 33: paper/sections/02-preliminaries.tex d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99
ok        line 34: campaign/worker-reports/jacobi-index-transport-stage.md b00c9f8eeedb2e3715374f7b17c486cb74bcd9f69b66b070468e5f1f79f3c351
ok        line 35: campaign/worker-reports/jacobi-positive-solutions-proof.md a7b78a717ecb9c3ce88353766037f335ec9e58818a335fc55d9277f370f22076
unchecked line 39: campaign/reviews/jacobi-index-integration.json 56247b07c0fa08efa981f58210ba379e19719b8c12cbd605305832726930dc6c (not found at 3c76677c4450)
check-receipt: 17 hash claims, 0 mismatches, 1 unchecked
~~~

## 2. Candidate comparison

The 16 paths match the candidate at HEAD. The working copy adds one line to each target node. No frozen file, provider, external stub or other reviewed file changed.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor 3c76677c445012addc806140b1ea8acb55ae1145 HEAD && git status --short -- campaign/reviews/jacobi-index-acceptance.md campaign/reviews/jacobi-index-integration.json blueprint/nodes/GE-D2-index.md blueprint/nodes/GE-L2.3.md blueprint/nodes/GE-L2.4.md blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IndexCriterion.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IndexCriterion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiSolutions.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/worker-reports/jacobi-index-transport-stage.md campaign/worker-reports/jacobi-positive-solutions-proof.md
exit 0
d0311f320e2d2086f32deb99342f5b352fcdd2e9
 M blueprint/nodes/GE-D2-index.md
 M blueprint/nodes/GE-L2.3.md
 M blueprint/nodes/GE-L2.4.md
?? campaign/reviews/jacobi-index-acceptance.md
~~~

~~~text
$ git diff --stat 3c76677c445012addc806140b1ea8acb55ae1145 HEAD -- blueprint/nodes/GE-D2-index.md blueprint/nodes/GE-L2.3.md blueprint/nodes/GE-L2.4.md blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IndexCriterion.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IndexCriterion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiSolutions.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/worker-reports/jacobi-index-transport-stage.md campaign/worker-reports/jacobi-positive-solutions-proof.md
exit 0
~~~

~~~text
$ git diff --stat 3c76677c445012addc806140b1ea8acb55ae1145 -- blueprint/nodes/GE-D2-index.md blueprint/nodes/GE-L2.3.md blueprint/nodes/GE-L2.4.md blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IndexCriterion.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IndexCriterion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiSolutions.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex campaign/worker-reports/jacobi-index-transport-stage.md campaign/worker-reports/jacobi-positive-solutions-proof.md
exit 0
 blueprint/nodes/GE-D2-index.md | 1 +
 blueprint/nodes/GE-L2.3.md     | 1 +
 blueprint/nodes/GE-L2.4.md     | 1 +
 3 files changed, 3 insertions(+)
~~~

~~~text
$ git diff --exit-code 3c76677c445012addc806140b1ea8acb55ae1145 -- blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IndexCriterion.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IndexCriterion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiSolutions.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/lakefile.toml formalization_Yangyang/lake-manifest.json overleaf/sections/02-preliminaries.tex paper/sections/02-preliminaries.tex
exit 0
~~~

## 3. Review logs and integration evidence

All 22 manifest file entries match candidate blobs. Each node gained exactly one acceptance verdict with the specified reviewer and report path. Earlier statement reviews are unchanged. The two conditional sets agree across the report, manifest and probes.

~~~text
$ python3 -c 'import json,hashlib,subprocess,pathlib
a=json.load(open("campaign/reviews/jacobi-index-integration.json"))
assert a["commit"]=="3c76677c445012addc806140b1ea8acb55ae1145"
print(a["commit"],a["verdict"],a["failed"],a["conditional_on"])
for x in a["checks"]:
 print(x["id"],x["status"])
 if x["id"]=="file-hashes":files=x["details"]["files"]
for kind,group in files.items():
 for p,d in group.items():
  blob=subprocess.check_output(["git","show",a["commit"]+":"+p])
  assert hashlib.sha256(blob).hexdigest()==d["sha256"],p
 print(kind,len(group),"hashes match candidate")
line="- 2026-12-13 | reviewer: ctx_e2f8c2e83136 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-index-acceptance.md"
print(line)
for p in files["nodes"]:
 old=subprocess.check_output(["git","show",a["commit"]+":"+p])
 new=pathlib.Path(p).read_bytes()
 assert new==old+(line+"\n").encode() and new.split(b"## Review log")[-1].count(b"scope: acceptance")==1,p
 print(p,"sole acceptance verdict added")'
exit 0
3c76677c445012addc806140b1ea8acb55ae1145 FAIL ['config-pins'] {'GE-L2.3': ['GE-X-morseIndex'], 'GE-L2.4': ['GE-X-morseIndex']}
integration-baseline SKIP
status PASS
node-gates PASS
lean PASS
fingerprints PASS
consumer-uses PASS
importers SKIP
freeze-to-current PASS
review-chronology PASS
import-closure PASS
provider-chronology PASS
file-hashes PASS
source-provenance PASS
quality PASS
joint-import PASS
holes PASS
config-pins FAIL
modules 5 hashes match candidate
nodes 3 hashes match candidate
roots 1 hashes match candidate
pins 3 hashes match candidate
config 1 hashes match candidate
evidence 4 hashes match candidate
mentioned 5 hashes match candidate
- 2026-12-13 | reviewer: ctx_e2f8c2e83136 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-index-acceptance.md
blueprint/nodes/GE-D2-index.md sole acceptance verdict added
blueprint/nodes/GE-L2.3.md sole acceptance verdict added
blueprint/nodes/GE-L2.4.md sole acceptance verdict added
~~~

~~~text
$ grep -E '^- Independence:|^\| GE-.*PASS' campaign/reviews/jacobi-index-acceptance.md
exit 0
- Independence: I authored nothing in the jacobi package and made no proof edits, scratch files, dependency rebuilds or watchers.
| GE-D2-index | PASS | unconditional |
| GE-L2.3 | PASS | conditional on external stub `GE-X-morseIndex` only |
| GE-L2.4 | PASS | conditional on external stub `GE-X-morseIndex` only |
~~~

## Integration exception

Event 1409 records the coordinator’s disposition of the sole integration failure. The local path dependency resolves from the tracked, unchanged formalization directory. Its compiled FlowEquation file exists and the directory’s build output appears in LEAN_PATH.

~~~text
$ sed -n '1409p' campaign/events.jsonl && git diff --exit-code 3c76677c445012addc806140b1ea8acb55ae1145 -- formalization formalization_Yangyang/lakefile.toml && git status --porcelain -- formalization && grep -B2 -A3 'GrassmannianEquidistribution' formalization_Yangyang/lake-manifest.json
exit 0
{"at": "2026-12-13T23:11:51+00:00", "kind": "decision", "summary": "Jacobi index integration (GE-D2-index, GE-L2.3, GE-L2.4; campaign/reviews/jacobi-index-integration.json at ee8788a3a50f): the only FAIL, config-pins, is the recorded Lake path-dependency checker defect, disposed as for the pilot and the five-proof batch; raw verdict preserved; acceptance review may proceed and must verify the path dependency independently.", "package": "jacobi", "evidence": "campaign/reviews/jacobi-index-integration.json", "by": "coordinator"}
 [{"type": "path",
   "scope": "",
   "name": "GrassmannianEquidistribution",
   "manifestFile": "lake-manifest.json",
   "inherited": false,
   "dir": "../formalization",
~~~

~~~text
$ cd formalization_Yangyang && test -f ../formalization/.lake/build/lib/lean/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/FlowEquation.olean && lake env printenv LEAN_PATH | tr ":" "\n" | grep "/formalization/.lake/build/lib/lean"
exit 0
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization/.lake/build/lib/lean
~~~

## 4. Independence

The node-level resolver identifies Codex as the author agent and selects Antigravity. The reviewer disclaims authorship. A separate Antigravity worker appears in the package history at event 765. The resolver excludes that worker from these nodes. Both lead launches without agent fields resolve to Codex.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="jacobi" and (e["kind"]=="contribution" or (e["summary"].startswith("launched") and (e.get("role")!="reviewer" or e.get("dispatch")=="ctx_e2f8c2e83136"))):
  print(i,e["kind"],e["role"],e["dispatch"],e.get("agent"),e.get("evidence",e.get("review_nodes","")))'
exit 0
13 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md
29 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem11.lean
180 lifecycle lead ctx_e01df93a35db None
186 lifecycle lead ctx_ecf3b2e00f26 None
189 lifecycle worker_hard ctx_68af61077594 codex
191 lifecycle worker_routine ctx_10979e0ca7c9 codex
765 lifecycle worker_routine ctx_301437f107f3 antigravity
770 lifecycle worker_hard ctx_b81a0c79616f codex
1025 lifecycle worker_hard ctx_cc324d3dffaa codex
1027 lifecycle worker_routine ctx_760771927062 codex
1384 lifecycle worker_hard ctx_2bbd1a3d160b codex
1415 lifecycle reviewer ctx_e2f8c2e83136 antigravity ['GE-D2-index', 'GE-L2.3', 'GE-L2.4']
~~~

~~~text
$ "$ORCA_CLI_COMMAND" orchestration worker-show --dispatch ctx_e01df93a35db --json --full | grep -m1 -E '"agent":'
exit 0
        "agent": "codex",
~~~

~~~text
$ "$ORCA_CLI_COMMAND" orchestration worker-show --dispatch ctx_ecf3b2e00f26 --json --full | grep -m1 -E '"agent":'
exit 0
        "agent": "codex",
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package jacobi --stage acceptance --contributors codex,antigravity --nodes GE-D2-index GE-L2.3 GE-L2.4
exit 0
{"role": "reviewer", "agent": "antigravity", "model": "gemini-4-neon-medium", "effort": null, "fallback": null, "usage": "antigravity OK (max 50% (Claude and GPT models \u00b7 Weekly), 153s old)", "independence": {"scope": "node", "nodes": ["GE-D2-index", "GE-L2.3", "GE-L2.4"], "authors": ["codex"]}, "usage_windows": [{"window": "session", "usedPercent": 6, "resetsAt": 1797213245000}, {"window": "weekly", "usedPercent": 3, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Weekly", "usedPercent": 3, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Five Hour", "usedPercent": 6, "resetsAt": 1797213245000}, {"window": "Claude and GPT models \u00b7 Weekly", "usedPercent": 50, "resetsAt": 1797294591000}, {"window": "Claude and GPT models \u00b7 Five Hour", "usedPercent": 0, "resetsAt": null}]}
~~~

## 5. Read-only probes

All three statement probes passed, including the GE-D2-index consumer block. The reviewer addresses the GE-L2.4 division warning on line 105. The name scan exited 1 after resolving 20 of 24 tokens. The fallback hit a duplicate import. Four non-blocking tokens remain. Line 47 uses lean_toolchain for a manifest key. Line 76 quotes the project directory formalization_Yangyang. Line 92 names the TauCeti.MetricCInfty scope, which enables Bundle.ContMDiffRiemannianMetric.chartCInftyTopology and t2Space_chartCk. Line 105 uses divByZero as the checker warning for division in the quotient b s / j s.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-D2-index
exit 0
# GE-D2-index: GrassmannianYangyang.normalIndex  [statement checked]
Statement inputs (recorded status): GE-D1-flow accepted, GE-D1-base accepted, GE-D1-metric accepted, GE-D1-sphere accepted
GE-D2-index: 1 consumer-use block(s) elaborate downstream (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/consumer-uses-8my2xc4a/consumer-uses.log)
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-L2.3
exit 0
# GE-L2.3: GrassmannianYangyang.indexCriterion  [statement checked]
Statement inputs (recorded status): GE-D2-index formalized, GE-D1-jacobi accepted, GE-D1-region accepted, GE-D2-radial accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-flow accepted, GE-D1-base accepted
Conditional: conditional on external stub(s) GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-L2.4
exit 0
# GE-L2.4: GrassmannianYangyang.positiveJacobiSolutions  [statement checked]
Statement inputs (recorded status): GE-D2-index formalized, GE-D1-jacobi accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-flow accepted, GE-D1-base accepted
Conditional: conditional on external stub(s) GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
Check that each of these is intended:
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/jacobi-index-acceptance.md
exit 1
FAIL ../campaign/reviews/jacobi-index-acceptance.md: 4 of 24 name(s) unresolved: lean_toolchain (line 47); formalization_Yangyang (line 76); TauCeti.MetricCInfty (line 92); divByZero (line 105)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-00xls1n6/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-00xls1n6/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 24 distinct name(s), 20 found in sources, 0 by Lean probe, 4 unresolved
~~~

~~~text
$ grep -n lean_toolchain campaign/reviews/jacobi-index-integration.json && grep -nE "LeanSearchClient|importGraph|TauCeti" formalization_Yangyang/lake-manifest.json && sed -n "345,349p" formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean && sed -n "105p" campaign/reviews/jacobi-index-acceptance.md
exit 0
553:    "lean_toolchain": "leanprover/lean4:v4.37.0-rc2",
12:  {"url": "https://github.com/TauCetiProject/TauCeti",
17:   "name": "TauCeti",
42:  {"url": "https://github.com/leanprover-community/LeanSearchClient",
47:   "name": "LeanSearchClient",
57:   "name": "importGraph",
scoped[TauCeti.MetricCInfty] attribute [instance]
  Bundle.ContMDiffRiemannianMetric.chartCInftyTopology

scoped[TauCeti.MetricCInfty] attribute [instance]
  Bundle.ContMDiffRiemannianMetric.t2Space_chartCk
- **`divByZero` confirmation**: Confirmed. Although `fun s ↦ b s / j s` uses Lean's total division, the hypothesis `positive : ∀ t : ℝ, 0 < j t` ensures `j s ≠ 0` for all `s`, so `x / 0 = 0` is never reached and the Lean expression matches the mathematical quotient $b/j$.
~~~

~~~text
$ head -1 formalization_Yangyang/.lake/blueprint-check/report-names-00xls1n6/report-names.log
exit 0
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-00xls1n6/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
~~~
