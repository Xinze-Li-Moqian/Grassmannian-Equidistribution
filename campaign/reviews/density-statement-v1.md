# Independent Statement Review: `density-statement-v1`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_630f15fb4d26`
- **Agent / model / effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session / Terminal:** `task_94de82cff49e` / `ctx_630f15fb4d26` / `orca_session_id:f9c2815d-4644-418b-8917-4b1c60de113d` / `structworker_ab675451-ef92-4b3d-bb81-5989023e3a8c`
- **Date:** `2026-12-13`
- **Package / Stage:** `density` / `statement` (interface version 1, pre-freeze)
- **Independence:** Fresh session; authored nothing in `density` (package authors recorded as `codex/gpt-6.3-astra`).
- **Candidate commit:** `42e3c8bed764f93aff22b6fb4f231fdf09e54ff1` (`Prepare density statement candidates for review`; verified zero diff between `42e3c8bed764` and `HEAD` on all 14 reviewed files).
- **Excluded from scope:** `GE-S3-sequences` (`StableGraphs.lean`) was in the same commit but explicitly excluded from this review.

## Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit 42e3c8bed764f93aff22b6fb4f231fdf09e54ff1`:

- `e6210dd80339f93af918d28762514d12aaaeddd51af5c5f90c289ab0edbf182d`  `blueprint/nodes/GE-S3-baire.md`
- `c9824a756a4c61dfd7d30c26ca8f2524398a5c74870f74c62e1c63eb03ab47cb`  `blueprint/nodes/GE-S3-Gdelta.md`
- `fdc4ae3c2eb710251cdfca77f264762a872a3d038f33410e3ecc785dd44221b7`  `blueprint/nodes/GE-S3-approx.md`
- `67fc41499d065f17095a3c9081d4f30a3e12823d134457bd89b573d14bf9aa80`  `blueprint/nodes/GE-S3-model.md`
- `660c8f96e27ec3380e745f42b8c8d2f456be4ea1bd53024bb4e2872ed5c9ddc2`  `blueprint/nodes/GE-S3-descend.md`
- `3ad0ed266b8744665cae73af6c48eb0c4c3a25368ad699766fb3c9149bfa77c9`  `blueprint/nodes/GE-S3-project.md`
- `c031cde0d10cd7e2046f60cec6d154ce9284ad80853be19e441afa54888093ca`  `blueprint/nodes/GE-S3-family.md`
- `85ef48c5ca1565c747897f7e57dad2672ee0941aacae34213f56183124cac753`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothBaire.lean`
- `4b566aa9fea42075ec28d48142c09aceb9aa0ae91ff3ca04ba612e4e920c7e9c`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniquenessGdelta.lean`
- `0f06237675fc0d89f500a18fcee4af1bd764665b6ba96253c70caefef115e396`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticApproximation.lean`
- `bc6a54285c1879e52ca90bae55102709ab391e0f8762d61b0afe93e1cd8268fc`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticModel.lean`
- `7b245ac64209ee6c3f491d4ba48cb7635ee6f25d4cbc51549c737bb5dc04fa27`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DescendUniqueness.lean`
- `cfaad975749d72a5788a7f4baaedb78c4b3f597f817e4ec22f968103454b7be5`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ProjectUnique.lean`
- `d39e53758686adbb2e898114364d1d5cf83a9cf3b2051992c07416e68e7e645f`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturnFamily.lean`

## Summary of Verdicts

| Node | Declaration | `--review` | Elisions | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S3-baire` | `GrassmannianYangyang.smoothBaire` | `[statement checked]` | 0 | **PASS** |
| `GE-S3-Gdelta` | `GrassmannianYangyang.uniquenessGdelta` | `[statement checked]` | 0 | **PASS** |
| `GE-S3-model` | `GrassmannianYangyang.analyticModel` | `[statement checked]` | 0 | **PASS** |
| `GE-S3-approx` | `GrassmannianYangyang.analyticApproximation` | `[statement checked]` | 0 | **PASS** |
| `GE-S3-family` | `GrassmannianYangyang.smoothReturnFamily` | `[statement checked]` | 0 | **PASS** |
| `GE-S3-descend` | `GrassmannianYangyang.descendUniqueness` | `[statement checked]` | 0 | **PASS** |
| `GE-S3-project` | `GrassmannianYangyang.projectUnique` | `[statement checked]` | 0 | **PASS** |

## Node-by-Node Review

### 1. `GE-S3-baire` — `GrassmannianYangyang.smoothBaire` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:209-214`, `paper/sections/06-conclusion.tex:36-41`.
- **Check:** `check_blueprint.py --root ../blueprint --review GE-S3-baire` exited 0 (`[statement checked]`, zero elisions).
- **Assessment:** Standard closed connected smooth 2D surface hypotheses without orientation. Given any open nonempty `U : Set (SmoothMetric B M)` and countable family `W : ℕ → Set (SmoothMetric B M)` with `∀ n, W n ∈ residual (SmoothMetric B M)`, concludes `IsCompletelyMetrizableSpace (SmoothMetric B M) ∧ BaireSpace (SmoothMetric B M) ∧ (U ∩ ⋂ n, W n).Nonempty`. Unused `variable (g)` is not bound into the theorem signature. Exact match to node Statement, Conventions, and source; no conclusion hidden in hypotheses.

### 2. `GE-S3-Gdelta` — `GrassmannianYangyang.uniquenessGdelta` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:331-345`.
- **Check:** `check_blueprint.py --root ../blueprint --review GE-S3-Gdelta` exited 0 (`[statement checked]`, zero elisions).
- **Assessment:** Fixes a reference metric `r : SmoothMetric B M` and a continuous metric `d` on `ProbabilityMeasure (UnitSphere r)` (`Continuous (Function.uncurry d)`, nonnegative and separating `0 ≤ d u v ∧ (d u v = 0 ↔ u = v)`, symmetric `d u v = d v u`, triangle inequality `d u w ≤ d u v + d v w`). Defines `bad n := {h | ∃ μ ∈ admissible h, 1/(n+1 : ℝ) ≤ d (μ.map (radial h r)) ((liouville h).map (radial h r))}` and concludes `(∀ n, IsClosed (bad n)) ∧ (⋃ n, bad n) = {h | admissible h = {liouville h}}ᶜ ∧ IsGδ {h | admissible h = {liouville h}}`.
- **Explicit choice & operations:** Requiring symmetry and triangle inequality on `d` is satisfied by any weak metric $d_w$ on the compact metrizable space $\mathrm{Prob}(S_r M)$ and matches $d_w$ in the paper without weakening consumer applicability. Since `n : ℕ`, `(n + 1 : ℝ) ≥ 1 > 0`, so the checker's division-by-zero notice does not trigger; `n + 1` matches $n \ge 1$ in the source. Because `liouville h ∈ admissible h` (`GE-S2-liouville`) and `radial h r` is a homeomorphism, the union equality with the complement of `{h | admissible h = {liouville h}}` is exact.

### 3. `GE-S3-model` — `GrassmannianYangyang.analyticModel` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:306-313`.
- **Check:** `check_blueprint.py --root ../blueprint --review GE-S3-model` exited 0 (`[statement checked]`, zero elisions).
- **Assessment:** For any closed connected smooth 2D surface `M`, asserts existence of a real-analytic manifold `N` (`IsManifold IB Top.top N`), a smooth diffeomorphism `M ≃ₘ^∞⟮IB, IB⟯ N`, a finite dimension `n : ℕ`, and a map `ι : N → EuclideanSpace ℝ (Fin n)` which is a topological embedding (`Topology.IsEmbedding ι`), real-analytic (`ContMDiff ... Top.top ι`), and an immersion (`∀ x, Function.Injective (mfderiv% ι x)`).
- **Explicit choice:** Using an existential finite dimension `n : ℕ` matches both Whitney's embedding $\iota : M \hookrightarrow \mathbb{R}^N$ in the source and the node Statement ("into some finite-dimensional Euclidean space"), and is more faithful than fixing dimension 5.

### 4. `GE-S3-approx` — `GrassmannianYangyang.analyticApproximation` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:306-322`.
- **Check:** `check_blueprint.py --root ../blueprint --review GE-S3-approx` exited 0 (`[statement checked]`, zero elisions).
- **Assessment:** Assuming `[IsManifold IB ω M]`, `r : ℕ`, `2 ≤ r`, and `U ∈ @nhds (SmoothMetric B M) (chartCkTopology r) g`, concludes `∃ k : G, k ∈ U ∧ k.IsAnalytic ∧ (orientationCover k).2.2.1.IsAnalytic`. Directly captures analytic approximation of `g` in any $C^r$ neighborhood ($r \ge 2$) on the analytic model together with analyticity of the lifted pullback metric on the orientation cover, matching node Statement and source.

### 5. `GE-S3-family` — `GrassmannianYangyang.smoothReturnFamily` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:267-274` (`variant: project`).
- **Check:** `check_blueprint.py --root ../blueprint --review GE-S3-family` exited 0 (`[statement checked]`, zero elisions).
- **Assessment:** On an oriented (`TauCeti.Orientable IB M`) closed connected smooth surface `M`, given a marked hyperbolic periodic orbit `a : MarkedOrbit g` (`g.HyperbolicReturn a.point a.period`) and a smooth 1-parameter metric family `h : ℝ → G` with `h 0 = g`, produces a regular transverse section chart `e : FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)` (`g.ReturnChart a.period e`), smooth return map `F : ℝ × Plane → Plane`, return time `τ : ℝ × Plane → ℝ`, and fixed-point curve `x : ℝ → Plane` at `0` with `x 0 = 0`, `τ (0, 0) = a.period`, return identity on the radially identified section `radial g (h p.1) (e.slice (F p)) = geodesicFlow (h p.1) (τ p) (radial g (h p.1) (e.slice p.2))`, and continued positive-period hyperbolic fixed point for `t` near `0`.
- **Explicit choice:** Adding the explicit common-domain $C^1$ convergence (`∃ U ∈ 𝓝 0, TendstoUniformlyOn (fun t y ↦ F (t, y)) (fun y ↦ F (0, y)) (𝓝 0) U ∧ TendstoUniformlyOn (fun t ↦ fderiv ℝ (fun y ↦ F (t, y))) (fderiv ℝ (fun y ↦ F (0, y))) (𝓝 0) U`) follows from `ContDiffAt ℝ ∞ F 0` on a compact disk neighborhood and matches the node Statement ("the return maps converge in C¹ on a common smaller disk") and downstream use in `GE-S3-cross`.

### 6. `GE-S3-descend` — `GrassmannianYangyang.descendUniqueness` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:324-329`.
- **Check:** `check_blueprint.py --root ../blueprint --review GE-S3-descend` exited 0 (`[statement checked]`, zero elisions).
- **Assessment:** Assuming `[IsManifold IB ω M]`, `g.IsAnalytic`, and a smooth compactly supported test `b : ℝ → ℝ`, splits cleanly on the designated oriented surface:
  - If `Orientable IB M`: `g` on `M` has a marked hyperbolic orbit `a` with `normalIndex g a.point b < 0` and `g.HasTransverseHomoclinic a.point`.
  - If `¬ Orientable IB M`: the pullback metric `(orientationCover g).2.2.1` on the connected orientation double cover (which is analytic by `SmoothMetric.IsAnalytic.lift`) has a marked hyperbolic orbit `a` with `normalIndex ... a.point b < 0` and `HasTransverseHomoclinic a.point`.
  - Concludes `admissible g = {liouville g}`.
- **Details verified:** Checked `Homoclinic.lean:33-35` confirming `HasTransverseHomoclinic p` requires `q ∉ g.flow.orbit p`, forward/backward approach, and transverse intersection; checked `AnalyticMetric.lean:38-52` confirming `g.IsAnalytic` lifts to `(orientationCover g).2.2.1.IsAnalytic`. Note: the brief's remark about checking how the stable-graph statement is applied to the inverse with exchanged axes pertains to `GE-S3-sequences` (`StableGraphs.lean`, excluded from this review), not `GE-S3-descend` (which depends on `GE-P3.4` and `GE-L2.2`).

### 7. `GE-S3-project` — `GrassmannianYangyang.projectUnique` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:347-360`.
- **Check:** `check_blueprint.py --root ../blueprint --review GE-S3-project` exited 0 (`[statement checked]`, zero elisions).
- **Assessment:** Given `admissible g = {liouville g}`, a sequence `a : ℕ → MarkedOrbit g`, and `ProjectedEquidistributed a (baseProjection g) (areaProbability g)`, concludes both weak convergence of the cumulative period-weighted symmetrized orbit laws `weightedProbability (Finset.range (n + 1)) (fun i ↦ (a i).period) ... (fun i ↦ symmetrizedOrbit (reversal g) (a i))` to `liouville g` and `ProjectedEquidistributed a (lineProjection g) (lineProbability g)`.
- **Explicit choice:** Using `weightedProbability` on `symmetrizedOrbit (reversal g) (a i)` directly matches `\eqref{eq:averages}` in the source; verified `WeightedProbability.lean` and `Projected.lean` to confirm exact correspondence with weak convergence to $m_g$ and `\eqref{eq:grassmannian}` for all continuous line tests.

## What Was Not Checked

- Proofs, proof sketches, and axiom closures (`--lean`, `--deep`, full `lake build`) — out of scope for a `statement` review.
- `GE-S3-sequences` (`StableGraphs.lean`) — explicitly excluded from this review.
