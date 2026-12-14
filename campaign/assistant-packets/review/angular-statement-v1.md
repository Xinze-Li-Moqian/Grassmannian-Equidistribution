# Angular statements · v1 intake

Paper coordinator Run `run_cef001381d97` · 2026-12-13 · handoff `msg_390d57553a91`. I authored none of these targets. Only the three PASS entries are in the freeze queue.

- GE-S4-diff — mechanically ready to freeze
- GE-S4-jac — mechanically ready to freeze
- GE-S4-sine — mechanically ready to freeze
- GE-S4-bigon — not ready: reviewer FAIL on embeddedness and lift uniqueness. The module has since changed.
- GE-S4-frame — not ready: reviewer FAIL on the frame error hypothesis. The module has since changed.

## 1. Receipt

All ten candidate hashes match. The report in f19cac571 and the local copy match the handoff digest.

~~~text
$ git show f19cac571:campaign/reviews/angular-statement-v1.md | shasum -a 256 && shasum -a 256 campaign/reviews/angular-statement-v1.md
exit 0
c1bdd7ff3b04f233bf4d4fca471c2bd6210f60b18e963e866b3371a65cee7827  -
c1bdd7ff3b04f233bf4d4fca471c2bd6210f60b18e963e866b3371a65cee7827  campaign/reviews/angular-statement-v1.md
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py check-receipt campaign/reviews/angular-statement-v1.md --strict
exit 0
ok        line 20: blueprint/nodes/GE-S4-bigon.md 5440b92246177983994935c0357b30e2cac85bc4bce868dbfe86eabc47846316
ok        line 21: blueprint/nodes/GE-S4-diff.md 404aaa8b57d48fffaf74c7657b373a1a32e16df0d9024c3b58ec49aa593aaf28
ok        line 22: blueprint/nodes/GE-S4-frame.md a6c1b60c1ca2c50dab06990ea9bf3daec2c3b7a691e2ed900ac807b11a103ffd
ok        line 23: blueprint/nodes/GE-S4-jac.md d5126b9b4d6a9fe67a0a80417b7d90080f7514c642393ee5bb545f4295ae118a
ok        line 24: blueprint/nodes/GE-S4-sine.md 18d2ca0360900cb883ece724a518b59cafe9fd5399ca3951ac2e1cbd5fde92e5
ok        line 25: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean 5a88014e1964525b47ac78f3dfeb4a1646d3f129ed9f5d48bbe08ec7e7e031c8
ok        line 26: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean 7cffeef932526fb1fb06b7881190b18bfb382a70a46601fd27e5bcf4cf8265aa
ok        line 27: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean 0fcbf44e17167976562d5ceb5e5f4dabea2dff4214e25fb56d066acc4b4c7a9b
ok        line 28: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean 9f6f1398d292a86c46827d5b04a6041c499f5040e0fd496eff227a386557fa5c
ok        line 29: formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean 7c156305ad4acbafc989f73421cf118b63171c5b67083b6be600499a2ce5f2c6
check-receipt: 10 hash claims, 0 mismatches, 0 unchecked
~~~

## 2. Candidate comparison

The three passing modules match the candidate. The all-module comparison exits 1 because 106446102 changed UniqueCrossing and AngularFrameError alongside the FAIL entries before publication. The report and three PASS entries followed at f19cac571. The working tree matched publication at intake.

~~~text
$ git rev-parse HEAD && git merge-base --is-ancestor 05059b978f315489373b14cf104cbb07380d39fe f19cac571 && git merge-base --is-ancestor f19cac571 HEAD && git status --short -- campaign/reviews/angular-statement-v1.md blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-diff.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-sine.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean
exit 0
75db973da33336d79325e36a1cfe84b781547c6c
~~~

~~~text
$ git diff --stat 05059b978f315489373b14cf104cbb07380d39fe HEAD -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-diff.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-sine.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean
exit 0
 blueprint/nodes/GE-S4-bigon.md                     |  1 +
 blueprint/nodes/GE-S4-diff.md                      |  1 +
 blueprint/nodes/GE-S4-frame.md                     |  1 +
 blueprint/nodes/GE-S4-jac.md                       |  1 +
 blueprint/nodes/GE-S4-sine.md                      |  1 +
 .../Frozen/Paper/AngularFrameError.lean            | 25 ++++++++++++++++------
 .../Frozen/Paper/UniqueCrossing.lean               | 17 +++++++++++++--
 7 files changed, 39 insertions(+), 8 deletions(-)
~~~

~~~text
$ git diff --exit-code 05059b978f315489373b14cf104cbb07380d39fe -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean
exit 0
~~~

~~~text
$ git diff --stat 05059b978f315489373b14cf104cbb07380d39fe f19cac571 -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-diff.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-sine.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean && git diff --exit-code 05059b978f315489373b14cf104cbb07380d39fe f19cac571 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean
exit 1
 blueprint/nodes/GE-S4-bigon.md                     |  1 +
 blueprint/nodes/GE-S4-diff.md                      |  1 +
 blueprint/nodes/GE-S4-frame.md                     |  1 +
 blueprint/nodes/GE-S4-jac.md                       |  1 +
 blueprint/nodes/GE-S4-sine.md                      |  1 +
 .../Frozen/Paper/AngularFrameError.lean            | 25 ++++++++++++++++------
 .../Frozen/Paper/UniqueCrossing.lean               | 17 +++++++++++++--
 7 files changed, 39 insertions(+), 8 deletions(-)
~~~

~~~text
$ git log --oneline -6 -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-frame.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean && git show --stat 106446102 -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-diff.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-sine.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean
exit 0
106446102 Prepare angular statement candidates for review
05059b978 Prepare angular statement candidates for review
32f939994 Link direct statement dependencies and complete intersection and tracking citations
6df55ee9b Specify angular statements and source arguments
cb92b1094 Move blueprint, campaign and formalization.json to the repository root; set verification.integration.lake_dir to formalization_Yangyang
commit 1064461022842e4eb9baf6deae0ec77954cb577f
Author: Yangyang Li <yangyangli@nd.edu>
Date:   Sun Dec 13 19:11:16 2026 -0500

    Prepare angular statement candidates for review

 blueprint/nodes/GE-S4-bigon.md                     |  1 +
 blueprint/nodes/GE-S4-frame.md                     |  1 +
 .../Frozen/Paper/AngularFrameError.lean            | 25 ++++++++++++++++------
 .../Frozen/Paper/UniqueCrossing.lean               | 17 +++++++++++++--
 4 files changed, 36 insertions(+), 8 deletions(-)
~~~

~~~text
$ git merge-base --is-ancestor 106446102 f19cac571 && git show --format=oneline --stat f19cac571 -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-diff.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-sine.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean campaign/reviews/angular-statement-v1.md
exit 0
f19cac571adfc90608ace09d12d0a9b66e23069e Publish angular statement review v1 (diff, jac, sine pass; bigon, frame fail)
 blueprint/nodes/GE-S4-diff.md            |   1 +
 blueprint/nodes/GE-S4-jac.md             |   1 +
 blueprint/nodes/GE-S4-sine.md            |   1 +
 campaign/reviews/angular-statement-v1.md | 115 +++++++++++++++++++++++++++++++
 4 files changed, 118 insertions(+)
~~~

~~~text
$ git diff --exit-code f19cac571 -- campaign/reviews/angular-statement-v1.md blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-diff.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-sine.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean
exit 0
~~~

## 3. Review logs

At publication the only change to each node was the single corresponding statement verdict with the correct Dispatch and report. Both FAIL entries apply to the original candidate.

~~~text
$ python3 -c 'from subprocess import check_output
for path in ['"'"'blueprint/nodes/GE-S4-bigon.md'"'"', '"'"'blueprint/nodes/GE-S4-diff.md'"'"', '"'"'blueprint/nodes/GE-S4-frame.md'"'"', '"'"'blueprint/nodes/GE-S4-jac.md'"'"', '"'"'blueprint/nodes/GE-S4-sine.md'"'"']:
 old=check_output(["git","show","05059b978f315489373b14cf104cbb07380d39fe:"+path])
 new=check_output(["git","show","f19cac571:"+path])
 verdict="fail" if "bigon" in path or "frame" in path else "pass"
 line=f"- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: {verdict} | campaign/reviews/angular-statement-v1.md\n".encode()
 assert new==old+line and new.split(b"## Review log")[-1].strip()==line.strip(),path
 print(path,line.decode().strip())'
exit 0
blueprint/nodes/GE-S4-bigon.md - 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: fail | campaign/reviews/angular-statement-v1.md
blueprint/nodes/GE-S4-diff.md - 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
blueprint/nodes/GE-S4-frame.md - 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: fail | campaign/reviews/angular-statement-v1.md
blueprint/nodes/GE-S4-jac.md - 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
blueprint/nodes/GE-S4-sine.md - 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
~~~

~~~text
$ sed -n '5,9p;35,39p' campaign/reviews/angular-statement-v1.md
exit 0
- **Reviewer identity (Review log `<ID>`)**: `ctx_534e4deb1cf6`
- **Agent / model / effort**: `antigravity` / `gemini-4-neon-medium` / `default`
- **Role / stage / package**: `reviewer` / `statement` / `angular`
- **Task / Dispatch / Session / Terminal**: `task_34a60375c23b` / `ctx_534e4deb1cf6` / `orca_session_id:7334b50f-ee48-4536-8608-469d7f9a935e` / `structworker_62bb3d02-1504-4c2a-afa6-d7d2ff9f5089`
- **Independence**: Confirmed. Recorded contributors to the candidate statements are `codex` (`codex/gpt-6.3-astra`); this reviewer authored nothing in the package.
| `GE-S4-bigon` | `GrassmannianYangyang.uniqueCrossing` | `[statement checked]`, 0 elisions | **FAIL** | Omits embeddedness and uniqueness of the pair of intersecting lifts up to a common deck transformation (`paper/sections/04-currents.tex:270-272`, `GE-S4-bigon.md` Statement). |
| `GE-S4-diff` | `GrassmannianYangyang.angularDifferentiation` | `[statement checked]`, 0 elisions | **PASS** | Matches `paper/sections/04-currents.tex:347-357` and `GE-S4-diff.md`, universally quantified over arbitrary (including singular) Markov disintegration kernels `κ`. |
| `GE-S4-frame` | `GrassmannianYangyang.angularFrameError` | `[statement checked]`, 0 elisions | **FAIL** | Hides the orthonormal frame-chart / partition-of-unity `O(ε)` angle-error conclusion (`paper/sections/04-currents.tex:332-338`, `GE-S4-frame.md` Statement) inside a hypothesis on an arbitrary `F`. |
| `GE-S4-jac` | `GrassmannianYangyang.crossingJacobian` | `[statement checked]`, 0 elisions | **PASS** | Matches `paper/sections/04-currents.tex:288-315` and `GE-S4-jac.md`: right inequality direction, Lebesgue measure on `(0, s)^2`, `K_ε` times transported `|sin ∠|`, and interior transverse crossing indicator. |
| `GE-S4-sine` | `GrassmannianYangyang.sineSeries` | `[statement checked]`, 0 elisions | **PASS** | Matches `paper/sections/04-currents.tex:342-346` and `GE-S4-sine.md`: exact indexing, signs, coefficients, and uniform summable majorant on `ℝ`. |
~~~

## 4. Independence

Events 1509 and 1678 identify Codex contributors to all five nodes. All other recorded package contributions are also Codex. The Antigravity reviewer at event 1802 disclaims authorship and has no contributions.

~~~text
$ python3 -c 'import json
for i,l in enumerate(open("campaign/events.jsonl"),1):
 e=json.loads(l)
 if e.get("package")=="angular" and (e["kind"]=="contribution" or e["summary"].startswith("launched")):
  print(i,e["kind"],e["role"],e["dispatch"],e.get("agent"),e.get("evidence",""),e.get("nodes",e.get("review_nodes",[])))'
exit 0
3 contribution math_orchestrator ctx_f2436e50323e codex blueprint/DRAFT.md []
795 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S2-generator.md []
1059 contribution math_orchestrator ctx_e7ae844b6193 codex blueprint/nodes/GE-S4-first.md []
1509 contribution math_orchestrator ctx_e7ae844b6193 codex formalization_Yangyang/GrassmannianYangyang/Drafts/Angular.lean ['GE-P4.3', 'GE-S4-bigon', 'GE-S4-diff', 'GE-S4-fatou', 'GE-S4-first', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-max', 'GE-S4-short', 'GE-S4-sine']
1678 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean ['GE-S4-bigon', 'GE-S4-diff', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-sine']
1802 lifecycle reviewer ctx_534e4deb1cf6 antigravity  ['GE-S4-bigon', 'GE-S4-diff', 'GE-S4-frame', 'GE-S4-jac', 'GE-S4-sine']
1864 contribution coordinator_assistant ctx_8faa6c2760cb codex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean ['GE-S4-bigon', 'GE-S4-frame']
~~~

~~~text
$ python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/coordination/campaign_ops.py resolve --role reviewer --package angular --stage statement --contributors codex --nodes GE-S4-diff GE-S4-jac GE-S4-sine GE-S4-bigon GE-S4-frame
exit 0
{"role": "reviewer", "agent": "antigravity", "model": "gemini-4-neon-medium", "effort": null, "fallback": null, "usage": "antigravity OK (max 50% (Claude and GPT models \u00b7 Weekly), 98s old)", "independence": {"scope": "node", "nodes": ["GE-S4-diff", "GE-S4-jac", "GE-S4-sine", "GE-S4-bigon", "GE-S4-frame"], "authors": ["codex"]}, "usage_windows": [{"window": "session", "usedPercent": 11, "resetsAt": 1797213245000}, {"window": "weekly", "usedPercent": 4, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Weekly", "usedPercent": 4, "resetsAt": 1797782045000}, {"window": "Gemini Models \u00b7 Five Hour", "usedPercent": 11, "resetsAt": 1797213245000}, {"window": "Claude and GPT models \u00b7 Weekly", "usedPercent": 50, "resetsAt": 1797294591000}, {"window": "Claude and GPT models \u00b7 Five Hour", "usedPercent": 0, "resetsAt": null}]}
~~~

## 5. Read-only probes

The passing statements were checked against unchanged modules. The last two probes are on revisions after the failed candidate and cannot clear the earlier FAIL verdicts. The report discusses the arithmetic warnings. All five probes exited 0 and all six report names resolved in source. By the final check GE-S4-diff and GE-S4-jac had gained freeze status and fingerprints. No module changed after publication.

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-diff
exit 0
# GE-S4-diff: GrassmannianYangyang.angularDifferentiation  [statement checked]
Statement inputs (recorded status): GE-D1-angle accepted, GE-D1-area accepted, GE-D1-flow accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-base accepted, GE-D1-region accepted, GE-D4-chi accepted, GE-D1-reverse accepted
Check that each of these is intended:
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-jac
exit 0
# GE-S4-jac: GrassmannianYangyang.crossingJacobian  [statement checked]
Statement inputs (recorded status): GE-D1-flow accepted, GE-D1-base accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-region accepted, GE-D4-chi accepted
Check that each of these is intended:
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-sine
exit 0
# GE-S4-sine: GrassmannianYangyang.sineSeries  [statement checked]
Statement inputs (recorded status): none
Check that each of these is intended:
  - divByZero: x / 0 = 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-bigon
exit 0
# GE-S4-bigon: GrassmannianYangyang.uniqueCrossing  [statement checked]
Statement inputs (recorded status): GE-D1-region accepted, GE-D1-flow accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-base accepted, GE-D4-chi accepted
Check that each of these is intended:
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --no-build --review GE-S4-frame
exit 0
# GE-S4-frame: GrassmannianYangyang.angularFrameError  [statement checked]
Statement inputs (recorded status): GE-D1-angle accepted, GE-D1-area accepted, GE-D1-metric accepted, GE-D1-sphere accepted, GE-D1-base accepted, GE-D1-flow accepted, GE-D1-region accepted, GE-D4-chi accepted
Check that each of these is intended:
  - divByZero: x / 0 = 0
  - Real.sqrt: √x = 0 for x < 0
~~~

~~~text
$ grep -nF 'Mechanical check' campaign/reviews/angular-statement-v1.md
exit 0
47:- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-bigon` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flag: `Real.sqrt: √x = 0 for x < 0` (harmless because `z, w` are unit vectors, so `|dot z w| ≤ 1` and `1 - dot z w ^ 2 ≥ 0`).
62:- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-diff` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flags: division-by-zero warning (harmless: `ball ε` divides by `π * ε^2 > 0` on `𝓝[>] 0`) and `Real.sqrt` (harmless: `|dot z w| ≤ 1`).
74:- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-frame` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flags: division-by-zero warning and `Real.sqrt` (both harmless on `𝓝[>] 0` and unit vectors).
93:- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-jac` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flags: division-by-zero warning (harmless on `𝓝[>] 0`) and `Real.sqrt` (harmless since `|dot| ≤ 1`).
104:- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-S4-sine` exited 0 (`[statement checked]`), zero elisions (`⋯`). Checker flag: division-by-zero warning (harmless: `π > 0` and `4 * ((n : ℝ) + 1)^2 - 1 ≥ 3 > 0` for all `n : ℕ`).
~~~

~~~text
$ cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/angular-statement-v1.md
exit 0
OK ../campaign/reviews/angular-statement-v1.md: 6 name(s) resolved, 0 unresolved
OK check-names: 1 file(s), 6 distinct name(s), 6 found in sources, 0 by Lean probe, 0 unresolved
~~~

~~~text
$ git rev-parse HEAD && git diff --exit-code f19cac571 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularDifferentiation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularFrameError.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingJacobian.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SineSeries.lean campaign/reviews/angular-statement-v1.md && git diff --stat f19cac571 -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-diff.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-sine.md
exit 0
3e5ba2bfcd5232003bd849e1de1dfa8f2eb30a14
 blueprint/nodes/GE-S4-diff.md | 3 ++-
 blueprint/nodes/GE-S4-jac.md  | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)
~~~

~~~text
$ git diff -U0 f19cac571 -- blueprint/nodes/GE-S4-bigon.md blueprint/nodes/GE-S4-diff.md blueprint/nodes/GE-S4-frame.md blueprint/nodes/GE-S4-jac.md blueprint/nodes/GE-S4-sine.md
exit 0
diff --git a/blueprint/nodes/GE-S4-diff.md b/blueprint/nodes/GE-S4-diff.md
index de4583bf9..c8fc1ff7f 100644
--- a/blueprint/nodes/GE-S4-diff.md
+++ b/blueprint/nodes/GE-S4-diff.md
@@ -4 +4 @@ kind: step
-status: statement-specified
+status: statement-frozen
@@ -15,0 +16 @@ lean_module: GrassmannianYangyang.Frozen.Paper.AngularDifferentiation
+lean_fingerprint: n1:000000005eb5fcc0
diff --git a/blueprint/nodes/GE-S4-jac.md b/blueprint/nodes/GE-S4-jac.md
index 501a8d9b7..d94a17037 100644
--- a/blueprint/nodes/GE-S4-jac.md
+++ b/blueprint/nodes/GE-S4-jac.md
@@ -4 +4 @@ kind: step
-status: statement-specified
+status: statement-frozen
@@ -15,0 +16 @@ lean_module: GrassmannianYangyang.Frozen.Paper.CrossingJacobian
+lean_fingerprint: n1:00000000fd8ec0a8
~~~
