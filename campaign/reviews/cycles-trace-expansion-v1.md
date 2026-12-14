# Cycles · Trace expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_ff8583745b26`, Dispatch `ctx_348ed130e80d`, session `orca_session_id:7061e88d-f65a-4434-aa9a-efd128bc1604`, terminal `structworker_ae24c831-b0c8-4fea-b37c-dbbcc9b69a04` (assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-S3-trace` (`GrassmannianYangyang.positiveTrace`): **PASS**

## Candidate receipt

```
commit 20c227ee265e6be5e01ad6fb12d1e2676ef2b489
sha256 b297faeeebb932caf612bdb7b77cc1a17e143f0d850bb4ab874408a99e89e646  blueprint/nodes/GE-S3-trace.md
(computed by: campaign_ops.py receipt-hashes --commit 20c227ee265e6be5e01ad6fb12d1e2676ef2b489 blueprint/nodes/GE-S3-trace.md)
```

Prior to appending the `expansion` Review log line, `git diff 20c227ee265e6be5e01ad6fb12d1e2676ef2b489 -- blueprint/nodes/GE-S3-trace.md` was empty.

## Mechanical checks

Executed from `formalization_Yangyang/` with `--root ../blueprint` (and `--proof-layout` from repository root):

- **Proof layout:** `check_blueprint.py --proof-layout GE-S3-trace` exited 0:
  `ok GE-S3-trace: Proof layout as the sketch gate requires`
- **Name resolution:** `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-trace.md` exited 0:
  `OK ../blueprint/nodes/GE-S3-trace.md: 7 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 7 distinct name(s), 7 found in sources, 0 by Lean probe, 0 unresolved`
- **Frozen statement and input prints:** `check_blueprint.py --root ../blueprint --review` on `GE-S3-trace`, `GE-D2-return`, `GE-S3-scale`, `GE-S3-iterate`, `GE-S3-resonance`, and `GE-S3-action` all exited 0 with `[statement checked]` (`GE-D2-return` consumer-use block elaborated downstream).

## Finding-by-finding review

### GE-S3-trace (`GrassmannianYangyang.positiveTrace`) — PASS

Reviewed `blueprint/nodes/GE-S3-trace.md` (at `20c227ee265e6be5e01ad6fb12d1e2676ef2b489`) against the frozen statement `GrassmannianYangyang.positiveTrace` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveTrace.lean`, fingerprint `n1:000000004aa55092`), proof inputs `GE-S3-scale` (`GrassmannianYangyang.annularScaling`, `n1:000000002eff427d`), `GE-S3-iterate` (`GrassmannianYangyang.annularIteration`, `n1:00000000aa07d090`), `GE-S3-resonance` (`GrassmannianYangyang.resonanceGraph`, `n1:00000000e60fc31a`), `GE-S3-action` (`GrassmannianYangyang.zeroMeanDisplacement`, `n1:0000000058beb428`), statement input `GE-D2-return` (`GrassmannianYangyang.HasMultiplier`, `n1:00000000bc0b32ab:0000000036b867fa`), source passages (`paper/sections/02-preliminaries.tex:215-246`; `overleaf/sections/03-conjugate-points.tex:102`), and the cited reuse-map declarations at commit `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8`.

- **Proof inputs and hypotheses:** All four proof inputs (`annularScaling`, `annularIteration`, `resonanceGraph`, `zeroMeanDisplacement`) share the exact hypothesis list `(F, a, b, D, hd, hz, hb, ha, hj, hs)` and identical local definitions `chart`, `lift`, `ann = Icc (π/|b|) (5*π/|b|)`, `large = Icc (π/(2*|b|)) (6*π/|b|)`, and `graph` (for `resonanceGraph` and `zeroMeanDisplacement`) with `positiveTrace`. Every invocation matches exact types, regularity class (`ContDiffAt ℝ ∞`), domains, and quantifier order with no unstated reductions. (`GE-D2-return` is a statement input whose `HasMultiplier` definition is not directly invoked in `positiveTrace`.)
- **Step 1 (Choose a lift with room for differentiation):** Sets `C = √(12π / |b|) > 0` (independent of `q`, valid since `b ≠ 0`). Applies `GE-S3-scale` on the strictly wider strip `[π/(4|b|), 7π/|b|]` (`0 < l ≤ r`), whose interior `(π/(4|b|), 7π/|b|)` contains the entire enlarged strip `large = [π/(2|b|), 6π/|b|]`. Intersects the four `atTop` filter events (`GE-S3-scale`, `GE-S3-iterate`, `GE-S3-resonance`, `GE-S3-action`) with `q > 0`. For each such `q`, selects `G` satisfying `lift q [π/(4|b|), 7π/|b|] G` and restricts it to `lift q large G`. For any `p = (θ, s)` with `s ∈ J = ann`, `GE-S3-iterate` keeps `(G^[j] p).2 ∈ large` for all `0 ≤ j ≤ q`. Induction on `j ≤ q` using `lift` gives `chart q (G^[j] p) = F^[j] (chart q p) ∈ D` and `‖F^[j] (chart q p)‖ = √(2 (G^[j] p).2 / q) ≤ √(12π / (q|b|)) = C / √q`. Because each `(G^[j] p).2 ∈ large` lies in the open strip `ℝ × (π/(4|b|), 7π/|b|)` where `G` is `ContDiffAt ℝ ∞` and satisfies the lift identity, inductive shrinking of a neighborhood of `p` preserves continuity and keeps all `q` prefixes inside the wider strip, yielding `chart q (G^[j] u) = F^[j] (chart q u)` on a neighborhood of `p` so that the final conjugacy `chart q ∘ G^[q] = F^[q] ∘ chart q` can be differentiated at `p`. Exact.
- **Step 2 (Obtain a periodic displacement):** Writes `G^[q] = (Θ, S)` and obtains `m, h` from `GE-S3-resonance` applied to `G`. On `p(t) = (t, h(t))`, `h(t) ∈ ann` gives `Θ(p(t)) = t + 2πm` and `b · ∂_s Θ(p(t)) > 0`. Sets `δ(t) = S(p(t)) - h(t)`, which is `C^∞` because `h` is `C^∞` and `G^[q]` is `ContDiffAt ℝ ∞` at `p(t)` by Step 1. By `2π`-periodicity of `h`, `chart q (p(t + 2π)) = chart q (p(t))`, hence `F^[q] (chart q (p(t + 2π))) = F^[q] (chart q (p(t)))`. By Step 1 and positivity of `S(p(t)) ∈ large` and `q > 0`, `‖chart q (G^[q] (p(t)))‖^2 = 2 S(p(t)) / q`, forcing `S(p(t + 2π)) = S(p(t))` and thus `2π`-periodicity of `δ` without reproving translation covariance. Applying `GE-S3-action` to `G, m, h` gives `∫ t in 0..2*π, δ(t) = 0`. Exact.
- **Step 3 (Find a signed crossing):** Defines `A(t) = b ∫₀ᵗ δ(s) ds`. Smoothness, `2π`-periodicity, and zero mean of `δ` make `A` smooth and `2π`-periodic (`A(t + 2π) - A(t) = b ∫_t^{t+2π} δ = b ∫_0^{2π} δ = 0`). A minimum of `A` on the compact interval `[0, 2π]` is a global minimum on `ℝ` by `2π`-periodicity (including endpoints). At a minimizing `t`, first- and second-derivative tests give `A'(t) = b δ(t) = 0` and `A''(t) = b δ'(t) ≥ 0`. Since `b ≠ 0`, `δ(t) = 0`, i.e., `S(p(t)) = h(t)`. Setting `x = chart q (p(t))`, `h(t) ∈ ann` and `q > 0` imply `x ≠ 0`; Step 1, `Θ(p(t)) = t + 2πm`, and `S(p(t)) = h(t)` give `F^[q] x = chart q (t + 2πm, h(t)) = x`. Together with `q > 0` and Step 1, this establishes `closes q x` and `∀ j < q, ‖F^[j] x‖ ≤ C / √q`. Exact.
- **Step 4 (Conjugate the derivatives and compute the sign):** For `s > 0` and `q > 0`, `D(chart q)(θ, s)` is an invertible `ℝ`-linear map `ℝ × ℝ → ℂ` (its columns `i √(2s/q) e^{iθ}` and `(1/√(2qs)) e^{iθ}` are orthogonal and nonzero) and satisfies `D(chart q)(θ + 2πm, s) = D(chart q)(θ, s)`. Differentiating the neighborhood conjugacy `chart q ∘ G^[q] = F^[q] ∘ chart q` from Step 1 at `p(t)` (where `G^[q](p(t)) = (t + 2πm, h(t))`) conjugates `M = D(G^[q])(p(t))` to `D(F^[q])(x)` by `D(chart q)(p(t))`. By the chain rule and `hs` at every prefix `F^[j] x ∈ D` (`j < q`), `det(D(F^[q])(x)) = 1`, hence `det M = 1`. Differentiating `Θ(t, h(t)) = t + 2πm` and `δ(t) = S(t, h(t)) - h(t)` gives `Θ_t - 1 = -Θ_s h'` and `δ' = S_t + (S_s - 1) h'`. Expanding the `2 × 2` determinant gives `det(M - I) = (Θ_t - 1)(S_s - 1) - Θ_s S_t = -Θ_s (S_t + (S_s - 1) h') = -Θ_s δ'`. Since `b Θ_s > 0`, `b δ' ≥ 0`, and `b ≠ 0`, `Θ_s δ' ≥ 0`, so `det(M - I) ≤ 0`. By similarity and the nondegeneracy hypothesis applied to `closes q x`, `det(M - I) = det(D(F^[q])(x) - I) ≠ 0`, hence `det(M - I) < 0`. For a `2 × 2` real matrix with `det M = 1`, `det(M - I) = 2 - tr M`, so `tr M > 2`, and by similarity `2 < LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap`. Exact.
- **Step 5 (Interpret the marked iterate):** Correctly notes that Steps 1–4 already discharge every clause of `GrassmannianYangyang.positiveTrace` with `C` independent of `q`, and accurately accounts for the paper's least-period hyperbolicity remark (`paper/sections/02-preliminaries.tex:244-246`): the least positive period divides `q` by Euclidean division, the derivative at `q` is a power of that at the least period, and a unit-modulus eigenvalue would remain on the unit circle under powering, contradicting `det = 1` and `tr > 2`. Exact.
- **Source correspondence (`paper/sections/02-preliminaries.tex:215-246`; `overleaf/sections/03-conjugate-points.tex:102`):** Faithfully expands the determinant identity `2 - tr(D Φ_q^q) = det(D Φ_q^q - I) = -Θ_s δ'`, the signed crossing via the periodic primitive of `b δ`, nondegeneracy excluding `0`, the uniform `O(q^{-1/2})` cycle radius bound, and the least-period hyperbolicity remark, while matching the frozen statement's exact Lean signature and avoiding division-by-zero (`q > 0`) and `Real.sqrt` (`h, S > 0`) edge cases.
- **Reuse-map citations (verified at `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8`):**
  - `GrassmannianEquidistribution.Elliptic.small_cycle` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:25` at `836d63c`): verified. Aptly cited as the subsequence-based predecessor adapted here to every sufficiently large `q`.
  - `GrassmannianEquidistribution.Elliptic.crossing_identity` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:47` at `836d63c`): verified. Aptly cited as the radial predecessor adapted here to area coordinates `(θ, s)`.
  - `GrassmannianEquidistribution.Elliptic.action_minimum` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:51` at `836d63c`): verified. Aptly cited as the `periodic_minimum` argument adapted here to `A(t) = b ∫₀ᵗ δ(s) ds`.
  - `GrassmannianEquidistribution.Elliptic.derivative_hyperbolic` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:28` at `836d63c`): verified. Aptly cited for the determinant-to-hyperbolicity argument (with `Planar.displacement_det` in `LinearAlgebra/Planar/Crossing.lean` also directly supporting `2 - tr M = det(M - I)`).
- **Sketch readiness:** Every step provides explicit constants, domains, neighborhood-shrinking justifications, algebraic identities, and Lean-ready constructions sufficient for a worker to formalize the sketch and proof without consulting the paper.

No blocking defects found.

## What was not checked

- No Lean proof or sketch was written, compiled, or axiom-audited (scope is `expansion` before the sketch).
- No full Lake build, `lake update`, `cache get`, or edits under `formalization/` or `formalization_Yangyang/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
