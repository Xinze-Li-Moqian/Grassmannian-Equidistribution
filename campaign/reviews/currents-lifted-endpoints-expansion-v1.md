# Currents · Lifted line endpoints v1 — expansion review

2026-12-13. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_e386d58f9e16`, Dispatch `ctx_d1e76c50f872`, session `orca_session_id:cd4bbbe7-7c4f-4aa0-89f4-6515e9588d0a`, terminal `structworker_fc46edca-a988-4394-873a-d4b6145bb689`, assigning lead Run `run_9f77944b8d22` (lead provenance `codex / gpt-6.2-sol / high`, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).

## Per-node verdicts

- `GE-S4-track` (`GrassmannianYangyang.uniformHyperbolicTracking`): **PASS**
- `GE-S4-end` (`GrassmannianYangyang.jointEndpointContinuity`): **FAIL**
- `GE-S4-diverge` (`GrassmannianYangyang.intersectingLinesDisjointEndpoints`): **PASS**

## Candidate receipt

```
commit 8b1f68b9ea03b646f6361817565056581d4cf8dc
sha256 262299a66a61719c7e9416dbcb3ac2ecb551f55a01036e18a399c4ca3f4c9cbf  blueprint/nodes/GE-S4-track.md
sha256 ddd9eb8dc8422dfad48034b25d23999980abf7b6d8765467d4771aaeac811558  blueprint/nodes/GE-S4-end.md
sha256 f449bf34b6b4acaeee3ddb84d09a55edb9cfc51598d07e9dab1494983df0cc97  blueprint/nodes/GE-S4-diverge.md
(computed by: campaign_ops.py receipt-hashes --commit 8b1f68b9ea03b646f6361817565056581d4cf8dc blueprint/nodes/GE-S4-track.md blueprint/nodes/GE-S4-end.md blueprint/nodes/GE-S4-diverge.md)
```

Working-tree blobs of all three candidate files matched `8b1f68b9ea03b646f6361817565056581d4cf8dc` (`git diff` empty before appending the three verdict lines).

Proof-layout check (rerun directly via `check_blueprint.py --proof-layout GE-S4-track GE-S4-end GE-S4-diverge`, matching `formalization_Yangyang/.lake/logs/currents-lifted-endpoints-expansion-layout.log`):

```
ok GE-S4-track: Proof layout as the sketch gate requires
ok GE-S4-end: Proof layout as the sketch gate requires
ok GE-S4-diverge: Proof layout as the sketch gate requires
```

Prevalidated frozen-statement print logs (verified via `check_blueprint.py --check-print`):

```
OK formalization_Yangyang/.lake/logs/currents-GE-S4-track-review.log: 9948 bytes uncompressed, sha256 f3159ad9946149d11076446fa359640f951b591e498597285937b9812bc85416; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/currents-GE-S4-end-review.log: 6477 bytes uncompressed, sha256 c18656579a5d7f342bd2faa90e78cf11cf54853a75c4653125c86ce5cc265929; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/currents-GE-S4-diverge-review.log: 4225 bytes uncompressed, sha256 402630e7660716eacc4c20b24bf858fb0c159e2d15792ec480e58708942c9a65; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### 1. `GE-S4-track` (`GrassmannianYangyang.uniformHyperbolicTracking`) — PASS

Checked against `paper/sections/04-currents.tex:65-71, 78-85`, `UniformHyperbolicTracking.lean`, `currents-GE-S4-track-review.log`, and frozen inputs `GE-S4-min` (`UniversalCoverMinimization.lean`), `GE-X-morseTracking` (`ExternalMorseTracking.lean`), and `GE-D1-*`.

- **Step 1 (Uniform metric comparison and quasigeodesic bounds):** Sound. `insert g (range gSeq)` is compact in `TauCeti.MetricCInfty` by `hSeq : Tendsto gSeq atTop (𝓝 g)`, `UnitSphere h` is compact and nonempty (from `x₀ : M` and `finrank ℝ B = 2`), and squared-norm evaluation is continuous and strictly positive on their product, giving `0 < m ≤ M₀ < ∞` and `λ = max(1, √M₀, 1/√m) ≥ 1`. Pullback via `UniversalCover.proj` preserves both pointwise norm comparisons and hence path-length/distance comparisons. A continuous lift `γ = e.symm ∘ c` of a base unit-speed `k`-geodesic is a unit-speed `k.universalCover x₀`-geodesic because `UniversalCover.proj` is a local Riemannian isometry (`isLocalRiemannianIsometry_universalCoverProj`), and `GE-S4-min` (`universalCoverMinimization`, all hypotheses satisfied on `UniversalCover x₀` with `k ∈ insert g (range gSeq)` and `NoConjugatePoints k`) yields `dist_k (γ s) (γ t) = |t - s|`. The frozen Poincaré `d` identity transfers this to `|t - s| / λ ≤ d (c s) (c t) ≤ λ * |t - s|`.
- **Step 2 (Explicit disk geometry and 64-factor Gromov product bound):** Verified algebraically in full.
  - Möbius identities `|m_a(x) - m_a(y)| = (1 - |a|²)|x - y| / (|1 - ā x||1 - ā y|)` and `1 - |m_a(x)|² = (1 - |a|²)(1 - |x|²)/|1 - ā x|²` hold on `disk` (and `1 - ā z ≠ 0` on the closed disk), giving invariance of `d`.
  - `t ↦ m_a⁻¹(tanh(t/2) u)` (`|u| = 1`) has unit speed `d(γ(s), γ(t)) = |t - s|` via `tanh(t/2) - tanh(s/2) = sinh((t - s)/2)/(cosh(t/2)cosh(s/2))` and distinct ideal ends `m_a⁻¹(±u) ∈ circle`.
  - Uniqueness of unit-speed rays from `a` with given end follows by moving `a` to `0`: `|w(t)| = tanh(t/2)` and `d(w(s), w(t)) = t - s` force `|w(t) - w(s)| = |w(t)| - |w(s)|` for `0 < s < t`, hence collinearity on a single radial half-line. Closed disk balls `closedBall a R` map to closed Euclidean disks of radius `tanh(R/2) < 1`, hence are compact.
  - Gromov product at `0`: using `exp(arsinh u) = u + √(u² + 1)`, `exp(d(x, 0)/2) = (1 + |x|)/√A_x` and `exp(d(x, y)/2) = (u_{xy} + √(u_{xy}² + A_x A_y))/√(A_x A_y)` cancel `√(A_x A_y)` to give the exact identity `exp(-(x, y)_0) = (u_{xy} + √(u_{xy}² + A_x A_y)) / ((1 + |x|)(1 + |y|))`.
  - Upper bound `≤ 4 m_{xy}` follows from `(1+|x|)(1+|y|) ≥ 1`, `A_x ≤ 2 r_x`, and `√(u² + 4 r_x r_y) ≤ u + 2√(r_x r_y)`.
  - Lower bound `≥ m_{xy}/8` follows from `(1+|x|)(1+|y|) ≤ 4`, `A_x ≥ r_x`, and the case split on `min(r_x, r_y)` vs `max(r_x, r_y)/2` (if `≥`, `√(r_x r_y) ≥ max/√2 ≥ max/2`; if `<`, `u_{xy} ≥ |r_x - r_y| > max/2`).
  - Combining with `m_{xz} ≤ 2 max(m_{xy}, m_{yz})` gives `exp(-(x, z)_0) ≤ 64 max(exp(-(x, y)_0), exp(-(y, z)_0))`, hence `min((x, y)_o, (y, z)_o) - log 64 ≤ (x, z)_o` for all `o ∈ disk` via `m_o`, with `δ = log 64 ≥ 0`.
- **Step 3 (Compact-segment Morse application):** Matches frozen `GE-X-morseTracking` (`externalMorseTracking`) at `C = 0`, `L = λ ≥ 1`, `δ = log 64 ≥ 0`, giving `hausdorffDist ≤ 92 λ² δ = D`. Compact nonempty images give attained matching points within `D` in both directions. (For the degenerate case `a = b`, the constant segment suffices; the exhaustions in Steps 4–5 use `n ≥ 1`, where endpoints are distinct since `d ≥ n/λ > 0`.)
- **Steps 4–5 (Exact ray and full-line exhaustion):** Verified all parameter bounds: `[0, D + λ s]` and `[0, λ(D + t)]` for half-lines (`L_n ≥ n/λ`), and `[-2D - λ|s|, 2D + λ|s|]` and `[-λ(2D + |t|), λ(2D + |t|)]` for the full line centered at a point `p_n ∈ closedBall(c(0), D)` (`a_n, b_n ≥ n/λ - D`). Continuity preserves the exact constant `D = 92 λ² δ`.
- **Step 6 (Endpoint identification and distinctness):** Verified `|x - y| ≤ sinh(D/2)√((1 - |x|²)(1 - |y|²))`, distinctness `a ≠ b` via `2(t - D)/λ² ≤ d(c(s_+), c(-s_-)) ≤ 2D` for large `t`, and identification/orientation-reversal of the full line's ends.

No defects found in `GE-S4-track`.

### 2. `GE-S4-end` (`GrassmannianYangyang.jointEndpointContinuity`) — FAIL

Checked against `paper/sections/04-currents.tex:74-89`, `JointEndpointContinuity.lean`, `currents-GE-S4-end-review.log`, `GrassmannianYangyang/Library/Measures/RadialFlow.lean`, `Mathlib/Topology/Homotopy/Lifting.lean`, and TauCeti's `ChartSectionTopology.lean`, `Section/Topology.lean`, and `Pullback/Topology.lean`.

- **Step 1 (Covering homotopy lift):** Sound. `GrassmannianYangyang.Library.Measures.continuous_geodesic_from_reference` (`RadialFlow.lean:75`) at `k = ⊤` (`1 ≤ ⊤`) directly supplies joint continuity of `(h, t, w) ↦ baseProjection h (geodesicFlow h t (radial r h w))` in `chartCkTopology ⊤ = TauCeti.MetricCInfty`. `IsCoveringMap.liftHomotopy` (`Mathlib/Topology/Homotopy/Lifting.lean:316-327`) requires no extra topological hypotheses on `A = ℝ × initial`. Evaluating `H(s, (t, z))` at `s * t` with initial lift `f(t, z) = z.2.1` satisfies `H(0, (t, z)) = p(z.2.1)` by the flow identity at `0`, footpoint preservation of `radial`, and the incidence condition of `initial`. At `t = 0`, `s ↦ H(s, (0, z))` is constant, so unique path lifting gives `L(0, z) = z.2.1`; evaluating at `s = 1` gives the jointly continuous lifted family `L : C(ℝ × initial, disk)`.
- **Step 2 (First countability of `initial`) — FAIL finding (wrong pinned API contract):**
  Step 2 states:
  > A finite collection of open chart frames covers the compact surface. The chart $C^\infty$ topology is induced by the corresponding finite family of section-coordinate topologies by `Bundle.ContMDiffRiemannianMetric.chartCkTopology_eq_induced_ofLE`. Each coordinate topology uses the compact-open topology for the countably many derivatives on the open chart. ... The finite product over frames and countable product over derivative orders have countable local bases, and the induced topology inherits first countability.

  This does **not** match the pinned TauCeti definitions:
  1. `Bundle.ContMDiffRiemannianMetric.chartCkTopology_eq_induced_ofLE` (`TauCeti/Geometry/Manifold/VectorBundle/Riemannian/ChartSectionTopology.lean:240`) identifies `chartCkTopology k` with `frameTopology I k e U hU`, which is induced by `ContMDiffSection.frameTopology` (`TauCeti/Geometry/Manifold/VectorBundle/Section/Topology.lean:90-91`).
  2. `ContMDiffSection.frameTopology` is induced by `ContMDiffSection.frameJet` (`Section/Topology.lean:68-70`), whose codomain is
     `∀ (i : ι) (x : U i) (m : {m : ℕ // m ≤ n}), C(↥(I.target ∩ I.symm ⁻¹' (chartAt H x).target), E [×(m : ℕ)]→L[𝕜] F)`.
  3. Because the product still indexes over every point `x : U i` of the open sets `U i : Opens M` (uncountably many), choosing a finite index type `ι` does **not** yield a finite-by-countable product or a countable local basis from `chartCkTopology_eq_induced_ofLE`.

  **Required fix (pinned TauCeti API already available):** Replace `chartCkTopology_eq_induced_ofLE` with either:
  - `Bundle.ContMDiffRiemannianMetric.chartCkTopology_eq_induced` (`TauCeti/Geometry/Manifold/Riemannian/Pullback/Topology.lean:373`) applied to a finite set `S : Set M` (`S.Finite`, by `CompactSpace M`) whose chart domains cover `M`, which genuinely expresses `chartCkTopology ⊤` as `.induced (fun g (x : S) (m : {m : ℕ // (m : ℕ∞) ≤ ⊤}) ↦ g.chartMetricDerivative x m) inferInstance` — a finite × countable product of compact-open spaces on the open chart targets `(extChartAt I x).target`, where a countable compact exhaustion of each open chart target yields a countable local basis; or
  - even more directly, `Bundle.ContMDiffRiemannianMetric.exists_finset_tendsto_chartCk_iff` (`TauCeti/Geometry/Manifold/Riemannian/Pullback/Topology.lean:408`), which gives a single `s : Finset M` and fixed compact sets `K x ⊆ (extChartAt I x).target` characterizing `Tendsto g l (𝓝 g₀)` by uniform convergence of `iteratedFDeriv ℝ m (chartMetric x)` on `K x` for all `x ∈ s` and `m : ℕ`, yielding a countable local basis directly without needing a compact exhaustion.

  The remaining first-countability claims for `disk`, `UnitSphere r` (via local bundle trivializations on the second-countable manifold `M`), product, and subtype `initial` are sound.
- **Steps 3–4 (Tracking transfer and sequential endpoint identification):** Sound. Exact hypotheses of `GE-S4-track` are met on `gSeq n = (z n).1`, `g = z.1`, with the same `h₀` and `e`. Explicit disk ray parametrization `m_{a_n}⁻¹(tanh(t/2) m_{a_n}(b_n))` converges uniformly on compact subsets of `[0, ∞)` along a convergent endpoint subsequence. The parameter bounds `[0, D + λ s]` and `[0, λ(D + t)]` transfer tracking to the limit; the Euclidean separation bound and uniqueness of limits in `ℂ` identify the cluster point with `(endpoint z).2` (and similarly `(endpoint z).1` for `ε = -1`), so compactness of `circle` gives full sequential convergence and continuity into `orderedEnds`.

### 3. `GE-S4-diverge` (`GrassmannianYangyang.intersectingLinesDisjointEndpoints`) — PASS

Checked against `paper/sections/04-currents.tex:91-99`, `audit/CLOSING_LEMMA.md:198-199`, `IntersectingLinesDisjointEndpoints.lean`, `currents-GE-S4-diverge-review.log`, and frozen inputs `GE-S4-track` and `GE-S4-min`.

- **Step 1 (Common end → bounded equal-time distance):** Sound. Translating parameters to the crossing `c₁(0) = d₁(0) = x_*`, applying `GE-S4-track` to the constant sequence `g`, and using disk ray uniqueness yields `d(c₁(ε₁ t), d₁(ε₂ s)) ≤ 2D` for matching times `s(t) ≥ 0`. Lifted metric comparison between `g` and `h` yields `dist_g(γ₁(t), γ₂(s)) ≤ C`. Minimization (`GE-S4-min`) gives `|t - s| ≤ C` and hence `dist_g(γ₁(t), γ₂(t)) ≤ 2C`. Distinctness of `range c ≠ range d` forces distinct initial unit directions `v₁ ≠ v₂` (opposite directions `v₁ = -v₂` remain allowed and are handled cleanly in Step 4).
- **Step 2 (Wronskian and `∫₁^∞ j⁻² < ∞`):** Sound. `GE-S4-min` gives global bijectivity of `exp_o`, and `NoConjugatePoints g` (lifted by local Riemannian isometry `UniversalCover.proj`) gives local invertibility of `d(exp_o)` everywhere, polar Gauss lemma `dr² + j(r, θ)² dθ²`, scalar Jacobi equation `j'' + K j = 0` with `j(0) = 0`, `j'(0) = 1`, and `j > 0` for `r > 0`. The shifted solution `b` with `b(-1) = 0`, `b'(-1) = 1` satisfies `b > 0` for `r > -1` (again by `NoConjugatePoints g`), constant Wronskian `W = j' b - j b' = b(0) > 0`, `(b/j)' = -b(0) j⁻²`, and `∫₁^R j⁻² ≤ b(1)/(b(0) j(1))` uniformly for all `R ≥ 1`.
- **Step 3 (Riccati bound and `j(r, θ) → ∞`):** Verified every constant. Compactness of `M` gives a global bound `|K| ≤ K₀` on `UniversalCover x₀`. For `r₀ ≥ 1`, `j > 0` on `[r₀ - 1/2, r₀ + 1/2] ⊆ [1/2, ∞)`. With `u = j'/j`, `u' = -u² - K`. For `A > max(4, √(2 K₀))`, `u(r₀) < -A` implies `u' ≤ -u²/2 < 0` while `u ≤ -A`, retaining `u < -A` on `[r₀, r₀ + 1/2]`; setting `v = -u > A > 4` gives `(1/v)' ≤ -1/2`, so `1/v(r₀ + 1/2) ≤ 1/v(r₀) - 1/4 < 0`, contradicting `v > 0`. Applying the same argument to `w(s) = -u(r₀ - s)` on `[0, 1/2]` bounds `u(r₀) ≤ A`, hence `|j'| ≤ A j` for all `r ≥ 1`. Along any bounded subsequence `j(r_n) ≤ M₁` with `r_{n+1} ≥ r_n + 1`, `j ≤ M₁ e^A` on `[r_n, r_n + 1]`, contradicting Step 2. Hence `j(r, θ) → ∞` for every fixed `θ`.
- **Step 4 (Angular lift, winding lower bound, and Fatou):** Sound. Any piecewise smooth connector of length `≤ B` between `γ₁(T)` and `γ₂(T)` (`T > B`) stays in `r ∈ [T - B, T + B] ⊆ (0, ∞)` by the triangle inequality, so it avoids `o` and admits a continuous real angular lift `θ`. Continuity of `j` makes `m_R(θ) = inf_{r ≥ R} j(r, θ) = inf_{q ∈ ℚ ∩ [R, ∞)} j(q, θ)` measurable and `m_R(θ) → ∞` pointwise by Step 3. The continuous `2π`-periodic weight `w(θ) = min_{r ∈ [T-B, T+B]} j(r, θ) ≥ m_{T-B}(θ) ≥ 0` bounds path length below by `∫ w(θ(u)) |θ'(u)| du ≥ |F(θ(1)) - F(θ(0))|` where `F' = w`. Because `w ≥ 0` is `2π`-periodic, any integer winding `k ∈ ℤ` only adds nonnegative periods, giving length `≥ min(∫_{arc₁} m_{T-B}, ∫_{arc₂} m_{T-B})`. Both complementary arcs between distinct angles have positive length, so Fatou's lemma sends both integrals to `+∞` as `T → ∞`, contradicting `B`.

No defects found in `GE-S4-diverge`.

## Suggested reusable internal child contracts

Only where a faithful sketch benefits from shared or cleanly isolated subcontracts:

1. **Uniform lifted metric comparison** (reused by `GE-S4-track` Step 1 and `GE-S4-diverge` Step 1): for a compact set `K ⊆ SmoothMetric B M` and fixed `h : SmoothMetric B M`, a common `λ ≥ 1` giving `d_k(x, y)/λ ≤ d_h(x, y) ≤ λ d_k(x, y)` on `UniversalCover x₀` for all `k ∈ K`.
2. **Poincaré disk geometry, ray uniqueness, and Gromov-product hyperbolicity** (reused by `GE-S4-track` Steps 2 & 6, `GE-S4-end` Steps 3 & 4, and `GE-S4-diverge` Step 1): Möbius isometries `m_a`, explicit unit-speed lines/rays `m_a⁻¹(tanh(t/2) u)`, ray uniqueness from `(a, b) ∈ disk × circle`, compactness of closed disk balls, Euclidean separation bound `|x - y| ≤ sinh(D/2)√((1 - |x|²)(1 - |y|²))`, and `δ = log 64` Gromov-product hyperbolicity.
3. **2D polar-coordinate ray divergence without conjugate points** (internal to `GE-S4-diverge` Steps 2–4): given `NoConjugatePoints g`, two unit-speed lifted rays from `o ∈ UniversalCover x₀` with distinct initial velocities satisfy `dist_g(γ₁(T), γ₂(T)) → ∞` as `T → ∞`.

## What was not checked

- Per the task instructions, no Lake build, Lean type-checking, or Lean proof changes were run; `check_blueprint.py --review` was not run to completion (avoiding Lake builds), and frozen statements were inspected directly from the `.lean` source files and prevalidated print logs (`currents-GE-S4-{track,end,diverge}-review.log`).
- TauCeti's internal `Gauss/Polar` and `Jacobi/TwoDim` theorem signatures were confirmed present in the pinned checkout but not individually matched line-by-line against `GE-S4-diverge` Steps 2–4, since `GE-S4-diverge` leaves them as internal obligations rather than pinning specific declaration names.
