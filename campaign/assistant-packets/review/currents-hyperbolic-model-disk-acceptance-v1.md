# Currents hyperbolic model and disk acceptance intake

I authored no target material. The independent reviewer is ctx_18997eaa4934.

GE-S4-disk — unconditional reviewer PASS. Mechanical exception pending disposition on the report name scan.

GE-S4-hyp — reviewer PASS conditional only on GE-S6-GB. The same report exception applies.

## 1. Receipt

The digest matches the handoff. Fourteen file hashes match. Both unchecked tokens on line 48 identify manifest commits and are ancestors of the candidate. The two nodes and five modules match the file-hashes snapshot.

~~~text
$ shasum -a 256 campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md
exit 0
b0cc6cffe577f01491d29ef5dec832850f7b3b35a871c30fd116a72b815156b5  campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md --strict
exit 1
ok        line 22: blueprint/nodes/GE-S4-disk.md 3123b8938dd7dbb984712508a4c3dc8d3875482e8d7ebce16132a37e2c13008b
ok        line 23: blueprint/nodes/GE-S4-hyp.md 7cc01ac92f8501fbf07188610c5eef84bb6f9ac43a15a3351a9ee932c0c1535a
ok        line 24: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean 8709234b36a49f96589132909f2b6be7158f40946eda82c032954b5bee2af7d7
ok        line 25: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskModel.lean eddd7583cea78c7c6c4445029c8017c7586999e60646fd7fa1be41763ca37091
ok        line 26: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean 4c92c0f36e1b3342adbdab3f7c29fe591cd4d1f1fd791a878e5be8337c02880e
ok        line 27: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean 99da1bf13e38c00e44c39611ce4bbccab8ec933755ac37d6b301976ea0720249
ok        line 28: formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AuxiliaryHyperbolicModel.lean a9681a3eee217dd0a2843768306a2ce55deca9f039aeebbb845ab500609713f0
ok        line 29: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GaussBonnet.lean 5403f24bf855650489e01ad5015088c6e470284106f7200dfbf8466cfcef2506
ok        line 30: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PoincareDiskBoundary.lean c172c1e0e3416ae11b1783b26f3f6790cd6d7ee021794747d81300ba699527dc
ok        line 31: campaign/reviews/currents-hyperbolic-model-disk-integration.json 006cb2e23f345db0773530b678f7cce6485cc6e586637e5901a4225daa8fece0
ok        line 32: formalization_Yangyang/lakefile.toml 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3
ok        line 33: formalization_Yangyang/lake-manifest.json fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44
ok        line 34: paper/sections/04-currents.tex d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8
ok        line 35: overleaf/sections/04-currents.tex c8241b349580556f01a586e8c637644201b9b8906ad9deb8af997efd96f7db05
unchecked line 48: - ea3e3bf05f25 (no file path on this line)
unchecked line 48: - 07d638bc9b0f (no file path on this line)
check-receipt: 16 hash claims, 0 mismatches, 2 unchecked
~~~

~~~text
$ sed -n '48p' campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md && grep -nE 'ea3e3bf05f25|07d638bc9b0f' campaign/reviews/currents-hyperbolic-model-disk-integration.json && git merge-base --is-ancestor ea3e3bf05f25 6a56049ded27a3c974d331db67419c9329dc9c9c && git merge-base --is-ancestor 07d638bc9b0f 6a56049ded27a3c974d331db67419c9329dc9c9c && git diff --exit-code 07d638bc9b0f 6a56049ded27a3c974d331db67419c9329dc9c9c -- blueprint/nodes/GE-S4-disk.md blueprint/nodes/GE-S4-hyp.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AuxiliaryHyperbolicModel.lean
exit 0
- Manifest `commit` (`ea3e3bf05f25…`) and its `file-hashes` commit (`07d638bc9b0f…`) differ from the candidate; both are ancestors of the candidate and the hashes still match at the candidate, so this is harmless.
47: "commit": "ea3e3bf05f25cddd716e2bb0c9db0ed2c623ab33",
329:    "commit": "07d638bc9b0f2e5ab490a6964b69546057b2017d",
~~~

## 2. Candidate and working tree

No committed changes at the sampled HEAD. Only the two acceptance verdicts differ in the working tree.

~~~text
$ git rev-parse HEAD
exit 0
cf948c32c5d9bcb7ec6f9e3713d402b6073664ae
~~~

~~~text
$ git diff --stat 6a56049ded27a3c974d331db67419c9329dc9c9c HEAD -- blueprint/nodes/GE-S4-disk.md blueprint/nodes/GE-S4-hyp.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AuxiliaryHyperbolicModel.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GaussBonnet.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PoincareDiskBoundary.lean campaign/reviews/currents-hyperbolic-model-disk-integration.json
exit 0
~~~

~~~text
$ git diff -U0 6a56049ded27a3c974d331db67419c9329dc9c9c -- blueprint/nodes/GE-S4-disk.md blueprint/nodes/GE-S4-hyp.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HyperbolicDiskModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDiskMobius.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AuxiliaryHyperbolicModel.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GaussBonnet.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PoincareDiskBoundary.lean campaign/reviews/currents-hyperbolic-model-disk-integration.json
exit 0
diff --git a/blueprint/nodes/GE-S4-disk.md b/blueprint/nodes/GE-S4-disk.md
index 4344dfabb..11cbc2ec9 100644
--- a/blueprint/nodes/GE-S4-disk.md
+++ b/blueprint/nodes/GE-S4-disk.md
@@ -75,0 +76 @@ The provider uses the Cartan–Hadamard exponential diffeomorphism and the `TauC
+- 2026-12-13 | reviewer: ctx_18997eaa4934 | scope: acceptance | verdict: pass | campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md
diff --git a/blueprint/nodes/GE-S4-hyp.md b/blueprint/nodes/GE-S4-hyp.md
index 5d4306865..c9fee24c5 100644
--- a/blueprint/nodes/GE-S4-hyp.md
+++ b/blueprint/nodes/GE-S4-hyp.md
@@ -82,0 +83 @@ The provider applies the frozen GE-S6-GB, GE-S4-disk and GE-S4-diskBoundary decl
+- 2026-12-13 | reviewer: ctx_18997eaa4934 | scope: acceptance | verdict: pass | campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md
~~~

## 3. Review log

Exactly one appended acceptance entry per target matches the dispatch and path.

~~~text
$ python3 -c 'import subprocess as sp
from pathlib import Path
def blob(rev,path):return sp.check_output(['"'"'git'"'"','"'"'show'"'"',rev+'"'"':'"'"'+path]) if rev else Path(path).read_bytes()
for path in ['"'"'blueprint/nodes/GE-S4-disk.md'"'"', '"'"'blueprint/nodes/GE-S4-hyp.md'"'"']:
 old=blob('"'"'6a56049ded27a3c974d331db67419c9329dc9c9c'"'"',path)
 new=blob('"'"''"'"',path)
 line=b"- 2026-12-13 | reviewer: ctx_18997eaa4934 | scope: acceptance | verdict: pass | campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md\n"
 assert new in (old+line,old+b"\n"+line) and new.split(b'"'"'## Review log'"'"')[-1].count(line)==1,path
 print(path,'"'"'one new verdict, blank separators'"'"',len(new)-len(old)-len(line))'
exit 0
blueprint/nodes/GE-S4-disk.md one new verdict, blank separators 0
blueprint/nodes/GE-S4-hyp.md one new verdict, blank separators 0
~~~

## 4. Independence

Claude launched at event 3633. The contributor records show Codex and Antigravity, including the disk helper. No reviewer authorship was identified.

~~~text
$ head -13 campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md && grep -n independence_scope formalization.json
exit 0
# Acceptance review: GE-S4-disk and GE-S4-hyp (currents), v1

- Reviewer: Dispatch `ctx_18997eaa4934`, Task `task_29c903fb9dbf`, terminal `structworker_1b1d6de1-b601-49cb-8831-c38c989fe972`; claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Lead provenance: task_746f5efa196d / ctx_ba9c3ab674ba (currents lead, run:run_9f77944b8d22).
- Independence: I authored nothing in currents. Recorded authors are codex (lead, workers, math orchestrators) and antigravity (worker_hard `ctx_0c3aa5c6365d`, who wrote `GrassmannianYangyang.Internal.diskMobiusGeometry` in `Provider/Paper/HyperbolicDiskMobius.lean`, events.jsonl lines 2956/2961). A claude reviewer is the configured `reviewer.by_author_agent` choice for both codex and antigravity authorship (integration `config.out`), so the Antigravity helper is reviewed by a non-contributor.
- Date: 2026-12-13. No Lean build, compile or proof experiment was run. I did not write or change any proof.

## Verdicts

| Node | Verdict | Status reviewed |
| --- | --- | --- |
| GE-S4-disk | **PASS** (unconditional) | formalized, `--lean`: `proved` |
| GE-S4-hyp | **PASS, conditional on exactly GE-S6-GB** (external stub `GrassmannianYangyang.gaussBonnet`, `by sorry`); not complete, not auditable while the stub remains | formalized, `--lean`: `proved, conditional on external stub(s) GE-S6-GB` |
95:      "independence_scope": "node",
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
~~~

~~~text
$ python3 -c 'import json
events=[json.loads(l) for l in open('"'"'campaign/events.jsonl'"'"')]
workers={e.get('"'"'dispatch'"'"') for e in events if e.get('"'"'package'"'"')=='"'"'currents'"'"' and e.get('"'"'role'"'"','"'"''"'"').startswith('"'"'worker'"'"') and e.get('"'"'agent'"'"')!='"'"'codex'"'"'}
for i,e in enumerate(events,1):
 if e.get('"'"'dispatch'"'"') in workers or e.get('"'"'dispatch'"'"')=='"'"'ctx_18997eaa4934'"'"':print(i,e.get('"'"'agent'"'"'),e.get('"'"'dispatch'"'"'),e['"'"'at'"'"'],e['"'"'summary'"'"'][:130])'
exit 0
2956 antigravity ctx_0c3aa5c6365d 2026-12-14T02:25:29+00:00 launched Currents · Disk Mobius isometry calculation
2961 None ctx_0c3aa5c6365d 2026-12-14T02:29:28+00:00 Proved GrassmannianYangyang.Internal.diskMobiusGeometry in formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HyperbolicDi
2967 None ctx_0c3aa5c6365d 2026-12-14T02:29:46+00:00 accepted: campaign/worker-reports/currents-disk-mobius-proof-v1.md
3010 antigravity ctx_0c3aa5c6365d 2026-12-14T02:39:11+00:00 cleanup verified released ctx_0c3aa5c6365d
3633 claude ctx_18997eaa4934 2026-12-14T03:34:03+00:00 launched currents-hyperbolic-model-disk-acceptance-review-v1
3709 None ctx_18997eaa4934 2026-12-14T03:40:04+00:00 Acceptance review GE-S4-disk PASS (unconditional); GE-S4-hyp PASS conditional on exactly GE-S6-GB; report sha256 b0cc6cffe577f0149
3713 None ctx_18997eaa4934 2026-12-14T03:40:48+00:00 accepted: campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package currents --stage acceptance --contributors codex,antigravity --nodes GE-S4-disk GE-S4-hyp
exit 0
{"role": "reviewer", "agent": "claude", "model": "claude-opus-5-5", "effort": "medium", "fallback": null, "usage": "claude OK (max 80% (weekly), 1s old)", "independence": {"scope": "node", "nodes": ["GE-S4-disk", "GE-S4-hyp"], "authors": ["codex", "antigravity"]}, "usage_windows": [{"window": "session", "usedPercent": 3, "resetsAt": 1797237000520}, {"window": "weekly", "usedPercent": 80, "resetsAt": 1797328800520}]}
~~~

## 5. Blueprint and names

Both no-build probes passed. The conditional dependency is confined to GE-S4-hyp. The report scan resolved 55 of 63. The Lean fallback encountered an import collision. All eight remaining tokens have source explanations.

- L47 config_exit is a manifest field.
- L76 AlgebraicTopology and L113 formalization_Yangyang are directories.
- L90 divByZero is a checker warning for div_zero.
- L109 SmoothMetric.scalarCurvature refers through two abbreviations to Bundle.ContMDiffRiemannianMetric.scalarCurvature.
- L113 quotes earlier scan results. The likely counterparts of dψ_z and exp_o are fderiv ℝ radialMap z and riemannianExp at o. The local openDisk binder denotes Metric.ball 0 1.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-disk
exit 0
# GE-S4-disk: GrassmannianYangyang.hyperbolicDiskModel  [statement checked]
Statement inputs (recorded status): none
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-hyp
exit 0
# GE-S4-hyp: GrassmannianYangyang.auxiliaryHyperbolicModel  [statement checked]
Statement inputs (recorded status): GE-D4-chi audited, GE-D1-metric audited
Conditional: conditional on external stub(s) GE-S6-GB (proved modulo cited results frozen as `by sorry`; not complete); a proof of this node is proved modulo exactly these stubs and is not complete while any remains.
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md
exit 1
NOTE no build output, so the Lean probe does not import: TauCeti.Analysis.ODE.Straightening, TauCeti.Geometry.Symplectic.Hamiltonian.MomentMap.Isotropy
FAIL ../campaign/reviews/currents-hyperbolic-model-disk-acceptance-v1.md: 8 of 63 name(s) unresolved: config_exit (line 47); AlgebraicTopology (line 76); divByZero (line 90); SmoothMetric.scalarCurvature (line 109); formalization_Yangyang (line 113); dψ_z (line 113); exp_o (line 113); openDisk (line 113)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-v4t6z6m9/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-v4t6z6m9/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 63 distinct name(s), 55 found in sources, 0 by Lean probe, 8 unresolved
~~~

~~~text
$ grep -n config_exit campaign/reviews/currents-hyperbolic-model-disk-integration.json && grep -n 'abbrev SmoothMetric' formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean && cd formalization_Yangyang && pwd && ls -d .lake/packages/TauCeti/TauCeti/AlgebraicTopology && sed -n '16,20p' GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean && sed -n '244p;253p' .lake/packages/TauCeti/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean && sed -n '404p' .lake/packages/mathlib/Mathlib/Algebra/GroupWithZero/Basic.lean && sed -n '225p;372p' GrassmannianYangyang/Provider/Paper/HyperbolicDiskModel.lean && sed -n '34p' GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean && head -1 .lake/blueprint-check/report-names-v4t6z6m9/report-names.log
exit 0
518:    "config_exit": 0
30:abbrev SmoothMetric := ContMDiffRiemannianMetric I ∞ B (fun x : M ↦ TangentSpace I x)
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang
.lake/packages/TauCeti/TauCeti/AlgebraicTopology
abbrev SmoothMetric
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] : Type (max u v) :=
  GrassmannianEquidistribution.SmoothMetric B M
namespace Bundle.ContMDiffRiemannianMetric
def scalarCurvature (x : M) : ℝ :=
theorem div_zero (a : G₀) : a / 0 = 0 := by rw [div_eq_mul_inv, inv_zero, mul_zero]
    (hinj : ∀ z ∈ Disk, Function.Injective (fderiv ℝ radialMap z)) :
  mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I N p) v
    let openDisk : Set ℂ := Metric.ball 0 1
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-v4t6z6m9/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv
~~~
