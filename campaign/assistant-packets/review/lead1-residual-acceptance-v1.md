# GE-S5-residual acceptance audit

Accepted at 95a6203ce conditional on GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking and GE-X-symplecticReturn. I authored no target material.

## 1. Digest and receipt

The published digest 1cf6919b… matches reviewer event 8670 and queue entry a339. Omitting only the report name-check note on lines 128–137 reproduces the earlier digest 849c1a50… exactly. All six explicit hashes match. Line 27 repeats the node digest prefix and line 31 identifies the integration commit.

~~~text
$ sed -n '128,137p' campaign/reviews/lead1-residual-acceptance-v1.md && sed '128,137d' campaign/reviews/lead1-residual-acceptance-v1.md | shasum -a 256 && sed -n '27p;31p' campaign/reviews/lead1-residual-acceptance-v1.md
exit 0
## check-names on this report

I ran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead1-residual-acceptance-v1.md --no-build` from `formalization_Yangyang` on the pre-note version of this file, logging to `.lake/logs/lead1-residual-acc-report-names.log`. It exited 1 with `FAIL check-names: 1 file(s), 20 distinct name(s), 14 found in sources, 0 by Lean probe, 6 unresolved`. The unresolved names are the three of N-2, resolved by hand above, plus three others:

- `gt_mem_nhds`: a Mathlib lemma used verbatim in the compiled provider.
- `filter_upwards`: a tactic, not a declaration.
- `formalization_Yangyang`: a directory name.

None of these is an invented declaration.

849c1a50b3ddf70fd012e3b70d10fa03df95a8bd72cdc6140abc979c2b5b68b8  -
The node hash matches the brief (`afb24339301dfa57…`).
- `campaign/reviews/lead1-residual-integration.json` (schema `campaign-integration-manifest/v2`, commit `4a46e793e…`, verdict PASS). Its checks report:
~~~

~~~text
$ shasum -a 256 campaign/reviews/lead1-residual-acceptance-v1.md && python3 - <<'PY'
import hashlib,json,subprocess
def blob(path):return subprocess.check_output(['git','show','aa51dc0cfb04588dcc627ca74ff920c1f3db12a8:'+path])
for line in open('campaign/reviews/lead1-residual-acceptance-v1.md'):
 if line.startswith('sha256 '):
  _,s,path=line.split()
  assert hashlib.sha256(blob(path)).hexdigest()==s
  print(path,s)
assert hashlib.sha256(blob('blueprint/nodes/GE-S5-residual.md')).hexdigest().startswith('afb24339301dfa57')
m=json.loads(blob('campaign/reviews/lead1-residual-integration.json'))
print(m['commit'],m['verdict'],m['conditional_on'])
assert subprocess.check_output(['git','rev-parse','--verify','4a46e793e^{commit}'],text=True).strip()==m['commit']
for x in m['checks']:
 if x['id'] in ('fingerprints','holes','review-chronology') or x['status']!='PASS':print(x['id'],x['status'],x['summary'])
PY
exit 0
1cf6919bed8c9a4ad8f3647b646552125eb508d616ba2b12c6a1b5e22ccf2687  campaign/reviews/lead1-residual-acceptance-v1.md
blueprint/nodes/GE-S5-residual.md afb24339301dfa570f6c3c6c23f0d33384f6e3c3cd09bf5dbe11aca7daa60243
formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean 1e57df3035d00788fea5184e8844deddab8c24d621a28d1014c9c31806bd3539
formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResidualApproximation.lean 99898edf6fe58988c572c988ddced7ae565ab504ceb10837dbdffe8bbc62f526
campaign/reviews/lead1-residual-integration.json ebe96b0fe79322eeabd2e0ca56e777800652246636b3304168f5e8424989926d
paper/sections/05-selection.tex e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123
campaign/reviews/selection-expansion-v1.md 544b9c6f1a532d32bf4763deb50d9c34737f925cffa0ab428fe35fc13b16ce7a
4a46e793e76190bb5e900ad7a03e7d85a4c58102 PASS {'GE-S5-residual': ['GE-S4-Bonahon', 'GE-X-liouville', 'GE-X-morseIndex', 'GE-X-morseTracking', 'GE-X-symplecticReturn']}
integration-baseline SKIP no separately pinned library
fingerprints PASS live fingerprints equal the recorded ones
consumer-uses SKIP no definition and no declared consumer use among the checked nodes
review-chronology PASS statement reviews precede the freeze (or, for a node shared only after a package-internal freeze, review the unchanged frozen statement); reviewers precede their verdicts; nothing changed after acceptance
holes PASS no sorry, admit or axiom in the package's modules outside frozen stubs
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/lead1-residual-acceptance-v1.md --strict
exit 1
ok        line 19: blueprint/nodes/GE-S5-residual.md afb24339301dfa570f6c3c6c23f0d33384f6e3c3cd09bf5dbe11aca7daa60243
ok        line 20: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean 1e57df3035d00788fea5184e8844deddab8c24d621a28d1014c9c31806bd3539
ok        line 21: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResidualApproximation.lean 99898edf6fe58988c572c988ddced7ae565ab504ceb10837dbdffe8bbc62f526
ok        line 22: campaign/reviews/lead1-residual-integration.json ebe96b0fe79322eeabd2e0ca56e777800652246636b3304168f5e8424989926d
ok        line 23: paper/sections/05-selection.tex e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123
ok        line 24: campaign/reviews/selection-expansion-v1.md 544b9c6f1a532d32bf4763deb50d9c34737f925cffa0ab428fe35fc13b16ce7a
unchecked line 27: - afb24339301dfa57 (no file path on this line)
MISMATCH  line 31: campaign/reviews/lead1-residual-integration.json 4a46e793e (ebe96b0fe79322eeabd2e0ca56e777800652246636b3304168f5e8424989926d)
check-receipt: 8 hash claims, 1 mismatches, 1 unchecked
~~~

## 2. Candidate comparison

The manifest confirms the five conditions and matching fingerprints. The reviewed inputs match the integration revision. The subsequent changes to the node are the verdict and status.

~~~text
$ git diff --stat 4a46e793e aa51dc0cfb04588dcc627ca74ff920c1f3db12a8 -- blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResidualApproximation.lean campaign/reviews/lead1-residual-integration.json paper/sections/05-selection.tex campaign/reviews/selection-expansion-v1.md && git diff -U0 aa51dc0cfb04588dcc627ca74ff920c1f3db12a8 -- blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResidualApproximation.lean campaign/reviews/lead1-residual-integration.json paper/sections/05-selection.tex campaign/reviews/selection-expansion-v1.md && git status --short -- campaign/reviews/lead1-residual-acceptance-v1.md blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResidualApproximation.lean campaign/reviews/lead1-residual-integration.json paper/sections/05-selection.tex campaign/reviews/selection-expansion-v1.md
exit 0
 campaign/reviews/lead1-residual-integration.json | 767 +++++++++++++++++++++++
 1 file changed, 767 insertions(+)
diff --git a/blueprint/nodes/GE-S5-residual.md b/blueprint/nodes/GE-S5-residual.md
index eca39eb3f..3f8da907b 100644
--- a/blueprint/nodes/GE-S5-residual.md
+++ b/blueprint/nodes/GE-S5-residual.md
@@ -4 +4 @@ kind: step
-status: formalized
+status: accepted
@@ -99,0 +100 @@ Frozen declaration `GrassmannianYangyang.residualApproximation` in `Grassmannian
+- 2026-12-14 | reviewer: ctx_4909695318c2 | scope: acceptance | verdict: pass | campaign/reviews/lead1-residual-acceptance-v1.md
 M blueprint/nodes/GE-S5-residual.md
?? campaign/reviews/lead1-residual-acceptance-v1.md
~~~

~~~text
$ git show 95a6203ce:campaign/reviews/lead1-residual-acceptance-v1.md | shasum -a 256 && git diff -U0 aa51dc0cfb04588dcc627ca74ff920c1f3db12a8 95a6203ce -- blueprint/nodes/GE-S5-residual.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResidualApproximation.lean campaign/reviews/lead1-residual-integration.json paper/sections/05-selection.tex campaign/reviews/selection-expansion-v1.md
exit 0
1cf6919bed8c9a4ad8f3647b646552125eb508d616ba2b12c6a1b5e22ccf2687  -
diff --git a/blueprint/nodes/GE-S5-residual.md b/blueprint/nodes/GE-S5-residual.md
index eca39eb3f..3f8da907b 100644
--- a/blueprint/nodes/GE-S5-residual.md
+++ b/blueprint/nodes/GE-S5-residual.md
@@ -4 +4 @@ kind: step
-status: formalized
+status: accepted
@@ -99,0 +100 @@ Frozen declaration `GrassmannianYangyang.residualApproximation` in `Grassmannian
+- 2026-12-14 | reviewer: ctx_4909695318c2 | scope: acceptance | verdict: pass | campaign/reviews/lead1-residual-acceptance-v1.md
~~~

## 3. Review log

The acceptance PASS matches the reviewer dispatch, final digest and decision.

~~~text
$ sed -n '/^## Review log/,$p' blueprint/nodes/GE-S5-residual.md && git log -2 --oneline -- blueprint/nodes/GE-S5-residual.md && sed -n '8670,8672p' campaign/events.jsonl
exit 0
## Review log
- 2026-12-13 | reviewer: ctx_53f28653138d | scope: statement | verdict: pass | campaign/reviews/selection-statement-v1.md
- 2026-12-13 | reviewer: ctx_390dd4e43afb | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v1.md
- 2026-12-14 | reviewer: ctx_4909695318c2 | scope: acceptance | verdict: pass | campaign/reviews/lead1-residual-acceptance-v1.md
f91ac6882 Formalized (conditional) after GE-S4-crofton: GE-S5-moments, -diagonal, -limit, GE-P5.3, GE-S5-residual, GE-T1.4, GE-S6-O
5e2b67f97 Promote GE-D4-mass and GE-S5-normalize to formalized, GE-S5-residual to sketched (lead requests)
{"at": "2026-12-14T19:40:25+00:00", "kind": "final_result", "summary": "GE-S5-residual acceptance PASS, conditional on exactly GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn; nits N-1 stale Lean-correspondence wording, N-2 check-names scope (3 names hand-resolved); report sha256 1cf6919bed8c9a4ad8f3647b646552125eb508d616ba2b12c6a1b5e22ccf2687 (uncommitted working file)", "role": "reviewer", "package": "selection", "session": "orca_session_id:f44777c8-85e0-4004-a203-5cfa91a22104", "task": "task_a98df4dcb56f", "dispatch": "ctx_4909695318c2", "evidence": "campaign/reviews/lead1-residual-acceptance-v1.md"}
{"at": "2026-12-14T19:40:29+00:00", "kind": "completion", "summary": "GE-S5-residual independent acceptance PASS at aa51dc0 conditional on five cited stubs. All six explicit hashes and report digest verified. Receipt parser prose references on lines 27 and 31 verified as a hash prefix and Git commit. Publication requested.", "role": "lead", "package": "selection", "evidence": "campaign/reviews/lead1-residual-acceptance-v1.md", "about_task": "task_a98df4dcb56f", "about_dispatch": "ctx_4909695318c2"}
{"at": "2026-12-14T19:41:12+00:00", "kind": "queue_add", "summary": "Publish lead1-residual-acceptance-v1.md (sha256 1cf6919bed8c9a4ad8f3647b646552125eb508d616ba2b12c6a1b5e22ccf2687 confirmed by ctx_4909695318c2 and Lead 1; 6/6 explicit hashes ok, line 27 node-hash prefix unchecked, line 31 commit prefix 4a46e793e false-positive mismatch) + GE-S5-residual Review log line unchanged and accept conditional on GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, and GE-X-symplecticReturn (candidate aa51dc0cfb04588dcc627ca74ff920c1f3db12a8)", "queue": "a339", "tier": 1, "item_kind": "publish-accept", "nodes": ["GE-S5-residual"], "sender": "Lead1", "message": "msg_77c4f30cebda", "package": "selection", "role": "intake", "by": "structworker_c5d66f21-4bae-4bdc-aa1f-4f8e5a38935a"}
~~~

~~~text
$ git log -1 --oneline -- blueprint/nodes/GE-S5-residual.md && git status --short -- campaign/reviews/lead1-residual-acceptance-v1.md blueprint/nodes/GE-S5-residual.md && shasum -a 256 campaign/reviews/lead1-residual-acceptance-v1.md
exit 0
95a6203ce Accept GE-S5-residual after its acceptance review (ctx_4909695318c2, campaign/reviews/lead1-residual-acceptance-v1.md; conditional on GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn; a339)
1cf6919bed8c9a4ad8f3647b646552125eb508d616ba2b12c6a1b5e22ccf2687  campaign/reviews/lead1-residual-acceptance-v1.md
~~~

## 4. Independence

Events 8668 and 8670 identify the Claude reviewer. No target contribution by the reviewer appears.

~~~text
$ grep independence_scope formalization.json && python3 - <<'PY'
import json
for i,l in enumerate(open('campaign/events.jsonl'),1):
 e=json.loads(l)
 if e.get('package')=='selection' and (e['kind']=='contribution' or e.get('dispatch')=='ctx_4909695318c2' or 'GE-S5-residual' in l):
  print(i,e['kind'],e.get('dispatch'),e.get('agent'),e['summary'][:105])
PY
exit 0
      "independence_scope": "node",
17 contribution ctx_f2436e50323e codex Drafted whole-paper blueprint, proposed constitutional interfaces and source inventory for Theorem 1.1.
28 contribution ctx_621695412063 codex Constitutional draft with 18 definitions, 9 statements and Lean correspondences across the seven packages
49 contribution ctx_621695412063 codex Source-review revisions 1–12 and declaration index at 11406e4d1, including owner-selected external bounda
803 contribution ctx_e7ae844b6193 codex Proposed resolutions of 16 scope/proof doubts and 7 source gaps (Statement, Conventions, proof outlines,
916 contribution ctx_e7ae844b6193 codex Revisions db6d2fad8..0f81a15a5 of returned drafts (GE-L5.1, GE-S5-continue, GE-S4-Bonahon, GE-S1-nonposit
986 contribution ctx_e7ae844b6193 codex Follow-up ctx_317e1656b891. Proposed proof route for GE-S5-move in 92a115965.
1062 contribution ctx_e7ae844b6193 codex Follow-up ctx_b536b02f1f08. Shared selection mathematical interface proposals in df750a4b7.
1553 contribution ctx_e7ae844b6193 codex Lean statement drafts
1649 contribution ctx_8faa6c2760cb codex freeze candidates
1672 final_result ctx_53f28653138d None Statement review PASS for GE-S5-distinct and GE-S5-residual at candidate f826ce2801be
1701 decision None None Froze GE-S5-distinct (n1:00000000078457ea) and GE-S5-residual (n1:00000000f8b0a8de) on the independent st
1886 lifecycle ctx_390dd4e43afb claude launched selection-expansion-v1
1925 final_result ctx_390dd4e43afb None selection-expansion-v1: GE-S5-distinct PASS, GE-S5-residual PASS, GE-S5-move PASS at 442c296bf; report sh
1931 completion ctx_390dd4e43afb None accepted: campaign/reviews/selection-expansion-v1.md (GE-S5-distinct PASS, GE-S5-residual PASS, GE-S5-mov
1989 interface_change None None Request edge additions: GE-S5-residual proof_inputs += [GE-D1-area, GE-D1-flow, GE-D1-normal] (from GE-S2
2013 ready_for_review None None GE-S5-residual sketched (c0992aafb9f2 + coordinator edges at a8aacadcb5c4, OK check_blueprint --lean GE-S
2194 contribution ctx_e7ae844b6193 codex Map original library reuse for selection at b331126
7656 contribution ctx_e7f43c5d0ffd codex Lead 6 edited provider imports and Lean correspondence at 274ff3c15335c5f85b55767c3d79a5f0639c9b0d. Lead
8394 check None None integration selection: FAIL (lean, fingerprints, importers, joint-import)
8668 lifecycle ctx_4909695318c2 claude launched Lead 1 GE-S5-residual acceptance
8669 ready_for_review None None GE-S5-residual passed scoped integration including four importer fingerprints. Independent Claude accepta
8670 final_result ctx_4909695318c2 None GE-S5-residual acceptance PASS, conditional on exactly GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE
8671 completion None None GE-S5-residual independent acceptance PASS at aa51dc0 conditional on five cited stubs. All six explicit h
8672 queue_add None None Publish lead1-residual-acceptance-v1.md (sha256 1cf6919bed8c9a4ad8f3647b646552125eb508d616ba2b12c6a1b5e22
~~~

## 5. Blueprint and names

The statement check passed. The report checker resolved 14 of 20 names. The remainder are two legacy theorems, a generated instance, a dual lemma, a tactic and the working directory. Source and index evidence follows. A duplicate tangent cone declaration prevented fallback probing.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S5-residual
exit 0
# GE-S5-residual: GrassmannianYangyang.residualApproximation  [statement checked]
Statement inputs (recorded status): GE-D1-region accepted, GE-D2-ref accepted, GE-D1-liouville accepted, GE-D4-chi audited, GE-D1-metric accepted, GE-D1-orbit audited, GE-D1-sphere accepted, GE-D2-radial accepted
Conditional: conditional on external stub(s) GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead1-residual-acceptance-v1.md
exit 1
FAIL ../campaign/reviews/lead1-residual-acceptance-v1.md: 6 of 20 name(s) unresolved: gt_mem_nhds (line 92); filter_upwards (line 95); instCompactSpaceProbabilityMeasure (line 99); formalization_Yangyang (line 116); instCompactSpaceProbabilityMeasure (line 117); GrassmannianEquidistribution.residual_individual_of_selection (line 118); GrassmannianEquidistribution.theorem14_of_selection (line 119); formalization_Yangyang (line 130); gt_mem_nhds (line 132); filter_upwards (line 133); formalization_Yangyang (line 134)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-63pl2174/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-63pl2174/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 20 distinct name(s), 14 found in sources, 0 by Lean probe, 6 unresolved
~~~

~~~text
$ git grep -nE 'theorem (residual_individual_of_selection|theorem14_of_selection)' aa51dc0cfb04588dcc627ca74ff920c1f3db12a8 -- formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4 && cd formalization_Yangyang && grep -n 'gt_mem_nhds' GrassmannianYangyang/Provider/Paper/ResidualApproximation.lean && cd .lake/packages/mathlib && grep -n 'gt_mem_nhds' Mathlib/Topology/Order/Basic.lean && grep -n 'syntax .*filter_upwards' Mathlib/Order/Filter/Defs.lean && sed -n '176p' Mathlib/MeasureTheory/Measure/Prokhorov.lean && grep -ao 'instCompactSpaceProbabilityMeasure' .lake/build/lib/lean/Mathlib/MeasureTheory/Measure/Prokhorov.ilean | head -1
exit 0
aa51dc0cfb04588dcc627ca74ff920c1f3db12a8:formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31:theorem theorem14_of_selection (r : SmoothMetric B M)
aa51dc0cfb04588dcc627ca74ff920c1f3db12a8:formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Residual.lean:40:theorem residual_individual_of_selection (hm : Continuous m)
67:        (gt_mem_nhds ha))
122:@[to_dual gt_mem_nhds]
539:syntax (name := filterUpwards) "filter_upwards" (" [" term,* "]")?
instance [CompactSpace E] : CompactSpace (ProbabilityMeasure E) := by
instCompactSpaceProbabilityMeasure
~~~

~~~text
$ head -c 600 formalization_Yangyang/.lake/blueprint-check/report-names-63pl2174/report-names.log
exit 0
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-63pl2174/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
~~~
