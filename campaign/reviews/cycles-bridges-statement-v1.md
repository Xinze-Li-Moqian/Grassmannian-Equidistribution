# Cycles · Bridges statement v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_4b7d9f5437ed`, Dispatch `ctx_7b1d96c37203`, session `orca_session_id:8fb12dac-5b1a-46f5-aae1-d88817dd71be`, terminal `structworker_39930c60-c757-473f-9a7d-030684069799` (assigning lead coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-L3-local` (`GrassmannianYangyang.localHyperbolicCycle`): **PASS**
- `GE-S3-action` (`GrassmannianYangyang.zeroMeanDisplacement`): **PASS**

## Candidate receipt

```
commit 81279de0f85d85f122ab89efa6531a5dc49c4d8f
sha256 51ea43861910dab782a5a8f26a6404a5f49e041fa5d2cc2c2ed0daa278fbb08e  blueprint/nodes/GE-L3-local.md
sha256 b2526f48226a899c7036538217f6ec3448782f13a8e71dc0556b7f1df74804d0  blueprint/nodes/GE-S3-action.md
sha256 7c3e55c729f615f61698222706562c427d01afbab83793e113faafbab9cfbf2f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalHyperbolicCycle.lean
sha256 f301c940f956abf8fa1b675fbf29ecf5ddfec315a5af5e9c8022c5ac5a44ee4f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroMeanDisplacement.lean
(computed by: campaign_ops.py receipt-hashes --commit 81279de0f85d85f122ab89efa6531a5dc49c4d8f blueprint/nodes/GE-L3-local.md blueprint/nodes/GE-S3-action.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalHyperbolicCycle.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroMeanDisplacement.lean)
```

Working-tree blobs of all four candidate files matched `81279de0f85d85f122ab89efa6531a5dc49c4d8f` (`git diff 81279de0f85d85f122ab89efa6531a5dc49c4d8f -- ...` was empty prior to appending the two Review log lines).

Validated print logs (generated sequentially via `check_blueprint.py --root ../blueprint --review <ID>` from formalization_Yangyang, one Lean process at a time, and validated via `check_blueprint.py --root blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/cycles-GE-L3-local-review.log: 3242 bytes uncompressed, sha256 5a62309828ac03e5cb2f0dc17f1722dfe674fb2c3df1c0a9ed90b41a967943f4; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/cycles-GE-S3-action-review.log: 4610 bytes uncompressed, sha256 caaa656e5668a14796a20f78f676ffda40e99603f606be3514ddfc5cb79c249b; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-L3-local (`GrassmannianYangyang.localHyperbolicCycle`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/cycles-GE-L3-local-review.log` (0 elisions) against `blueprint/nodes/GE-L3-local.md`, source passages (`overleaf/sections/03-conjugate-points.tex:101-109`, `paper/sections/02-preliminaries.tex:168-171, 173-247`), statement inputs (`GE-D2-jet`, `GE-D2-return`), proof input (`GE-S3-trace`), consumer (`GE-S3-hyper`), and strict library reference (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean`).

- **Cubic Birkhoff normal form and area preservation.** Quantifies over `(F : ℂ → ℂ)`, `(a b : ℝ)`, open `D : Set ℂ` with `0 ∈ D`, `b ≠ 0`, irrational rotation `∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n * a : ℝ)) ≠ 1`, vanishing real Taylor derivatives `∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b * ‖z‖^2 / 2 : ℝ)) * z) (0 : ℂ) = 0` (which for `j = 0` implies `F 0 = 0`, fixing the origin), and `∀ x ∈ D, ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1`. This matches `GE-L3-local` Conventions and the elliptic normal-form clause of `GE-D2-jet` (with `α = 2πa_jet`, `b = 4πβ₀₀` translating Contreras's turns convention `a_jet + β₀₀ |z|²` to `a + b |z|²/2`, and `(fderiv ℝ F x).det = 1` matching preservation of `dx ∧ dy` on `ℂ ≃ ℝ²`). Smoothness plus `det = 1` on open `D` automatically ensures `F` is a local diffeomorphism on `D`.
- **Closing cycles and nondegeneracy.** `closes n x` requires `0 < n ∧ F^[n] x = x ∧ ∀ j < n, F^[j] x ∈ D`, keeping every prefix inside the chart `D`. The hypothesis `∀ (n : ℕ) (x : ℂ), closes n x → ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0` is equivalent to `D_x(F^n)` having no eigenvalue `1` for every positive closing iterate (including repeated cycles), matching `overleaf/sections/03-conjugate-points.tex:105-107` and `GE-D2-return`.
- **Conclusion and real area-one trace criterion.** For every `U ∈ 𝓝 (0 : ℂ)`, concludes `∃ (q : ℕ) (x : ℂ), x ≠ 0 ∧ closes q x ∧ (∀ j < q, F^[j] x ∈ U) ∧ 2 < |LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap|`. Since `F 0 = 0` and `F^[q] x = x`, `x ≠ 0` ensures the entire cycle is distinct from `0`, and `∀ j < q, F^[j] x ∈ U` places the entire cycle inside `U`. By the chain rule along `closes q x`, `det(D_x(F^q)) = 1`; for a 2×2 real area-preserving linear map on `ℂ`, `|tr| > 2` is equivalent to having real distinct multipliers off the unit circle (hyperbolicity), and hyperbolicity descends to the least-period return since a power of its derivative is hyperbolic.
- **Totalization warning (divByZero).** Occurs only in `b * ‖z‖^2 / 2` (division by nonzero constant `2`); intended.
- **Producer/consumer fit.** Directly consumes `GE-S3-trace` (`PositiveTrace.lean`, whose `2 < trace` immediately implies `2 < |trace|`) and supplies `GE-S3-hyper` (`NearbyHyperbolic.lean`) via `GenericJets` (`GE-D2-jet`).

No defects found.

### GE-S3-action (`GrassmannianYangyang.zeroMeanDisplacement`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/cycles-GE-S3-action-review.log` (0 elisions) against `blueprint/nodes/GE-S3-action.md`, source passage (`paper/sections/02-preliminaries.tex:219-231`), statement input (`GE-D2-jet`), proof input (`GE-S3-resonance`), and consumer (`GE-S3-trace`).

- **Lifted angular chart and equivariance.** Uses the exact same normal-form hypotheses `(F, a, b, D, hd, hz, hb, ha, hj, hs)` as `GE-L3-local`, `GE-S3-resonance`, and `GE-S3-trace`, and the identical `chart`, `lift`, `ann = Icc (π/|b|) (5*π/|b|)`, `large = Icc (π/(2*|b|)) (6*π/|b|)`, and `graph` definitions as `GE-S3-resonance` (`ResonanceGraph.lean`). In `chart q p = (√(2*p.2/q) : ℂ) * Complex.exp (Complex.I * p.1)`, `p = (θ, s)` corresponds to `z = √(2s/q) e^{iθ}` (`paper/sections/02-preliminaries.tex:189`). In `lift q large G`, `chart q (G p) = F (chart q p)`, `0 < (G p).2`, and `|(G p).1 - p.1 - a| < π` automatically force `2π`-equivariance `G (θ + 2π, s) = ((G (θ, s)).1 + 2π, (G (θ, s)).2)` on `large`.
- **Area primitive, telescoping, and mean-zero integral.** Quantifies `∀ᶠ q : ℕ in atTop, ∀ G : Plane → Plane, lift q large G → ∀ (m : ℤ) (h : ℝ → ℝ), graph (G^[q]) m h → (∫ t in (0:ℝ)..2*π, (G^[q] (t,h t)).2 - h t) = 0`. For sufficiently large `q` (depending only on `F, a, b, D`), the uniform `O(q^{-3/2})` step estimate keeps all `q` iterates starting on `ann` inside `large` and inside a small convex disk `B₀ ⊂ D` with `F(B₀) ⊂ D`. On `B₀`, `F^* λ_q - λ_q` (with `λ_q = s dθ = q(x dy - y dx)/2`) is closed by `det(DF) = 1` and hence exact; telescoping over `q` steps along the smooth `2π`-periodic closed curve `t ↦ chart q (t, h t)` where `(G^[q] (t, h t)).1 = t + 2π m` yields `∫_0^{2π} ((G^[q] (t, h t)).2 - h t) dt = 0`. Smoothness of `G` on `large` and `h` into `ann` ensures the integrand is `C^∞` (hence interval-integrable on `[0, 2π]`, avoiding any non-integrable default value). Works identically for both `b > 0` and `b < 0`.
- **Totalization warnings (divByZero, `Real.sqrt`).** Since `b ≠ 0` and `q` is eventually positive (`atTop`), all denominators `2`, `|b|`, `2 * |b|`, and `q` are strictly positive, and `2 * p.2 / q > 0` on `large` and `G(large)`. Both warnings are benign and intended.
- **Producer/consumer fit.** Matches `GE-S3-resonance` (`ResonanceGraph.lean`) verbatim on `chart`, `lift`, `ann`, `large`, `graph`, so `GE-S3-trace` can feed the resonance graph directly into `zeroMeanDisplacement`.

No defects found.

## What was not checked

- Proofs, provider implementations, and axiom closures were not checked (scope is `statement` before the freeze; both frozen targets currently hold `by sorry`).
- No full Lake build, parallel build, `lake update`, `cache get`, or edits under `formalization/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
