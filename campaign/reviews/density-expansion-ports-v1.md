# Independent Expansion Review: `density-expansion-ports-v1`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_df98eff1c1fb`
- **Agent / model / effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session / Terminal:** `task_a18efaec7b85` / `ctx_df98eff1c1fb` / `orca_session_id:88269649-4f63-4969-9f63-ed50a8343545` / `structworker_83da51b7-32cd-406d-969b-02d25c0936c5`
- **Date:** `2026-12-13`
- **Package / Stage:** `density` / `expansion` (interface version 1)
- **Source lead Task / Dispatch / Run:** `task_80c9e7134526` / `ctx_f4d29d705b5e` / `run:run_6736d41a99ff`
- **Independence:** Fresh session; authored nothing in `density` (package contributors recorded as `codex`: `codex/gpt-6.2-sol`, `codex/gpt-6.3-astra`).
- **Candidate commit:** `df971e6570b3c26cd5009b448ad2ff22d3aef248` (`Expand six frozen density proof ports`; verified zero diff between `df971e6570b3` and working tree on all 6 target node files prior to appending Review log verdicts).

## Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit df971e6570b3c26cd5009b448ad2ff22d3aef248`:

Target node files:
- `c28e4c2862edbd6c27853a2a80ee8e04db0b399477bc77536c2a2c1390c5657a`  `blueprint/nodes/GE-S3-Gdelta.md`
- `43ad7975aa14eec70a9f279176a138b7851de79a62b4b69926f08384519fee7f`  `blueprint/nodes/GE-S3-baire.md`
- `b304a126bedde81ea86c9cf1ba8785de1e4db6b22c4a029a564ba3a741778495`  `blueprint/nodes/GE-S3-descend.md`
- `700e39efabff2f38141722b0aea9fd8d5c9ce5118768d6aa5ddbc1fd9bb94038`  `blueprint/nodes/GE-S3-family.md`
- `8f006ec628620dcdda0919390b2b58fd4c352ac84d6530d937c7af92101d8a41`  `blueprint/nodes/GE-S3-model.md`
- `9f7a1eab08db8389799dcf4c89dceff94ed5418880a53fd72a3482e035754e3f`  `blueprint/nodes/GE-S3-project.md`

Corresponding v1 frozen Lean target files at `df971e6570b3c26cd5009b448ad2ff22d3aef248`:
- `4b566aa9fea42075ec28d48142c09aceb9aa0ae91ff3ca04ba612e4e920c7e9c`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniquenessGdelta.lean`
- `85ef48c5ca1565c747897f7e57dad2672ee0941aacae34213f56183124cac753`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothBaire.lean`
- `7b245ac64209ee6c3f491d4ba48cb7635ee6f25d4cbc51549c737bb5dc04fa27`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DescendUniqueness.lean`
- `d39e53758686adbb2e898114364d1d5cf83a9cf3b2051992c07416e68e7e645f`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SmoothReturnFamily.lean`
- `bc6a54285c1879e52ca90bae55102709ab391e0f8762d61b0afe93e1cd8268fc`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticModel.lean`
- `cfaad975749d72a5788a7f4baaedb78c4b3f597f817e4ec22f968103454b7be5`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ProjectUnique.lean`

## Mechanical Checks

1. `check_blueprint.py --proof-layout GE-S3-Gdelta GE-S3-baire GE-S3-descend GE-S3-family GE-S3-model GE-S3-project`:
   Exited 0 — `ok <ID>: Proof layout as the sketch gate requires` for all 6 nodes.
2. `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-Gdelta.md ... ../blueprint/nodes/GE-S3-project.md`:
   Exited 0 — `OK check-names: 6 file(s), 8 distinct name(s), 8 found in sources, 0 by Lean probe, 0 unresolved`.

## Summary of Verdicts

| Node | Frozen Target | `--proof-layout` | `--check-names` | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S3-Gdelta` | `GrassmannianYangyang.uniquenessGdelta` | PASS | OK (0/0) | **PASS** |
| `GE-S3-baire` | `GrassmannianYangyang.smoothBaire` | PASS | OK (4/4) | **PASS** |
| `GE-S3-descend` | `GrassmannianYangyang.descendUniqueness` | PASS | OK (1/1) | **PASS** |
| `GE-S3-family` | `GrassmannianYangyang.smoothReturnFamily` | PASS | OK (0/0) | **PASS** |
| `GE-S3-model` | `GrassmannianYangyang.analyticModel` | PASS | OK (0/0) | **PASS** |
| `GE-S3-project` | `GrassmannianYangyang.projectUnique` | PASS | OK (3/3) | **PASS** |

## Finding-by-Finding Node Review

### 1. `GE-S3-Gdelta` — `GrassmannianYangyang.uniquenessGdelta` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:331-345`.
- **Frozen inputs checked:** `ClosedGraph.lean` (`GE-S2-graph`), `WeakContinuity.lean` (`GE-S2-cont`), `LiouvilleAdmissible.lean` (`GE-S2-liouville`), `Radial.lean` (`GE-D2-radial`).
- **Assessment (reference graph & threshold exactness):**
  - Step 1 transports competitors to the fixed reference space $K = \mathrm{Prob}(S_r M)$ via `radial h r` and `radial r h` (homeomorphism inverses, `radialMap_inverse`). The closedness of the reference graph `{p : G × K | p.2.map (radial r p.1) ∈ admissible p.1}` matches the 1st conjunct of `admissibleClosedGraph r`, and continuity of `h ↦ (liouville h).map (radial h r)` matches the 3rd conjunct of `weakContinuityMeasures r` (`[Nonempty M]` follows from `[ConnectedSpace M]`). Compactness of `K` follows from compact Hausdorff metrizability of `UnitSphere r`.
  - Step 2 intersects the closed graph with `(h, ν) ↦ d ν (L h) ∈ [1/(n+1), ∞)` (continuous by `hc : Continuous (Function.uncurry d)`), projects via `Prod.fst` (a closed map by compactness of `K`), and recovers `bad n` with exact threshold `1/(n+1 : ℝ)` in both directions via the radial inverse.
  - Step 3 uses `liouvilleMemAdmissible h` (`GE-S2-liouville`) so `admissible h ≠ {liouville h}` iff there exists `μ ∈ admissible h` with `μ ≠ liouville h`; radial transport preserves distinctness, `hz` converts distinctness to `0 < d`, and the Archimedean property gives exact union equality `(⋃ n, bad n) = {h | admissible h = {liouville h}}ᶜ` and hence `IsGδ`.
  - `## Lean correspondence` specifies porting the fixed reference-space argument and closed projection into an adapted provider constructing the explicit separation tests (no wrapping of original theorem). `## Open issues` accurately records the `[filled]` transition from diagonal neighborhoods to the explicit separator `d` and global `liouvilleMemAdmissible`.

### 2. `GE-S3-baire` — `GrassmannianYangyang.smoothBaire` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:209-214`, `paper/sections/06-conclusion.tex:36-41`.
- **Frozen definitions & TauCeti topology checked:** `SmoothMetric.lean` (`GE-D1-metric`), `formalization/.../Paper/Definitions/Geometry/Topology.lean:32-47`.
- **Assessment (TauCeti topology & Baire intersection):**
  - Step 1 uses the point-indexed `trivializationAt` cover of `symmetricBilinearMaps` on open base sets, applies TauCeti's `chartCInftyTopology_eq_frameTopology` to identify the scoped `TauCeti.MetricCInfty` topology on `SmoothMetric B M` with the frame topology, and applies `isCompletelyMetrizableSpace_frameTopology` at `n = ∞` on `[CompactSpace M]` to get `IsCompletelyMetrizableSpace G`.
  - Step 2 derives `BaireSpace G` by instance inference, takes the countable intersection `⋂ n, W n ∈ residual G`, applies `dense_of_mem_residual`, intersects with the nonempty open set `U`, and commutes to match `(U ∩ ⋂ n, W n).Nonempty`.
  - `## Lean correspondence` specifies porting the proof bodies from `Topology.lean:32-47` and adding the countable residual intersection in the provider. `## Open issues` accurately records the `[filled]` details.

### 3. `GE-S3-descend` — `GrassmannianYangyang.descendUniqueness` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:324-329`.
- **Frozen inputs & definitions checked:** `AnalyticRigidity.lean` (`GE-P3.4`), `OrientationDoubleCover.lean` (`GE-L2.2`), `OrientationCover.lean` (`GE-D2-cover`), `AnalyticMetric.lean` (`SmoothMetric.IsAnalytic.lift`), `formalization/.../Proposition_3_5/Analytic.lean:53-70`.
- **Assessment (cover measure descent):**
  - Step 1 (orientable branch): obtains `TauCeti.Manifold.Orientation IB M (Fin 2)` from `Orientable IB M` and applies `analyticRigidity` (`GE-P3.4`) directly with `ha`, `a`, `b`, `hb`, `hc`, and the three marked witnesses.
  - Step 2 (nonorientable branch): uses connectedness (`OrientationLift.connected`, which also supplies `[Nonempty]` for `orientationDoubleCover`) and canonical `Fin 2`-orientation of `OrientationCover IB M`, analyticity of the prescribed pullback `(orientationCover g).2.2.1` (definitionally `OrientationLift.metric g`) via `SmoothMetric.IsAnalytic.lift`, and applies `analyticRigidity` (`GE-P3.4`) upstairs with the cover's marked orbit and common test `b`.
  - Step 3: applies the 5th (last) conjunct of `orientationDoubleCover g` (`GE-L2.2`), `(admissible c.2.2.1 = {liouville c.2.2.1} → admissible g = {liouville g})`, where `c := orientationCover g` has `c.2.2.1` definitionally equal to the pullback metric of Step 2.
  - `## Lean correspondence` specifies porting the two case branches from `Analytic.lean:53-70` using the frozen `GE-P3.4` and `SmoothMetric.IsAnalytic.lift` (adapted provider, not wrapping the original theorem).

### 4. `GE-S3-family` — `GrassmannianYangyang.smoothReturnFamily` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:267-274` (`variant: project`).
- **Frozen definitions & original files checked:** `HasMultiplier.lean` (`GE-D2-return`), `Multipliers.lean`, `Radial.lean` (`GE-D2-radial`), `ExternalSymplecticReturn.lean` (`GE-X-symplecticReturn`), `FamilyFlow.lean`, `RadialFamily.lean`, `TransverseDisk.lean`, `Dynamics/StableManifold/{Existence,Periodic,Variation}.lean`.
- **Assessment (smooth fixed disk & parameterized multiplier argument):**
  - Step 1: joint smoothness of the metric family `hs` yields joint ambient smoothness (`∞`) of the conjugated flow `Φ_s(t) = R_{h(s),g} ∘ φ_{h(s)}^t ∘ R_{g,h(s)}` on `TM` near unit vectors (strictly positive squared norms give smooth reciprocal square roots).
  - Step 2: from `ho : Orientable IB M`, constructs the centered smooth (`∞`) angular sphere chart at `p = a.point`, completes the nonzero flow velocity to a linear equivalence `L : ℝ × ℝ² ≃L[ℝ] B × ℝ`, defines the fixed disk `S(y) = A⁻¹(A(p) + L(0, y))`, and applies the smooth (`∞`) inverse function theorem to `(s, t, y) ↦ (s, A(Φ_s(t) S(y)))` to obtain a smooth read `(s, q) ↦ (u, y')` with encode/decode germs and a regular flow box `e` at `s = 0` with `e.slice = S`.
  - Step 3: sets `(u, z) = read(s, Φ_s(T) S(y))`, `F(s, y) = z`, `τ(s, y) = T - u` (`T = a.period`). Gives `ContDiffAt ℝ ∞` at `(0, 0)`, `τ(0, 0) = T`, the exact radial hit identity `radial g (h s) (e.slice (F(s, y))) = geodesicFlow (h s) (τ(s, y)) (radial g (h s) (e.slice y))` on a neighborhood of `(0, 0)`, and `g.ReturnChart a.period e`.
  - Step 4: `ha : g.HyperbolicReturn a.point a.period` excludes multiplier `1` for `D_y F(0, 0)`, so `I - D_y F(0, 0)` is invertible; smooth IFT gives `x : ℝ → Plane` with `x 0 = 0`, `ContDiffAt ℝ ∞ x 0`, `F(s, x s) = x s`, and `T_s = τ(s, x s) > 0` near `0`. Recentering the flow box at `x(s)` yields return germ `y ↦ F(s, x(s) + y) - x(s)` at `T_s`: verified algebraically via `Φ_s(T_s) S(x(s) + y) = Φ_s(T_s - T + u(s, x(s) + y)) S(F(s, x(s) + y))` and the encode identity, so changing `T` to `T_s` shifts only the time component. Continuity of `s ↦ D_y F(s, x(s))`, openness of hyperbolicity, chart-transition conjugacy (`hasMultiplier_iff`), and smooth radial conjugacy give `(h s).HyperbolicReturn (radial g (h s) (e.slice (x s))) (τ(s, x s))` near `0`.
  - Step 5: joint smoothness of `F` on a product neighborhood gives continuity of `F` and `D_y F = (fderiv ℝ F) ∘ inr`; taking a compact closed ball `U ∈ 𝓝 0` inside the disk factor yields both `TendstoUniformlyOn` limits (`C⁰` and `C¹`) on the same `U`.
  - `## Open issues` transparently records `[filled]` that `GE-X-symplecticReturn` is unused in this route (absence of multiplier `1` suffices directly). `## Lean correspondence` specifies porting at smooth order `∞` and adapting the original modules rather than wrapping.

### 5. `GE-S3-model` — `GrassmannianYangyang.analyticModel` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:306-313`.
- **Frozen inputs checked:** `ExternalWhitneyEmbedding.lean` (`GE-X-whitneyEmbedding`), `ExternalWhitneyApproximation.lean` (`GE-X-whitneyApproximation`), `formalization/.../Proposition_3_5/AnalyticModel.lean:34`.
- **Assessment (model witness extraction):**
  - Step 1 instantiates `externalWhitneyEmbedding` at `r = (∞ : WithTop ℕ∞)` (`1 ≤ ∞`, `∞ ≤ ∞`, `[IsManifold 𝓘(ℝ, B) ∞ M]`, `[T2Space M]`, `[SecondCountableTopology M]`), extracting `N : Type v`, its topology, `ChartedSpace B N`, `IsManifold IB ω N`, and `M ≃ₘ^∞⟮IB, IB⟯ N`.
  - Step 2 supplies `n := 2 * finrank ℝ B + 1` and retains the exact map `ι : N → EuclideanSpace ℝ (Fin n)` together with `Topology.IsEmbedding ι`, `ContMDiff IB 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ω ι`, and `∀ x, Function.Injective (mfderiv ... ι x)`. Every typeclass, universe, and conjunct matches `AnalyticModel.lean` exactly.
  - `## Open issues` accurately notes `[filled]` that `GE-X-whitneyApproximation` is unused here and deferred to `GE-S3-approx`.

### 6. `GE-S3-project` — `GrassmannianYangyang.projectUnique` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:347-360`.
- **Frozen inputs & definitions checked:** `AdmissibleClusters.lean` (`GE-S3-cluster`), `ProjectedEquidistributed.lean` (`GE-D1-projected`), `LineProbability.lean` (`GE-D1-law`), `formalization/.../Theorem_1_3/{WeakLimits,Equidistribution}.lean`, `Projected.lean`.
- **Assessment (identical sequence & multiplicity in both limits):**
  - Step 1 keeps the given sequence `a : ℕ → MarkedOrbit g` unchanged, forming the exact finite period-weighted averages over `Finset.range (n + 1)` of `symmetrizedOrbit (reversal g) (a i)` matching both `AdmissibleClusters.lean` and `ProjectUnique.lean`. For any strictly increasing subsequence converging to `ν`, `admissibleClusters g a ha` gives `ν ∈ admissible g`, and `hu : admissible g = {liouville g}` identifies `ν = liouville g`.
  - Step 2 uses compactness and metrizability (hence first-countability) of `ProbabilityMeasure (UnitSphere g)` to turn every `MapClusterPt` into a strictly increasing subsequential limit, upgrading Step 1 to full weak convergence of the entire sequence to `liouville g`.
  - Step 3 pushes the exact same cumulative averages forward along continuous `lineProjection g`; `(liouville g).map (lineProjection g) = lineProbability g` by definition, `map_cumulative` commutes pushforward with the weighted average, `lineProjection g (reversal g y) = lineProjection g y` eliminates the symmetrization, and `projectedEquidistributed_iff` yields `ProjectedEquidistributed a (lineProjection g) (lineProbability g)` with identical sequence, periods, denominators, and index sets in both conjuncts.
  - `## Lean correspondence` specifies porting the compactness and pushforward arguments using the frozen `GE-S3-cluster` child and existing helpers (adapted provider, not wrapping).

## What Was Not Checked

- Lean provider implementations, Lean compilation, proof sketches, and axiom/dependency audits (`--lean`, `--deep`, `lake build`) — out of scope for an `expansion` review on a shared checkout.
- Upstream/external stub proofs (`GE-X-whitneyEmbedding`, `GE-X-whitneyApproximation`, `GE-X-symplecticReturn`, `GE-P3.4`, `GE-S3-cluster`) — reviewed only at their frozen statement interfaces.
