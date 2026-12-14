# Cycles · Scale expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_a152d0415495`, Dispatch `ctx_5df80ab6753c`, session `orca_session_id:0d0bf1ce-f6e3-4253-aebc-c9ce6c721768`, terminal `structworker_4fc909c8-294f-498c-ae4a-87279cf0abc0` (assigning lead coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-S3-scale` (`GrassmannianYangyang.annularScaling`): **PASS**

## Candidate receipt

```
commit 54605bf5b28afd453f5a75908f47be0bb62c8cca
sha256 43b11fcf4d378da32d922f38f9788a725731fe357901eae5b6f8dbce4bd46141  blueprint/nodes/GE-S3-scale.md
(computed by: campaign_ops.py receipt-hashes --commit 54605bf5b28afd453f5a75908f47be0bb62c8cca blueprint/nodes/GE-S3-scale.md)
```

Prior to appending the `expansion` Review log line, the working-tree blob of `blueprint/nodes/GE-S3-scale.md` matched `54605bf5b28afd453f5a75908f47be0bb62c8cca` (`shasum -a 256` = `43b11fcf4d378da32d922f38f9788a725731fe357901eae5b6f8dbce4bd46141`; `git diff 54605bf5b28afd453f5a75908f47be0bb62c8cca -- blueprint/nodes/GE-S3-scale.md` was empty).

## Mechanical checks

Executed from `formalization_Yangyang/` with `--root ../blueprint`:

- **Proof layout:** `check_blueprint.py --root ../blueprint --proof-layout GE-S3-scale` exited 0:
  `ok GE-S3-scale: Proof layout as the sketch gate requires`
- **Name resolution:** `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-scale.md` exited 0:
  `OK ../blueprint/nodes/GE-S3-scale.md: 4 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`
- **Frozen statement and input prints:** `check_blueprint.py --root ../blueprint --review GE-S3-scale` and `check_blueprint.py --root ../blueprint --review GE-D2-jet` both exited 0 with `[statement checked]` (0 elisions, 0 printer failures/fallbacks, 0 Lean errors; `GE-D2-jet` consumer-use block elaborated downstream).

## Finding-by-finding review

### GE-S3-scale (`GrassmannianYangyang.annularScaling`) — PASS

Reviewed `blueprint/nodes/GE-S3-scale.md` (at `54605bf5b28afd453f5a75908f47be0bb62c8cca`) against the frozen statement `GrassmannianYangyang.annularScaling` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularScaling.lean`, fingerprint `n1:000000002eff427d`), statement input `GE-D2-jet` (`GrassmannianYangyang.GenericJets`), source passage (`paper/sections/02-preliminaries.tex:183-197`; `overleaf/sections/03-conjugate-points.tex:102`), and the cited reuse-map declarations at commit `836d63c`.

- **Proof inputs and hypotheses:** `proof_inputs` is empty (`[]`). Every step relies solely on the hypotheses of `annularScaling` (`hd : IsOpen D`, `hz : 0 ∈ D`, `hj : ∀ j ≤ 3, iteratedFDeriv ℝ j (F - P) 0 = 0`, `hs : ∀ x ∈ D, ContDiffAt ℝ ∞ F x ∧ ...`) and standard real/complex calculus.
- **Step 1 (Quantitative bounds from the vanishing jet):** Sets `P(z) = exp(i(a + b‖z‖²/2)) z` and `R = F - P`. Since `D` is open with `0 ∈ D`, there is a closed disk `closedBall 0 ρ ⊆ D` (`ρ > 0`) on which `R` is `C^∞` and hence `iteratedFDeriv ℝ 4 R` is bounded in norm by some `M ≥ 0`. Integrating successively along the segment `[0, z]` using `iteratedFDeriv ℝ j R 0 = 0` for `j = 0, 1, 2, 3` gives `‖DR(z)‖ ≤ M‖z‖³/6` and `‖R(z)‖ ≤ M‖z‖⁴/24` in real Fréchet derivatives. Exact and directly formalizable.
- **Step 2 (Fixed enlarged annulus):** Enlarging `[l, r]` (`0 < l ≤ r`) to `[l/2, 2r]` gives an open strip `(l/2, 2r)` containing `[l, r]` (including the degenerate case `l = r`). For `w(θ, s) = √(2s) exp(iθ)`, `‖w‖ = √(2s) ∈ [√l, 2√r]` and `‖Dw‖` is uniformly bounded in `θ ∈ ℝ` and `s ∈ [l/2, 2r]`. For large positive `q`, `w/√q = chart q p` lies in `ball 0 ρ ⊆ D`. Writing `√q F(w/√q) = Z + E` with `Z = exp(i(a + bs/q)) w` and `E = √q R(w/√q)` matches `P(w/√q)` since `‖w/√q‖² = 2s/q`, and the chain rule cancels `√q` against `1/√q` to give `DE(p) = DR(w/√q) Dw(p)`. Combining with Step 1 yields `‖E‖ + ‖DE‖ ≤ C₀ q^(-3/2)` uniformly on `ℝ × [l/2, 2r]`. Both `Z` and `1/Z` have uniformly bounded values and first derivatives for `q ≥ 1` and `p ∈ ℝ × [l/2, 2r]`. Exact.
- **Step 3 (Smooth branch of the correction):** Sets `d = E / Z`; by the product rule and Step 2, `‖d‖ + ‖Dd‖ = O(q^(-3/2))` uniformly. Taking `q` large enough that `|d| < 1/2` places `1 + d` in the open right half-plane (`⊂ slitPlane`), where `Complex.log` is `C^∞`. Defining `G(p) = (θ + a + bs/q + Im log(1 + d), s|1 + d|²)` on the open strip `l/2 < s < 2r` (and arbitrarily outside) ensures:
  - `(G p).2 = s|1 + d|² > 0`;
  - `chart q (G p) = (1/√q) · Z · |1 + d| exp(i Im log(1 + d)) = (1/√q) · Z(1 + d) = (1/√q)(Z + E) = F(chart q p)`;
  - `ContDiffAt ℝ ∞ G p` at every `p` with `p.2 ∈ [l, r]` (including endpoints `l, r`, since `ℝ × (l/2, 2r)` is an open neighborhood);
  - `|(G p).1 - p.1 - a| ≤ |b|r/q + |Im log(1 + d)| < π` for large `q`.
  Every clause of `lift q (Icc l r) G` is covered cleanly.
- **Step 4 (Lifted `C¹` error bound):** On `|d| ≤ 1/2`, `φ₁(d) = Im log(1 + d)` and `φ₂(d) = |1 + d|² - 1` vanish at `0` and have uniformly bounded real derivatives, so the mean value theorem gives `|φ₁(d)|, |φ₂(d)| ≤ K|d|` and the chain rule gives `‖D(φ₁ ∘ d)‖, ‖D(φ₂ ∘ d)‖ ≤ K‖Dd‖`. Multiplying `φ₂ ∘ d` by `s ∈ [l, r]` and applying the product rule preserves the `O(q^(-3/2))` bound on both value and Fréchet derivative. Combining the plane and operator norms yields `‖G p - H p‖ + ‖fderiv ℝ G p - fderiv ℝ H p‖ ≤ C / (q * √q)` for a single `C > 0` uniformly in `θ` and `s ∈ [l, r]` (including `l = r`), matching `close` in `annularScaling`.
- **Source correspondence (`paper/sections/02-preliminaries.tex:183-197`):** Faithfully expands the paper's rescaling-before-polar-lift argument (`w = √q z`, `√q E(w/√q)` and its first derivative of order `O(q^{-3/2})`, polar change on a fixed annulus away from zero) and fills in the smooth Taylor step from vanishing 3-jet + bounded 4th derivative.
- **Reuse-map citations (verified at `836d63c`):**
  - `GrassmannianEquidistribution.scaled_tangent_error` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/Rescaling.lean:48`): verified at `836d63c`. Aptly cited as a qualitative ingredient (`o(n⁻¹)` from `FlatJetThree.estimates`) to be strengthened quantitatively using the bounded 4th derivative.
  - `GrassmannianEquidistribution.Elliptic.rescaled_twist` (`formalization/GrassmannianEquidistribution/Dynamics/Iteration/Twist.lean:64`): verified at `836d63c`. Aptly cited as needing twist coefficient `b/2` (`twist` uses `b * ‖z‖^2` whereas `P` uses `(b/2) * ‖z‖^2`).
- **Sketch readiness:** All four steps give explicit formulas, domains, derivative rules, and constant dependencies sufficient for a Lean worker to write the sketch and proof without consulting the paper.
- **Minor non-blocking observation:** The existing `## Open issues` line (`The quantitative estimate requires this smooth Taylor step beyond qualitative jet flatness.`) predates the expansion commit and omits a `- [filled]` or `- [note]` tag prefix; `check_blueprint.py --proof-layout` accepts it, so this is informational only.

No blocking defects found.

## What was not checked

- No Lean proof or sketch was written, compiled, or axiom-audited (scope is `expansion` before the sketch).
- No full Lake build, `lake update`, `cache get`, or edits under `formalization/` or `formalization_Yangyang/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
