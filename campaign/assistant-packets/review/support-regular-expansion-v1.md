# GE-S3-regular expansion v1

GE-S3-regular — not ready: the reviewer recorded FAIL at c43aacdf79. Publication added the dependency but left Step 5 unchanged. The requested citation and treatment of the alternative argument remain for revision and review. I authored no target material.

## 1. Receipt

The report matches intake and the single candidate hash passed.

~~~text
$ shasum -a 256 campaign/reviews/support-regular-expansion-v1.md && git status --short -- campaign/reviews/support-regular-expansion-v1.md blueprint/nodes/GE-S3-regular.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean
exit 0
eb97b0e07c26fb1c4da2a640f90847a96030a2a7da53de1dba9c30a05435de58  campaign/reviews/support-regular-expansion-v1.md
 M blueprint/nodes/GE-S3-regular.md
?? campaign/reviews/support-regular-expansion-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/support-regular-expansion-v1.md --strict
exit 0
ok        line 13: blueprint/nodes/GE-S3-regular.md b39aae32a40c7a95eaad42fcb2df1135775a13bfc330f8464f40a9a3f916c96d
check-receipt: 1 hash claims, 0 mismatches, 0 unchecked
~~~

## 2. Candidate comparison

At sampled HEAD the committed files matched. The working copy added the verdict and GE-X-liouville to proof_inputs. Publication adf4f5a122 committed both changes with the same report hash. The frozen module did not change.

~~~text
$ git rev-parse HEAD && git diff --stat c43aacdf79911412e5e9cd20e437fc401fad5fcb HEAD -- blueprint/nodes/GE-S3-regular.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean && git diff -U0 c43aacdf79911412e5e9cd20e437fc401fad5fcb -- blueprint/nodes/GE-S3-regular.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean && git diff --exit-code c43aacdf79911412e5e9cd20e437fc401fad5fcb -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean
exit 0
54605bf5b28afd453f5a75908f47be0bb62c8cca
diff --git a/blueprint/nodes/GE-S3-regular.md b/blueprint/nodes/GE-S3-regular.md
index 571b2e50f..f31a12315 100644
--- a/blueprint/nodes/GE-S3-regular.md
+++ b/blueprint/nodes/GE-S3-regular.md
@@ -8 +8 @@ statement_inputs: [GE-D1-admissible, GE-D2-mode, GE-D2-index, GE-D1-metric, GE-D
-proof_inputs: [GE-L2.6, GE-T2.8, GE-L2.3]
+proof_inputs: [GE-L2.6, GE-T2.8, GE-L2.3, GE-X-liouville]
@@ -71,0 +72 @@ Relative to registered literature inputs.
+- 2026-12-14 | reviewer: ctx_ee7586211337 | scope: expansion | verdict: fail | campaign/reviews/support-regular-expansion-v1.md
~~~

~~~text
$ git show c43aacdf79911412e5e9cd20e437fc401fad5fcb:blueprint/nodes/GE-S3-regular.md | grep -nE '^proof_inputs:|Invariance of Liouville|^### Step 5' && grep -nE '^proof_inputs:|Invariance of Liouville|^### Step 5' blueprint/nodes/GE-S3-regular.md && sed -n '32,33p' campaign/reviews/support-regular-expansion-v1.md
exit 0
8:proof_inputs: [GE-L2.6, GE-T2.8, GE-L2.3]
55:### Step 5: Convert weak transport into a pointwise identity
57:Justification: For a smooth test f supported in W the generator derivative Xf is supported there too, so ∫F Xf dm=u(Xf)=0. The product Ff extended by zero is globally smooth. Invariance of Liouville probability gives ∫X(Ff) dm=0 by differentiation on the compact bundle. Equivalently this invariance follows from preservation of Hamiltonian volume and energy on the unit level. The product rule leaves ∫(XF)f dm=0. The same positive-density bump argument gives XF=0 on W. Use u with the original partial sums and this representative for recOn.
8:proof_inputs: [GE-L2.6, GE-T2.8, GE-L2.3, GE-X-liouville]
55:### Step 5: Convert weak transport into a pointwise identity
57:Justification: For a smooth test f supported in W the generator derivative Xf is supported there too, so ∫F Xf dm=u(Xf)=0. The product Ff extended by zero is globally smooth. Invariance of Liouville probability gives ∫X(Ff) dm=0 by differentiation on the compact bundle. Equivalently this invariance follows from preservation of Hamiltonian volume and energy on the unit level. The product rule leaves ∫(XF)f dm=0. The same positive-density bump argument gives XF=0 on W. Use u with the original partial sums and this representative for recOn.
1. **Step 5 relies on Liouville flow invariance without `GE-X-liouville` in `proof_inputs` (or any proof of it).**
   - Step 5 asserts: *"Invariance of Liouville probability gives ∫X(Ff) dm=0 by differentiation on the compact bundle. Equivalently this invariance follows from preservation of Hamiltonian volume and energy on the unit level."*
~~~

~~~text
$ git show adf4f5a122:campaign/reviews/support-regular-expansion-v1.md | shasum -a 256 && git diff -U0 c43aacdf79911412e5e9cd20e437fc401fad5fcb adf4f5a122 -- blueprint/nodes/GE-S3-regular.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean
exit 0
eb97b0e07c26fb1c4da2a640f90847a96030a2a7da53de1dba9c30a05435de58  -
diff --git a/blueprint/nodes/GE-S3-regular.md b/blueprint/nodes/GE-S3-regular.md
index 571b2e50f..f31a12315 100644
--- a/blueprint/nodes/GE-S3-regular.md
+++ b/blueprint/nodes/GE-S3-regular.md
@@ -8 +8 @@ statement_inputs: [GE-D1-admissible, GE-D2-mode, GE-D2-index, GE-D1-metric, GE-D
-proof_inputs: [GE-L2.6, GE-T2.8, GE-L2.3]
+proof_inputs: [GE-L2.6, GE-T2.8, GE-L2.3, GE-X-liouville]
@@ -71,0 +72 @@ Relative to registered literature inputs.
+- 2026-12-14 | reviewer: ctx_ee7586211337 | scope: expansion | verdict: fail | campaign/reviews/support-regular-expansion-v1.md
~~~

## 3. Review log

One expansion FAIL links the matching dispatch and report.

~~~text
$ sed -n '/^## Review log/,$p' blueprint/nodes/GE-S3-regular.md
exit 0
## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
- 2026-12-14 | reviewer: ctx_ee7586211337 | scope: expansion | verdict: fail | campaign/reviews/support-regular-expansion-v1.md
~~~

## 4. Independence

The recorded contributors used Codex. The Antigravity reviewer at event 5222 has no recorded contribution to this node.

~~~text
$ head -4 campaign/reviews/support-regular-expansion-v1.md && grep -n independence_scope formalization.json && git show -s --format='%h %s' c43aacdf79911412e5e9cd20e437fc401fad5fcb
exit 0
# Support · GE-S3-regular expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_77ab58166f28`, Dispatch `ctx_ee7586211337`, session `orca_session_id:7dc03c95-8fd9-4976-8cf3-008ab6f5a0c5`, terminal `structworker_5a78f74e-c0aa-4bbd-8e34-72b3aadbfb94` (assigning lead coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `support`.

95:      "independence_scope": "node",
c43aacdf7 orchestrator: expansion GE-S3-regular
~~~

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="support" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e.get("dispatch"),e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
19 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
50 contribution math_orchestrator ctx_621695412063 codex formalization_Yangyang/blueprint/DRAFT.md []
1055 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S3-gap.md []
1490 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Support.lean ['GE-C3.2', 'GE-L3.1', 'GE-S3-J', 'GE-S3-cluster', 'GE-S3-cover', 'GE-S3-gap', 'GE-S3-hit', 'GE-S3-regular', 'GE-S3-sign']
2156 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateMember.lean ['GE-C3.2', 'GE-L3.1', 'GE-S3-cluster', 'GE-S3-cover', 'GE-S3-hit']
2221 contribution math_orchestrator ctx_e7ae844b6193 codex campaign/reuse-map.md ['GE-C3.2', 'GE-L3.1', 'GE-S3-J', 'GE-S3-cluster', 'GE-S3-cover', 'GE-S3-gap', 'GE-S3-hit', 'GE-S3-regular', 'GE-S3-sign']
2347 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GapIdentity.lean ['GE-S3-gap', 'GE-S3-sign', 'GE-S3-J', 'GE-S3-regular']
2448 lifecycle reviewer ctx_c12f887f4da6 antigravity  ['GE-L3.1', 'GE-C3.2', 'GE-S3-cluster', 'GE-S3-hit', 'GE-S3-cover']
2529 lifecycle reviewer ctx_ea8b13a4ec25 antigravity  ['GE-S3-gap', 'GE-S3-sign', 'GE-S3-J', 'GE-S3-regular']
5199 lifecycle reviewer ctx_38d962167b85 antigravity  ['GE-S3-gap']
5222 lifecycle reviewer ctx_ee7586211337 antigravity  ['GE-S3-regular']
5268 lifecycle reviewer ctx_521c0721ae9a antigravity  ['GE-S3-gap']
~~~

~~~text
$ python3 -c 'import json
events=[json.loads(l) for l in open('"'"'campaign/events.jsonl'"'"')]
workers={e.get('"'"'dispatch'"'"') for e in events if e.get('"'"'package'"'"')=='"'"'support'"'"' and e.get('"'"'role'"'"','"'"''"'"').startswith('"'"'worker'"'"') and e.get('"'"'agent'"'"')!='"'"'codex'"'"'}
for i,e in enumerate(events,1):
 if e.get('"'"'dispatch'"'"') in workers or e.get('"'"'dispatch'"'"')=='"'"'ctx_ee7586211337'"'"':print(i,e.get('"'"'agent'"'"'),e.get('"'"'dispatch'"'"'),e['"'"'at'"'"'],e['"'"'summary'"'"'][:130])'
exit 0
5222 antigravity ctx_ee7586211337 2026-12-14T07:17:13+00:00 launched support-regular-expansion-v1
5261 None ctx_ee7586211337 2026-12-14T07:22:09+00:00 GE-S3-regular expansion review (c43aacdf79911412e5e9cd20e437fc401fad5fcb): FAIL (Step 5 uses Liouville flow invariance without GE-
~~~

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if "GE-S3-regular" in l and e.get("package")=="support":print(i,e.get("dispatch"),e.get("agent"),e["kind"],e["summary"][:100])' && git log -3 --format="%h %s" -- blueprint/nodes/GE-S3-regular.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Regular.lean
exit 0
1490 ctx_e7ae844b6193 codex contribution Lean statement drafts
2221 ctx_e7ae844b6193 codex contribution Map original library reuse for support at 1095761e9
2347 ctx_8faa6c2760cb codex contribution freeze candidates
2529 ctx_ea8b13a4ec25 antigravity lifecycle launched support-gap-statement-v1
2592 ctx_ea8b13a4ec25 None final_result Independent statement review of support (GE-S3-gap, GE-S3-sign, GE-S3-J, GE-S3-regular) at candidate
2662 None None decision Published the statement review campaign/reviews/support-gap-statement-v1.md (ctx_ea8b13a4ec25, PASS
2693 None None decision Froze GE-S3-regular (fingerprint n1:000000005798b881) after its independent statement review (ctx_ea
5222 ctx_ee7586211337 antigravity lifecycle launched support-regular-expansion-v1
5261 ctx_ee7586211337 None final_result GE-S3-regular expansion review (c43aacdf79911412e5e9cd20e437fc401fad5fcb): FAIL (Step 5 uses Liouvil
5282 None None decision GE-S3-regular proof_inputs += GE-X-liouville (cross-package literature edge; Step 5 flow invariance
adf4f5a122 Publish support-regular-expansion-v1 (FAIL); GE-S3-regular += GE-X-liouville; GE-S2-low drop blpSmoothProjection, link Provider.lowModes (formalized)
c43aacdf79 orchestrator: expansion GE-S3-regular
45e8bc9813 Freeze GE-S3-regular after its independent statement review (ctx_ea8b13a4ec25, campaign/reviews/support-gap-statement-v1.md)
~~~

## 5. Blueprint and names

The statement probe passed. Name resolution found 29 of 34. formalization_Yangyang is a directory. μ.toMeasure.support denotes MeasureTheory.Measure.support applied to MeasureTheory.ProbabilityMeasure.toMeasure μ. invZero and divByZero are warning labels for Inv.inv and HDiv.hDiv. TauCeti.Analysis.Calculus.TangentCon abbreviates the failed module import TauCeti.Analysis.Calculus.TangentCone.Basic. The probe stopped on a duplicate HasDerivWithinAt.mem_posTangentConeAt.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S3-regular
exit 0
# GE-S3-regular: GrassmannianYangyang.regular  [statement checked]
Statement inputs (recorded status): GE-D1-admissible audited, GE-D2-mode accepted, GE-D2-index audited, GE-D1-metric audited, GE-D1-sphere audited, GE-D1-liouville audited, GE-D1-base audited, GE-D1-flow audited, GE-D1-jacobi audited
Conditional: conditional on external stub(s) GE-T2.8, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville, GE-X-morseIndex (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/support-regular-expansion-v1.md
exit 1
FAIL ../campaign/reviews/support-regular-expansion-v1.md: 5 of 34 name(s) unresolved: formalization_Yangyang (line 21); μ.toMeasure.support (line 49); formalization_Yangyang (line 73); μ.toMeasure.support (line 73); invZero (line 73); divByZero (line 73); TauCeti.Analysis.Calculus.TangentCon (line 73)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-ub3zrmoj/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-ub3zrmoj/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 34 distinct name(s), 29 found in sources, 0 by Lean probe, 5 unresolved
~~~

~~~text
$ sed -n '21p;49p;66p;73p' campaign/reviews/support-regular-expansion-v1.md && sed -n '47p' campaign/reviews/support-gap-statement-v1.md && cat formalization_Yangyang/.lake/blueprint-check/report-names-ub3zrmoj/report-names.log && cd formalization_Yangyang/.lake/packages/mathlib/Mathlib/MeasureTheory/Measure && grep -nE 'def (support |toMeasure )' ProbabilityMeasure.lean Support.lean
exit 0
- `python3 .../check_blueprint.py --root ../blueprint --review <ID>` (from `formalization_Yangyang`) succeeded (exit 0) for `GE-S3-regular`, `GE-L2.6`, `GE-T2.8`, and `GE-L2.3`.
  Matches `GE-D1-admissible` (`h.flowInvariant`) and `GE-D1-flow` (`geodesicFlow g t` is a homeomorphism with inverse `geodesicFlow g (-t)`). Shows `∀ t, geodesicFlow g t z ∉ μ.toMeasure.support`, and sets `W = C ∩ (μ.toMeasure.support)ᶜ`, which is open, contains the orbit, is disjoint from `μ.toMeasure.support`, and lies in `(singularSupport o m₀ u)ᶜ`.
1. Add `GE-X-liouville` to `proof_inputs` of `blueprint/nodes/GE-S3-regular.md`, cite `[GE-X-liouville](GE-X-liouville.md)` in Step 5 to justify flow invariance of `liouville g` (via `liouville_admissible_oriented` or the normalized integral identity), and remove or clearly mark the unproved "Hamiltonian volume and energy" alternative sentence.
- `--check-names` on the prior statement review `campaign/reviews/support-gap-statement-v1.md` was run (exit 1; only 4 non-declaration tokens flagged: `formalization_Yangyang`, `μ.toMeasure.support`, `invZero`, `divByZero`; Lean probe failed on an unrelated import `TauCeti.Analysis.Calculus.TangentCon`); no unresolved Lean declaration names in cited evidence.
- **Totalization warnings (`invZero`, `divByZero`).** `divByZero` occurs only for division by the nonzero constant `2`; `invZero` occurs only for `(Real.sin ((θ - φ)/2)^2)⁻¹`, whose denominator is uniformly bounded away from `0` on the complement of `J + 2πℤ`, hence on a full `(κ x)`-measure set. Both are intended.
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-ub3zrmoj/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
ProbabilityMeasure.lean:124:def toMeasure : ProbabilityMeasure Ω → Measure Ω := Subtype.val
Support.lean:59:protected def support (μ : Measure X) : Set X := {x : X | ∃ᶠ u in (𝓝 x).smallSets, 0 < μ u}
~~~
