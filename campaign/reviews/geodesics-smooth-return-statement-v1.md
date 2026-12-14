# Statement Review: `geodesics-smooth-return-statement-v1`

## Provenance

- **Reviewer**: `antigravity` / Gemini 4 Neon (Medium), effort `default`
- **Role / Stage**: `reviewer` / `statement` (independent; authored nothing in `geodesics`)
- **Task / Dispatch**: `task_ab196bb60ce3` / `ctx_4ffc05e95680`
- **Orca Session**: `orca_session_id:8b0fcd10-fe91-42e0-8af7-7a6c7cc411d1`
- **Terminal Handle**: `structworker_757c492e-ac31-4fbb-8bfc-38fb1fa241c0`
- **Date**: 2026-12-14
- **Candidate Commit**: `b0637f60488fd943c5716449b744ccd244ae9458`

## Reviewed Blobs (Receipt Hashes)

Computed by `campaign_ops.py receipt-hashes --commit b0637f60488fd943c5716449b744ccd244ae9458 blueprint/nodes/GE-S5-Fermi.md blueprint/nodes/GE-S5-smoothReturn.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturn.lean blueprint/nodes/GE-S5-self.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelfPairs.lean`:

- `0bbd39caf649659a784ab49acb5449e4871790a4147d2932ad37f6b914ea1218  blueprint/nodes/GE-S5-Fermi.md`
- `3dbfdf304d84924cd797b3e2d7ca5a27df0094b111c6930d30122643f59b7d84  blueprint/nodes/GE-S5-smoothReturn.md`
- `42df34ce2aa8064d74a2188318642cd47da38d9a7dcc559ceabe3d027d3f425f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FermiControls.lean`
- `a612ad1d7819ec965de3e82917fb5e4e1d7ddbc3766e4593bfc61bf90efddd23  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturn.lean`
- `2f21c29c0a50eca7b1f835ac240acf8bb24c4a71ec0d0a8b98914b5d47c7d3a8  blueprint/nodes/GE-S5-self.md`
- `beac008df94fe5c397c88307d6444951e22424631fc1e07df5be4ffb7c663e9c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelfPairs.lean`

Working-tree verification: `git diff b0637f60488fd943c5716449b744ccd244ae9458 -- <6 files>` produced empty output (exact match to candidate commit).

## Summary Verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-S5-self` | `GrassmannianYangyang.selfPairs` | **PASS** |
| `GE-S5-Fermi` | `GrassmannianYangyang.fermiControls` | **PASS** |
| `GE-S5-smoothReturn` | `GrassmannianYangyang.smoothReturn` | **PASS** |

## Mechanical Statement Checks

Executed serially from `formalization_Yangyang/`:

1. `python3 .../check_blueprint.py --root ../blueprint --review GE-S5-self` — exit code 0, `[statement checked]`, zero elisions (`⋯`), all 7 statement inputs `audited`.
2. `python3 .../check_blueprint.py --root ../blueprint --review GE-S5-Fermi` — exit code 0, `[statement checked]`, zero elisions (`⋯`), statement inputs `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-sphere` `audited` and `GE-D5-conformal` `statement-frozen`. Flagged `divByZero: x / 0 = 0`, which arises solely from constant division `/ 2` (in `-(p.2 ^ 2) * χ i p.1 / 2` and `scalarCurvature / 2`); harmless.
3. `python3 .../check_blueprint.py --root ../blueprint --review GE-S5-smoothReturn` — exit code 0, `[statement checked]`, zero elisions (`⋯`), all 5 statement inputs `audited`; conditional on external stub `GE-X-symplecticReturn`.

---

## Node-by-Node Review

### 1. `GE-S5-self` — `GrassmannianYangyang.selfPairs` — **PASS**

- **Ambient hypotheses**: Closed, connected, smooth 2-manifold (`Fact (finrank ℝ B = 2)`, `IsManifold 𝓘(ℝ, B) ∞ M`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `ConnectedSpace M`, `MeasurableSpace M`, `BorelSpace M`), no orientability or Euler characteristic restriction. Matches `GE-D1-metric` and node Conventions.
- **Primeness**: `γ : MarkedOrbit g` with `hp : γ.period = (geodesicFlow g).minimalPeriod γ.point`. Verified in TauCeti (`TauCeti/Dynamics/Flow/ClosedOrbit.lean:206`) that `Flow.minimalPeriod` is the least positive period `T₀` for nonstationary periodic orbits.
- **Half-open period and off-diagonal self-pairs**:
  `pairs := {p : ℝ × ℝ | p.1 ∈ Ico 0 γ.period ∧ p.2 ∈ Ico 0 γ.period ∧ p.1 ≠ p.2 ∧ baseProjection g (v p.1) = baseProjection g (v p.2)}`.
  Using `Ico 0 γ.period = [0, T₀)` gives an exact fundamental domain for `ℝ / T₀ℤ`, so `p.1 ≠ p.2` precisely captures off-diagonal self-pairs modulo `T₀`.
- **Distinct tangent lines and finiteness**:
  `pairs.Finite ∧ ∀ p : ℝ × ℝ, p ∈ pairs → lineProjection g (v p.1) ≠ lineProjection g (v p.2)`.
  By `GE-D1-line` (`SmoothMetric.line_eq_iff`), `lineProjection g (v p.1) = lineProjection g (v p.2)` iff the unit tangents coincide or are opposites. On a 2-manifold, distinct tangent lines at the same basepoint are automatically transverse. Matches `paper/sections/05-selection.tex:50-56` and node Statement.
- **Consumer fit**: Directly supplies the isolated open arc `I ⊆ Ioo 0 γ.period` needed by `GE-S5-Fermi` and `GE-S5-smoothReturn`.

### 2. `GE-S5-Fermi` — `GrassmannianYangyang.fermiControls` — **PASS**

- **Hypotheses**:
  - `γ : MarkedOrbit g`, `{m : ℕ} [NeZero m]`, open `I ⊆ Ioo 0 γ.period`, smooth `γ.period`-periodic nonnegative bumps `χ : Fin m → ℝ → ℝ` with `tsupport (χ i) ∩ Ico 0 γ.period ⊆ I`. Since `I ⊆ (0, T)` is open and `tsupport (χ i)` is closed and `T`-periodic, `tsupport (χ i) ∩ [0, T) = tsupport (χ i) ∩ [0, T]` is compact and contained in `I`. (Omitting the nonzero hypothesis on `χ` is strictly more general and mathematically valid.)
  - Isolation: `∀ s ∈ I, ∀ t ∈ Ico 0 γ.period, c s = c t → s = t`, ensuring `c(tsupport (χ i) ∩ [0, T))` is an embedded compact subset of `c(I)` disjoint from the rest of the trace.
- **Single family for arbitrary signed coefficients**:
  Quantifier order `∃ f : Fin m → Tests, (...) ∧ ∀ (ε : Fin m → ℝ) (t : ℝ), ...` fixes one finite collection `f` of smooth functions BEFORE the arbitrary real coefficients `ε : Fin m → ℝ`. No positivity restriction on `ε` is imposed.
- **Local Fermi form**:
  For every `i` and `t`, either `χ i t = 0` and `f i` vanishes on a neighborhood of `c t`, or there exists a local smooth Fermi parametrization `F : ℝ × ℝ → M` near `(t, 0)` with `F (s, 0) = c s`, `r ↦ F (s, r)` following a unit normal geodesic (`g.flow r z`), `g.inner _ (L (0, 1)) (L (0, 1)) = 1`, `g.inner _ (L (1, 0)) (L (0, 1)) = 0`, and `f i (F p) = -(p.2 ^ 2) * χ i p.1 / 2` near `(t, 0)`. This holds for every `t ∈ ℝ` (using a sufficiently thin tubular neighborhood of `c(tsupport (χ i) ∩ [0, T))` disjoint from the compact complement `c([0, T] \ U)`).
- **First jet and curvature formula**:
  For `u = ∑ i, ε i • f i` and `h = conformalFamily g f ε = g.conformal u` (`exp(2u) g`), at every `x = c t`:
  - `u x = 0` and `mfderiv IB 𝓘(ℝ) u x = 0`;
  - `G h (chartAt B x x) = G g (chartAt B x x)` and `fderiv ℝ (G h) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x)` (matching 0-jet and 1-jet in charts, fixing speed, Levi-Civita connection, and normal parallel transport along `γ`);
  - `h.scalarCurvature x / 2 = g.scalarCurvature x / 2 + ∑ i, ε i * χ i t`. Verified in TauCeti (`TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean:34,214-222`) that TauCeti uses Lee's curvature sign convention where `scalarCurvature = n(n-1)K = 2K` in dimension 2, so `scalarCurvature / 2` is Gaussian curvature `K` with the standard sign (`K_{e^{2u}g} = e^{-2u}(K_g - Δu) = K_g + ∑ ε_i χ_i` along `γ`).
- **Source & consumer fit**: Matches `paper/sections/05-selection.tex:62-76`, node Statement and Conventions, and directly supports the 3-parameter signed family in `GE-S5-smoothReturn`.

### 3. `GE-S5-smoothReturn` — `GrassmannianYangyang.smoothReturn` — **PASS**

- **Orbit & ambient hypotheses**: Closed connected smooth 2-manifold (`Fact (finrank ℝ B = 2)`, no curvature or orientability condition), prime marked orbit `γ : MarkedOrbit g` with `hp : γ.period = g.flow.minimalPeriod γ.point`.
- **Fixed symplectic normal Jacobi frame `(X, Y)`**:
  - `X Y : Plane →ₗ[ℝ] TangentSpace IB γ.point.val.proj` with `hn : ∀ u, g.inner _ γ.point.val.snd (X u) = 0 ∧ g.inner _ γ.point.val.snd (Y u) = 0` (both map into `γ̇(0)⊥`), and `hs : ∀ u v, g.inner _ (Y u) (X v) - g.inner _ (X u) (Y v) = u.2 * v.1 - u.1 * v.2`.
  - Matches the canonical symplectic form `ω((h₁, v₁), (h₂, v₂)) = ⟨v₁, h₂⟩ - ⟨h₁, v₂⟩` of `GE-X-symplecticReturn` and forces `u ↦ (X u, Y u)` to be a symplectic linear isomorphism `ℝ² ≃ γ̇(0)⊥ ⊕ γ̇(0)⊥`.
- **Fixed horizontal and covariant vertical frame (`framed h β A`) including one-sided orbits**:
  - `framed h β A` installs `RiemannianBundle` from `h.toRiemannianMetric` and asserts existence of `e : FlowCoordinates h.flow β.point (ℝ × ℝ)` with `h.ReturnChart β.period e`, `fderiv ℝ (e.poincare β.period) 0 = A`, horizontal slice derivative `mfderiv (fun w ↦ (e.slice w).val.proj) 0 u = X u`, and covariant vertical slice derivative `alongCurve (leviCivitaConnection IB M) (fun t ↦ (e.slice (t • u)).val.proj) (fun t ↦ (e.slice (t • u)).val.snd) 0 = Y u` (matching `GE-X-symplecticReturn`).
  - Because `X` and `Y` take values in `γ̇(0)⊥` and `u ↦ (X u, Y u)` is injective, any two `ReturnChart` flow boxes satisfying `framed h β A₁` and `framed h β A₂` have identity transition derivative at `0`, so `A` is uniquely determined as the full linear return in the fixed frame `(X, Y)`.
  - Because `h` agrees with `g` to first order along `γ`, the Levi-Civita horizontal-vertical splitting at `β.point = γ.point` is identical for `h` and `g`.
  - On a one-sided orbit (non-orientable surface, parallel normal reversal `n(T) = -n(0)`), `e.poincare β.period` returns to the SAME initial slice `e.slice` at `γ.point`, so the terminal normal sign `σ = -1` is automatically included in `A = σ Y(T)`, and `det A = (-1)² det Y(T) = 1`, preserving `SL₂(ℝ)`.
- **Smooth metric topology, `SL₂(ℝ)` neighborhood, same marked lift, and first jet**:
  - `open scoped TauCeti.MetricCInfty Topology` ensures `U ∈ 𝓝 g` is a neighborhood in the smooth (`C^∞`) metric topology of `GE-D1-metric` (consistent with `GE-S5-prime`, and avoiding the `C²` limitation of Contreras–Paternain Corollary 4.2).
  - `∀ᶠ D : End₂ in 𝓝 A, D.toLinearMap.det = 1 → ...` gives a neighborhood `V` of `A` in `SL₂(ℝ)` depending on `g, γ, X, Y, U`.
  - `β.period = γ.period` and `∀ t : ℝ, (h.flow t β.point).val = (g.flow t γ.point).val` assert identical marked period `T`, identical initial data at `t = 0`, identical parametrized base curves `β(t) = γ(t)`, and unchanged velocity lift in `TM`.
  - `G h (chartAt B x x) = G g (chartAt B x x)` and `fderiv ℝ (G h) (chartAt B x x) = fderiv ℝ (G g) (chartAt B x x)` along `x = (g.flow t γ.point).val.proj` assert first-order metric agreement along `γ`.
- **Consumer fit (`GE-S5-prime`)**: Directly supplies the perturbed metric `h ∈ O`, marked orbit `β`, and `ReturnChart` with `fderiv ℝ (e.poincare β.period) 0 = R_θ A` required by Step 5 of `GE-S5-prime` (`GrassmannianYangyang.primeHyperbolic`).

## What Was Not Checked

- Proofs (`by sorry` bodies), axiom closure, and full Lake / remote verification builds were not checked, as this review is strictly `scope: statement` prior to freezing.
