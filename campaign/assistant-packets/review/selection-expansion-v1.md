# Selection · expansion review v1

Paper coordinator Run `run_cef001381d97` · handoff `msg_401016a22e27`. I authored none of the targets. Scope is expansion at 32816a5d5.

- GE-S5-distinct — mechanically ready for the sketch gate
- GE-S5-residual — mechanically ready for the sketch gate
- GE-S5-move — mechanically ready for the sketch gate

## 1. Receipt

All three candidate node hashes match. The report digest matches publication and the handoff.

~~~text
$ git show 32816a5d5:campaign/reviews/selection-expansion-v1.md | shasum -a 256 && shasum -a 256 campaign/reviews/selection-expansion-v1.md
exit 0
544b9c6f1a532d32bf4763deb50d9c34737f925cffa0ab428fe35fc13b16ce7a  -
544b9c6f1a532d32bf4763deb50d9c34737f925cffa0ab428fe35fc13b16ce7a  campaign/reviews/selection-expansion-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/selection-expansion-v1.md --strict
exit 0
ok        line 13: blueprint/nodes/GE-S5-distinct.md 8f553215bf69c45724b284b35703c7770098e06c133aec5de61e985b4366806f
ok        line 14: blueprint/nodes/GE-S5-residual.md d7e09b8c404398c6580a965a1919d857c84f583d8522f27984105d276294411f
ok        line 15: blueprint/nodes/GE-S5-move.md e1ec98fd5aa8712d62226023c9e0b6b153f472ec0e8442d43ec82300ee583d54
check-receipt: 3 hash claims, 0 mismatches, 0 unchecked
~~~

## 2. Candidate comparison

At publication all three frozen modules matched the candidate. Each node gained one line.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor 442c296bfb5a097be248d2960fc620a1a210667e 32816a5d5 && git merge-base --is-ancestor 32816a5d5 HEAD && git status --short -- campaign/reviews/selection-expansion-v1.md blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md blueprint/nodes/GE-S5-move.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean
exit 0
fb9241cab78567a3e6a710212cda733b02578b59
~~~

~~~text
$ git diff --stat 442c296bfb5a097be248d2960fc620a1a210667e HEAD -- blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md blueprint/nodes/GE-S5-move.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean
exit 0
 blueprint/nodes/GE-S5-distinct.md | 1 +
 blueprint/nodes/GE-S5-move.md     | 1 +
 blueprint/nodes/GE-S5-residual.md | 1 +
 3 files changed, 3 insertions(+)
~~~

~~~text
$ git diff --stat 442c296bfb5a097be248d2960fc620a1a210667e 32816a5d5 -- blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md blueprint/nodes/GE-S5-move.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean && git diff --exit-code 442c296bfb5a097be248d2960fc620a1a210667e 32816a5d5 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean
exit 0
 blueprint/nodes/GE-S5-distinct.md | 1 +
 blueprint/nodes/GE-S5-move.md     | 1 +
 blueprint/nodes/GE-S5-residual.md | 1 +
 3 files changed, 3 insertions(+)
~~~

~~~text
$ git diff -U0 32816a5d5 -- campaign/reviews/selection-expansion-v1.md blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md blueprint/nodes/GE-S5-move.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean
exit 0
~~~

## 3. Review logs

The sole expansion line in each log matches the assigned reviewer, scope, verdict and report. Earlier statement verdicts remain intact.

~~~text
$ python3 -c 'from subprocess import check_output
line=b"- 2026-12-13 | reviewer: ctx_390dd4e43afb | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v1.md\n"
print(line.decode().strip())
for path in ['"'"'blueprint/nodes/GE-S5-distinct.md'"'"', '"'"'blueprint/nodes/GE-S5-residual.md'"'"', '"'"'blueprint/nodes/GE-S5-move.md'"'"']:
 old=check_output(["git","show","442c296bfb5a097be248d2960fc620a1a210667e:"+path])
 new=check_output(["git","show","32816a5d5:"+path])
 assert new==old+line and new.split(b"## Review log")[-1].count(b"scope: expansion")==1,path
 print(path,"only one expansion verdict added")'
exit 0
- 2026-12-13 | reviewer: ctx_390dd4e43afb | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v1.md
blueprint/nodes/GE-S5-distinct.md only one expansion verdict added
blueprint/nodes/GE-S5-residual.md only one expansion verdict added
blueprint/nodes/GE-S5-move.md only one expansion verdict added
~~~

~~~text
$ sed -n '3,6p;22,24p;/^## GE-/p' campaign/reviews/selection-expansion-v1.md
exit 0
- Reviewer: Dispatch `ctx_390dd4e43afb`, Task `task_fcead79d5c5f` (Orca session 1ff61e00-fe8b-4257-9dce-e14649bb3f68; terminal handle `structworker_8aa190bc-8c57-436a-b578-4cbbb99fde6b`), claude / claude-opus-5-5 / medium, role reviewer, stage expansion. Authored nothing in package selection. No proof contribution, no scratch, no compiler runs.
- Assigning lead: selection lead Task task_c70209ce6078 / ctx_b40b550fd859 (lead Run run_d26569f797bd). Paper Run run_cef001381d97.
- Date: 2026-12-13. Scope: expansion.
- Candidate commit: 442c296bfb5a097be248d2960fc620a1a210667e. The working-tree copies of the three node files were identical to the candidate (`git diff --quiet 442c296bf -- ...` exit 0) before the verdict lines were appended.
- `check_blueprint.py --root blueprint --proof-layout GE-S5-distinct GE-S5-residual GE-S5-move`: `ok` for all three ("Proof layout as the sketch gate requires"), exit 0.
- `check_blueprint.py --root blueprint --review GE-S5-distinct`: `FAIL ... module file(s) not found` and "no review print". The checker cannot find the Lean project (the brief also reports "no lean-toolchain or lake-manifest.json found"). The frozen modules do exist under `formalization_Yangyang/GrassmannianYangyang/Frozen/`, so I read the Lean statements and definition bodies directly from those files and from the reused library `formalization/GrassmannianEquidistribution/`.
- `check_blueprint.py --root blueprint --check-names` on the three node files: `FAIL check-names: 3 file(s), 33 distinct name(s), 1 found in sources, 0 by Lean probe, 32 unresolved`. That list includes `GrassmannianYangyang.orbitPersistence`, which does exist in `Frozen/Paper/OrbitPersistence.lean`, so the failure comes from the same missing Lean root. I resolved the names by grep: `distinct_subsequence`, `trace_ne_univ`, `base_orbit_zero` (Theorem_1_4/Distinct.lean); `injective_subsequence_of_escape`, `residual_individual_of_selection` (Theorem_1_4/Residual.lean); `theorem14_of_selection` (Theorem_1_4/Proof.lean); `liouville_base`, `areaProbability_open_pos`, `base_reverse`, `symmetrizedOrbit_map`, `sphere_compact`, `radial_reverse`, `radialMap_inverse`, `integral_orbitProbability` (library definitions). In Mathlib: `tendsto_map_of_tendsto_of_continuous`, `le_liminf_measure_open_of_tendsto`, `eventually_lt_of_lt_liminf`, `strictMono_nat_of_lt_succ`, `IsCompact.exists_isMinOn`, `tendsto_one_div_add_atTop_nhds_zero_nat`, `squeeze_zero`, `mem_closure_of_tendsto`, and the Prokhorov instance `CompactSpace (ProbabilityMeasure E)`. I did not probe every name individually. See finding N-3.
## GE-S5-distinct: PASS
## GE-S5-residual: PASS
## GE-S5-move: PASS
~~~

## 4. Independence

The contribution events name Codex. The launch events and brief also identify Antigravity as lead and workers. The resolver with both author agents selects Claude, matching event 1886. The Claude reviewer disclaims authorship and has no contribution event.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="selection" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e["dispatch"],e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
17 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
28 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem11.lean []
49 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md []
803 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md []
916 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S4-Bonahon.md []
986 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S5-move.md []
1062 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S5-limit.md []
1553 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Selection.lean ['GE-S5-continue', 'GE-S5-current', 'GE-S5-diagonal', 'GE-S5-distinct', 'GE-S5-limit', 'GE-S5-log', 'GE-S5-moments', 'GE-S5-normalize', 'GE-S5-penalty', 'GE-S5-residual', 'GE-S5-uniform', 'GE-S5-variation']
1649 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean ['GE-S5-distinct', 'GE-S5-residual']
1657 lifecycle reviewer ctx_53f28653138d antigravity  []
1852 lifecycle lead ctx_b40b550fd859 antigravity  []
1874 lifecycle worker_hard ctx_f208915892a9 antigravity  []
1875 lifecycle worker_routine ctx_79ac167cef68 antigravity  []
1886 lifecycle reviewer ctx_390dd4e43afb claude  ['GE-S5-distinct', 'GE-S5-residual', 'GE-S5-move']
~~~

~~~text
$ sed -n '14p' campaign/briefs/selection-expansion-v1.md && git grep -nE 'filled|GE-S5-continue|^## Open issues' 442c296bfb5a097be248d2960fc620a1a210667e -- blueprint/nodes/GE-S5-move.md
exit 0
- Authors of the package recorded in launches: antigravity/gemini-4-neon-high (lead, ctx_b40b550fd859); antigravity/gemini-4-neon-medium (worker_hard, ctx_f208915892a9); antigravity/gemini-4-neon-low (worker_routine, ctx_79ac167cef68); codex/gpt-6.3-astra (math_orchestrator, ctx_f2436e50323e); codex/gpt-6.3-astra (math_orchestrator, ctx_621695412063); codex/gpt-6.3-astra (math_orchestrator, ctx_e7ae844b6193); codex/gpt-6.3-astra (coordinator_assistant, ctx_8faa6c2760cb). Contributors given at launch: antigravity,codex. You authored nothing in it.
442c296bfb5a097be248d2960fc620a1a210667e:blueprint/nodes/GE-S5-move.md:8:proof_inputs: [GE-S5-continue, GE-S6-empty, GE-S5-axis, GE-S2-cont]
442c296bfb5a097be248d2960fc620a1a210667e:blueprint/nodes/GE-S5-move.md:34:Outline. Keep the arbitrary reference metric r in the statement. Use [GE-S6-empty](GE-S6-empty.md) to exclude the nonnegative Euler case. Continue the full marked return by [GE-S5-continue](GE-S5-continue.md) and test its transported law on a fixed interval. This supplies the orbit motion used in paper/sections/05-selection.tex:211–214.
442c296bfb5a097be248d2960fc620a1a210667e:blueprint/nodes/GE-S5-move.md:42:Justification: Use the local section in GE-S5-continue through z, with the direction of z and the hit near T. Its child GE-L5.2 excludes eigenvalue one for this very iterate (paper/sections/05-selection.tex:27–31,97–104). Thus on a relative neighborhood V of g in O there are continuous section points y(h) in the fixed sphere Y=SᵣM and continuous times T(h) with y(g)=radial(g,r)z and T(g)=T. A section in another fixed sphere can be transported once by GE-D2-radial. Shrink V so T(h)>T/2. Put z(h)=radial(r,h)y(h). The hit equation gives φʰ_{T(h)}z(h)=z(h), and the base derivative at zero is the unit vector z(h), so the trajectory is nonstationary. These data define b(h) as a marked orbit with b(g)=a. A power is continued by the prescribed hit, even if an earlier return exists. Only this one local branch is required.
442c296bfb5a097be248d2960fc620a1a210667e:blueprint/nodes/GE-S5-move.md:64:## Open issues
442c296bfb5a097be248d2960fc620a1a210667e:blueprint/nodes/GE-S5-move.md:66:- [filled] The empty case, nontrivial marked class and normalization are accounted for above. For the proof graph add GE-S5-axis and GE-S2-cont as proof inputs alongside GE-S6-empty and GE-S5-continue. The axis and continuity inputs already exist. The continuation interface must expose the local section point and marked time as in its Statement.
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package selection --stage expansion --contributors codex,antigravity --nodes GE-S5-distinct GE-S5-residual GE-S5-move
exit 0
{"role": "reviewer", "agent": "claude", "model": "claude-opus-5-5", "effort": "medium", "fallback": null, "usage": "claude OK (max 74% (weekly), 31s old)", "usage_windows": [{"window": "session", "usedPercent": 35, "resetsAt": 1797218999759}, {"window": "weekly", "usedPercent": 74, "resetsAt": 1797328799759}]}
~~~

## 5. Read-only probes

All three statement probes and proof layouts pass from formalization_Yangyang. This resolves the project location problem in N-3 for the statement checks. The corrected name scan resolves all 40 report names and every extracted name in the three nodes. Of 64 distinct names, 63 resolved in sources and one by Lean.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --proof-layout GE-S5-distinct GE-S5-residual GE-S5-move
exit 0
ok GE-S5-distinct: Proof layout as the sketch gate requires
ok GE-S5-residual: Proof layout as the sketch gate requires
ok GE-S5-move: Proof layout as the sketch gate requires
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S5-distinct
exit 0
# GE-S5-distinct: GrassmannianYangyang.distinctOrbitImages  [statement checked]
Statement inputs (recorded status): GE-D1-sym audited, GE-D1-liouville audited, GE-D1-base audited, GE-D1-flow audited, GE-D1-metric audited, GE-D1-orbit audited, GE-D1-reverse audited, GE-D1-sphere audited, GE-D1-region audited, GE-D4-chi audited
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S5-residual
exit 0
# GE-S5-residual: GrassmannianYangyang.residualApproximation  [statement checked]
Statement inputs (recorded status): GE-D1-region audited, GE-D2-ref audited, GE-D1-liouville audited, GE-D4-chi audited, GE-D1-metric audited, GE-D1-orbit audited, GE-D1-sphere audited, GE-D2-radial audited
Conditional: conditional on external stub(s) GE-S4-Bonahon, GE-S6-GB, GE-X-greenLine, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-primeReturnPerturbation, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
Check that each of these is intended:
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S5-move
exit 0
# GE-S5-move: GrassmannianYangyang.orbitPersistence  [statement checked]
Statement inputs (recorded status): GE-D2-ref audited, GE-D1-orbit audited, GE-D1-region audited, GE-D1-metric audited, GE-D1-flow audited, GE-D1-sphere audited
Conditional: conditional on external stub(s) GE-S6-GB, GE-X-greenLine, GE-X-liouville, GE-X-morseIndex, GE-X-primeReturnPerturbation, GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/selection-expansion-v1.md ../blueprint/nodes/GE-S5-distinct.md ../blueprint/nodes/GE-S5-residual.md ../blueprint/nodes/GE-S5-move.md
exit 0
OK ../campaign/reviews/selection-expansion-v1.md: 40 name(s) resolved, 0 unresolved
OK ../blueprint/nodes/GE-S5-distinct.md: 18 name(s) resolved, 0 unresolved
OK ../blueprint/nodes/GE-S5-residual.md: 13 name(s) resolved, 0 unresolved
OK ../blueprint/nodes/GE-S5-move.md: 3 name(s) resolved, 0 unresolved
OK check-names: 4 file(s), 64 distinct name(s), 63 found in sources, 1 by Lean probe, 0 unresolved
~~~

## Follow-up from the report

N-2 remains a condition on a later interface. GE-S5-continue must expose the local continuous section point and marked time with the prescribed initial values and exact return. Otherwise GE-S5-move Step 2 needs another review. The candidate records the issue in GE-S5-move.

~~~text
$ sed -n '60,69p' campaign/reviews/selection-expansion-v1.md && grep -nE '^status:|^.*filled.*' blueprint/nodes/GE-S5-continue.md | cut -c1-250
exit 0
- N-1 (nit, GE-S5-distinct): the alternative route is tagged `[note]` rather than `[rewritten]`. Not blocking.
- N-2 (non-blocking interface constraint, GE-S5-move → GE-S5-continue): Step 2 needs specific outputs from GE-S5-continue, which is statement-specified and not frozen:
  - a relative neighbourhood V of g in O;
  - continuous y : V → S_rM and T : V → ℝ;
  - y(g) = radial(g,r) z and T(g) = T;
  - the exact hit φʰ_{T(h)}(radial(r,h) y(h)) = radial(r,h) y(h).

  The current continue Statement says this only informally ("orbit and period depend continuously … locally after choosing a section, up to shift and reversal"). The node's `[filled]` Open issue already states the requirement. When GE-S5-continue is frozen, its Lean statement must expose exactly these data, or GE-S5-move Step 2 must be re-reviewed.
- N-3 (mechanical, checker configuration): `--review` and `--check-names` fail because the checker finds no Lean project root, even for names that exist. I resolved the names manually by grep (listed above). This affects evidence tooling, not the mathematics.
- N-4 (nit, GE-S5-residual Step 4): name `SmoothMetric.sphere_compact` (a scoped instance) as the source of `CompactSpace (UnitSphere r)`.
4:status: statement-specified
~~~

## Later changes

The live tree diverged during the scan. The GE-S5-distinct module gained a provider import and proof link. Both distinct and residual gained provider metadata and correspondence edits. GE-S5-residual gained GE-D1-area, GE-D1-flow and GE-D1-normal as proof inputs. All three proof sections remain byte-identical. This packet covers publication only. The later proof dependencies and provider changes were outside the reviewed candidate.

~~~text
$ git rev-parse HEAD && git diff -U0 32816a5d5 -- campaign/reviews/selection-expansion-v1.md blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md blueprint/nodes/GE-S5-move.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean
exit 0
765d1fb6b9acdbad02eca4e0433d6685406d1ee1
diff --git a/blueprint/nodes/GE-S5-distinct.md b/blueprint/nodes/GE-S5-distinct.md
index 76461887d..02e98cc87 100644
--- a/blueprint/nodes/GE-S5-distinct.md
+++ b/blueprint/nodes/GE-S5-distinct.md
@@ -16,0 +17,3 @@ lean_fingerprint: n1:00000000078457ea
+provider_target: GrassmannianYangyang.Provider.distinctOrbitImages
+provider_module: GrassmannianYangyang.Provider.Paper.DistinctOrbitImages
+layer: paper
@@ -75 +78 @@ Justification: For each $m \in \mathbb{N}$, the set $\{0, \dots, m\}$ is finite,
-Strict library implementation for the indicated claim or its stated specialization.
+Frozen declaration `GrassmannianYangyang.distinctOrbitImages` in `GrassmannianYangyang.Frozen.Paper.DistinctOrbitImages` linked to unconditional provider `GrassmannianYangyang.Provider.distinctOrbitImages` in `GrassmannianYangyang.Provider.Paper.DistinctOrbitImages` (`layer: paper`). Reuses `trace_ne_univ`, `base_orbit_zero`, and `injective_subsequence_of_escape` from `GrassmannianEquidistribution.Paper.Section01.Theorem_1_4.Distinct`.
diff --git a/blueprint/nodes/GE-S5-residual.md b/blueprint/nodes/GE-S5-residual.md
index 0af208f38..e05e58994 100644
--- a/blueprint/nodes/GE-S5-residual.md
+++ b/blueprint/nodes/GE-S5-residual.md
@@ -8 +8 @@ statement_inputs: [GE-D1-region, GE-D2-ref, GE-D1-liouville, GE-D4-chi, GE-D1-me
-proof_inputs: [GE-P5.3, GE-S5-move, GE-S2-cont]
+proof_inputs: [GE-P5.3, GE-S5-move, GE-S2-cont, GE-D1-area, GE-D1-flow, GE-D1-normal]
@@ -16,0 +17,3 @@ lean_fingerprint: n1:00000000f8b0a8de
+provider_target: GrassmannianYangyang.Provider.residualApproximation
+provider_module: GrassmannianYangyang.Provider.Paper.ResidualApproximation
+layer: paper
@@ -85 +88 @@ where the lower bound comes from `hz`. Since $\frac{1}{n+1} \to 0$ as $n \to \in
-Reduction. The remaining manuscript premises are open.
+Frozen declaration `GrassmannianYangyang.residualApproximation` in `GrassmannianYangyang.Frozen.Paper.ResidualApproximation` sketched by provider `GrassmannianYangyang.Provider.residualApproximation` in `GrassmannianYangyang.Provider.Paper.ResidualApproximation` (`layer: paper`), using only the frozen declarations of `GE-S2-cont` (`weakContinuityMeasures`), `GE-S5-move` (`orbitPersistence`), and `GE-P5.3` (`proposition53`). Frozen stub remains `by sorry` until `GE-P5.3` and `GE-S5-move` are formalized.
diff --git a/formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean b/formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean
index ea65468dd..64e2d30f5 100644
--- a/formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean
+++ b/formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean
@@ -12,0 +13 @@ public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
+import GrassmannianYangyang.Provider.Paper.DistinctOrbitImages
@@ -36 +37,2 @@ theorem distinctOrbitImages
-      (fun n ↦ baseProjection g '' (geodesicFlow g).orbit (a (k n)).point) := by sorry
+      (fun n ↦ baseProjection g '' (geodesicFlow g).orbit (a (k n)).point) :=
+  Provider.distinctOrbitImages g χ hg a h
~~~

~~~text
$ git log -4 --oneline -- blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md blueprint/nodes/GE-S5-move.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DistinctOrbitImages.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualApproximation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean && python3 -c 'import subprocess,pathlib
for f in ['"'"'blueprint/nodes/GE-S5-distinct.md'"'"', '"'"'blueprint/nodes/GE-S5-residual.md'"'"', '"'"'blueprint/nodes/GE-S5-move.md'"'"']:
 def proof(b):return b.split(b"## Proof\n",1)[1].split(b"\n## ",1)[0]
 assert proof(subprocess.check_output(["git","show","32816a5d5:"+f]))==proof(pathlib.Path(f).read_bytes())
 print(f,"proof text unchanged")'
exit 0
1e9a8a95a Selection edges: GE-S5-residual proof inputs GE-D1-area, GE-D1-flow, GE-D1-normal
c0992aafb selection: add GE-S5-residual provider sketch and GE-S5-normalize frozen statement candidate
b12beb7dd selection: prove GE-S5-distinct unconditionally and link frozen module
32816a5d5 selection: publish expansion review v1 (GE-S5-distinct, GE-S5-residual, GE-S5-move PASS)
blueprint/nodes/GE-S5-distinct.md proof text unchanged
blueprint/nodes/GE-S5-residual.md proof text unchanged
blueprint/nodes/GE-S5-move.md proof text unchanged
~~~
