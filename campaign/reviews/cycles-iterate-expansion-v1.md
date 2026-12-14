# Cycles · Iterate expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_8a5c4d561134`, Dispatch `ctx_70b3703d3b81`, session `orca_session_id:25fc4c68-18e5-40a6-b9e2-da974454b39a`, terminal `structworker_b02de117-e859-435c-ba09-b2f30c6ac2ab` (assigning lead coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-S3-iterate` (`GrassmannianYangyang.annularIteration`): **PASS**

## Candidate receipt

```
commit 3dada768ad7e111dd15924fe05a48c5c80d66cf1
sha256 736545cad23e3746a96bd9be2cad3da21c66c1a666c84433837947509b91a75d  blueprint/nodes/GE-S3-iterate.md
(computed by: campaign_ops.py receipt-hashes --commit 3dada768ad7e111dd15924fe05a48c5c80d66cf1 blueprint/nodes/GE-S3-iterate.md)
```

Prior to appending the `expansion` Review log line, the working-tree blob of `blueprint/nodes/GE-S3-iterate.md` matched `3dada768ad7e111dd15924fe05a48c5c80d66cf1` (`shasum -a 256` = `736545cad23e3746a96bd9be2cad3da21c66c1a666c84433837947509b91a75d`; `git diff 3dada768ad7e111dd15924fe05a48c5c80d66cf1 -- blueprint/nodes/GE-S3-iterate.md` was empty).

## Mechanical checks

Executed from `formalization_Yangyang/` with `--root ../blueprint`:

- **Proof layout:** `check_blueprint.py --root ../blueprint --proof-layout GE-S3-iterate` exited 0:
  `ok GE-S3-iterate: Proof layout as the sketch gate requires`
- **Name resolution:** `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-iterate.md` exited 0:
  `OK ../blueprint/nodes/GE-S3-iterate.md: 4 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`
- **Frozen statement and input prints:** `check_blueprint.py --root ../blueprint --review GE-S3-iterate`, `check_blueprint.py --root ../blueprint --review GE-S3-scale`, and `check_blueprint.py --root ../blueprint --review GE-D2-jet` all exited 0 with `[statement checked]` (0 elisions, 0 printer failures/fallbacks, 0 Lean errors; `GE-D2-jet` consumer-use block elaborated downstream).

## Finding-by-finding review

### GE-S3-iterate (`GrassmannianYangyang.annularIteration`) — PASS

Reviewed `blueprint/nodes/GE-S3-iterate.md` (at `3dada768ad7e111dd15924fe05a48c5c80d66cf1`) against the frozen statement `GrassmannianYangyang.annularIteration` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularIteration.lean`, fingerprint `n1:00000000aa07d090`), proof input `GE-S3-scale` (`GrassmannianYangyang.annularScaling`, fingerprint `n1:000000002eff427d`), statement input `GE-D2-jet` (`GrassmannianYangyang.GenericJets`), source passage (`paper/sections/02-preliminaries.tex:199-213`; `overleaf/sections/03-conjugate-points.tex:102`), and the cited reuse-map declarations at commit `836d63c`.

- **Proof inputs and hypotheses:** `GE-S3-scale` (`GrassmannianYangyang.annularScaling`) has identical hypotheses `(F, a, b, D, hd, hz, hb, ha, hj, hs)` and identical local definitions `chart`, `lift`, and `close` as `GrassmannianYangyang.annularIteration`. Instantiating `annularScaling` with `l = π / (2 * |b|)` and `r = 6 * π / |b|` (valid since `b ≠ 0` implies `0 < l ≤ r`) matches the exact types, domains, regularity class (`ContDiffAt ℝ ∞`), and side conditions.
- **Step 1 (Common threshold independent of the lift):** Sets `J = [π/|b|, 5π/|b|]` (`ann`), `J⁺ = [π/(2|b|), 6π/|b|]` (`large`), and `d = π/(2|b|) > 0` (the minimum of the two margins `π/(2|b|)` and `π/|b|` from `J` to `ℝ \ interior J⁺`). Applying `GE-S3-scale` on `J⁺` produces `C₀ > 0` and an eventual threshold on `q` giving a lift `G₀` with `lift q J⁺ G₀` and `close G₀ H J⁺ η` where `η = C₀ / (q √q)` and `H(θ, s) = (θ + a + bs/q, s)`. Strengthening the `atTop` filter to require `q ≥ 1` and `q η = C₀ / √q < d` keeps both `C₀` and the threshold independent of the universally quantified lift `G`. Exact.
- **Step 2 (Transfer to every allowed branch):** For `q ≥ 1` and any `G` satisfying `lift q J⁺ G`, at every `p` with `p.2 ∈ J⁺` both `G p` and `G₀ p` have positive second coordinate and identical `chart q` image (`F (chart q p)`). Taking squared norms yields `2 (G p).2 / q = 2 (G₀ p).2 / q`, hence `(G p).2 = (G₀ p).2` since `q > 0`. Dividing out the common positive radius `√(2 (G p).2 / q)` yields `exp(i (G p).1) = exp(i (G₀ p).1)`, while both angles satisfy `|· - p.1 - a| < π`, so `|(G p).1 - (G₀ p).1| < 2π` forces `(G p).1 = (G₀ p).1`. Thus `G = G₀` on `ℝ × J⁺`. Because `ℝ × interior J⁺` is open, `G =ᶠ[𝓝 p] G₀` at every interior point `p`, yielding `fderiv ℝ G p = fderiv ℝ G₀ p` without any boundary differentiability argument, and hence `‖G p - H p‖ + ‖fderiv ℝ G p - fderiv ℝ H p‖ ≤ η` on `ℝ × interior J⁺`. Exact.
- **Step 3 (Prefixes inside the open enlargement):** For `p = (θ, s)` with `s ∈ J`, induction on `j ≤ q` shows `|(G^[j] p).2 - s| ≤ j η`: base `j = 0` is trivial; if `j + 1 ≤ q` and `|(p_j).2 - s| ≤ j η`, then `j η ≤ q η < d` places `(p_j).2 ∈ interior J⁺`, so Step 2 bounds `|(G p_j).2 - (p_j).2| = |(G p_j - H p_j).2| ≤ ‖G p_j - H p_j‖ ≤ η` (as `(H p_j).2 = (p_j).2`), closing the induction. Consequently `(p_j).2 ∈ interior J⁺ ⊂ J⁺` for all `j ≤ q` (proving the first conjunct of `annularIteration`) and `ContDiffAt ℝ ∞ G p_j` (from `lift q J⁺ G`) justifies the chain rule at every step.
- **Step 4 (Uniform matrix product bounds):** For the affine model `H`, `A = fderiv ℝ H p` is constant and acts as `(u, v) ↦ (u + (b/q) v, v)`. In the product max norm (`Prod.norm_def`), `‖A‖ ≤ 1 + |b|/q`, and on `ℝ × interior J⁺`, `‖DG(p_j)‖ ≤ ‖A‖ + ‖DG(p_j) - A‖ ≤ 1 + |b|/q + η`. With `B₀ = Id` and `B_{j+1} = DG(p_j) ∘ B_j` (by Step 3 and the chain rule), induction and submultiplicativity give `‖A^j‖, ‖B_j‖ ≤ (1 + |b|/q + η)^j ≤ exp(j(|b|/q + η)) ≤ exp(|b| + qη) ≤ exp(|b| + C₀) = M` for all `j ≤ q` (using `1 + x ≤ exp x` and `qη = C₀ / √q ≤ C₀` for `q ≥ 1`). Exact.
- **Step 5 (Summing the two recurrences):** Setting `R = G - H`, `e_j = p_j - H^[j](p)`, and `D_j = B_j - A^j`, both vanish at `j = 0`. Affineness of `H` (`H(x) - H(y) = A(x - y)`) gives `e_{j+1} = A e_j + R(p_j)`, and `DG(p_j) = A + DR(p_j)` gives `D_{j+1} = A D_j + DR(p_j) B_j`. Expanding both sums for `j ≤ q` and applying Steps 2 and 4 yields `‖e_j‖ ≤ j M η` and `‖D_j‖ ≤ j M² η`. At `j = q` (`q ≥ 1`), `H^[q](θ, s) = (θ + qa + bs, s)` with derivative `A^q`, so `‖e_q‖ + ‖D_q‖ ≤ q (M + M²) η = C₀ (M + M²) / √q`. Setting `C = C₀ (M + M²) > 0` yields the required positive constant independent of `p`, `q`, and `G`. Exact.
- **Source correspondence (`paper/sections/02-preliminaries.tex:199-213`):** Faithfully expands the paper's prefix-containment, norm bound `(1 + C/q)^q`, transported value-error sum, and telescoped derivative-product argument, while adding the lift-uniqueness transfer required by the universal quantifier over `G` in the frozen statement.
- **Reuse-map citations (verified at `836d63c`):**
  - `GrassmannianEquidistribution.Elliptic.twist_estimate` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/TwistEstimate.lean:52` at `836d63c`): verified. Aptly noted as a partial/qualitative ingredient (`∀ ε > 0, ∀ᶠ n, ... ≤ ε` on the tangent bundle) to be adapted with explicit affine shear and quantitative derivative error bounds.
  - `GrassmannianEquidistribution.uniform_iteration` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/Uniform.lean:20` at `836d63c`): verified. Aptly noted as a qualitative `o(1/n)` iteration comparison ingredient.
- **Sketch readiness:** Every step gives explicit intervals, margins, constants, recurrences, and differentiability domains sufficient for a Lean worker to write the sketch and proof without consulting the paper.
- **Minor non-blocking observations:**
  - The pre-existing `## Open issues` line (`Use the quantitative argument here when claiming the source rate. Qualitative convergence suffices for the cycle application.`) omits a `- [note]` tag prefix; `check_blueprint.py --proof-layout` accepts it, so this is informational only.
  - The final sentence of Step 3 (`Repeated application of the lift equality also identifies the chart images with the corresponding F iterates.`) is true and harmless, though not needed to prove the frozen conclusion of `annularIteration`.

No blocking defects found.

## What was not checked

- No Lean proof or sketch was written, compiled, or axiom-audited (scope is `expansion` before the sketch).
- No full Lake build, `lake update`, `cache get`, or edits under `formalization/` or `formalization_Yangyang/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
