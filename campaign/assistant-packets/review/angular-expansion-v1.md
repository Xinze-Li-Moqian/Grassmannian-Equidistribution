# Angular expansion v1 · publication audit

Handoff msg_a2444bfd8a03. I authored no part of the targets.

**GE-S4-bigon, GE-S4-jac, GE-S4-frame and GE-S4-diff — mechanically verified at a8d1ccbdf490.**

## 1. Receipt

All four candidate node hashes match. The unchecked line 8 token 32cf2c08 is a commit abbreviation. Git resolves it to the candidate.

~~~text
$ shasum -a 256 campaign/reviews/angular-expansion-v1.md
exit 0
44d2dcfe135b141ce8052d5b7fd9b5901500c7058116ac939590e2602973ea48  campaign/reviews/angular-expansion-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/angular-expansion-v1.md --strict
exit 1
unchecked line 8: - 32cf2c08 (no file path on this line)
ok        line 14: blueprint/nodes/GE-S4-bigon.md 680dbe259ee5d421e230f84ed69e78e3500a7c2378941b61616eab882dcf5590
ok        line 15: blueprint/nodes/GE-S4-jac.md 34f9d2803f7312497717a4fdc71541997f3d73292f2731b0b61307a386b5d3b9
ok        line 16: blueprint/nodes/GE-S4-frame.md 0846b1f65ce7f2daf262f6508b61208bc99fe31ae23bd009d5ec3bd69db3fa08
ok        line 17: blueprint/nodes/GE-S4-diff.md 6291e923d067380eedf7e63d3cd120ae9528d274e7f0f05c8939e04277a1a3e1
check-receipt: 5 hash claims, 0 mismatches, 1 unchecked
~~~

~~~text
$ sed -n '8p;33,36p' campaign/reviews/angular-expansion-v1.md && git rev-parse 32cf2c08 && git log --oneline a8d1ccbdf490..HEAD -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-diff.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean
exit 0
- Reviewed candidate: commit `32cf2c08d4318f53e6020ed84d0b5d3759438557` on `formalize-thm11`. `git diff 32cf2c08… -- <node>` is empty for all four nodes in the working checkout, so the files I read are the candidate blobs.
| GE-S4-bigon | PASS |
| GE-S4-jac | PASS |
| GE-S4-frame | PASS |
| GE-S4-diff | PASS |
32cf2c08d4318f53e6020ed84d0b5d3759438557
ea2266b5b Prove GE-S4-bigon in Provider.Paper.UniqueCrossing
~~~

## 2. Candidate comparison

I derived each frozen module path from the candidate node. Publication changed only verdicts. Commit ea2266b5b later changed GE-S4-bigon provider metadata and a justification. Those edits fall outside the reviewed snapshot.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor 32cf2c08d4318f53e6020ed84d0b5d3759438557 HEAD && git status --short -- campaign/reviews/angular-expansion-v1.md blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-diff.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean
exit 0
8b1f68b9ea03b646f6361817565056581d4cf8dc
~~~

~~~text
$ git diff --stat 32cf2c08d4318f53e6020ed84d0b5d3759438557 HEAD -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-diff.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean
exit 0
 blueprint/nodes/GE-S4-bigon.md | 6 +++++-
 blueprint/nodes/GE-S4-diff.md  | 1 +
 blueprint/nodes/GE-S4-frame.md | 1 +
 blueprint/nodes/GE-S4-jac.md   | 1 +
 4 files changed, 8 insertions(+), 1 deletion(-)
~~~

~~~text
$ git diff -U0 32cf2c08d4318f53e6020ed84d0b5d3759438557 a8d1ccbdf490 -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-diff.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean
exit 0
diff --git a/blueprint/nodes/GE-S4-bigon.md b/blueprint/nodes/GE-S4-bigon.md
index 7f3ced2f7..b49a8fe93 100644
--- a/blueprint/nodes/GE-S4-bigon.md
+++ b/blueprint/nodes/GE-S4-bigon.md
@@ -67,0 +68 @@ Frozen target `GrassmannianYangyang.uniqueCrossing` in `formalization_Yangyang/G
+- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md
diff --git a/blueprint/nodes/GE-S4-diff.md b/blueprint/nodes/GE-S4-diff.md
index e3b7f13a2..de248acf5 100644
--- a/blueprint/nodes/GE-S4-diff.md
+++ b/blueprint/nodes/GE-S4-diff.md
@@ -76,0 +77 @@ Frozen target `GrassmannianYangyang.angularDifferentiation` in `formalization_Ya
+- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md
diff --git a/blueprint/nodes/GE-S4-frame.md b/blueprint/nodes/GE-S4-frame.md
index 87f3e2f92..5fa7f58d6 100644
--- a/blueprint/nodes/GE-S4-frame.md
+++ b/blueprint/nodes/GE-S4-frame.md
@@ -76,0 +77 @@ Frozen target `GrassmannianYangyang.angularFrameError` in `formalization_Yangyan
+- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md
diff --git a/blueprint/nodes/GE-S4-jac.md b/blueprint/nodes/GE-S4-jac.md
index f92dbd46c..0905a4bab 100644
--- a/blueprint/nodes/GE-S4-jac.md
+++ b/blueprint/nodes/GE-S4-jac.md
@@ -73,0 +74 @@ Frozen target `GrassmannianYangyang.crossingJacobian` in `formalization_Yangyang
+- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md
~~~

~~~text
$ git diff --exit-code 32cf2c08d4318f53e6020ed84d0b5d3759438557 a8d1ccbdf490 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean && git log -4 --oneline -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-diff.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean campaign/reviews/angular-expansion-v1.md && git status --short -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-diff.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean campaign/reviews/angular-expansion-v1.md
exit 0
ea2266b5b Prove GE-S4-bigon in Provider.Paper.UniqueCrossing
a8d1ccbdf Publish the angular-expansion-v1 review (ctx_703328e9863c, PASS x4)
32cf2c08d Expand proofs for GE-S4-bigon, GE-S4-jac, GE-S4-frame, GE-S4-diff
85b1a4f91 Freeze GE-S4-bigon and GE-S4-frame on angular statement review v2
~~~

~~~text
$ git show a8d1ccbdf490:campaign/reviews/angular-expansion-v1.md | shasum -a 256 && git diff -U0 a8d1ccbdf490 -- campaign/reviews/angular-expansion-v1.md blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-diff.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean
exit 0
44d2dcfe135b141ce8052d5b7fd9b5901500c7058116ac939590e2602973ea48  -
diff --git a/blueprint/nodes/GE-S4-bigon.md b/blueprint/nodes/GE-S4-bigon.md
index b49a8fe93..f81771c6d 100644
--- a/blueprint/nodes/GE-S4-bigon.md
+++ b/blueprint/nodes/GE-S4-bigon.md
@@ -16,0 +17,3 @@ lean_fingerprint: n1:00000000f74043b0
+provider_target: GrassmannianYangyang.Provider.uniqueCrossing
+provider_module: GrassmannianYangyang.Provider.Paper.UniqueCrossing
+layer: paper
@@ -53 +56 @@ Justification: Let `X` be `SimplyConnectedSpace`, `q : X → M` with `IsCovering
-Justification: Let `a, b : Icc (0 : ℝ) s` with `(a.val, b.val) ∈ hits s z w`, so `segment z a = segment w b`. By `Function.Surjective q`, choose `x₀ : X` with `q x₀ = segment z a = segment w b`. Since `Icc (0 : ℝ) s` is convex and nonempty (containing `a`), `Convex.contractibleSpace` makes `Icc (0 : ℝ) s` contractible, hence `SimplyConnectedSpace` and `LocallyPathConnectedSpace`. Applying `IsCoveringMap.existsUnique_continuousMap_lifts` to `segment z` at `a` with target `x₀` gives continuous `c : Icc 0 s → X` with `c a = x₀` and `q ∘ c = segment z`; applying it to `segment w` at `b` with target `x₀` gives continuous `d : Icc 0 s → X` with `d b = x₀` and `q ∘ d = segment w`. Thus `c a = x₀ = d b`, so `lifts c d` holds. Now let `c', d' : Icc 0 s → X` satisfy `lifts c' d'`. Set `x' := c' a = d' b`. Then `q x' = q (c' a) = segment z a = q x₀`. Step 3 yields a unique homeomorphism `e : X ≃ₜ X` with `q ∘ e = q` and `e x₀ = x'`. Since `q ∘ (e ∘ c) = q ∘ c = segment z = q ∘ c'` and `(e ∘ c) a = e x₀ = x' = c' a`, `IsCoveringMap.eq_of_comp_eq` on the preconnected domain `Icc 0 s` yields `e ∘ c = c'`, and symmetrically `e ∘ d = d'`. Conversely, any `e₁ : X ≃ₜ X` with `q ∘ e₁ = q`, `e₁ ∘ c = c'`, and `e₁ ∘ d = d'` satisfies `e₁ x₀ = e₁ (c a) = c' a = x'`, hence `e₁ = e` by uniqueness in Step 3.
+Justification: Let `a, b : Icc (0 : ℝ) s` with `(a.val, b.val) ∈ hits s z w`, so `segment z a = segment w b`. By `Function.Surjective q`, choose `x₀ : X` with `q x₀ = segment z a = segment w b`. Since `Icc (0 : ℝ) s` is convex and nonempty (containing `a`), `Convex.contractibleSpace` makes `Icc (0 : ℝ) s` contractible (hence `SimplyConnectedSpace`) and `Convex.locallyPathConnectedSpace` gives `LocallyPathConnectedSpace`. Applying `IsCoveringMap.existsUnique_continuousMap_lifts` to `segment z` at `a` with target `x₀` gives continuous `c : Icc 0 s → X` with `c a = x₀` and `q ∘ c = segment z`; applying it to `segment w` at `b` with target `x₀` gives continuous `d : Icc 0 s → X` with `d b = x₀` and `q ∘ d = segment w`. Thus `c a = x₀ = d b`, so `lifts c d` holds. Now let `c', d' : Icc 0 s → X` satisfy `lifts c' d'`. Set `x' := c' a = d' b`. Then `q x' = q (c' a) = segment z a = q x₀`. Step 3 yields a unique homeomorphism `e : X ≃ₜ X` with `q ∘ e = q` and `e x₀ = x'`. Since `q ∘ (e ∘ c) = q ∘ c = segment z = q ∘ c'` and `(e ∘ c) a = e x₀ = x' = c' a`, `IsCoveringMap.eq_of_comp_eq` on the preconnected domain `Icc 0 s` yields `e ∘ c = c'`, and symmetrically `e ∘ d = d'`. Conversely, any `e₁ : X ≃ₜ X` with `q ∘ e₁ = q`, `e₁ ∘ c = c'`, and `e₁ ∘ d = d'` satisfies `e₁ x₀ = e₁ (c a) = c' a = x'`, hence `e₁ = e` by uniqueness in Step 3.
~~~

## 3. Review logs

Every node gained exactly one expansion PASS with the reviewer Dispatch and path. The earlier review entries are intact.

~~~text
$ python3 -c 'import subprocess as sp
from pathlib import Path
def blob(rev,path):return sp.check_output(['"'"'git'"'"','"'"'show'"'"',rev+'"'"':'"'"'+path]) if rev else Path(path).read_bytes()
for path in ['"'"'blueprint/nodes/GE-S4-bigon.md'"'"', '"'"'blueprint/nodes/GE-S4-jac.md'"'"', '"'"'blueprint/nodes/GE-S4-frame.md'"'"', '"'"'blueprint/nodes/GE-S4-diff.md'"'"']:
 old=blob('"'"'32cf2c08d4318f53e6020ed84d0b5d3759438557'"'"',path)
 new=blob('"'"'a8d1ccbdf490'"'"',path)
 line=b"- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md\n"
 assert new in (old+line,old+b"\n"+line) and new.split(b'"'"'## Review log'"'"')[-1].count(line)==1,path
 print(path,'"'"'one new verdict, blank separators'"'"',len(new)-len(old)-len(line))'
exit 0
blueprint/nodes/GE-S4-bigon.md one new verdict, blank separators 0
blueprint/nodes/GE-S4-jac.md one new verdict, blank separators 0
blueprint/nodes/GE-S4-frame.md one new verdict, blank separators 0
blueprint/nodes/GE-S4-diff.md one new verdict, blank separators 0
~~~

## 4. Reviewer independence

Event 3293 records Claude. The reviewer disclaims authorship and has no contribution event. The author set includes Codex and Antigravity.

~~~text
$ head -13 campaign/reviews/angular-expansion-v1.md && grep -E 'PASS|FAIL' campaign/reviews/angular-expansion-v1.md | cut -c1-160 | head -12
exit 0
# Angular expansion review v1: GE-S4-bigon, GE-S4-jac, GE-S4-frame, GE-S4-diff

## Provenance

- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage expansion. Task `task_1090a38033a2`, Dispatch `ctx_703328e9863c`, Orca session `orca_session_id:5a1971d1-d85e-459a-9e86-6ff8b92149e3`. The review-log identity is the Dispatch `ctx_703328e9863c`.
- Independence: I authored nothing in the angular package and made no proof contribution. No Lean was written or compiled.
- Assigning lead: Task `task_fabe2c10b51b`, Dispatch `ctx_45ed61a6f73b`, Run `run_a31edc220654`.
- Reviewed candidate: commit `32cf2c08d4318f53e6020ed84d0b5d3759438557` on `formalize-thm11`. `git diff 32cf2c08… -- <node>` is empty for all four nodes in the working checkout, so the files I read are the candidate blobs.

Candidate blob hashes, from `git show 32cf2c08d4318f53e6020ed84d0b5d3759438557:<path> | shasum -a 256`:

| Node file | sha256 |
| --- | --- |
Name check on this report: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/angular-expansion-v1.md`, run from `formalization_Yangyang/
| GE-S4-bigon | PASS |
| GE-S4-jac | PASS |
| GE-S4-frame | PASS |
| GE-S4-diff | PASS |
~~~

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="angular" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e.get("dispatch"),e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
3 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
795 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md []
1059 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S4-first.md []
1509 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Angular.lean ['GE-P4.3', 'GE-S4-bigon', 'GE-S4-diff', 'GE-S4-fatou', 'GE-S4-first', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-max', 'GE-S4-short', 'GE-S4-sine']
1678 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean ['GE-S4-bigon', 'GE-S4-diff', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-sine']
1802 lifecycle reviewer ctx_534e4deb1cf6 antigravity  ['GE-S4-bigon', 'GE-S4-diff', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-sine']
1864 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean ['GE-S4-bigon', 'GE-S4-frame']
1973 lifecycle reviewer ctx_5850d6ea4704 antigravity  ['GE-S4-bigon', 'GE-S4-frame']
2229 contribution math_orchestrator ctx_e7ae844b6193 codex campaign/reuse-map.md ['GE-P4.3', 'GE-S4-bigon', 'GE-S4-diff', 'GE-S4-fatou', 'GE-S4-first', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-max', 'GE-S4-short', 'GE-S4-sine']
3008 lifecycle lead ctx_45ed61a6f73b antigravity  []
3031 lifecycle worker_hard ctx_d9e970fcffd4 codex  []
3039 lifecycle worker_hard ctx_61774e2227e3 antigravity  []
3272 lifecycle reviewer ctx_c3792182e845 claude  ['GE-S4-max', 'GE-S4-fatou', 'GE-S4-short', 'GE-S4-first']
3293 lifecycle reviewer ctx_703328e9863c claude  ['GE-S4-bigon', 'GE-S4-jac', 'GE-S4-frame', 'GE-S4-diff']
3489 lifecycle worker_hard ctx_1e900ca2e852 codex  []
3497 lifecycle worker_hard ctx_66dc971ebca3 antigravity  []
3536 lifecycle reviewer ctx_0c63ab00f792 claude  ['GE-S4-max', 'GE-S4-fatou', 'GE-S4-first']
~~~

~~~text
$ python3 -c 'import json
events=[json.loads(l) for l in open('"'"'campaign/events.jsonl'"'"')]
workers={e.get('"'"'dispatch'"'"') for e in events if e.get('"'"'package'"'"')=='"'"'angular'"'"' and e.get('"'"'role'"'"','"'"''"'"').startswith('"'"'worker'"'"') and e.get('"'"'agent'"'"')!='"'"'codex'"'"'}
for i,e in enumerate(events,1):
 if e.get('"'"'dispatch'"'"') in workers or e.get('"'"'dispatch'"'"')=='"'"'ctx_703328e9863c'"'"':print(i,e.get('"'"'agent'"'"'),e.get('"'"'dispatch'"'"'),e['"'"'at'"'"'],e['"'"'summary'"'"'][:130])'
exit 0
3039 antigravity ctx_61774e2227e3 2026-12-14T02:41:43+00:00 launched angular-prep-frame-diff
3127 None ctx_61774e2227e3 2026-12-14T02:50:57+00:00 accepted: campaign/worker-reports/angular-prep-frame-diff.md
3293 claude ctx_703328e9863c 2026-12-14T03:03:52+00:00 launched angular-expansion-v1
3386 None ctx_703328e9863c 2026-12-14T03:13:21+00:00 angular expansion review v1 at candidate 32cf2c08d431: GE-S4-bigon PASS, GE-S4-jac PASS, GE-S4-frame PASS, GE-S4-diff PASS; non-bl
3398 None ctx_703328e9863c 2026-12-14T03:13:56+00:00 accepted: campaign/reviews/angular-expansion-v1.md (4/4 PASS: GE-S4-bigon, GE-S4-jac, GE-S4-frame, GE-S4-diff)
3497 antigravity ctx_66dc971ebca3 2026-12-14T03:21:27+00:00 launched angular-proof-frame
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package angular --stage expansion --contributors codex,antigravity --nodes GE-S4-bigon GE-S4-jac GE-S4-frame GE-S4-diff
exit 0
{"role": "reviewer", "agent": "claude", "model": "claude-opus-5-5", "effort": "medium", "fallback": null, "usage": "claude OK (max 79% (weekly), 9s old)", "independence": {"scope": "node", "nodes": ["GE-S4-bigon", "GE-S4-jac", "GE-S4-frame", "GE-S4-diff"], "authors": ["codex", "antigravity"]}, "usage_windows": [{"window": "session", "usedPercent": 66, "resetsAt": 1797218999926}, {"window": "weekly", "usedPercent": 79, "resetsAt": 1797328799926}]}
~~~

## 5. Read-only probes

All four probes passed. The final report scan found 60 of 63 names. Lines 27, 64 and 100 use le_liminf_iff' or Filter.le_liminf_iff'. Mathlib generates Filter.le_liminf_iff' by to_dual from Filter.limsup_le_iff'. The third flag on line 27 is the project directory formalization_Yangyang. The fallback import failed. The source and directory checks below establish both references.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-bigon
exit 0
# GE-S4-bigon: GrassmannianYangyang.uniqueCrossing  [statement checked]
Statement inputs (recorded status): GE-D1-region audited, GE-D1-flow audited, GE-D1-metric audited, GE-D1-sphere audited, GE-D1-base audited, GE-D4-chi audited
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-jac
exit 0
# GE-S4-jac: GrassmannianYangyang.crossingJacobian  [statement checked]
Statement inputs (recorded status): GE-D1-flow audited, GE-D1-base audited, GE-D1-metric audited, GE-D1-sphere audited, GE-D1-region audited, GE-D4-chi audited
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-frame
exit 0
# GE-S4-frame: GrassmannianYangyang.angularFrameError  [statement checked]
Statement inputs (recorded status): GE-D1-angle audited, GE-D1-area audited, GE-D1-metric audited, GE-D1-sphere audited, GE-D1-base audited, GE-D1-flow audited, GE-D1-region audited, GE-D4-chi audited
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-diff
exit 0
# GE-S4-diff: GrassmannianYangyang.angularDifferentiation  [statement checked]
Statement inputs (recorded status): GE-D1-angle audited, GE-D1-area audited, GE-D1-flow audited, GE-D1-metric audited, GE-D1-sphere audited, GE-D1-base audited, GE-D1-region audited, GE-D4-chi audited, GE-D1-reverse audited
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/angular-expansion-v1.md
exit 1
FAIL ../campaign/reviews/angular-expansion-v1.md: 3 of 63 name(s) unresolved: le_liminf_iff' (line 27); Filter.le_liminf_iff' (line 27); formalization_Yangyang (line 27); le_liminf_iff' (line 64); le_liminf_iff' (line 100)
NOTE Lean probe failed (log /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-6ww4xbpy/report-names.log): /Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang/.lake/blueprint-check/report-names-6ww4xbpy/ReportNames.lean:1:0: error: import TauCeti.Analysis.Calculus.TangentCon
FAIL check-names: 1 file(s), 63 distinct name(s), 60 found in sources, 0 by Lean probe, 3 unresolved
~~~

~~~text
$ cd formalization_Yangyang && pwd && sed -n '684,689p' .lake/packages/mathlib/Mathlib/Order/LiminfLimsup.lean && grep -n '^namespace Filter' .lake/packages/mathlib/Mathlib/Order/LiminfLimsup.lean | head -3 && test -f lakefile.toml
exit 0
/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization_Yangyang
/-- A version of `limsup_le_iff` with large inequalities in densely ordered spaces -/
@[to_dual le_liminf_iff'
/-- A version of `le_liminf_iff` with large inequalities in densely ordered spaces. -/]
lemma limsup_le_iff' [DenselyOrdered β] {x : β}
    (h₁ : IsCoboundedUnder (· ≤ ·) f u := by isBoundedDefault)
    (h₂ : IsBoundedUnder (· ≤ ·) f u := by isBoundedDefault) :
51:namespace Filter
~~~
