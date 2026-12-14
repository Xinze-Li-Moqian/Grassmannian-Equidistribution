# Analytic · GE-S3-saturate — expansion review v1

2026-12-14. Independent noncontributing expansion reviewer: `antigravity / Gemini 4 Neon (Medium) / default`. Task `task_4bad862207ed`, Dispatch `ctx_ac0e78be013d`, session `orca_session_id:b02f76a3-4716-4207-b662-2bccb6a88d12`, terminal `structworker_ee51a415-b474-479c-95d0-93a4c34b37ac`. Expansion author: math orchestrator (`codex`, dispatch `ctx_dfc79ede02f1`); package `analytic` authors recorded in launches: `codex / gpt-6.3-astra`. This reviewer authored nothing in `analytic`.

## Per-node verdict

- `GE-S3-saturate` (`GrassmannianYangyang.saturation`): **PASS** (scope: `expansion`)

## Candidate receipt

```
commit 98679fa0ed8766459e61ec8fea0abc33e548beb6
sha256 c15f7567212dbc60fd579625137711a63c9fbb3df482b456502d5fd2d9237f1c  blueprint/nodes/GE-S3-saturate.md
(computed by: campaign_ops.py receipt-hashes --commit 98679fa0ed8766459e61ec8fea0abc33e548beb6 blueprint/nodes/GE-S3-saturate.md)
```

Prior to appending the `expansion` Review log line, `shasum -a 256 blueprint/nodes/GE-S3-saturate.md` matched `c15f7567212dbc60fd579625137711a63c9fbb3df482b456502d5fd2d9237f1c` verbatim.

## Mechanical checks

- `check_blueprint.py --proof-layout GE-S3-saturate`:
  `ok GE-S3-saturate: Proof layout as the sketch gate requires` (exit 0).
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-saturate.md` (run from `formalization_Yangyang/`):
  `OK ../blueprint/nodes/GE-S3-saturate.md: 2 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved` (exit 0).
- Inspected the elaborated Lean statements via `check_blueprint.py --root ../blueprint --review` for `GE-S3-saturate`, `GE-S2-liouville`, `GE-D2-mode`, `GE-D1-flow`, `GE-D1-liouville`, and `GE-D1-orbit` (all exit 0), plus underlying library definitions in `Admissible.lean`, `Liouville.lean`, `Tests.lean`, `Functional.lean`, `Transport.lean`, `AngularChart.lean`, and `Asymptotic.lean`.

## Source correspondence

- Primary source: `paper/sections/03-conjugate-points.tex:168-174` (and `overleaf/sections/03-conjugate-points.tex:93-98`, Proposition 3.4 `prop:analytic`).
- The source paragraph states concisely that $u$ is analytic on the flow saturation of the neighborhood of $\Gamma$ because flow maps are analytic and preserve $u$ as a distribution, so invariance is a pointwise identity there, and $W^s(\Gamma)$ and $W^u(\Gamma)$ lie in the saturation with $u = c$ by forward/backward convergence to $\Gamma$.
- The expanded proof fills in every compressed argument (integrating the weak first-integral equation $Xu = 0$ to finite-time distributional invariance, transporting representatives via Liouville invariance, overlap uniqueness, partition-of-unity gluing to `RepresentsOn`, pointwise invariance, and set-neighborhood convergence for `Approaches`) with no source gaps or unresolved doubts.

## Step-by-step review

### Step 1: Integrate the weak equation on tests — PASS
- **Inputs checked:** `(verticalModes g o u).1` unfolds in `VerticalModes.lean` to `IsDistribution o u` (`Functional.lean:52`), giving linearity on `SmoothTest o` and sequential continuity on `TestNull o` (`Functional.lean:45`: `SmoothTest o`, global `TendstoUniformly` to `0`, and `TendstoUniformlyOn` to `0` of `iteratedFDeriv ℝ k (ψ n ∘ (c.chart ι).symm)` on every compact `K ⊆ c.target ι` for every `c : AngularFrame o ∞`). `WeakFirstIntegral o u` (`Transport.lean:64`) gives `∀ f, SmoothTest o f → u (flowDerivative f) = 0`.
- **Argument:** Analyticity of each time map `φ t` follows from local analytic dependence for the real-analytic geodesic ODE (`ha : g.IsAnalytic`, `[IsManifold 𝓘(ℝ, B) ω M]`) composed over a finite time segment; hence `ψ_t = ψ ∘ φ_t` is `SmoothTest o` and `(s, z) ↦ (X ψ_t)(φ_s z)` is jointly smooth. Integrating the flow derivative over `[0, h]` gives uniform convergence of the difference quotient to `X ψ_t` in every `AngularFrame o ∞` chart derivative on compact `K ⊆ c.target ι`, and compactness of `UnitSphere g` gives global order-0 uniform convergence. Thus error sequences for `h_n → 0` (`h_n ≠ 0`) satisfy `TestNull o`, so `IsDistribution` linearity + continuity and `WeakFirstIntegral` yield `HasDerivAt (fun t ↦ u (ψ_t)) 0 t`, hence `u (ψ_t) = u (ψ)` for all `t : ℝ`.
- **Detail level:** Sufficient for a Lean sketch without consulting the paper.

### Step 2: Transport the local representative — PASS
- **Frozen input check (`GE-S2-liouville`):** `GrassmannianYangyang.liouvilleMemAdmissible` (`LiouvilleAdmissible.lean:21`) has the exact same typeclass and surface hypotheses as `Saturation.lean` and proves `liouville g ∈ admissible g`, whose `flowInvariant` field (`Admissible.lean:28`) states `(liouville g).map (geodesicFlow g t) = liouville g` for all `t : ℝ`. No missing reduction or regularity mismatch.
- **Argument:** On `V_t = φ_t '' V`, `f_t = f ∘ φ_{-t}` is real-analytic in every `AngularFrame o ω` chart by chart composition with the real-analytic diffeomorphism `φ_{-t}`. For `SmoothTest o ψ` with `tsupport ψ ⊆ V_t`, the pullback `ψ_t = ψ ∘ φ_t` has `tsupport ψ_t ⊆ V`, so Step 1 and `RepresentsOn o (liouville g) u f V` give `u ψ = u ψ_t = ∫ f * ψ_t dm`. Change of variables under the `m`-preserving map `φ_t` yields `∫ f_t * ψ dm`. The step explicitly notes that `f * ψ_t` and `f_t * ψ` are smooth on the relevant open set and zero near every point outside it by the support condition, ensuring global continuity/integrability without assuming global measurability of `f`.
- **Detail level:** Sufficient for a Lean sketch.

### Step 3: Glue and obtain pointwise invariance — PASS
- **Inputs checked:** `RepresentsOn` (`Transport.lean:73`) requires `∀ z ∈ W, SmoothAtDirection o F z` and `∀ ψ, SmoothTest o ψ → tsupport ψ ⊆ W → u ψ = functionPairing m F ψ`. `SmoothMetric.liouville_open_pos` (`Liouville.lean:63`) gives `Measure.IsOpenPosMeasure (liouville g : Measure S)`.
- **Argument:** Overlap agreement `f_s = f_t` on `V_s ∩ V_t` is proved by rotating `f_s - f_t` by a constant phase so its real part is positive on a smaller open patch, testing against a nonnegative nonzero smooth bump supported there, and contradicting equality of pairings via the positive local density (`IsOpenPosMeasure`) of `m`. Defining `F` by these common values on `W = ⋃_t V_t` (and `0` outside) immediately gives local analyticity and `SmoothAtDirection` on `W`. For any `SmoothTest o ψ` with `tsupport ψ ⊆ W`, compactness of `tsupport ψ` yields a finite subcover by `V_{t_i}`, and a smooth partition of unity subordinate to `{V_{t_i}} ∪ {(tsupport ψ)ᶜ}` splits `ψ` into pieces supported in `V_{t_i}`, establishing `RepresentsOn` and hence `RegularOn u W F`. Pointwise invariance `F (φ_s y) = f x = F y` for `y = φ_t x` (`x ∈ V`) follows via `V_{s+t}`, giving `F = f` on `V` and `F = c := f a.point` on `(geodesicFlow g).orbit a.point ⊆ V`.
- **Detail level:** Sufficient for a Lean sketch.

### Step 4: Use convergence to the orbit as a set — PASS
- **Inputs checked:** `Approaches φ a.point z l` (`Asymptotic.lean:18`) is `Tendsto (fun t ↦ φ t z) l (𝓝ˢ (φ.orbit a.point))`, and both `atTop` and `atBot` are `NeBot` on `ℝ`.
- **Argument:** Because `W` is open, flow-invariant, and contains the orbit, eventual membership `φ_t z ∈ W` yields `z ∈ W`. For any `ε > 0`, `{y ∈ W | ‖F y - c‖ < ε}` is open (by continuity of `F` on `W`, from `SmoothAtDirection.continuousAt`) and contains the orbit, so `l.NeBot` and pointwise flow invariance give `‖F z - c‖ < ε`; letting `ε → 0` gives `F z = c = f a.point` without choosing a limiting phase. (Matches `Approaches.value` in `Asymptotic.lean:27`.)
- **Detail level:** Sufficient for a Lean sketch.

## Reuse-map citations

- `GrassmannianEquidistribution.Surface.analyticValue_flow` (`formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/InvariantLocus.lean:39` at `836d63c`): **Apt.** Correctly marked "Adapt" (not "Import") because the existing theorem assumes `ScalarDistribution` and `PositiveAngularSpectrum`, whereas `GE-S3-saturate` proves invariance for arbitrary `IsDistribution` + `WeakFirstIntegral` via test transport.
- `GrassmannianEquidistribution.constant_at_homoclinic` (`formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Homoclinic.lean:25` at `836d63c`): **Apt.** Correctly marked "Adapt" for the orbit-neighborhood constancy argument (`Approaches.value` at `Homoclinic.lean:36` / `Asymptotic.lean:27`) applied to either `atTop` or `atBot` independently of the homoclinic crossing argument.

## What was not checked

- No Lean sketch, provider proof, or compiler build was written or run (out of scope for an expansion review).
- No statement re-freeze, fingerprint recording, status change, or Git commit was performed.
- Conditional dependency on external stub `GE-X-liouville` (via `GE-S2-liouville`) is unchanged and remains the coordinator's tracking responsibility.
