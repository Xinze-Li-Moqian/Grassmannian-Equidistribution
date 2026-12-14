# Currents · GE-S4-densityBox statement review v1

2026-12-14. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_44b0e58b704d`, Dispatch `ctx_202d118175e3`, session `orca_session_id:0a43d3ef-8d74-4c6a-bcbe-a4cdaff236c2`, terminal `structworker_3574dafa-3941-42c0-9a6c-066d8c1df058`, assigning lead Run `run:run_458a0e90ef7b` (Lead 6 provenance `task_0ea9d6c105ee` / `ctx_e7f43c5d0ffd`, coordinator handoff `msg_012da7b10b27`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdict

- `GE-S4-densityBox` (`GrassmannianYangyang.liouvilleCrossingFlowBox`, blueprint statement & intended Lean interface): **PASS**

## Candidate and mechanical receipts

- Candidate commit: `e52d34cb3a56c2ab25f677c5d50605dd727a67cc` (`Specify the local Liouville crossing flow box` on `formalize-thm11`, contained in main HEAD `f16299ab58528062ec07bdc813846c69907d5963`).
- Candidate node hash (computed by `campaign_ops.py receipt-hashes --commit e52d34cb3a56c2ab25f677c5d50605dd727a67cc blueprint/nodes/GE-S4-densityBox.md`; `git diff e52d34cb3a56c2ab25f677c5d50605dd727a67cc -- blueprint/nodes/GE-S4-densityBox.md` was empty before appending the verdict line):

```text
commit e52d34cb3a56c2ab25f677c5d50605dd727a67cc
sha256 3460fb03bdebe64de8a464fda959108f706223eb80e206698b0165d8d1992438  blueprint/nodes/GE-S4-densityBox.md
```

- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S4-densityBox.md`:
  `OK ../blueprint/nodes/GE-S4-densityBox.md: 2 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`
- `check_blueprint.py --root ../blueprint`: `OK 249 node(s)` (before and after appending the verdict line).
- Scope note: The coordinator requested review of the node-file-only candidate (`blueprint/nodes/GE-S4-densityBox.md`); no frozen Lean module `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingFlowBox.lean` was submitted in this revision.

## Finding-by-finding comparison (`GE-S4-densityBox`)

### 1. Source correspondence (`paper/sections/04-currents.tex:135-143`)

- The source defines `dL_g = dA_g dθ/(2π) = A_g dm_g` (`04-currents.tex:131-132`) and derives the transverse crossing density `(1/π) sin θ dθ ds` on `0 < θ < π` (`04-currents.tex:135-143`) by contracting with the flow (normal speed `|sin θ|`) and summing the two orientations (doubling `1/(2π)`).
- `GE-S4-densityBox` isolates the pre-folding local phase-space flow-box identity on `Q = (a, b) × ((0, 2π) \ {π})`, giving `ν(Ψ[A × J]) = volume(J) · ∫⁻ (s, θ) ∈ A, ENNReal.ofReal (|sin θ| / (2π)) dvolume`.
- Marking `variant: project` is accurate: the paper states the flow-box contraction in two sentences rather than as a standalone lemma on the lifted incidence bundle `P`. No orientation of `M` and no `NoConjugatePoints g` hypothesis are required for this local flow-box identity.

### 2. Normalization `1/(2π)` from `unnormalizedLiouville` (`GE-D4-mass`)

- Checked `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UnnormalizedLiouville.lean`, `Frozen/Geometry/Liouville.lean`, `Frozen/Geometry/Area.lean`, and `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean`:
  `unnormalizedLiouville g = (area g).mass • (liouville g).toFiniteMeasure`, where `liouville g = mixture g.areaProbability g.angular`.
- Multiplying `g.areaProbability = g.area / (area g).mass` by `(area g).mass` cancels the area normalization, leaving Riemannian area `dA_g` on the base mixed with uniform angular probability `dφ / (2π)` on each unit circle fiber.
- At `u = 0` in a local orthonormal frame `(e₁, e₂)` with `e₁ = T(s₀)` and `e₂ = N(s₀)` at `p(α(s₀))`, the base derivatives along `s` and `u` are `e₁` and `cos θ₀ e₁ + sin θ₀ e₂`, while `∂/∂θ` is purely vertical with unit angular derivative, giving Jacobian determinant `sin θ₀` and pullback density `|sin θ| / (2π)`.
- Using `|sin θ|` (rather than `sin θ`) inside `ENNReal.ofReal` is essential and correct on `Q = (a, b) × ((0, 2π) \ {π})`, since `sin θ < 0` on `(π, 2π)`. Both factors `volume(J)` and `∫⁻_A ENNReal.ofReal (|sin θ| / (2π)) dvolume` are finite on `V × (-ε, ε) ⊆ Q × (-ε, ε)`, avoiding any `0 · ∞` indeterminacy.

### 3. Sheet lift and flow invariance inputs (`GE-D4-push`, `GE-D1-flow`)

- Checked `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean`: `(endpointCurrent g p hp).1 (unnormalizedLiouville g) μ` requires `∀ᵐ y ∂μ, p y.1 = baseProjection g y.2` and, for every open `W ⊆ disk` with `InjOn p W`, `(μ.restrict (W ×ˢ univ)).map Prod.snd = (unnormalizedLiouville g : Measure (UnitSphere g)).restrict (baseProjection g ⁻¹' (p '' W))`.
- Asking that the pushforward of `ν` along the incidence inclusion `P → 𝔻 × S_gM` satisfy this predicate matches `GE-D4-push` exactly, and lets `GE-S4-densityBox` pull `ν` back to `unnormalizedLiouville g` on an evenly covered open sheet `W` containing `α(s₀)`.
- Requiring `Φ`-invariance of `ν` (`ν.map (Φ u) = ν` for all `u : ℝ`) is mathematically sound and clean: it transports the `u = 0` pullback density `|sin θ| / (2π)` across `u ∈ (-ε, ε)` without forcing `GE-S4-densityBox` to depend on `GE-S2-liouville`.
- Since `p : 𝔻 → M` is a covering map and `Φ` is a continuous real flow on `P` whose `S_gM`-coordinate is `geodesicFlow g`, unique path lifting ensures the `𝔻`-coordinate of `Φ_u(x, v)` is the lifted geodesic starting at `x`.
- All six `statement_inputs` (`GE-D4-mass`, `GE-D4-push`, `GE-D1-base`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-sphere`) match the definitions referenced in the statement.

### 4. Full-box injectivity and Lusin–Souslin image measurability

- `p ∘ α` is smooth and unit-speed on `(a, b)`, so `T(s) = (p ∘ α)′(s)` is smooth on `(a, b)`. Since `dim M = 2`, a continuous unit normal `N(s)` orthogonal to `T(s)` agrees locally with one of the two smooth unit rotations of `T`, hence is automatically smooth on `(a, b)`.
- Because `sin θ₀ ≠ 0` for `q₀ = (s₀, θ₀) ∈ Q`, the Inverse Function Theorem on the `S_gM`-coordinate (combined with a local covering sheet `W` around `α(s₀)`) yields an open `V ⊆ Q` containing `q₀` and `ε > 0` on which `Ψ(q, u) = Φ_u(σ(q))` is continuous and injective on the full box `V × (-ε, ε)`.
- The domain `V × (-ε, ε)` is open in `ℝ² × ℝ` (hence Polish), and the target `P` is a closed subset of the Polish product `𝔻 × S_gM` (`𝔻` open in `ℂ`, `S_gM` compact Hausdorff second-countable), hence Polish. Therefore Lusin–Souslin yields Borel measurability of `Ψ[A × J]` for all Borel `A ⊆ V` and Borel `J ⊆ (-ε, ε)` directly from continuity and injectivity on `V × (-ε, ε)`.

### 5. Fit to `GE-S4-densityAngle` Step 1

- Checked `blueprint/nodes/GE-S4-densityAngle.md` (Steps 1–2) and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean`.
- The arc and frame hypotheses (`a < b`, continuous `α : ℝ → 𝔻`, `p ∘ α` smooth on `(a, b)`, continuous unit `T, N` on `(a, b)` with `T(s) = (p ∘ α)′(s)` and `g(T(s), N(s)) = 0`) match `LiouvilleCrossingDensity.lean:59-66` (with `a ≥ b` vacuous in the parent).
- In `GE-S4-densityAngle`, the lifted phase measure `μ = (τ.prod volume).map (fun q ↦ (q.1 q.2, geodesicFlow g q.2 (initial q.1)))` satisfies `(endpointCurrent g p hp).1 (unnormalizedLiouville g) μ`, so its pullback `ν` to `P` is `Φ`-invariant (from translation invariance of `volume` on `ℝ` and `τ`-a.e. `isLift`) and pushes forward to `μ`.
- The conclusion of `GE-S4-densityBox` supplies the exact local injective flow box, Borel image measurability, and `ENNReal` product volume formula consumed by `GE-S4-densityAngle` Step 2 (after shrinking `V` to an orbit-injective slice and dividing by `volume(J) > 0`).

## What was not checked

- No frozen Lean file (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingFlowBox.lean`) was submitted in this revision; consequently, `check_blueprint.py --review GE-S4-densityBox`, Lean elaboration, implicit instances/coercions, and `--check-print` were not run and remain required before freezing the Lean declaration.
- No proof implementation or Lake build was run (outside scope).
