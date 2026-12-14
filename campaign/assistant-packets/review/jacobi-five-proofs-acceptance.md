# Jacobi · five-proof acceptance intake

Paper coordinator Run `run_cef001381d97` · 2026-12-13 · Intake handoff `msg_a6989dc44464`. I authored none of the targets. This packet records mechanical checks only.

## Coordinator decision

Mechanically ready for coordinator acceptance under the recorded path-dependency disposition. At the audited HEAD the report was untracked and the five verdict lines were working-tree changes. Include these exact bytes in publication. The integration manifest retains its original FAIL. No build or proof audit was rerun.

- GE-S2-frame — mechanically ready for acceptance, unconditional
- GE-S2-square — mechanically ready for acceptance, unconditional
- GE-S2-persist — mechanically ready for acceptance, unconditional
- GE-S2-segment — mechanically ready for acceptance, conditional on GE-X-morseIndex only
- GE-S2-closed — mechanically ready for acceptance, conditional on GE-X-morseIndex only

## 1. Report and receipts

The report and manifest match the supplied SHA-256 values. Strict receipt checking exits 1. On line 38 the parser treated the candidate commit prefix as a second manifest digest. The full digest matches the committed manifest, whose commit field matches the candidate. Line 123 abbreviates the MorseIndex path and digest verified on line 35. Neither exception indicates changed bytes.

~~~text
$ shasum -a 256 campaign/reviews/jacobi-five-proofs-acceptance.md campaign/reviews/jacobi-integration.json && git show a73938a6e907:campaign/reviews/jacobi-integration.json | shasum -a 256
exit 0
c80f6fdfe7e531b6eadcb79a5dbaa7b7d5d84e26e8ba5bbe1e99a9073667119b  campaign/reviews/jacobi-five-proofs-acceptance.md
dcdb6a7a19e1a25320bd9af46fceeec158d2ed81d683ce4188afe8fc6aa561aa  campaign/reviews/jacobi-integration.json
dcdb6a7a19e1a25320bd9af46fceeec158d2ed81d683ce4188afe8fc6aa561aa  -
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/jacobi-five-proofs-acceptance.md --strict
exit 1
ok        line 35: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean 15d9a948a06d22b70eb3e0cbb2cbf119707a494e9533a584625e0a24c391ce98
ok        line 38: campaign/reviews/jacobi-integration.json dcdb6a7a19e1a25320bd9af46fceeec158d2ed81d683ce4188afe8fc6aa561aa
MISMATCH  line 38: campaign/reviews/jacobi-integration.json 307aca5e53b7 (dcdb6a7a19e1a25320bd9af46fceeec158d2ed81d683ce4188afe8fc6aa561aa)
unchecked line 123: Frozen/Paper/MorseIndex.lean 15d9a948 (not found at 307aca5e53b7)
check-receipt: 22 hash claims, 1 mismatches, 1 unchecked
~~~

## 2. Candidate comparison

No committed changes affect any of the 18 checked paths. The working copy has five added node lines. All five frozen modules, all five providers, the external stub, its node and the Lake manifest match the candidate.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor 307aca5e53b72690c4779364d31c1519d015bc28 HEAD && git status --short -- campaign/reviews/jacobi-five-proofs-acceptance.md campaign/reviews/jacobi-integration.json blueprint/nodes/GE-S2-frame.md blueprint/nodes/GE-S2-square.md blueprint/nodes/GE-S2-segment.md blueprint/nodes/GE-S2-persist.md blueprint/nodes/GE-S2-closed.md blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndexPersistence.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NormalIndexPersistence.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClosedNoConjugate.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/lake-manifest.json
exit 0
4a7cf57b9193d0238e9913a9cc25387734ce95ee
 M blueprint/nodes/GE-S2-closed.md
 M blueprint/nodes/GE-S2-frame.md
 M blueprint/nodes/GE-S2-persist.md
 M blueprint/nodes/GE-S2-segment.md
 M blueprint/nodes/GE-S2-square.md
?? campaign/reviews/jacobi-five-proofs-acceptance.md
~~~

~~~text
$ git diff --stat 307aca5e53b72690c4779364d31c1519d015bc28 HEAD -- blueprint/nodes/GE-S2-frame.md blueprint/nodes/GE-S2-square.md blueprint/nodes/GE-S2-segment.md blueprint/nodes/GE-S2-persist.md blueprint/nodes/GE-S2-closed.md blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndexPersistence.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NormalIndexPersistence.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClosedNoConjugate.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/lake-manifest.json
exit 0
~~~

~~~text
$ git diff --stat 307aca5e53b72690c4779364d31c1519d015bc28 -- blueprint/nodes/GE-S2-frame.md blueprint/nodes/GE-S2-square.md blueprint/nodes/GE-S2-segment.md blueprint/nodes/GE-S2-persist.md blueprint/nodes/GE-S2-closed.md blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndexPersistence.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NormalIndexPersistence.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClosedNoConjugate.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/lake-manifest.json
exit 0
 blueprint/nodes/GE-S2-closed.md  | 1 +
 blueprint/nodes/GE-S2-frame.md   | 1 +
 blueprint/nodes/GE-S2-persist.md | 1 +
 blueprint/nodes/GE-S2-segment.md | 1 +
 blueprint/nodes/GE-S2-square.md  | 1 +
 5 files changed, 5 insertions(+)
~~~

~~~text
$ git diff --exit-code 307aca5e53b72690c4779364d31c1519d015bc28 -- blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientedFrameBrackets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PositiveJacobiIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateDirectionIffNegativeIndex.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndexPersistence.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NormalIndexPersistence.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClosedNoConjugate.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/lake-manifest.json
exit 0
~~~

## 3. Manifest and review logs

All 32 manifest file entries match the candidate. The byte comparison preserves each earlier statement log and verifies exactly one new acceptance verdict with the expected reviewer and report. The conditional sets agree across the manifest, report and probes.

~~~text
$ python3 -c 'import json,hashlib,subprocess,pathlib
a=json.load(open("campaign/reviews/jacobi-integration.json"))
assert a["commit"]=="307aca5e53b72690c4779364d31c1519d015bc28"
print(a["commit"],a["verdict"],a["failed"],a["conditional_on"])
for x in a["checks"]:
 print(x["id"],x["status"])
 if x["id"]=="file-hashes":files=x["details"]["files"]
for kind,group in files.items():
 for p,d in group.items():
  blob=subprocess.check_output(["git","show",a["commit"]+":"+p])
  assert hashlib.sha256(blob).hexdigest()==d["sha256"],p
 print(kind,len(group),"hashes match candidate")
line="- 2026-12-13 | reviewer: ctx_92122155f376 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-five-proofs-acceptance.md"
print(line)
for p in files["nodes"]:
 old=subprocess.check_output(["git","show",a["commit"]+":"+p])
 new=pathlib.Path(p).read_bytes()
 assert new==old+(line+"\n").encode() and new.split(b"## Review log")[-1].count(b"scope: acceptance")==1,p
 print(p,"sole acceptance verdict added")'
exit 0
307aca5e53b72690c4779364d31c1519d015bc28 FAIL ['config-pins'] {'GE-S2-segment': ['GE-X-morseIndex'], 'GE-S2-closed': ['GE-X-morseIndex']}
integration-baseline SKIP
status PASS
node-gates PASS
lean PASS
fingerprints PASS
consumer-uses SKIP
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
modules 10 hashes match candidate
nodes 5 hashes match candidate
roots 1 hashes match candidate
pins 3 hashes match candidate
config 1 hashes match candidate
evidence 4 hashes match candidate
mentioned 8 hashes match candidate
- 2026-12-13 | reviewer: ctx_92122155f376 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-five-proofs-acceptance.md
blueprint/nodes/GE-S2-frame.md sole acceptance verdict added
blueprint/nodes/GE-S2-square.md sole acceptance verdict added
blueprint/nodes/GE-S2-segment.md sole acceptance verdict added
blueprint/nodes/GE-S2-persist.md sole acceptance verdict added
blueprint/nodes/GE-S2-closed.md sole acceptance verdict added
~~~

~~~text
$ grep -E '^- Independence:|^\| GE-.*PASS' campaign/reviews/jacobi-five-proofs-acceptance.md
exit 0
- Independence: I authored nothing in the jacobi package and contributed no proof, scratch or compiler experiment.
| GE-S2-frame | PASS | none (unconditional) |
| GE-S2-square | PASS | none (unconditional) |
| GE-S2-segment | PASS | GE-X-morseIndex |
| GE-S2-persist | PASS | none (unconditional) |
| GE-S2-closed | PASS | GE-X-morseIndex |
~~~

## Integration exception

The coordinator recorded the config-pins disposition in event 1178. Lake resolves the dependency from the clean tracked directory ../formalization. The expected compiled FlowEquation file is present, and LEAN_PATH includes that directory’s build output. The manifest’s skipped checks and failed pin check remain visible above.

~~~text
$ sed -n '1178p' campaign/events.jsonl && git diff --exit-code 307aca5e53b72690c4779364d31c1519d015bc28 -- formalization formalization_Yangyang/lakefile.toml && git status --porcelain -- formalization && grep -B2 -A3 'GrassmannianEquidistribution' formalization_Yangyang/lake-manifest.json
exit 0
{"at": "2026-12-13T22:39:36+00:00", "kind": "decision", "summary": "Jacobi five-node integration (campaign/reviews/jacobi-integration.json at a73938a6e): the only FAIL, config-pins, is the recorded Lake path-dependency checker defect (GrassmannianEquidistribution resolves from ../formalization, tracked source clean), disposed as for the pilot; acceptance review may proceed and must verify the disposition", "package": "jacobi", "evidence": "campaign/reviews/jacobi-integration.json", "by": "coordinator"}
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

## 4. Reviewer independence

The registered reviewer used Claude and disclaims authorship. No contribution event lists that reviewer. Recorded contributors and workers used Codex or Antigravity. The two lead launch rows without agent fields both resolve to Codex.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="jacobi" and (e["kind"]=="contribution" or (e["summary"].startswith("launched") and (e.get("role")!="reviewer" or e.get("dispatch")=="ctx_92122155f376"))):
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
1180 lifecycle reviewer ctx_92122155f376 claude ['GE-S2-frame', 'GE-S2-square', 'GE-S2-segment', 'GE-S2-persist', 'GE-S2-closed']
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

## 5. Current read-only checks

All five statement probes exited 0. The reviewer explicitly addressed the square probe’s division warning on report line 111. All 22 distinct report names resolved. The manifest supplies the separate proof-state and fingerprint results.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-frame
exit 0
# GE-S2-frame: GrassmannianYangyang.orientedFrameBrackets  [statement checked]
Statement inputs (recorded status): GE-D1-flow accepted, GE-D1-metric accepted, GE-D1-sphere accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-square
exit 0
# GE-S2-square: GrassmannianYangyang.normalIndex_eq_of_positive_jacobi  [statement checked]
Statement inputs (recorded status): GE-D2-index statement-frozen, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-flow accepted, GE-D1-base accepted
Check that each of these is intended:
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-persist
exit 0
# GE-S2-persist: GrassmannianYangyang.normalIndexPersistence  [statement checked]
Statement inputs (recorded status): GE-D2-index statement-frozen, GE-D2-radial accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-flow accepted, GE-D1-reverse accepted
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-segment
exit 0
# GE-S2-segment: GrassmannianYangyang.conjugateDirection_iff_negativeIndex  [statement checked]
Statement inputs (recorded status): GE-D2-index statement-frozen, GE-D1-jacobi accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-flow accepted, GE-D1-base accepted
Conditional: conditional on external stub(s) GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S2-closed
exit 0
# GE-S2-closed: GrassmannianYangyang.closedNoConjugate  [statement checked]
Statement inputs (recorded status): GE-D1-region accepted, GE-D1-metric accepted
Conditional: conditional on external stub(s) GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/jacobi-five-proofs-acceptance.md
exit 0
OK ../campaign/reviews/jacobi-five-proofs-acceptance.md: 22 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 22 distinct name(s), 22 found in sources, 0 by Lean probe, 0 unresolved
~~~
