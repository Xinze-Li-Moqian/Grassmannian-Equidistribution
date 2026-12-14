# Cycles · Action expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_654fb308c580`, Dispatch `ctx_d5871a77c7f7`, session `orca_session_id:6dd81770-1d78-447c-baa3-7d55c13db383`, terminal `structworker_f58616b1-a736-4fb4-a5bd-6c1fb0b0e49e` (assigning lead coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-S3-action` (`GrassmannianYangyang.zeroMeanDisplacement`): **PASS**

## Candidate receipt

```
commit 4d62f78a324849c1b1d555b6dd514280874cceb8
sha256 f55cea83fecb7c8bc8a6599f6014c83f57da56089b2bd4d26478cc0eb8b5e531  blueprint/nodes/GE-S3-action.md
(computed by: campaign_ops.py receipt-hashes --commit 4d62f78a324849c1b1d555b6dd514280874cceb8 blueprint/nodes/GE-S3-action.md)
```

Prior to appending the `expansion` Review log line, `git diff 4d62f78a324849c1b1d555b6dd514280874cceb8 -- blueprint/nodes/GE-S3-action.md` was empty.

## Mechanical checks

Executed from `formalization_Yangyang/` with `--root ../blueprint`:

- **Proof layout:** `check_blueprint.py --root ../blueprint --proof-layout GE-S3-action` exited 0:
  `ok GE-S3-action: Proof layout as the sketch gate requires`
- **Name resolution:** `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-action.md` exited 0:
  `OK ../blueprint/nodes/GE-S3-action.md: 3 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`
- **Frozen statement and input prints:** `check_blueprint.py --root ../blueprint --review GE-S3-action`, `check_blueprint.py --root ../blueprint --review GE-S3-iterate`, and `check_blueprint.py --root ../blueprint --review GE-D2-jet` all exited 0 with `[statement checked]` (0 elisions, 0 printer failures/fallbacks, 0 Lean errors; `GE-D2-jet` consumer-use block elaborated downstream).

## Finding-by-finding review

### GE-S3-action (`GrassmannianYangyang.zeroMeanDisplacement`) — PASS

Reviewed `blueprint/nodes/GE-S3-action.md` (at `4d62f78a324849c1b1d555b6dd514280874cceb8`) against the frozen statement `GrassmannianYangyang.zeroMeanDisplacement` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroMeanDisplacement.lean`, fingerprint `n1:0000000058beb428`), proof input `GE-S3-iterate` (`GrassmannianYangyang.annularIteration`, fingerprint `n1:00000000aa07d090`), statement input `GE-D2-jet` (`GrassmannianYangyang.GenericJets`), source passage (`paper/sections/02-preliminaries.tex:219-231`; `overleaf/sections/03-conjugate-points.tex:102`), and the cited reuse-map declarations at commit `836d63c`.

- **Proof inputs and hypotheses:** `GE-S3-iterate` (`GrassmannianYangyang.annularIteration`) has identical hypotheses `(F, a, b, D, hd, hz, hb, ha, hj, hs)` and identical local definitions `chart`, `lift`, `ann`, and `large` as `GrassmannianYangyang.zeroMeanDisplacement`. Applying `annularIteration` directly supplies the uniform `atTop` threshold on `q` ensuring that for every `G` satisfying `lift q large G`, every `p` with `p.2 ∈ ann`, and every `0 ≤ j ≤ q`, `(G^[j] p).2 ∈ large`. Exact match of types, domains, regularity class (`ContDiffAt ℝ ∞`), and quantifier order. (`GE-D2-jet` is a statement input whose `GenericJets` definition is not directly invoked in the statement or proof of `zeroMeanDisplacement`.)
- **Step 1 (Put every prefix in a single disk):** Since `hd : IsOpen D` and `hz : 0 ∈ D`, there exists `R > 0` with `ball (0 : ℂ) R ⊆ D`. Combining the `atTop` threshold from `GE-S3-iterate` with `q > 0` and `√(12π / (q|b|)) < R` (valid since `b ≠ 0` and `R > 0`) keeps the threshold independent of `G`, `m`, and `h`. For any `G` with `lift q large G`, any `m, h` with `graph (G^[q]) m h`, and `p(t) = (t, h(t))`, `h(t) ∈ ann` implies `(G^[j] (p t)).2 ∈ large = [π/(2|b|), 6π/|b|]` for all `0 ≤ j ≤ q`. Thus `‖chart q (G^[j] (p t))‖ = √(2 (G^[j] (p t)).2 / q) ≤ √(12π / (q|b|)) < R`, so every prefix chart image lies in `ball 0 R ⊆ D`. Induction on `0 ≤ j ≤ q` using `chart q (G u) = F (chart q u)` for `u.2 ∈ large` identifies `chart q (G^[j] (p t)) = F^[j] (z t)`. Because `lift q large G` provides `ContDiffAt ℝ ∞ G u` for all `u.2 ∈ large` (including endpoints) and `hs` provides `ContDiffAt ℝ ∞ F x` on `D`, composition gives `ContDiffAt ℝ ∞ (G^[j]) (p t)` and `ContDiffAt ℝ ∞ (F^[j]) (z t)` for all `0 ≤ j ≤ q` without extending `lift` globally. Exact.
- **Step 2 (Construct the primitive across zero):** On `ℂ ≃ ℝ²`, `λ_x(v) = x dy - y dx = Ω x v = (conj x * v).im` is smooth everywhere (including `0`) with `dλ = 2 dx ∧ dy`. On `ball 0 R ⊆ D`, `hs` gives `ContDiffAt ℝ ∞ F x` and `(fderiv ℝ F x).det = 1`, which in 2D implies `Ω (DF_x u) (DF_x v) = Ω u v`. Hence `β = F^* λ - λ` (i.e. `areaDefect F`) is smooth on `ball 0 R` and closed (`Dβ_x(u)(v) = Ω (F x) (D²F_x(u, v))` is symmetric by Schwarz's theorem). The radial Poincaré integral `A(x) = ∫₀¹ β_{rx}(x) dr` (or directly Mathlib's `Convex.exists_forall_hasFDerivAt_of_fderiv_symmetric` on the convex open ball `ball 0 R`, as in `disk_primitive`) yields `HasFDerivAt A (β_x) x` for all `x ∈ ball 0 R`, giving a single-valued primitive across `0`. Exact.
- **Step 3 (Telescope along the lifted loop):** Setting `H(t) = (q/2) ∑_{j=0}^{q-1} A(F^[j] (z t))`, `z(t) = √(2 h(t)/q) exp(i t)` is `C^∞` and `2π`-periodic because `h` is `C^∞`, `2π`-periodic, and takes values in `ann ⊂ (0, ∞)` (with `q > 0`). Hence `H` is `2π`-periodic and differentiable everywhere (using Step 1 and `HasFDerivAt A` on `ball 0 R`). By Step 2 and the chain rule, `d/dt [A(F^[j] (z t))] = λ_{F^[j+1](z t)}((F^[j+1] ∘ z)'(t)) - λ_{F^[j](z t)}((F^[j] ∘ z)'(t))`. Summing over `0 ≤ j < q` telescopes to `H'(t) = (q/2) (λ_{z_q(t)}(z_q'(t)) - λ_{z_0(t)}(z_0'(t)))`, without assuming `F` maps `ball 0 R` into itself. Exact.
- **Step 4 (Evaluate and integrate the derivative):** With `S(t) = (G^[q] (p t)).2`, the `graph` hypothesis gives `(G^[q] (t, h t)).1 = t + 2πm` (since `h t ∈ ann`), so by Step 1 (`j = q`) and `exp(i · 2πm) = 1`, `z_0(t) = r_0(t) exp(i t)` and `z_q(t) = r_q(t) exp(i t)` with `r_0(t) = √(2 h(t)/q)` and `r_q(t) = √(2 S(t)/q)`. Both radii are smooth since `h` and `S` are smooth and strictly positive (`h(t) ∈ ann`, `S(t) ∈ large`, `q > 0`). For any smooth `γ(t) = r(t) exp(i t)`, `λ_{γ(t)}(γ'(t)) = Im(conj(r e^{it}) (r' e^{it} + i r e^{it})) = r(t)^2` (radial derivative cancels). Thus `H'(t) = (q/2)(2 S(t)/q - 2 h(t)/q) = S(t) - h(t)`, which is continuous. By the fundamental theorem of calculus and `2π`-periodicity of `H`, `∫ t in 0..2*π, (S(t) - h(t)) = H(2π) - H(0) = 0`. Exact.
- **Source correspondence (`paper/sections/02-preliminaries.tex:219-231`):** Faithfully expands the paper's `λ_q = s dθ = q(x dy - y dx)/2` extension over `0`, closedness/exactness on a small disk containing all `q` prefixes, pullback summation, and evaluation on the resonance graph, while matching the frozen statement's quantifier over arbitrary lifts `G` and graphs `(m, h)` and avoiding the division-by-zero (`q > 0`) and `Real.sqrt` (`h, S > 0`) edge cases.
- **Reuse-map citations (verified at `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8`):**
  - `GrassmannianEquidistribution.Elliptic.disk_primitive` (`formalization/GrassmannianEquidistribution/Analysis/Calculus/AreaPrimitive.lean:51` at `836d63c`): verified. Aptly implements Step 2 on `ball (0 : ℂ) R` via `Convex.exists_forall_hasFDerivAt_of_fderiv_symmetric` once `(fderiv ℝ F x).det = 1` is bridged to `PreservesAreaAt F x`.
  - `GrassmannianEquidistribution.Elliptic.action_iterate` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/Action.lean:28` at `836d63c`): verified. Aptly implements Step 3's telescoping primitive along `n = q` steps without requiring `F` to preserve the disk.
  - `GrassmannianEquidistribution.Elliptic.action_derivative` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:40` at `836d63c`): verified. Aptly implements Step 4's derivative formula `s t ^ 2 - r t ^ 2` along `ray t (r t) ↦ ray t (s t)`, scaling by `q / 2` to obtain `S(t) - h(t)`.
- **Sketch readiness:** Every step gives explicit domains, thresholds, regularity justifications, and algebraic identities sufficient for a Lean worker to write the sketch and proof without consulting the paper.
- **Minor non-blocking observation:**
  - When reusing `disk_primitive` (which takes `PreservesAreaAt F x`), the worker will supply the one-line 2D linear algebra bridge `(fderiv ℝ F x).det = 1 → PreservesAreaAt F x` (`Ω (L u) (L v) = L.det * Ω u v`). Step 2 already states the mathematical reason (`det DF = 1`), so this is not a gap.

No blocking defects found.

## What was not checked

- No Lean proof or sketch was written, compiled, or axiom-audited (scope is `expansion` before the sketch).
- No full Lake build, `lake update`, `cache get`, or edits under `formalization/` or `formalization_Yangyang/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
