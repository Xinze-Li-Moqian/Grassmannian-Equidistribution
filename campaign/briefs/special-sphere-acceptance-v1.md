# Acceptance Review Brief: GE-S6-sphere (`special-sphere-acceptance-v1`)

## Role and Scope

You are an independent acceptance reviewer for node `GE-S6-sphere` (package `special`, difficulty `standard`, conditional on external stubs `GE-X-BLP-genusZero`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, and `GE-X-liouville`).

- **Candidate commit**: `932c8b4b66744996746a34165ca89d9af38cb1dd`
- **Target node**: `GE-S6-sphere` (`GrassmannianYangyang.sphereUniqueness`)
- **Provider**: `GrassmannianYangyang.Provider.sphereUniqueness` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SphereUniqueness.lean`
- **Frozen statement**: `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SphereUniqueness.lean` (frozen at `1279f72d7b88`, fingerprint `n1:000000007b759bb7`, statement review `campaign/reviews/special-rigidity-statement-v1.md`)
- **Paper source**: `paper/sections/06-conclusion.tex:115-126` and `paper/sections/01-introduction.tex:97-100`
- **Integration manifest**: `campaign/reviews/special-sphere-integration.json` (15 PASS, 2 SKIP, 0 FAIL; conditional on `GE-X-BLP-genusZero`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`)
- **Output report path**: `campaign/reviews/special-sphere-acceptance-v1.md` (write uncommitted; do NOT commit!)

## Receipt Hashes (commit `932c8b4b66744996746a34165ca89d9af38cb1dd`)

Verify all four hashes against `git show 932c8b4b66744996746a34165ca89d9af38cb1dd:<path>` and the working tree (e.g., via `campaign_ops.py check-receipt`):
- `sha256 e6ec10b93a70936107ef420a29587057c294a037a886042c737654af8baddd69  blueprint/nodes/GE-S6-sphere.md`
- `sha256 6b98b7a9a1bfa826a6cab2f8359d94a9a01885f0366587147e8a93461e569fbc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SphereUniqueness.lean`
- `sha256 150cd4743577ab3a815cd81f52834cdefea2a3b6a5fe714212410ac5c35a96ed  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SphereUniqueness.lean`
- `sha256 dd5c4a624f4482169faa1244dcf08238aed43b5290356058c29bfa5fa3174318  campaign/reviews/special-sphere-integration.json`

## Required Checks

1. **Receipt & manifest verification**: Check all four receipt hashes at `932c8b4b66744996746a34165ca89d9af38cb1dd`, and inspect `campaign/reviews/special-sphere-integration.json` (status, non-skipped PASS rows, `config-pins`, `conditional_on` exact set).
2. **Statement faithfulness**: Compare `Frozen/Paper/SphereUniqueness.lean` against `paper/sections/06-conclusion.tex:115-126`, `paper/sections/01-introduction.tex:97-100`, and `blueprint/nodes/GE-S6-sphere.md` (check non-vacuity, orientable and nonorientable surfaces, `surfaceEuler`, `admissible`, `liouville`, edge cases).
3. **Native proof & hygiene audit**: Read `Provider/Paper/SphereUniqueness.lean` carefully. Verify:
   - Native proof implementing Steps 1–3 of `blueprint/nodes/GE-S6-sphere.md` (oriented Euler-two reduction via `TauCeti.Manifold.Orientation.eulerChar_eq_two_sub_two_mul_genus`, two-step mode induction via `transportModes` and `loweringInjective`, negative modes by conjugation, Fejér kernel approximation, smooth partition of unity, nonorientable descent via `orientationDoubleCover`).
   - No `Section*` or `GrassmannianEquidistribution.*` module imports (uses `GrassmannianPorted.*` where needed).
   - Provider first committed (`a10764dd6`) after statement freeze (`1279f72d7b88`).
   - No `sorry`, `admit`, custom axioms, or proof shortcuts inside the provider.
4. **Blueprint & Lean verification**: Run:
   - `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --lean --no-build GE-S6-sphere`
   - An independent Lean axiom + sorry-source probe (written under `formalization_Yangyang/.lake/logs/`) confirming axioms of `GrassmannianYangyang.sphereUniqueness` and `GrassmannianYangyang.Provider.sphereUniqueness` are only `[propext, sorryAx, Classical.choice, Quot.sound]` and that every `sorry` in the transitive closure comes strictly from the four external stubs (`GE-X-BLP-genusZero`, `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`).
   - Check declaration names in your report with `campaign_ops.py check-names` so there are 0 unresolved declaration tokens.

## Workspace & Resource Rules

- **No recursive grep over whole packages (`msg_ebf9126715c4`)**: Do NOT run `grep -rn` (or any recursive grep) over whole packages such as TauCeti or Mathlib under `.lake/packages` or the shared stores. Limit any search to specific subfolders or read targeted files directly.
- **Keep to at most one Lean process at a time** and single-file probes under `formalization_Yangyang/.lake/logs/`.
- **Do NOT commit anything** and do NOT modify any Lean file or any blueprint field other than appending **exactly one** acceptance Review log line to `blueprint/nodes/GE-S6-sphere.md`.
- Record your `final_result` event via `campaign_ops.py record` (including the report path and verdict), compute `shasum -a 256 campaign/reviews/special-sphere-acceptance-v1.md`, and report the verdict, SHA-256, and concise summary in your `worker_done` message.
