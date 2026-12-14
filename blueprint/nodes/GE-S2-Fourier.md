---
id: GE-S2-Fourier
kind: step
status: accepted
source: "§2 eq:fourier (overleaf/sections/02-preliminaries.tex:158) · overleaf/sections/02-preliminaries.tex:146-165 · paper/sections/02-preliminaries.tex:89-100"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-frame, GE-X-blpSmoothProjection, GE-X-blpExpansion, GE-D1-liouville]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.transportModes
lean_module: GrassmannianYangyang.Frozen.Paper.TransportModes
lean_fingerprint: n1:000000005c661198
provider_target: GrassmannianYangyang.Provider.transportModes
provider_module: GrassmannianYangyang.Provider.Paper.TransportModes
layer: paper
---

# GE-S2-Fourier: Raising and lowering transport

## Statement

With η±=(X∓iH)/2, η± maps degree k to k±1 and (Xu)ₖ=η₊uₖ₋₁+η₋uₖ₊₁ for every integer k. Test the bracket identity against single modes.

For every scalar distribution u the transport equation is equivalent to η₊u_{k−1}+η₋u_{k+1}=0 for every integer k.

## Conventions

With complex bilinear testing relative to Liouville probability, ⟨uₖ,φ⟩=⟨u,φ₋ₖ⟩. The formal transpose of each η± is −η± since X,V preserve Liouville and so does their bracket.

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Express the horizontal derivative `H = [V, X]` in any smooth `AngularFrame` chart using the Lie bracket relation from `GE-S2-frame` (`orientedFrameBrackets`) and Schwarz symmetry of second derivatives. Deduce that translating the chart angle by `t` rotates `(X, H)` by angle `t`, so the complex ladder operators `η_s = (X - s i H) / 2` (`s ∈ {1, -1}`) satisfy the exact rotation equivariance `(η_s f)(R_t z) = e^{i s t} η_s(f ∘ R_t)(z)`. Differentiate under the normalized angular integral to obtain the fundamental commutation law `dualMode o k (η_s f) = η_s (dualMode o (k + s) f)` on smooth tests, then deduce mode shifting, the transport decomposition of `u(X(dualMode o k f))`, and the equivalence with `WeakFirstIntegral o u` via `GE-X-blpSmoothProjection` and `GE-X-blpExpansion`.

### Step 1: Chart expression of the horizontal derivative via `GE-S2-frame`

For any smooth test `f` (`SmoothTest o f`) and any smooth `AngularFrame` `c` containing `z`, `horizontalDerivative o f z = fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (c.H ι (c.chart ι z))`, and `η_s f` is again a smooth test.

Justification: In the chart `c.chart ι`, `flowDerivative f` is `fderiv ℝ F y (c.X ι y)` (`flowDerivative_in_chart`) and `verticalDerivative o f` is `fderiv ℝ F y (ι (0, 1))` (`verticalDerivative_in_chart`), where `F = f ∘ (c.chart ι).symm`. Differentiating `V(X f) - X(V f)` at `w = c.chart ι z`, the second-derivative terms cancel by symmetry of the second Fréchet derivative (`ContDiffAt.isSymmSndFDerivAt`), leaving `fderiv ℝ F w (fderiv ℝ (c.X ι) w (ι (0, 1)))`. Transporting `lieBracket ℝ V X = H` from `GE-S2-frame` (`GrassmannianYangyang.orientedFrameBrackets`) along the linear equivalence `ι : B × ℝ ≃L[ℝ] ℰ` identifies `fderiv ℝ (c.X ι) w (ι (0, 1))` with `c.H ι w`. Smoothness of `horizontalDerivative o f` and `η_s f` follows immediately from `SmoothTest.flowDerivative`, `SmoothTest.vertical`, and linearity.

### Step 2: Rotation equivariance of `η_s` and differentiation under the angular integral

For every smooth test `f`, `k : ℤ`, and `s ∈ {1, -1}`, `dualMode o k (η_s f) = η_s (dualMode o (k + s) f)`.

Justification: Shifting the angular coordinate by `t` leaves the horizontal base lifts unchanged and adds `t` to the angle coordinate, so `c.X ι (w + t • ι (0, 1)) = cos t • c.X ι w + sin t • c.H ι w` and `c.H ι (w + t • ι (0, 1)) = -sin t • c.X ι w + cos t • c.H ι w`. Comparing derivatives of `f` in `c.shift t` with derivatives of `f ∘ rotate o t` in `c` gives `(η_s f)(rotate o t z) = e^{i s t} η_s(f ∘ rotate o t)(z)` for `s ∈ {1, -1}`. Meanwhile, converting `dualMode o (k + s) f` to an interval integral on `Ioc 0 (2 * π)` and applying `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (with uniform bound from compactness of `closedBall 0 δ × Icc 0 (2 * π)` and joint continuity of the shifted chart derivative) pulls `flowDerivative` and `horizontalDerivative` inside the `AddCircle.haarAddCircle` integral; combining with `AddCircle.fourier s t = e^{i s t}` and `AddCircle.fourier_add` yields `dualMode o k (η_s f) = η_s (dualMode o (k + s) f)`.

### Step 3: Mode-shifting and bilinear transport decomposition

For every distribution `u`, `k : ℤ`, and `s ∈ {1, -1}`, the functional `f ↦ -mode k (η_s f)` has mode `k + s`, and for every smooth test `f`, `u (flowDerivative (dualMode o k f)) = mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f)`.

Justification: By `GE-X-blpSmoothProjection` (`externalSmoothProjection`), `dualMode o m f` is a smooth test whenever `f` is. Applying Step 2 twice together with idempotence `dualMode_dualMode` gives `dualMode o k (η_s (dualMode o (k + s) f)) = η_s (dualMode o (k + s) (dualMode o (k + s) f)) = η_s (dualMode o (k + s) f) = dualMode o k (η_s f)`, proving the `HasMode` identity. For the transport decomposition, `flowDerivative h = η 1 h + η (-1) h` pointwise; setting `h = dualMode o k f`, rewriting `η 1 (dualMode o k f) = dualMode o (k - 1) (η 1 f)` and `η (-1) (dualMode o k f) = dualMode o (k + 1) (η (-1) f)` by Step 2, and applying additivity of the distribution `u` yields `u (flowDerivative (dualMode o k f)) = mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f)`.

### Step 4: Equivalence with the weak first-integral equation via `GE-X-blpExpansion`

`WeakFirstIntegral o u` holds if and only if `mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f) = 0` for all `k : ℤ` and smooth tests `f`.

Justification: In the forward direction, `WeakFirstIntegral o u` gives `u (flowDerivative (dualMode o k f)) = 0` since `dualMode o k f` is smooth (`GE-X-blpSmoothProjection`), and Step 3 yields the mode sum vanishing. Conversely, for any smooth test `h`, applying `GE-X-blpExpansion` (`externalModeExpansion`) to `u` and `fun z ↦ conj (h z)` together with `dualMode_conj` gives `HasSum (fun k : ℤ ↦ mode k h) (u h)`. Applying this to the smooth tests `η 1 f` and `η (-1) f`, reindexing by `k ↦ k - 1` (`Equiv.subRight 1`) and `k ↦ k + 1` (`Equiv.addRight 1`), and adding via `HasSum.add` yields `HasSum (fun k ↦ mode (k - 1) (η 1 f) + mode (k + 1) (η (-1) f)) (u (η 1 f) + u (η (-1) f))`. Because every summand vanishes by hypothesis, uniqueness of `HasSum` gives `u (η 1 f) + u (η (-1) f) = 0`, and additivity of `u` gives `u (flowDerivative f) = 0`.

## Lean correspondence

Provider `GrassmannianYangyang.Provider.transportModes` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean` (`layer: paper`) proves `GE-S2-Fourier` (`GrassmannianYangyang.transportModes`) directly from `GE-S2-frame` (`GrassmannianYangyang.orientedFrameBrackets`), `GE-X-blpSmoothProjection` (`GrassmannianYangyang.externalSmoothProjection`), and `GE-X-blpExpansion` (`GrassmannianYangyang.externalModeExpansion`), conditional only on external stubs `GE-X-blpSmoothProjection` and `GE-X-blpExpansion`.

- Reference ingredients in `formalization/` (read as source only):
  - `GrassmannianEquidistribution.Surface.dualMode_turn` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:51` at `836d63c`)
  - `GrassmannianEquidistribution.Surface.flowDerivative` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:56` at `836d63c`)

## Open issues

The displayed projection identity is the general interface. The positive-mode Szegő argument remains a separate specialization.

## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
- 2026-12-14 | reviewer: ctx_274e41bae513 | scope: acceptance | verdict: pass | campaign/reviews/fourier-transport-acceptance-v1.md
