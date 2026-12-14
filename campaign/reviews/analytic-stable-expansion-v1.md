# Independent Expansion Review: `analytic-stable-expansion-v1`

## Provenance and Scope

- **Package**: `analytic`
- **Stage / Scope**: `expansion` (pre-sketch independent review; `GE-S3-stable` has `difficulty: hard`, threshold `hard`)
- **Reviewer**: `ctx_f5b74c2fafc8` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_5f393ef325be`, Dispatch `ctx_f5b74c2fafc8`, Orca session `orca_session_id:f734f69f-07cf-4d1e-b9e5-9ae8d9fc347d`, terminal handle `structworker_669a5a91-31af-4ed5-a910-317f47494d12`)
- **Independence**: Confirmed. Package contributors recorded in launches are `codex` (`codex/gpt-6.3-astra`), and the expansion was authored by the math orchestrator (`codex`, dispatch `ctx_dfc79ede02f1`); this reviewer authored nothing in `analytic`.
- **Candidate commit**: `5f1abc124a3218a9900cdbdea3058721fc6b31b8` (*orchestrator: expansion GE-S3-stable* on `formalize-thm11`). Verified `git diff 5f1abc124a3218a9900cdbdea3058721fc6b31b8 -- blueprint/nodes/GE-S3-stable.md` was empty prior to appending the review log line.
- **Primary source**: `paper/sections/03-conjugate-points.tex:176-181`, `overleaf/sections/03-conjugate-points.tex:93-98`, `paper/main.pdf` (sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Candidate File Hash and Mechanical Checks

- **Candidate node hash** (computed by `campaign_ops.py receipt-hashes --commit 5f1abc124a3218a9900cdbdea3058721fc6b31b8 blueprint/nodes/GE-S3-stable.md`):
  - `blueprint/nodes/GE-S3-stable.md`: `0a93bbde7307f728576f5c4ec6e0dfcaa9f96866b478050e7204c0a6c588d400`
- **Proof layout check**: `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S3-stable` exited with code 0:
  - `ok GE-S3-stable: Proof layout as the sketch gate requires`
- **Elaborated Lean statements inspected**: `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review <ID>` exited with code 0 (zero elisions, no printer fallback markers) for `GE-S3-stable`, `GE-X-abbondandoloMajer`, `GE-X-symplecticReturn`, `GE-D2-return`, and `GE-D2-KS`.
- **Name check**: `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-stable.md ../campaign/reviews/analytic-bridges-statement-v1.md` exited with code 0:
  - `OK ../blueprint/nodes/GE-S3-stable.md: 3 name(s) resolved, 0 unresolved`
  - `OK ../campaign/reviews/analytic-bridges-statement-v1.md: 26 name(s) resolved, 0 unresolved`
  - `OK check-names: 2 file(s), 29 distinct name(s), 29 found in sources, 0 by Lean probe, 0 unresolved`

## Verdict Summary

| Node | Lean Declaration | Fingerprint | Verdict | Summary |
| --- | --- | --- | --- | --- |
| `GE-S3-stable` | `GrassmannianYangyang.stableChart` | `n1:00000000b71fe44a` | **PASS** | All five steps are mathematically sound, match the exact frozen Lean statements of `GE-X-symplecticReturn`, `GE-X-abbondandoloMajer`, `GE-D2-return`, and `GE-S3-stable` (without requiring a global orientation), supply the exact reductions from both external stubs, verify reuse-map citations at `836d63c`, and provide sufficient detail for a Lean sketch without consulting the paper. |

---

## Finding-by-Finding Review of `GE-S3-stable`

### Target Statement Checked (`--review GE-S3-stable`)

`GrassmannianYangyang.stableChart` takes a closed, connected, real-analytic surface `M` modeled on a 2D real inner product space `B` (with no global orientation assumed), a real-analytic metric `g : SmoothMetric B M` (`ha : g.IsAnalytic`), a marked periodic orbit `a : MarkedOrbit g`, and `hh : g.HyperbolicReturn a.point a.period`. It asks for `e : FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)` satisfying:
1. `g.ReturnChart a.period e` (i.e., `e.Regular (𝓘(ℝ, B)).tangent (fun w ↦ w.val)` and `DifferentiableAt ℝ (e.poincare a.period) 0`);
2. `AnalyticAt ℝ (e.poincare a.period) 0`;
3. `ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ω (fun x ↦ (e.slice x).val) 0`;
4. `∃ r : ℝ, 0 < r ∧ ∀ᶠ x in 𝓝 (0 : ℝ × ℝ), x ∈ trappedStable (e.poincare a.period) r ↔ x.2 = 0`.

### Step-by-Step Verification

1. **Step 1 (Construct regular analytic flow coordinates)** — **Sound.**
   - `UnitSphere g` is locally the real-analytic level set `g(v, v) = 1` in `TangentBundle 𝓘(ℝ, B) M` (radial derivative `2 ≠ 0`), so local analytic coordinates on `S_g M` near `p = a.point` exist without any global orientation.
   - By `g.IsAnalytic`, the geodesic spray/vector field `X` is real-analytic in local coordinates and nonzero at `p` (base projection is the unit vector `p.val.snd`). Local analytic ODE dependence gives the real-analytic flow germ near `t = 0`, and finitely many compositions along the compact segment `[0, T]` give real-analyticity of `φ_T` near `p`.
   - Choosing a 2D plane complementary to `X(p)` in local analytic coordinates gives an analytic slice `s` with `s(0) = p` and invertible derivative of `(t, y) ↦ φ_t(s(y))` at `(0, 0)`. Its analytic local inverse provides `e : FlowCoordinates (geodesicFlow g) p (ℝ × ℝ)` with analytic slice `s` into `TM`, clock, and projection `π`.
   - Extending `π` locally to nonzero tangent vectors via radial normalization `v ↦ v / √g(v, v)` (analytic near `p.val`, extended arbitrarily outside) satisfies the ambient extension clause `∃ F : TM → ℝ × ℝ, MDifferentiableAt (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ × ℝ) F p.val ∧ e.project =ᶠ[𝓝 p] F ∘ val` in `FlowCoordinates.Regular`.
   - `R = e.poincare T = π ∘ φ_T ∘ s` fixes `0` and is `AnalyticAt ℝ R 0` (hence `DifferentiableAt`), establishing `g.ReturnChart T e`.

2. **Step 2 (Transfer the determinant to this section)** — **Sound; exact match to `GE-X-symplecticReturn`.**
   - Checked against `--review GE-X-symplecticReturn` (`GrassmannianYangyang.externalSymplecticReturn`): every typeclass and hypothesis (`finrank ℝ B = 2`, `IsManifold 𝓘(ℝ, B) ∞ M`, `CompactSpace M`, `T2Space M`, `g`, `a : g.flow.PeriodicTrajectory`) matches `stableChart` verbatim.
   - `externalSymplecticReturn` (Option B, without bundled `FlowCoordinates`) yields `U`, `σ : Nθ → g.Sphere`, `P`, `δ`, `Q` on `Nθ = (span {p.val.snd})ᗮ × (span {p.val.snd})ᗮ` with `σ 0 = p`, `ContMDiffOn ... ∞ (val ∘ σ) U`, prescribed horizontal derivative `u.1.val` and covariant vertical derivative `u.2.val` at `0`, `P 0 = 0`, `δ 0 = T`, `σ (P u) = φ_{δ(u)} (σ u)` near `0`, and preservation of `ω(w₁, w₂) = ⟨w₁.2, w₂.1⟩ - ⟨w₁.1, w₂.2⟩` by `fderiv ℝ P 0`.
   - Setting `H = π ∘ σ : Nθ → ℝ × ℝ`: `H` is differentiable at `0` via the ambient extension `F` in `e.Regular`. In the Levi-Civita horizontal-vertical splitting at `p`, the geodesic flow generator `X(p)` is `(p.val.snd, 0)` (unit base velocity, zero covariant acceleration), which is complementary to `p⊥ ⊕ p⊥ = im(Dσ(0))`. Since `ker(Dπ(p)) = ℝ · X(p)` and `dim Nθ = 2`, `DH(0)` is injective and hence a linear isomorphism.
   - By `FlowCoordinates.flow_slice`, `σ(u) = φ_{τ(u)} (s(H u))` near `0` where `τ(u) = e.clock (σ u) → 0`. Hence `σ(P u) = φ_{δ(u) - T + τ(u)} (φ_T (s(H u)))`. Since `δ(u) - T + τ(u) → 0` and `φ_T(s(H u)) → p`, invariance of `π` under small time shifts near `p` gives `H(P u) = R(H u)` near `0`.
   - Differentiating at `0` conjugates `DP(0)` to `DR(0)`. Because `dim Nθ = 2` and `ω((e₁, 0), (0, e₁)) = -1 ≠ 0` for a unit vector `e₁ ∈ p⊥`, symplectic preservation forces `det DP(0) = 1`, hence `det DR(0) = 1`.

3. **Step 3 (Apply the analytic graph theorem in an eigenbasis)** — **Sound; exact match to `GE-X-abbondandoloMajer`.**
   - Checked against `--review GE-D2-return` (`HasMultiplier`, `HyperbolicReturn`): since `g.ReturnChart T e` holds, every complex eigenvalue `z` of `(fderiv ℝ R 0).toLinearMap` satisfies `g.HasMultiplier p T z`, hence `‖z‖ ≠ 1` by `hh`.
   - Combined with `det DR(0) = 1`, nonreal conjugate roots would have modulus `1`, and a repeated real root would be `±1`; thus `DR(0)` has distinct real eigenvalues `λ, ν` with `0 < |λ| < 1 < |ν|` (allowing negative multipliers).
   - Changing transverse coordinates linearly to the `(λ, ν)` eigenbasis (`e.linearChange L`) preserves flow time, `ReturnChart`, `ContMDiffAt ... ω` of the slice, and `AnalyticAt` of the return `f`, while diagonalizing `Df(0) = diag(λ, ν)`.
   - Checked against `--review GE-X-abbondandoloMajer` (`GrassmannianYangyang.externalStableGraph`): instantiating `A = ℝ`, `B = ℝ` (where Mathlib's `Prod.norm` is the maximum norm `max |x| |y|`), `k = ω` (`1 ≤ ω`), `a = smulLeft λ` (`‖a‖ = |λ| < 1`), `b = smulLeft ν` (`‖b⁻¹‖ = 1/|ν| < 1`), and restricting `ContDiffAt.toOpenPartialHomeomorph` to an open neighborhood `U` of `0` on which both `f` and `f.symm` are `ContDiffOn ℝ ω` (so `f.source = U` and `f.target = f '' U`) satisfies every hypothesis of `externalStableGraph`.
   - Choosing `R₀ ∈ Ioc 0 r₀` within the germ agreement domain (where the restricted partial homeomorphism agrees with the actual return `f`) yields `w : ℝ → ℝ` with `ContDiffOn ℝ ω w (closedBall 0 R₀)` (hence `AnalyticAt ℝ w 0`), `w 0 = 0`, `fderiv ℝ w 0 = 0` (`w'(0) = 0`), and the exact equivalence `(|x| ≤ R₀ ∧ y = w(x)) ↔ (x, y) ∈ trappedStable f R₀`.

4. **Step 4 (Straighten the graph without changing the flow time)** — **Sound.**
   - `Ψ(x, y) = (x, y + w(x))` and `Ψ⁻¹(x, y) = (x, y - w(x))` are mutually inverse analytic homeomorphisms on `ball 0 R₀ ×ˢ univ` (with `DΨ(0) = I`).
   - Composing the eigenbasis flow box `e₁` with `(t, u) ↦ (t, Ψ⁻¹ u)` on open neighborhoods (via `OpenPartialHomeomorph.trans`) yields `FlowCoordinates` `e₂` with `e₂.slice = e₁.slice ∘ Ψ` and `e₂.project = Ψ⁻¹ ∘ e₁.project`.
   - Flow-coordinate law `e₂.time`, `ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ω` of `val ∘ e₂.slice` at `0`, and `e₂.Regular` (with ambient extension `Ψ⁻¹ ∘ F₁`) are all preserved.
   - Its Poincaré return `G = e₂.poincare T` satisfies `G = Ψ⁻¹ ∘ f ∘ Ψ` (globally, and in particular near `0`), so `G` is `AnalyticAt ℝ G 0` (completing `ReturnChart`) with `DG(0) = Df(0) = diag(λ, ν)`.

5. **Step 5 (Verify both trapping implications at one radius)** — **Sound.**
   - Choosing `r > 0` so `closedBall 0 r` lies in the conjugacy neighborhood and `Ψ '' closedBall 0 r ⊆ closedBall 0 R₀`:
     - **(`→`)**: If `u ∈ trappedStable G r`, induction transports all iterates `f^[n](Ψ u) = Ψ(G^[n] u)`, keeping them in `closedBall 0 R₀` and converging to `Ψ 0 = 0` by continuity of `Ψ` at `0`. Hence `Ψ u ∈ trappedStable f R₀`, so by Step 3 `(Ψ u).2 = w((Ψ u).1)`, i.e. `u.2 + w(u.1) = w(u.1)`, giving `u.2 = 0`.
     - **(`←`)**: For `|x| ≤ R₀` (and in the conjugacy domain), `Ψ(x, 0) = (x, w(x)) ∈ trappedStable f R₀`, so dropping the first iterate keeps `f(Ψ(x, 0)) ∈ trappedStable f R₀`, hence on the graph of `w`, which forces `G(x, 0) = (a(x), 0)` with `a(0) = 0` and `a'(0) = λ`. Picking `|λ| < c < 1` and `0 < ε < min r R₀` with `|a(x)| ≤ c |x|` for `|x| < ε`, induction gives `G^[n](x, 0) = (a^[n](x), 0)` with `|a^[n](x)| ≤ c^n |x| < r` and `→ 0`, so `(x, 0) ∈ trappedStable G r`.
   - Thus on `{u | ‖u‖ < ε}`, `u ∈ trappedStable G r ↔ u.2 = 0`.

### Reuse-Map Citations and Non-Blocking Notes

- Verified both citations at commit `836d63c`:
  - `GrassmannianEquidistribution.SmoothMetric.hyperbolic_saddle` at `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Multipliers.lean:29` — apt `Adapt` target (the strict library's `External.SymplecticReturn` bundled `FlowCoordinates`, whereas `GE-X-symplecticReturn` uses the stricter Option B signature, and Step 2 supplies the exact transfer to the analytic flow box before `Planar.diagonalize`).
  - `GrassmannianEquidistribution.stableGraph_of_saddle` at `formalization/GrassmannianEquidistribution/Paper/External/AbbondandoloMajer.lean:61` — apt `Adapt` target (Step 3 adapts the `toOpenPartialHomeomorph` restriction from `AnalyticOnNhd` to `ContDiffOn ℝ ω` on `source`/`target` for `GE-X-abbondandoloMajer`).
- **Non-blocking sketch notes**:
  - In Step 3, restrict `ContDiffAt.toOpenPartialHomeomorph` via `OpenPartialHomeomorph.restrOpen` to an open neighborhood `U` of `0` where both `f` and `f.symm ∘ f` are analytic so that `f.source = U` and `f.target = f '' U` satisfy `ContDiffOn ℝ ω` directly.
  - In Step 4, construct `Ψ` as an `OpenPartialHomeomorph` on `Metric.ball 0 R₀ ×ˢ univ` (where `w` is continuous/analytic from `ContDiffOn ℝ ω w (closedBall 0 R₀)`) and compose via `OpenPartialHomeomorph.trans`.

## What Was Not Checked

- No Lean sketch, provider proof, `lake build`, or axiom audit was executed (out of scope for `expansion` review).
- Upstream audited definitions (`GE-D1-*`, `GE-D2-*`) and frozen external stubs (`GE-X-abbondandoloMajer`, `GE-X-symplecticReturn`) were inspected via `--review` for exact type/hypothesis compatibility, not re-reviewed against their own sources.
