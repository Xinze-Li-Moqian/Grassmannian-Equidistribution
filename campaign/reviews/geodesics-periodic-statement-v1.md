# Statement Review: `geodesics-periodic-statement-v1`

- **Date:** 2026-12-14
- **Reviewer provenance:** Antigravity (`antigravity`, Gemini 4 Neon Medium, effort `default`), role `reviewer`, stage `statement`, pool index `none`
- **Session / Task / Dispatch:** `structworker_21ed6656-6857-4178-ae44-e2e527086d83` / `task_26d6af8a696a` / `ctx_f5ace7c946d1`
- **Independence:** Authored nothing in `geodesics` (recorded contributors: `codex`).
- **Package:** `geodesics`
- **Scope:** `statement` (pre-freeze statement review only; no proof verdict)
- **Reviewed candidate commit:** `dfea1a09328c0596f23496c501bbb59781ae0052` (verified identical to working tree via `git diff dfea1a09328c0596f23496c501bbb59781ae0052 -- <8 files>`, exit 0, empty diff)

## Candidate File Hashes

Computed by `campaign_ops.py receipt-hashes --commit dfea1a09328c0596f23496c501bbb59781ae0052 ...`:

- `24f91d43259bb5ef55e6ec2aa5bb4b52217c17e6b95b6fe18662302ffc7249f9  blueprint/nodes/GE-S5-periodicIndex.md`
- `ea91b5bfaca4219b33413fe421e3165124238587e90977d4bc4676fa5998431d  blueprint/nodes/GE-S5-periodicJacobi.md`
- `c3afbed1bf1c2d26dea871a62919d0987144fc4713f0654b43e2bb136d02d70e  blueprint/nodes/GE-S5-bumpIndex.md`
- `ae901b454442bd8141027854c85f7ad20a48335d9a0da07553c360a36353a2ba  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicIndex.lean`
- `0271ac20a5cbe077f7709964fc46842bf7af040e015b31fab481e77dc9117f25  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicJacobi.lean`
- `0c9524269cbfdecc61256c5b75c95f317f8c408a33672d614cad4d6b333f58eb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/BumpIndex.lean`
- `19ab7772c87764b7e6296af9e3d06c382239a9ebe2af2712fabe60f0a2d2fd45  blueprint/nodes/GE-S5-periodic.md`
- `037e659ca9ab1038b7f90d2fc4b78ba312ff28c1422ccefef34ff2538a150a8a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicNondegenerate.lean`

## Summary of Verdicts

| Node | Declaration | `check_blueprint.py --review` | Verdict |
| --- | --- | --- | --- |
| `GE-S5-periodic` | `GrassmannianYangyang.periodicNondegenerate` | exit 0, `[statement checked]`, complete print (zero `⋯`) | **PASS** |
| `GE-S5-periodicJacobi` | `GrassmannianYangyang.periodicJacobi` | exit 0, `[statement checked]`, complete print (zero `⋯`) | **PASS** |
| `GE-S5-periodicIndex` | `GrassmannianYangyang.periodicIndex` | exit 0, `[statement checked]`, complete print (zero `⋯`) | **PASS** |
| `GE-S5-bumpIndex` | `GrassmannianYangyang.bumpIndex` | exit 0, `[statement checked]`, complete print (zero `⋯`) | **PASS** |

## Mechanical Checks Executed

All four statement checks were executed serially in the formalization_Yangyang Lake directory via:
`python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review <ID>`

1. `GE-S5-bumpIndex`: exit 0 (`[statement checked]`), zero elisions, no warnings.
2. `GE-S5-periodic`: exit 0 (`[statement checked]`), zero elisions, no warnings. Conditional note: `GE-X-symplecticReturn`.
3. `GE-S5-periodicJacobi`: exit 0 (`[statement checked]`), zero elisions. Single advisory `divByZero: x / 0 = 0`, which arises solely from division by the nonzero real constant `(2 : ℝ)` in `g.scalarCurvature (c t) / 2`. Conditional note: `GE-X-symplecticReturn`.
4. `GE-S5-periodicIndex`: exit 0 (`[statement checked]`), zero elisions. Single advisory `divByZero: x / 0 = 0`, likewise arising solely from `g.scalarCurvature (c t) / 2`.

## Finding-by-Finding Review

### 1. `GE-S5-periodic` (`GrassmannianYangyang.periodicNondegenerate`) — PASS

- **Source & consumer alignment:** Matches `paper/sections/05-selection.tex:78-95`, `overleaf/sections/05-selection.tex:12-16`, `GE-S5-periodic.md` (`Statement`, `Conventions`, `Lean correspondence`), `GE-D2-return.md`, and consumer `GE-L5.2` (`UniqueNondegenerate.lean:39-40`).
- **Ambient surface & restrictions:** Quantifies over a closed, connected, smooth 2-manifold `(B, M)` with `[Fact (finrank ℝ B = 2)]`, `[CompactSpace M]`, `[ConnectedSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[MeasurableSpace M]`, `[BorelSpace M]`. No orientability assumption and no $\chi(M) < 0$ restriction are imposed.
- **Metric region:** `hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` uses the scoped $C^\infty$ metric topology (TauCeti MetricCInfty scope), matching `GE-D1-region` and `GE-L5.2`.
- **Marked orbit & iterates:** `γ : MarkedOrbit g` (`Flow.PeriodicTrajectory (geodesicFlow g)`) carries an arbitrary positive marked period `γ.period > 0` with `geodesicFlow g γ.period γ.point = γ.point` and nonstationarity. No primitivity restriction is imposed; positive iterates (`γ.iterate n`) and one-sided loops are directly covered.
- **Nondegeneracy meaning:** Conclusion `g.NondegenerateReturn γ.point γ.period` unfolds (`formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45`) to `¬ g.HasMultiplier γ.point γ.period 1`. By `hasMultiplier_iff` (`Multipliers.lean:52-54`) and `Planar.multiplier_ofReal` (`formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Multipliers.lean:46-48`) at `a = 1`, `HasMultiplier g γ.point γ.period 1` is equivalent in any regular return chart to `(fderiv ℝ (e.poincare γ.period) 0).toLinearMap.HasEigenvalue 1`, so `NondegenerateReturn` precisely excludes a nonzero fixed transverse vector at the marked hit.

### 2. `GE-S5-periodicJacobi` (`GrassmannianYangyang.periodicJacobi`) — PASS

- **Source & node alignment:** Matches `paper/sections/05-selection.tex:62-95` and `GE-S5-periodicJacobi.md` (`Statement`, `Conventions`, `Lean correspondence`).
- **Hypotheses:** Smooth metric `g` on a closed connected smooth 2-manifold (no orientability, $\chi(M)$, or primitivity restriction), `γ : MarkedOrbit g`, and `h : g.HasMultiplier γ.point γ.period 1` at the full marked hit.
- **Exported witnesses and properties:** Under `letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩` and `c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)`, existentially produces `(σ : ℝ)`, `(N : ∀ t : ℝ, TangentSpace IB (c t))`, and `(y : ℝ → ℝ)` satisfying:
  - `σ = -1 ∨ σ = 1` (common holonomy sign for both orientable and one-sided loops);
  - `ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t : ℝ ↦ TotalSpace.mk' B (c t) (N t))` (smooth tangent-bundle lift of `N`);
  - `∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧ inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1` (parallel transport along `c`, orthogonality to `c'`, and unit norm with respect to `g`);
  - `∀ t : ℝ, ∃ ht : c (t + γ.period) = c t, (ht ▸ N (t + γ.period)) = σ • N t` (twisted periodicity of `N` along `c(t+T) = c(t)`);
  - `ContDiff ℝ ∞ y`, `∀ t : ℝ, y (t + γ.period) = σ * y t`, `(y 0, deriv y 0) ≠ (0, 0)`, `∀ t : ℝ, deriv y (t + γ.period) = σ * deriv y t` (smooth nontrivial scalar data with the same common sign `σ` for `y` and `y'`);
  - `∀ t : ℝ, deriv (deriv y) t + g.scalarCurvature (c t) / 2 * y t = 0`.
- **Curvature & Jacobi sign check:** Verified in `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean:33-35` (`scalarCurvature = n(n-1)κ = 2K` in dimension 2) and `TauCeti/Geometry/Manifold/Riemannian/Jacobi/Basic.lean:65-70` (`D²J + R(J, c')c' = 0`), as well as `FermiControls.lean:58` (`scalarCurvature / 2`). Thus `y'' + (scalarCurvature / 2) y = 0` has the exact right sign and normalization.
- **Vector-field consequence:** The prose remark that `J = y N` is a nonzero periodic normal Jacobi field follows directly from the exported data by the product rule, as noted in `Lean correspondence`.

### 3. `GE-S5-periodicIndex` (`GrassmannianYangyang.periodicIndex`) — PASS

- **Source & node alignment:** Matches `paper/sections/05-selection.tex:62-95` and `GE-S5-periodicIndex.md` (`Statement`, `Conventions`, `Lean correspondence`).
- **Scope decision on length expansion:** Per the orchestrator's explicit instruction and `Lean correspondence`, `periodicIndex` exports only the index nonnegativity inequality `0 ≤ ∫ t in (0 : ℝ)..γ.period, (deriv y t) ^ 2 - g.scalarCurvature (c t) / 2 * y t ^ 2`, keeping the `T + s² I/2 + o(s²)` length expansion internal to the proof.
- **Hypotheses & sign conventions:** Quantifies over any smooth metric `g` with `NoConjugatePoints g` (no interior, orientability, $\chi(M)$, primitivity, or nontrivial-monodromy restriction), any `γ : MarkedOrbit g`, and any `(σ, N, y)` with `σ = -1 ∨ σ = 1`, smooth parallel unit normal `N` along `c`, `N(t + T) = σ • N t` via transport along `c(t + T) = c t`, `ContDiff ℝ ∞ y`, and `y(t + T) = σ * y t` (common sign `σ`, no Jacobi or endpoint-vanishing requirement). Matches the exact interface needed by `GE-S5-periodic` Step 4 after transferring `(σ, N, y)` to `h_ε`.
- **Integral & curvature check:** Uses real interval integral on `0..γ.period` with `K = g.scalarCurvature / 2` and integrand `(deriv y t)^2 - K(c t) * (y t)^2`, matching `paper/sections/05-selection.tex:86-88` and `GE-S5-bumpIndex`.

### 4. `GE-S5-bumpIndex` (`GrassmannianYangyang.bumpIndex`) — PASS

- **Source & node alignment:** Matches `paper/sections/05-selection.tex:82-91` and `GE-S5-bumpIndex.md` (`Statement`, `Conventions`, `Lean correspondence`).
- **Hypotheses:** `0 < T`, `σ = -1 ∨ σ = 1`, `0 < ε`, `ContDiff ℝ ∞ y`, `Continuous K`, `Continuous χ`, `(y 0, deriv y 0) ≠ (0, 0)`, `y T = σ * y 0`, `deriv y T = σ * deriv y 0` (common endpoint sign `σ`), `∀ t : ℝ, deriv (deriv y) t + K t * y t = 0`, `∀ t ∈ Icc 0 T, 0 ≤ χ t`, and `∃ t ∈ Ioo 0 T, 0 < χ t`.
- **Conclusion:** Conjunction of the exact interval-integral identity `(∫ t in (0 : ℝ)..T, (deriv y t) ^ 2 - (K t + ε * χ t) * y t ^ 2) = -ε * (∫ t in (0 : ℝ)..T, χ t * y t ^ 2)` and strict negativity `-ε * (∫ t in (0 : ℝ)..T, χ t * y t ^ 2) < 0`. Matches `GE-S5-periodic` Step 4 directly.

## What Was Not Checked

- Proofs (`by sorry` stubs), expansion sketches beyond statement compatibility, full Lake builds, and `--lean`/`--deep` axiom audits were not run, as this is a pre-freeze `statement` review only.
- `GE-X-symplecticReturn` is already `statement-frozen` and was not re-reviewed here.
