# Cycles · Estimates statement v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_5159cee1e912`, Dispatch `ctx_82d0d730fc0b`, session `orca_session_id:91610fae-526d-42c7-a055-944b48fa0212`, terminal `structworker_ba811599-eaae-47b4-8c96-74f0de450dd7` (assigning lead coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-S3-scale` (`GrassmannianYangyang.annularScaling`): **PASS**
- `GE-S3-iterate` (`GrassmannianYangyang.annularIteration`): **PASS**
- `GE-S3-resonance` (`GrassmannianYangyang.resonanceGraph`): **PASS**
- `GE-S3-trace` (`GrassmannianYangyang.positiveTrace`): **PASS**

## Candidate receipt

```
commit 0fd3d2b58819f4e6d3365840d9921275ad608fb0
sha256 668b6eb1c505ed369dc9a75570e56b8f928145de0bdc6a1502a97d140fd9c64b  blueprint/nodes/GE-S3-trace.md
sha256 3463ff670e19facda00660ad479474fedb42e3a047f93ed519260c8f51eb8476  blueprint/nodes/GE-S3-scale.md
sha256 8aeb0c3adfae7d63c8885d82cb0c50a8e51d1db7c743734ae15e7f95666cdafa  blueprint/nodes/GE-S3-iterate.md
sha256 fb6647ffeb60f5e5e14393ba9dacefd984932e56c5f809d034a7af7770f25566  blueprint/nodes/GE-S3-resonance.md
sha256 ac0a0868feb6c82f27bbe0268dc349b426bb53e800a8c807e3ef8108efb08b71  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveTrace.lean
sha256 5ec0c4071c12c725e35c231f3bde137b73487d320de1e8a395816b2b5aa809dd  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularScaling.lean
sha256 5707947bc08b9b6f6c6a3f0c5273cf3b158be00470166ab9813a6ef5f74d7f55  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularIteration.lean
sha256 d56b3bfc0046a25c20f255b9e3779db4807a804816f8b1e3d8dce2742ff2b8c6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResonanceGraph.lean
(computed by: campaign_ops.py receipt-hashes --commit 0fd3d2b58819f4e6d3365840d9921275ad608fb0 blueprint/nodes/GE-S3-trace.md blueprint/nodes/GE-S3-scale.md blueprint/nodes/GE-S3-iterate.md blueprint/nodes/GE-S3-resonance.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveTrace.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularScaling.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnnularIteration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResonanceGraph.lean)
```

Working-tree blobs of all eight candidate files matched `0fd3d2b58819f4e6d3365840d9921275ad608fb0` (`git diff 0fd3d2b58819f4e6d3365840d9921275ad608fb0 -- ...` was empty prior to appending the four Review log lines).

Validated print logs (generated sequentially via `check_blueprint.py --root ../blueprint --review <ID>` from formalization_Yangyang, one Lean process at a time, and validated via `check_blueprint.py --root ../blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/cycles-GE-S3-scale-review.log: 4051 bytes uncompressed, sha256 27a123c927402ebdeb5fc80f11f322c918d40064f8eba3d24790256789676cf8; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/cycles-GE-S3-iterate-review.log: 4501 bytes uncompressed, sha256 462fa4836104c286d1d0816293d64a36861a3165bb606966ff667e0a9183f389; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/cycles-GE-S3-resonance-review.log: 4671 bytes uncompressed, sha256 e7bb4d29b3f66fcbc62da933f7f1c1e791a483785b65c4f7f97ec8fa0a395a1c; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/cycles-GE-S3-trace-review.log: 3270 bytes uncompressed, sha256 1db6fbee5ae3e43dea9d1a39bce51f6685d84c0394f861b525f0167b14450cdd; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-S3-scale (`GrassmannianYangyang.annularScaling`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/cycles-GE-S3-scale-review.log` (0 elisions) against `blueprint/nodes/GE-S3-scale.md`, source passage (`paper/sections/02-preliminaries.tex:183-197`), statement input (`GE-D2-jet`), and consumer (`GE-S3-iterate`).

- **Normal-form hypotheses.** Quantifies over `(F : ℂ → ℂ)`, `(a b : ℝ)`, open `D : Set ℂ` with `0 ∈ D`, `b ≠ 0`, irrational elliptic rotation `∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n * a : ℝ)) ≠ 1`, vanishing real 3-jet `∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b * ‖z‖^2 / 2 : ℝ)) * z) (0 : ℂ) = 0`, and smoothness plus area preservation `∀ x ∈ D, ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1`. Matches `GE-D2-jet` Conventions (with `α = 2πa_jet`, `b = 4πβ` in radians) and all sibling nodes in `cycles`.
- **Chart and lifted map.** `chart q p = (√(2 * p.2 / q) : ℂ) * Complex.exp (Complex.I * p.1)` matches `z = √(2s/q) e^{iθ}` (`paper/sections/02-preliminaries.tex:189`). `lift q (Icc l r) G` requires `chart q p ∈ D`, `chart q (G p) = F (chart q p)`, `0 < (G p).2`, `|(G p).1 - p.1 - a| < π`, and `ContDiffAt ℝ ∞ G p` for all `p = (θ, s)` with `s ∈ [l, r]`. On any nondegenerate interval `0 < l < r` (and in particular on `large` in `GE-S3-iterate`), `lift` uniquely pins down both `G` and `fderiv ℝ G` on `ℝ × [l, r]` (since `|(G₁ p).1 - (G₂ p).1| < 2π` forces agreement of values, and `ℝ × Icc l r` has `UniqueDiffOn ℝ`), while existential `∃ G` remains true even at `l = r`.
- **Uniform C¹ error.** For every `0 < l ≤ r`, produces `C > 0` independent of `q` and `(θ, s)` such that eventually in `q : ℕ`, `‖G p - (p.1 + a + b * p.2 / q, p.2)‖ + ‖fderiv ℝ G p - fderiv ℝ (fun p ↦ (p.1 + a + b * p.2 / q, p.2)) p‖ ≤ C / (q * √q)` for all `p.2 ∈ Icc l r`. The Fréchet derivative norm controls both real partial derivatives in `(θ, s)` at order `O(q^{-3/2})`, matching `paper/sections/02-preliminaries.tex:192-194`.
- **Totalization warnings (divByZero, `Real.sqrt`).** Since `0 < l ≤ p.2` and `q` is eventually positive (`atTop`), all denominators (`2`, `q`, `q * √q`) and radicands (`2 * p.2 / q`, `q`) are strictly positive. Benign and intended.
- **Consumer fit.** `GE-S3-iterate` (`AnnularIteration.lean`) uses identical `chart`, `lift`, `close` and applies `annularScaling` to `large = Icc (π/(2*|b|)) (6*π/|b|)` (with `0 < π/(2*|b|) < 6*π/|b|`).

No defects found.

### GE-S3-iterate (`GrassmannianYangyang.annularIteration`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/cycles-GE-S3-iterate-review.log` (0 elisions) against `blueprint/nodes/GE-S3-iterate.md`, source passage (`paper/sections/02-preliminaries.tex:199-213`), statement input (`GE-D2-jet`), proof input (`GE-S3-scale`), and consumer (`GE-S3-resonance`).

- **Annuli and quantification.** Uses the exact same normal-form hypotheses and `chart`, `lift`, `close`, with `ann = Icc (π/|b|) (5*π/|b|)` (`J = [π/|b|, 5π/|b|]`) and `large = Icc (π/(2*|b|)) (6*π/|b|)` strictly containing `ann` inside `(0, ∞)`. Quantifies `∃ C : ℝ, 0 < C ∧ ∀ᶠ q : ℕ in atTop, ∀ G : Plane → Plane, lift q large G → ...`, with `C` independent of `q`, `G`, and `p = (θ, s)`.
- **All prefixes stay in `large`.** Concludes `∀ p : Plane, p.2 ∈ ann → ∀ j : ℕ, j ≤ q → (G^[j] p).2 ∈ large`, ensuring every prefix `0 ≤ j ≤ q` stays inside the enlarged compact annulus `large` (and hence inside `D` where `G` is smooth and lifts `F`).
- **Uniform C¹ error for the q-th iterate.** Concludes `close (G^[q]) (fun p ↦ (p.1 + q * a + b * p.2, p.2)) ann (C / √q)`, i.e. uniform `O_{C^1}(q^{-1/2})` error in both value and real Fréchet derivative on `ℝ × ann`, matching `paper/sections/02-preliminaries.tex:203-206`.
- **Totalization warnings (divByZero, `Real.sqrt`).** Since `b ≠ 0`, `p.2 > 0` on `large`, and `q` is eventually positive (`atTop`), all denominators (`2`, `|b|`, `2 * |b|`, `q`, `√q`) and radicands (`2 * p.2 / q`, `q`) are strictly positive. Benign and intended.
- **Consumer fit.** `GE-S3-resonance` (`ResonanceGraph.lean`) uses identical `chart`, `lift`, `ann`, `large` and universally quantifies over `G` with `lift q large G`.

No defects found.

### GE-S3-resonance (`GrassmannianYangyang.resonanceGraph`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/cycles-GE-S3-resonance-review.log` (0 elisions) against `blueprint/nodes/GE-S3-resonance.md`, source passage (`paper/sections/02-preliminaries.tex:215-220`), statement input (`GE-D2-jet`), proof input (`GE-S3-iterate`), and consumer (`GE-S3-action`).

- **Signed phase error for either sign of `b`.** For eventually all `q`, chooses `m : ℤ` with `(b / |b|) * (2 * π * m - q * a) ∈ Icc (2 * π) (4 * π)`. Since `b ≠ 0`, `b / |b| = sgn(b) ∈ {+1, -1}`, matching `2π ≤ sgn(b)(2πp - qα) ≤ 4π` (`paper/sections/02-preliminaries.tex:215-216`) for both `b > 0` and `b < 0` (at endpoints `s = π/|b|` and `s = 5π/|b|`, `bs = ±π, ±5π`, giving opposite endpoint signs in both cases).
- **Whole zero set is a unique smooth 2π-periodic graph.** For every `G` with `lift q large G`, supplies `h : ℝ → ℝ` satisfying `graph (G^[q]) m h`: `ContDiff ℝ ∞ h`, `Function.Periodic h (2 * π)`, `∀ t : ℝ, h t ∈ ann`, and `∀ t s : ℝ, s ∈ ann → ((G^[q] (t, s)).1 = t + 2 * π * m ↔ s = h t) ∧ 0 < b * deriv (fun y ↦ (G^[q] (t, y)).1) s`. The biconditional `↔` on all of `ℝ × ann` captures both existence and global uniqueness of the entire zero set of `Θ - θ - 2πm` on `ℝ × J` as the single graph `s = h(θ)`. The condition `0 < b * ∂_s Θ` asserts that `Θ_s` has the sign of `b` throughout `ℝ × J` for either sign of `b`.
- **Totalization warnings (divByZero, `Real.sqrt`).** Since `b ≠ 0`, `p.2 > 0` on `large`, and `q` is eventually positive (`atTop`), all divisions and square roots are on strictly positive arguments. Benign and intended.
- **Consumer fit.** `chart`, `lift`, `ann`, `large`, and `graph` match the frozen consumer `GE-S3-action` (`ZeroMeanDisplacement.lean`) verbatim.

No defects found.

### GE-S3-trace (`GrassmannianYangyang.positiveTrace`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/cycles-GE-S3-trace-review.log` (0 elisions) against `blueprint/nodes/GE-S3-trace.md`, source passage (`paper/sections/02-preliminaries.tex:233-246`), statement input (`GE-D2-return`), proof input (`GE-S3-action`), and frozen consumer (`GE-L3-local`).

- **Hypotheses and nondegeneracy.** Uses the exact same normal-form hypotheses `(F, a, b, D, hd, hz, hb, ha, hj, hs)`, `closes n x := 0 < n ∧ F^[n] x = x ∧ ∀ j < n, F^[j] x ∈ D`, and nondegeneracy hypothesis `∀ n x, closes n x → ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0` as the frozen consumer `GE-L3-local` (`LocalHyperbolicCycle.lean`).
- **Trace, least-period hyperbolicity, and cycle radius.** Concludes `∃ C : ℝ, 0 < C ∧ ∀ᶠ q : ℕ in atTop, ∃ x : ℂ, x ≠ 0 ∧ closes q x ∧ 2 < LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap ∧ ∀ j : ℕ, j < q → ‖F^[j] x‖ ≤ C / √q`. This matches `GE-S3-trace.md` Statement ("For every sufficiently large q there exists a closing point with trace greater than two for the qth derivative return, and all points of its cycle have radius O(q^(−1/2))") and `paper/sections/02-preliminaries.tex:233-246`. In particular:
  - `LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap` is the real trace of the 2×2 area-preserving linear map `D_x(F^q)` (which has `det = 1` by the chain rule along `closes q x`).
  - `2 < tr(D_x(F^q))` with `det = 1` implies `D_x(F^q)` is hyperbolic, and hyperbolicity automatically descends to the least-period return `D_x(F^d)` (`d ∣ q`, `D_x(F^q) = (D_x(F^d))^(q/d)` cannot have unit-modulus eigenvalues if its trace exceeds 2).
  - `x ≠ 0` (together with `F 0 = 0` from `hj 0`) keeps the cycle distinct from `0`, and `∀ j < q, ‖F^[j] x‖ ≤ C / √q` bounds the entire cycle at distance `O(q^{-1/2})` from the origin.
- **Totalization warnings (divByZero, `Real.sqrt`).** Occurs only in `b * ‖z‖^2 / 2` and `C / √q` with `q` eventually positive (`atTop`); benign and intended.
- **Consumer fit.** Feeds the frozen consumer `GE-L3-local` (`LocalHyperbolicCycle.lean`) directly: given `U ∈ 𝓝 (0 : ℂ)`, taking `q` large enough that `C / √q` fits in a ball inside `U` gives `x ≠ 0`, `closes q x`, `∀ j < q, F^[j] x ∈ U`, and `2 < |tr(D_x(F^q))|`.

No defects found.

## What was not checked

- Proofs, provider implementations, and axiom closures were not checked (scope is `statement` before the freeze; all four frozen targets currently hold `by sorry`).
- No full Lake build, parallel build, `lake update`, `cache get`, or edits under `formalization/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
