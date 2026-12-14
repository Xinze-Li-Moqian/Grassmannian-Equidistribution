# Cycles · Resonance expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_9e071db5cf01`, Dispatch `ctx_cf4bd5620342`, session `orca_session_id:41a2eb35-e55f-49ca-8c3b-115433bb0463`, terminal `structworker_062fcbfc-be8b-4bfa-aeda-6b97adfa83ac` (assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-S3-resonance` (`GrassmannianYangyang.resonanceGraph`): **PASS**

## Candidate receipt

```
commit ee689144fbe8c3c16f241bd71be7f1002b56a286
sha256 ccc17f64ff69623caea5a076298fe381426e7d79890fbafd7dfc711cf81ad2f9  blueprint/nodes/GE-S3-resonance.md
(computed by: campaign_ops.py receipt-hashes --commit ee689144fbe8c3c16f241bd71be7f1002b56a286 blueprint/nodes/GE-S3-resonance.md)
```

Prior to appending the `expansion` Review log line, the working-tree blob of `blueprint/nodes/GE-S3-resonance.md` matched `ee689144fbe8c3c16f241bd71be7f1002b56a286` (`shasum -a 256` = `ccc17f64ff69623caea5a076298fe381426e7d79890fbafd7dfc711cf81ad2f9`).

## Mechanical checks

Executed with `check_blueprint.py`:

- **Proof layout:** `check_blueprint.py --proof-layout GE-S3-resonance` exited 0:
  `ok GE-S3-resonance: Proof layout as the sketch gate requires`
- **Name resolution:** `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-resonance.md` (from `formalization_Yangyang/`) exited 0:
  `OK ../blueprint/nodes/GE-S3-resonance.md: 6 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 6 distinct name(s), 6 found in sources, 0 by Lean probe, 0 unresolved`
- **Frozen statement and input prints:** `check_blueprint.py --root ../blueprint --review GE-S3-resonance`, `check_blueprint.py --root ../blueprint --review GE-S3-iterate`, and `check_blueprint.py --root ../blueprint --review GE-D2-jet` (from `formalization_Yangyang/`) all exited 0 with `[statement checked]` (0 elisions, 0 printer failures/fallbacks, 0 Lean errors; `GE-D2-jet` consumer-use block elaborated downstream).

## Finding-by-finding review

### GE-S3-resonance (`GrassmannianYangyang.resonanceGraph`) — PASS

Reviewed `blueprint/nodes/GE-S3-resonance.md` (at `ee689144fbe8c3c16f241bd71be7f1002b56a286`) against the frozen statement `GrassmannianYangyang.resonanceGraph` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResonanceGraph.lean`, fingerprint `n1:00000000e60fc31a`), proof input `GE-S3-iterate` (`GrassmannianYangyang.annularIteration`, fingerprint `n1:00000000aa07d090`), statement input `GE-D2-jet` (`GrassmannianYangyang.GenericJets`), source passage (`paper/sections/02-preliminaries.tex:200-220`; `overleaf/sections/03-conjugate-points.tex:102`), and the cited reuse-map declarations at commit `836d63c`.

- **Proof inputs and hypotheses:** `GE-S3-iterate` (`GrassmannianYangyang.annularIteration`) has identical hypotheses `(F, a, b, D, hd, hz, hb, ha, hj, hs)` and identical local definitions `chart`, `lift`, `ann`, and `large` as `GrassmannianYangyang.resonanceGraph`. Every invocation of `annularIteration` matches the exact types, domains, regularity class (`ContDiffAt ℝ ∞`), and side conditions without any unstated reduction.
- **Step 1 (Choose the integer before choosing a lift):** Sets `σ = b / |b| ∈ {-1, 1}` (valid since `b ≠ 0`, giving `σ b = |b| > 0`). Applies `GE-S3-iterate` to obtain `C > 0` and an `atTop` filter event on `q`, then strengthens the threshold to require `q > 0` and `C / √q < min(π/2, |b|/2)`. For `x = q a / (2π)`, setting `n = ⌈σ x⌉ + 1 : ℤ` and `m = n` (if `σ = 1`) or `m = -n` (if `σ = -1`) gives `σ (m - x) = n - σ x ∈ [1, 2)`, hence `d = σ (2π m - q a) ∈ [2π, 4π) ⊆ Icc (2π) (4π)`. Both the `q`-threshold and `m` are chosen before the universal quantifier over `G`, matching the exact quantifier order of `resonanceGraph`.
- **Step 2 (Smoothness and translation covariance on the strip):** Fixes any `G` with `lift q large G` and writes `(Θ, S) = G^[q]`. For `(t, s)` with `s ∈ J = ann`, `GE-S3-iterate` keeps `(G^[j](t, s)).2 ∈ large` for all `j ≤ q`. Composing the `ContDiffAt ℝ ∞` germs of `G` (from `lift q large G`) along the `q` prefixes yields `ContDiffAt ℝ ∞ (G^[q]) (t, s)` at every point of `ℝ × J` (including endpoints). For `T(t, s) = (t + 2π, s)` and `p` with `p.2 ∈ large`, `chart q (T p) = chart q p`, hence `chart q (G (T p)) = F (chart q (T p)) = F (chart q p) = chart q (G p)`. Taking norms with `q > 0` and `(G ·).2 > 0` gives `(G (T p)).2 = (G p).2`, and dividing out the common positive radius gives `exp(i (G (T p)).1) = exp(i (G p).1)`, so `(G (T p)).1 - (G p).1 ∈ 2π ℤ`. Combining with the two strict lift bounds `|(G (T p)).1 - (T p).1 - a| < π` and `|(G p).1 - p.1 - a| < π` bounds `|((G (T p)).1 - (G p).1) - 2π| < 2π`, forcing `(G (T p)).1 = (G p).1 + 2π` and `G (T p) = T (G p)` on `ℝ × large`. Induction over the prefixes `0 ≤ j ≤ q` (using `(G^[j] p).2 ∈ large`) yields `Θ(t + 2π, s) = Θ(t, s) + 2π` for all `s ∈ J`. Exact.
- **Step 3 (Unique interior root at each angle):** Sets `f(t, s) = σ (Θ(t, s) - t - 2π m)`. Since `σ b = |b|` and `d = σ (2π m - q a)`, `f(t, s) - (|b| s - d) = σ (G^[q](t, s) - H(t, s)).1` where `H(t, s) = (t + q a + b s, s)`, so the `close` value bound from `GE-S3-iterate` gives `|f(t, s) - (|b| s - d)| ≤ C / √q` on `ℝ × J`. Applying the `close` Fréchet derivative bound to `(0, 1)` (norm `1` in the product max norm) and taking the first component gives `|∂_s Θ(t, s) - b| ≤ C / √q`, hence `|∂_s f(t, s) - |b|| ≤ C / √q < |b| / 2`, so `∂_s f(t, s) > |b| / 2 > 0` and `b ∂_s Θ(t, s) = |b| ∂_s f(t, s) > 0` throughout `J` (including endpoints). At `s = π / |b|`, `|b| s - d = π - d ≤ -π`, so `f(t, π/|b|) < -π/2 < 0`; at `s = 5π / |b|`, `|b| s - d = 5π - d ≥ π`, so `f(t, 5π/|b|) > π/2 > 0`. Continuity on `J` (from Step 2) and the intermediate value theorem yield `h(t) ∈ Ioo (π/|b|) (5π/|b|) ⊆ ann` with `f(t, h(t)) = 0`; strict monotonicity on `J` (mean value theorem via `∂_s f > 0`) gives uniqueness `f(t, s) = 0 ↔ s = h(t)` for `s ∈ J`, which is equivalent to `Θ(t, s) = t + 2π m ↔ s = h(t)` since `σ ≠ 0`. Exact.
- **Step 4 (Patch local graphs and recover the period):** At `(t, h(t))` (with `h(t) ∈ Ioo (π/|b|) (5π/|b|)`), `(x, y) ↦ (x, f(x, y))` is `ContDiffAt ℝ ∞` with lower-triangular Fréchet derivative of determinant `∂_s f(t, h(t)) > 0`, hence invertible. Restricting its smooth local inverse `Ψ` to `(x, 0)` near `t` produces a `ContDiffAt ℝ ∞` function `x ↦ (Ψ(x, 0)).2` taking value `h(t) ∈ Ioo` at `t`. By continuity it stays in `Ioo (π/|b|) (5π/|b|) ⊆ J` on a neighborhood of `t` while solving `f(x, (Ψ(x, 0)).2) = 0`, so Step 3 uniqueness identifies it with `h` near `t`. This proves `ContDiff ℝ ∞ h` without needing prior continuity of `h` or `C^1`-only implicit function lemmas. Finally, since `h(t) ∈ J`, Step 2 gives `f(t + 2π, h(t)) = f(t, h(t)) = 0`, so uniqueness yields `h(t + 2π) = h(t)`. Every clause of `graph (G^[q]) m h` is established. Exact.
- **Source correspondence (`paper/sections/02-preliminaries.tex:200-220`):** Faithfully expands the paper's signed phase error selection, opposite endpoint signs, monotonicity `Θ_s = b + o(1)`, smooth `2π`-periodic graph, and strip-restricted translation covariance. No source gaps remain unaddressed.
- **Reuse-map citations (verified at `836d63c`):**
  - `GrassmannianEquidistribution.periodic_zero_graph` (`formalization/GrassmannianEquidistribution/Analysis/Calculus/PeriodicImplicit.lean:42` at `836d63c`): verified. Accurately notes that the cited theorem assumes global periodicity (`∀ x y`) and gives only `Differentiable ℝ g` without stating uniqueness, so the proof adapts it on the closed strip using smooth local inverses.
  - `GrassmannianEquidistribution.Elliptic.fixed_point_in_band` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Graph.lean:41` at `836d63c`): verified. Aptly cited for the periodic zero-graph setup adapted to the signed lifted angle in area coordinates.
  - `GrassmannianEquidistribution.Elliptic.profile_has_twist` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Resonance.lean:71` at `836d63c`): verified. Aptly cited for the signed twist test `0 < b * ∂_s(...)`.
- **Sketch readiness:** Every step gives explicit formulas, thresholds, domains, and Lean-ready constructions (`ContDiffAt` composition, inverse function theorem on `(x, y) ↦ (x, f(x, y))`, `intermediate_value_Ioo`, `strictMonoOn_of_deriv_pos`) sufficient for a worker to formalize the sketch and proof without reading the paper.

No blocking defects found.

## What was not checked

- No Lean proof or sketch was written, compiled, or axiom-audited (scope is `expansion` before the sketch).
- No full Lake build, `lake update`, `cache get`, or edits under `formalization/` or `formalization_Yangyang/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
