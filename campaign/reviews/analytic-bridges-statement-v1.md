# Independent Statement Review: `analytic-bridges-statement-v1`

## Provenance and Scope

- **Package**: `analytic`
- **Stage / Scope**: `statement` (pre-freeze independent review)
- **Reviewer**: `ctx_c76aff2037d2` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_8cd6ad0d8e4d`, Dispatch `ctx_c76aff2037d2`, Orca session `orca_session_id:838db342-623f-4d92-aded-8ba1ff0ba49c`, terminal handle `structworker_10a0c015-3c35-44f0-bd93-30407aff7073`)
- **Independence**: Confirmed. Package contributors recorded in launches are `codex` (`codex/gpt-6.3-astra`); this reviewer authored nothing in `analytic`.
- **Candidate commit**: `accd02dcce129a0ccc0df8da8befced8cb3e246f` (*Prepare analytic statement candidates for review* on `formalize-thm11`). Verified `git diff accd02dcce129a0ccc0df8da8befced8cb3e246f` was empty on all 8 target node and Lean files prior to appending review log lines.
- **Lake directory**: `formalization_Yangyang/`
- **Checker**: `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review <ID>` executed sequentially (one Lean process at a time) for all 4 targets; all 4 prints completed with exit code 0, zero elisions (`⋯`), and no printer fallback markers.
- **Primary source**: `overleaf/sections/03-conjugate-points.tex:93-98`, `paper/sections/03-conjugate-points.tex:159-199`, `paper/main.pdf` (sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Candidate File Hashes

Computed by `campaign_ops.py receipt-hashes --commit accd02dcce129a0ccc0df8da8befced8cb3e246f`:

| File | SHA256 |
| --- | --- |
| `blueprint/nodes/GE-P3.4.md` | `eb2ad4fbd42304fb213d9fca03b775535aeec800fd5f40270cca77cf11a2b422` |
| `blueprint/nodes/GE-S3-stable.md` | `9cff4ec40a21cad3d364ea2d60c9faae2fd36aa6a4fa1d2b9a7fdde42d8d32e0` |
| `blueprint/nodes/GE-S3-transverse.md` | `42b5cd0b800635faf73a0fb00e621e67a1a22f286d0b28d61562482870f61669` |
| `blueprint/nodes/GE-S3-factor.md` | `320a43939dee968765298cb1eb4a3fde381f708f6b6f8f9da5ba705c6419dc2a` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticRigidity.lean` | `2c331d488da264daa7a748eeec26947fb713f4ff0fd994dcec23d44ea396eb27` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableChart.lean` | `58d89df1cd23f1166adf743600396050219231d3b5dae024d9a67f9c3642c139` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean` | `fd1806b20dd23fa866135d9505569fce5a3527b3a974ace1b550b55ccda65372` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ZeroGerm.lean` | `b8327105c662185206fddc71344aec246e622b43d324d09665fe824e4d79eb00` |

## Verdict Summary

| Node | Lean Declaration | Verdict | Key Finding |
| --- | --- | --- | --- |
| `GE-P3.4` | `GrassmannianYangyang.analyticRigidity` | **PASS** | Faithful to `prop:analytic` (`overleaf/sections/03-conjugate-points.tex:93-98`, `paper/sections/03-conjugate-points.tex:159-164`); closed connected oriented real-analytic surface, real-analytic metric, hyperbolic `MarkedOrbit` with negative smooth compactly supported `normalIndex` variation and off-orbit `HasTransverseHomoclinic`, concluding `admissible g = {liouville g}`; directly matches consumer `GE-S3-descend`. |
| `GE-S3-stable` | `GrassmannianYangyang.stableChart` | **PASS** | Faithful to `paper/sections/03-conjugate-points.tex:176-181`; given real-analytic `g` and hyperbolic `MarkedOrbit a`, produces a `FlowCoordinates` chart `e` satisfying `ReturnChart`, `AnalyticAt` Poincaré return (with `e.poincare a.period 0 = 0` by `FlowCoordinates.poincare_zero`), `ContMDiffAt ... ω` slice into `TangentBundle`, and a radius `r > 0` where `trappedStable (e.poincare a.period) r ↔ x.2 = 0` near `0`; matches consumer `GE-S3-transverse` verbatim. |
| `GE-S3-transverse` | `GrassmannianYangyang.crossings` | **PASS** | Faithful to `paper/sections/03-conjugate-points.tex:186-192`; takes the exact chart `e` and witnesses `he` from `GE-S3-stable` together with `HasTransverseHomoclinic`, and produces an injective sequence `x : ℕ → ℝ` tending to `0` with `x n ≠ 0` and `C^1` transverse arcs `c` (`c 0 = (x n, 0)`, `(deriv c 0).2 ≠ 0`) lying in the global unstable manifold (`Approaches ... atBot`); allows negative multipliers and feeds `GE-S3-factor` in `GE-P3.4`. |
| `GE-S3-factor` | `GrassmannianYangyang.zeroGerm` | **PASS** | Faithful to `paper/sections/03-conjugate-points.tex:181-193`; complex-valued real-analytic germ `f : ℝ × ℝ → ℂ` at `0` vanishing along `y = 0` near `0` and with off-axis zeros accumulating at a punctured-neighborhood frequent set of `(x, 0)` vanishes in a neighborhood of `0`; strictly accommodates transverse crossing arcs from `GE-S3-transverse` and matches `GE-P3.4`. |

---

## Node-by-Node Review

### 1. `GE-P3.4` (`GrassmannianYangyang.analyticRigidity`) — **PASS**

- **Source**: `overleaf/sections/03-conjugate-points.tex:93-98`, `paper/sections/03-conjugate-points.tex:159-164`:
  > Let $g$ be a real-analytic metric on a closed connected oriented surface. Suppose its geodesic flow has a hyperbolic periodic orbit $\Gamma$ admitting a negative compactly supported index variation and a transverse homoclinic. Then $\mathcal P_g = \{m_g\}$.
- **Elaborated Lean Statement (`--review GE-P3.4`)**:
  - Ambient manifold: `{B : Type u_1}` with 2D real inner product space (`Fact (finrank ℝ B = 2)`), `{M : Type u_2}` compact, T2, second-countable, connected, Borel measurable, smooth (`IsManifold 𝓘(ℝ, B) ∞ M`) and real-analytic (`IsManifold 𝓘(ℝ, B) ω M`) manifold modeled on `B`, with an orientation `o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)`. (`ConnectedSpace M` implies `Nonempty M`.)
  - Metric: `g : SmoothMetric B M` with `ha : g.IsAnalytic` (`ContMDiff` of regularity `ω` of the metric tensor section in the analytic atlas).
  - Orbit and hypotheses: `a : MarkedOrbit g` (`(geodesicFlow g).PeriodicTrajectory`), smooth compactly supported `b : ℝ → ℝ` (`ContDiff ℝ ∞ b`, `HasCompactSupport b`), and conjunction `hm`:
    1. `g.HyperbolicReturn a.point a.period` (no Floquet multiplier of norm `1`, allowing negative multipliers and non-primitive periods);
    2. `normalIndex g a.point b < 0` (where `normalIndex` integrates `(deriv b t)^2 - (scalarCurvature / 2) * (b t)^2`, matching Gaussian curvature $K = R/2$ on a surface);
    3. `g.HasTransverseHomoclinic a.point` (an off-orbit point `q ∉ g.flow.orbit a.point` with `Approaches` in forward and backward time and `g.transverse a.point a.point q` via `TransverseBranches`).
  - Conclusion: `admissible g = {liouville g}`.
- **Consumer Check (`GE-S3-descend`)**: `GrassmannianYangyang.descendUniqueness` (`DescendUniqueness.lean`) branches on `Orientable IB M` and provides the exact same `IsAnalytic`, `b`, `ContDiff ℝ ∞ b`, `HasCompactSupport b`, and `∃ a : MarkedOrbit _, HyperbolicReturn ∧ normalIndex < 0 ∧ HasTransverseHomoclinic` data on `M` (when orientable) or on `orientationCover g` (which is canonically oriented). `analyticRigidity` plugs directly into `descendUniqueness`.
- **Checks**: Zero elisions in `--review GE-P3.4`; all statement inputs audited or statement-frozen. **PASS**.

### 2. `GE-S3-stable` (`GrassmannianYangyang.stableChart`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:176-181`:
  > Take an analytic transverse section $\Sigma$ through $p\in\Gamma$. Its local return is analytic by the implicit function theorem. By the analytic stable manifold theorem \cite[Theorem~3.1]{AbbondandoloMajer}, choose analytic coordinates on $\Sigma$ with $p=(0,0)$ and the local stable curve given by $y=0$.
- **Elaborated Lean Statement (`--review GE-S3-stable`)**:
  - Hypotheses: closed connected real-analytic surface `M`, `g : SmoothMetric B M`, `ha : g.IsAnalytic`, `a : MarkedOrbit g`, `hh : g.HyperbolicReturn a.point a.period`. (No global orientation `o` is needed because the transverse section is local.)
  - Conclusion: `∃ e : FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)` such that:
    1. `g.ReturnChart a.period e` (`e.Regular` in `TangentBundle` and `DifferentiableAt ℝ (e.poincare a.period) 0`);
    2. `AnalyticAt ℝ (e.poincare a.period) 0` (real-analytic Poincaré return; fixed point `0` holds automatically by `FlowCoordinates.poincare_zero a.apply_period`);
    3. `ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ω (fun x ↦ (e.slice x).val) 0` (real-analytic slice embedding);
    4. `∃ r : ℝ, 0 < r ∧ ∀ᶠ x in 𝓝 (0 : ℝ × ℝ), x ∈ trappedStable (e.poincare a.period) r ↔ x.2 = 0` (local stable curve straightened to `y = 0`).
- **Mathematical Soundness & Consumer Check**: Straightening the analytic stable graph `y = w(x)` (with `w(0) = 0`, `w'(0) = 0`) via `Φ(x, y) = (x, y - w(x))` preserves `DF(0) = diag(a, b)` (since `DΦ(0) = id`), preserves `AnalyticAt` of the return and `ContMDiffAt ... ω` of the slice, and sends the local trapped stable set to `y = 0` near `0`, allowing negative multipliers. The conclusion matches the hypothesis `he` of consumer `GE-S3-transverse` verbatim.
- **Checks**: Zero elisions in `--review GE-S3-stable`. **PASS**.

### 3. `GE-S3-transverse` (`GrassmannianYangyang.crossings`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:186-192`:
  > Successive returns of the forward tail of the transverse homoclinic give distinct points $(x_n,0)\to(0,0)$, $x_n\ne0$, at which global unstable arcs cross the local stable curve transversely. ... The argument allows negative multipliers and complex-valued $u$.
- **Elaborated Lean Statement (`--review GE-S3-transverse`)**:
  - Hypotheses: closed connected real-analytic surface `M`, `ha : g.IsAnalytic`, `a : MarkedOrbit g`, `hh : g.HyperbolicReturn a.point a.period`, `ht : g.HasTransverseHomoclinic a.point`, and `e : FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)` satisfying the exact 4-conjunct predicate `he` produced by `GE-S3-stable`.
  - Conclusion: `∃ x : ℕ → ℝ, Function.Injective x ∧ Tendsto x atTop (𝓝 0) ∧ ∀ n : ℕ, x n ≠ 0 ∧ ∃ c : ℝ → ℝ × ℝ, ContDiffAt ℝ 1 c 0 ∧ c 0 = (x n, 0) ∧ (deriv c 0).2 ≠ 0 ∧ ∀ᶠ t in 𝓝 (0 : ℝ), Approaches (geodesicFlow g) a.point (e.slice (c t)) atBot`.
- **Mathematical Soundness & Regularity Audit**:
  - Checked whether `he` provides enough regularity on `e.project` away from `a.point` to project $C^\omega$ global unstable leaves to $C^1$ curves `c` in `Plane`: yes — `e.slice` is `ContMDiffAt ... ω` at `0` (hence $C^\omega$ on a neighborhood of `0`), `g.IsAnalytic` makes the geodesic flow $C^\omega$, and `e.Regular` at `a.point` gives `D(e.project)(a.point) ∘ D(e.slice)(0) = id` with `D(e.project)(a.point)(X(a.point)) = 0` and `X(a.point) ≠ 0`, so `(t, x) ↦ φ_t(e.slice x)` has invertible derivative at `(0, 0)` and is a local $C^\omega$ diffeomorphism by the Inverse Function Theorem, forcing `e.toOpenPartialHomeomorph` (and hence `e.project`) to be $C^\omega$ on a neighborhood of `a.point`.
  - Checked whether `r > 0` in `he` can be arbitrarily large or small: `frequent_marks` holds for `∀ᶠ r' in 𝓝[>] 0`, so choosing `0 < r' ≤ r` and using `trappedStable.mono` places the accumulating off-orbit return marks inside `trappedStable (e.poincare a.period) r` near `0`, hence on `y = 0` with `x n ≠ 0` and `x n → 0` (regardless of multiplier sign or non-primitive period).
  - Checked consumer `GE-P3.4`: from `(deriv c 0).2 ≠ 0` and `c 0 = (x n, 0)`, points `c t` with `(c t).2 ≠ 0` approach `(x n, 0)` along the unstable arc where `u = c₀`, immediately supplying the off-axis zero closure hypothesis `hx` of `GE-S3-factor`. Meanwhile `he` ensures `(x, 0) ∈ trappedStable` near `0`, so `e.slice (x, 0)` approaches `a.point`'s orbit in forward time, supplying `hz` of `GE-S3-factor`.
- **Checks**: Zero elisions in `--review GE-S3-transverse`. **PASS**.

### 4. `GE-S3-factor` (`GrassmannianYangyang.zeroGerm`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:181-193`:
  > If the germ of $u|_\Sigma-c$ at $p$ is nonzero, its convergent power series gives $u|_\Sigma(x,y)-c = y^m B(x,y)$, $m \ge 1$, $B(x,0) \not\equiv 0$. ... Dividing by $y^m$ off the stable curve and taking the limit at the crossing gives $B(x_n,0)=0$. This contradicts the one-variable analytic identity theorem. The argument allows negative multipliers and complex-valued $u$.
- **Elaborated Lean Statement (`--review GE-S3-factor`)**:
  - `(f : ℝ × ℝ → ℂ)`, `(ha : AnalyticAt ℝ f 0)` (real-analytic, complex-valued germ at `(0, 0)`), `(hz : ∀ᶠ x in 𝓝 (0 : ℝ), f (x, 0) = 0)`, `(hx : ∃ᶠ x in 𝓝[≠] (0 : ℝ), (x, 0) ∈ closure {p : ℝ × ℝ | p.2 ≠ 0 ∧ f p = 0})`, concluding `∀ᶠ p in 𝓝 (0 : ℝ × ℝ), f p = 0`.
- **Mathematical Soundness & Consumer Check**: The closure hypothesis `hx` is strictly weaker (more general) than explicit `C^1` transverse arcs, holds immediately from the output of `GE-S3-transverse` in `GE-P3.4`, and is true and provable (matching `GrassmannianEquidistribution.analytic_constant_at_crossings` in the strict library). Real-analyticity over `ℝ` with `ℂ` codomain matches the source's complex-valued `u` on a real-analytic section.
- **Checks**: Zero elisions in `--review GE-S3-factor`; no statement inputs. **PASS**.

## What Was Not Checked

- No proofs, proof sketches, axiom audits, or `lake build` compilations were performed (out of scope for `statement` review; all four Lean files contain `by sorry` placeholders awaiting freeze).
- External stubs (`GE-T2.10`, `GE-X-abbondandoloMajer`, `GE-X-symplecticReturn`, etc.) and upstream already-frozen/audited definitions (`GE-D1-*`, `GE-D2-*`) were read for mathematical meaning and consumer compatibility, not re-reviewed.
