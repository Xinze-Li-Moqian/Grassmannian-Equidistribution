# Geodesics · Prime expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_30787772f686`, Dispatch `ctx_3ded7c8c30ee`, session `orca_session_id:504a94f6-56e4-42b8-815b-7e5ce2f84605`, terminal `structworker_69b6e33d-d5b4-4611-8e3c-879b85fbebea`, assigning lead session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`. Authored nothing in `geodesics` (recorded contributors: codex).

## Per-node verdicts

- `GE-S5-prime` (`GrassmannianYangyang.primeHyperbolic`): **PASS**

## Candidate receipt

```
commit a468b6172b2bd8b257c60d59d437d612f6cf9cf1
sha256 0d266da925403cbe64121abc983fde71e416c8ebddcb8ee903d534b66336a8ae  blueprint/nodes/GE-S5-prime.md
sha256 787e814a303140253d70370639d7a69e42c29fe8c4e5fdef54a1ab298f0a2672  blueprint/nodes/GE-S5-smoothReturn.md
sha256 a5a6489351597fba90e99a1347b8fbcee371e91b05214d01a0300f3ce63b1e11  blueprint/nodes/GE-X-greenLine.md
sha256 4a78139105828d8f756777bc59aafca85e9e6561c097b822947d8fe3718ba052  blueprint/nodes/GE-X-symplecticReturn.md
sha256 1d7d6362093771681af6b261b211dc5603178498735d29a192bfad1aad43c00e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean
sha256 0ae7c72ef7c05e9c3a97fbee02fb6c0cddb7264e6a0e241e83d0fda4ca34635a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGreenLimits.lean
sha256 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean
(computed by: campaign_ops.py receipt-hashes --commit a468b6172b2bd8b257c60d59d437d612f6cf9cf1 blueprint/nodes/GE-S5-prime.md blueprint/nodes/GE-S5-smoothReturn.md blueprint/nodes/GE-X-greenLine.md blueprint/nodes/GE-X-symplecticReturn.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGreenLimits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean)
```

Working-tree blobs of `blueprint/nodes/GE-S5-prime.md`, `blueprint/nodes/GE-S5-smoothReturn.md`, and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean` matched `a468b6172b2bd8b257c60d59d437d612f6cf9cf1` prior to appending this expansion review log line (`git diff a468b6172b2bd8b257c60d59d437d612f6cf9cf1 -- ...` empty).

Mechanical checks:
- `check_blueprint.py --proof-layout GE-S5-prime`: `ok GE-S5-prime: Proof layout as the sketch gate requires`
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/geodesics-prime-statement-v3.md`: `OK ../campaign/reviews/geodesics-prime-statement-v3.md: 12 name(s) resolved, 0 unresolved`
- `check_blueprint.py --root ../blueprint --review` inspected on `GE-S5-prime`, `GE-X-greenLine`, `GE-X-symplecticReturn`, and `GE-D2-return`, alongside direct inspection of their frozen Lean modules and underlying definitions (`Multipliers.lean`, `DifferentiableSection.lean`, `TransverseSection.lean`, `ReturnConjugacy.lean`, `SmoothMetric.lean`, `ConjugatePoints.lean`, `Rotation.lean`, `Nondegenerate.lean`).

## Finding-by-finding review

### GE-S5-prime (`GrassmannianYangyang.primeHyperbolic`) — PASS

Checked all five steps of `blueprint/nodes/GE-S5-prime.md` against the frozen target statement `GrassmannianYangyang.primeHyperbolic`, the frozen proof inputs `GE-X-greenLine` (`GrassmannianYangyang.externalGreenLimits`) and `GE-X-symplecticReturn` (`GrassmannianYangyang.externalSymplecticReturn`), the statement-specified proof input `GE-S5-smoothReturn` (treated as given per brief), the audited statement-input definitions (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-sphere`), and `paper/sections/05-selection.tex:50-95`.

- **Step 1 (Each nearby marked orbit has disconjugate normal transport): PASS.**
  Fixes the smooth-topology open neighborhood `O = interior {k | NoConjugatePoints k}` of `g`, any `h ∈ O`, and any marked `h`-orbit `β` of period `T > 0` (powers allowed). Constructs the parallel unit normal `n` on `ℝ`, normal coordinate map `F(t)u = u • n(t)` with 1-dimensional normal space `ℝ` (`finrank ℝ B = 2 = finrank ℝ ℝ + 1`, `0 < finrank ℝ ℝ`), scalar curvature `K(t)`, and fundamental solution map `Y(s, t)` of `y'' + K(t)y = 0`. Every hypothesis of `GrassmannianYangyang.externalGreenLimits` is discharged: `unitLine h c` (smooth unit-speed geodesic in charts), normal orthonormality and parallelism `HasDerivAt (fun s ↦ J s u) (-A x v (J t u)) t`, the exact curvature formula `fderiv ℝ A x (J t u) v v - fderiv ℝ A x v (J t u) v + A x (J t u) (A x v v) - A x v (A x (J t u) v)` matching `R(n, c')c' = K(t)n(t)`, initial identity `Y(s, s) = id`, ODE derivative `((Y s t p).2, -K t (Y s t p).1)`, and disconjugacy `(T s t p).1 = 0 ∧ p.1 = 0 → p = 0` for `s ≠ t` from `NoConjugatePoints h` (`¬ HasConjugatePoints`, i.e., no `IsConjugateOn` on `Set.univ`).

- **Step 2 (The limiting graph is a real invariant line at the marked return): PASS.**
  Applies `GrassmannianYangyang.externalGreenLimits` with 1-dimensional normal space `ℝ`. Periodicity of `c` and uniqueness of parallel transport yield `n(t + T) = σ n(t)` for a fixed `σ ∈ {1, -1}` (handling both two-sided and one-sided orbits). This gives `K(t + T) = K(t)` and `Y(s + T, t + T) = Y(s, t)`, hence equality of the finite graphs `graphOf (A (s + T) (t + T)) = graphOf (A s t)` for `s ≠ t`, and by limit uniqueness `plus (s + T) = plus s`. In the initial frame `(n(0), n(0))`, the full return is `A = σ Y(0, T)`, which preserves the 1-dimensional real subspace `graphOf (plus 0)` (common sign `σ` on both coordinates fixes the line) and therefore has a real eigenvalue `a ∈ ℝ`.

- **Step 3 (Pass to a regular return chart and compute its polynomial): PASS.**
  Matches `GrassmannianYangyang.externalSymplecticReturn` exactly on all ambient typeclasses (`Fact (finrank ℝ B = 2)`, `CompactSpace M`, `T2Space M`, `IsManifold 𝓘(ℝ, B) ∞ M`). The stub supplies the smooth local transverse hypersurface `σ : Nθ → h.Sphere` matching the Levi-Civita horizontal-vertical splitting at `0`, the local return diffeomorphism `(P, Q)` with hitting time `δ` near `T = β.period`, preservation of the canonical symplectic form `ω((h₁, v₁), (h₂, v₂)) = ⟨v₁, h₂⟩ - ⟨h₁, v₂⟩` on `Nθ` (hence `det A = 1`), and identification of `fderiv ℝ P 0` with normal Jacobi transport `(J(0), D_t J(0)) ↦ (J(T), D_t J(T))` (so its matrix in `(n(0), n(0))` is `A`). Applying the inverse function theorem to `(t, u) ↦ h.flow t (σ (L u))` builds the flow box `FlowCoordinates h.flow β.point (ℝ × ℝ)`, and `σ (P u) = h.flow (δ u) (σ u)` with continuity of `δ` at `0` (`δ 0 = T`) identifies `e.poincare T` locally with `L⁻¹ ∘ P ∘ L`, yielding `h.ReturnChart β.period e` and `trace = tr A`. Conjugacy of `fderiv ℝ (e.poincare T) 0` across regular return charts (already formalized in `FlowCoordinates.Regular.transition_equiv` / `deriv_commutes` and `SmoothMetric.hasMultiplier_iff`) confirms every regular return chart has trace `τ = tr A`, characteristic polynomial `λ² - τ λ + 1`, and real root `a`. Since `O ∈ 𝓝 g` is independent of `h` and `β`, this proves the first conjunct of `primeHyperbolic`.
  *Non-blocking note for the sketcher:* In `FlowCoordinates.Regular`, the second field requires an ambient differentiable extension `F : TM → ℝ × ℝ` of `e.project` near `θ.val`; this follows immediately from smoothness of `e.project` on the unit tangent bundle `S_h M` by composing with smooth radial normalization `v ↦ v / ‖v‖_h` on `{v ∈ TM : h(v, v) > 0}` (or by including the radial scaling factor in the IFT on `TM`).

- **Step 4 (A unit multiplier forces the extremal trace): PASS.**
  Specializes to `h = g` and a prime `γ : MarkedOrbit g` (`γ.period = (geodesicFlow g).minimalPeriod γ.point`). Since `a ∈ ℝ` is a root of `λ² - τ λ + 1 = 0`, the roots are `a` and `a⁻¹` (both real). If `g.HasMultiplier γ.point γ.period z` with `‖z‖ = 1`, Step 3 (`hasMultiplier_iff`) makes `z` a root of `λ² - τ λ + 1`, forcing `|a| = 1`, hence `a = ±1` and `τ = a + a⁻¹ = ±2`, valid regardless of diagonalizability.

- **Step 5 (Smooth realization contradicts real spectrum): PASS.**
  Applies `GE-S5-smoothReturn` with smooth neighborhood `U = O` of `g` and the same initial symplectic Jacobi frame `(n(0), n(0))` (note that `Sp(1) = SL₂(ℝ)` for any nonzero alternating 2-form on `ℝ²`). For `R_θ = [[cos θ, -sin θ], [sin θ, cos θ]]`, `B = R_θ A` has `det B = 1` (`B ∈ SL₂(ℝ)`) and `B → A` as `θ → 0`, so `B ∈ V` for all sufficiently small `θ`. Direct matrix multiplication gives:
  `(R_θ A)₁₁ = A₁₁ cos θ - A₂₁ sin θ`, `(R_θ A)₂₂ = A₁₂ sin θ + A₂₂ cos θ`,
  so `tr(R_θ A) = (A₁₁ + A₂₂) cos θ + (A₁₂ - A₂₁) sin θ = τ cos θ + (A₁₂ - A₂₁) sin θ` — exact.
  Choosing arbitrarily small nonzero `θ` so that `(A₁₂ - A₂₁) sin θ` has opposite sign to `τ ∈ {2, -2}` or equals `0` yields:
  - for `τ = 2`: `0 < tr(B) ≤ 2 cos θ < 2` for sufficiently small `|θ| > 0`;
  - for `τ = -2`: `-2 < -2 cos θ ≤ tr(B) < 0` for sufficiently small `|θ| > 0`.
  In both cases `|tr(B)| ≤ 2 cos θ < 2`, so `(tr B)² - 4 < 0`. `GE-S5-smoothReturn` realizes `B` at a smooth metric `h ∈ O` for the same curve/velocity lift and marked period `T` (forming a `MarkedOrbit h`), whose characteristic polynomial `λ² - (tr B) λ + 1` has no real root, contradicting Step 3 applied to `h ∈ O` and that marked orbit. Hence every prime return of `g` is hyperbolic.

- **Open issues and layout:** Zero `doubt` items. The `[note]` entries in `Open issues` record the provenance of the `GE-S5-smoothReturn` split (already executed in commit `a468b6172b2bd8b257c60d59d437d612f6cf9cf1`). The expansion is sufficiently detailed for a worker to write the Lean sketch and proof without reading the source papers.

No blocking defects found.

## Evidence and limits

- Checked exact candidate commit `a468b6172b2bd8b257c60d59d437d612f6cf9cf1` (`blueprint/nodes/GE-S5-prime.md`, `blueprint/nodes/GE-S5-smoothReturn.md`, `blueprint/nodes/GE-X-greenLine.md`, `blueprint/nodes/GE-X-symplecticReturn.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean`, `ExternalGreenLimits.lean`, `ExternalSymplecticReturn.lean`).
- Checked statement-input nodes (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-sphere`), underlying Lean definitions (`Multipliers.lean`, `DifferentiableSection.lean`, `TransverseSection.lean`, `ReturnConjugacy.lean`, `SmoothMetric.lean`, `ConjugatePoints.lean`), reference proof files (`Nondegenerate.lean`, `Rotation.lean`), prior statement review (`campaign/reviews/geodesics-prime-statement-v3.md`), and `paper/sections/05-selection.tex:45-120`.
- Treated `GE-S5-smoothReturn` as a given statement-specified proof input per the review brief; did not review `GE-S5-smoothReturn`'s own internal proof or freeze.
- Did not run any Lake build, edit any Lean file, or create any Git commit (per reviewer role rules; coordinator integrates). Expansion review only.
