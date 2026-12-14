# Preparation Report: `jacobi-persistence-closure-prepare` (`GE-S2-persist` → `GE-S2-closed`)

## Provenance & Versions

- **Worker**: agent `antigravity`, model `Gemini 4 Neon (Low)`, effort `default`, role `worker_routine`, stage `prepare`, pool index `1` of `2`.
- **Task / Dispatch**: `task_3e26a7518992` / `ctx_301437f107f3` (session `orca_session_id:71abb485-d2f2-44e3-82d5-9e51b4d82d08`).
- **Assigning Lead**: `task_4932eea95e05` / `ctx_ecf3b2e00f26` (coordinator `orca_session_id:60993c55-af5c-4b3d-b258-9c3bb44b95cb`).
- **Main checkout HEAD**: `704bdfd7767b72ecb32bacc031c75d930cdf6256`.
- **Toolchain & Pins** (`formalization_Yangyang/`):
  - `lean-toolchain`: `leanprover/lean4:v4.37.0-rc2`
  - `lake-manifest.json`: `GrassmannianEquidistribution` (local path `../formalization`), `TauCeti` (`c7c4564a2d2b8569c6b0b754ab2de02515355909`), `mathlib` (`a7bad5ae42e320dcf36ebf887120108d5239c727`).
- **Target & Input Nodes Checked**:
  - `blueprint/nodes/GE-S2-persist.md` (`statement-specified`, v1, sha256 `536c9a20afc64112…`)
  - `blueprint/nodes/GE-S2-closed.md` (`statement-frozen`, v1, sha256 `4b148c91cc030b48…`, fingerprint `n1:00000000d16fca03`)
  - `blueprint/nodes/GE-D1-metric.md` (`accepted`, v1, `GrassmannianYangyang.SmoothMetric`, `n1:000000001000e036:00000000174edb8f`)
  - `blueprint/nodes/GE-D1-region.md` (`accepted`, v1, `GrassmannianYangyang.NoConjugatePoints`, `n1:0000000046e56692:000000008132fef0`)
  - `blueprint/nodes/GE-D2-index.md` (`statement-specified`, v1, `GrassmannianYangyang.normalIndex`)
  - `blueprint/nodes/GE-D2-radial.md` (`accepted`, v1, `GrassmannianYangyang.radial`, `n1:000000006ca1db71:00000000beeadc95`)
  - `blueprint/nodes/GE-S2-segment.md` (`statement-specified`, v1)
- **Primary Source Checked**: `paper/sections/02-preliminaries.tex:40-60`, `overleaf/sections/02-preliminaries.tex:70-97`.

---

## 1. Exact Reusable APIs (Persistence, Radial Section, Topology)

All `GrassmannianYangyang` frozen geometry declarations are transparent `abbrev`s over `GrassmannianEquidistribution.SmoothMetric`:
- `GrassmannianYangyang.SmoothMetric B M` ≡ `GrassmannianEquidistribution.SmoothMetric B M` (`Frozen/Geometry/SmoothMetric.lean:16-20`)
- `GrassmannianYangyang.UnitSphere g` ≡ `g.Sphere` (`Frozen/Geometry/UnitSphere.lean:17-22`)
- `GrassmannianYangyang.radial g r : UnitSphere g ≃ₜ UnitSphere r` ≡ `g.radial r` (`Frozen/Geometry/Radial.lean:17-23`)
- `GrassmannianYangyang.NoConjugatePoints g` ≡ `g.noConjugatePoints` (`Frozen/Geometry/NoConjugatePoints.lean:18-24`)
- `GrassmannianYangyang.geodesicFlow g` ≡ `g.flow` (`Frozen/Geometry/GeodesicFlow.lean:17-23`)
- `GrassmannianYangyang.reversal g` ≡ `g.reverse` (`Frozen/Geometry/Reversal.lean:17-22`)
- `GrassmannianYangyang.normalIndex g z b : ℝ` (`Frozen/Paper/NormalIndex.lean:20-24`) is definitionally equal to `g.normalIndex z b` (`formalization/.../Definitions/Geometry/Index.lean:30-31`).

### A. C² Persistence & Continuity APIs
From `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean` (namespace `GrassmannianEquidistribution.SmoothMetric`):

1. **`continuous_normalIndex_C2`** (lines 33–35):
   ```lean
   theorem continuous_normalIndex_C2 (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b) :
       letI := chartC2Topology (I := IB) (M := M)
       Continuous (fun p : SmoothMetric B M × g.Sphere ↦ p.1.normalIndex (g.radial p.1 p.2) b)
   ```
   Depends on `g.continuous_geodesic_from_reference 2 (by decide)` (`RadialFlow.lean:72-78`) and `continuous_scalarCurvature_chartC2` (`TauCeti.Geometry.Manifold.Riemannian.PositiveScalarCurvature.Topology`).

2. **`normalIndex_persists`** (lines 58–62):
   ```lean
   theorem normalIndex_persists (z : g.Sphere)
       (hb : ContDiff ℝ ∞ b) (hs : HasCompactSupport b) (hn : g.normalIndex z b < 0) :
       letI := chartC2Topology (I := IB) (M := M)
       ∀ᶠ p : SmoothMetric B M × g.Sphere in 𝓝 (g, z),
         p.1.normalIndex (g.radial p.1 p.2) b < 0
   ```
   Direct Lean counterpart of the fixed-test persistence sentence in `GE-S2-persist`.

3. **`continuous_normalIndex`** (lines 50–51, smooth topology `chartCInftyTopology` via `open scoped TauCeti.MetricCInfty`):
   ```lean
   theorem continuous_normalIndex (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b) :
       Continuous (fun p : SmoothMetric B M × g.Sphere ↦ p.1.normalIndex (g.radial p.1 p.2) b)
   ```

4. **Openness helpers** (lines 69–94, in `chartCInftyTopology`):
   - `isOpen_negativeIndex_joint : IsOpen {p : SmoothMetric B M × g.Sphere | p.1.negativeIndex (g.radial p.1 p.2)}`
   - `isOpen_negativeIndex : IsOpen {z : g.Sphere | g.negativeIndex z}`
   - `isOpen_exists_negativeIndex : IsOpen {h : SmoothMetric B M | ∃ z : h.Sphere, h.negativeIndex z}`

### B. Radial Section & Self-Identification APIs
From `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean`:
- `SmoothMetric.radial (g h : SmoothMetric B M) : g.Sphere ≃ₜ h.Sphere` (line 94)
- `SmoothMetric.radial_self (g : SmoothMetric B M) (z : g.Sphere) : g.radial g z = z` (line 111)
- `SmoothMetric.continuousAt_normalizeVector (k : ℕ∞) (z : TangentBundle IB M) (hz : z.snd ≠ 0)` (lines 59–62)
- `SmoothMetric.continuous_geodesic_from_reference (k : ℕ∞) (hk : 1 ≤ k)` (`RadialFlow.lean:72-75`)

### C. Topology Comparison & Bridge APIs
From `TauCeti` (scoped via `open scoped TauCeti.MetricCInfty` and `open ContMDiffRiemannianMetric`):
- `ContMDiffRiemannianMetric.chartC2Topology (I := 𝓘(ℝ, B)) (M := M)` — the chart $C^2$ topology on `SmoothMetric B M`.
- `ContMDiffRiemannianMetric.chartCInftyTopology` — the default scoped `TopologicalSpace (SmoothMetric B M)` under `open scoped TauCeti.MetricCInfty`.
- `ContMDiffRiemannianMetric.chartCInftyTopology_le_chartC2Topology : chartCInftyTopology ≤ chartC2Topology` — states that the smooth ($C^\infty$) topology is finer than the $C^2$ topology.
- `continuous_id_of_le chartCInftyTopology_le_chartC2Topology` — gives continuity of `id : (SmoothMetric B M, C∞) → (SmoothMetric B M, C²)` (used in `Persistence.lean:56`).

### D. Time-Shift & Reversal Invariance APIs (second sentence of `GE-S2-persist`)
From `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean`:
- `normalIndex_flow (s : ℝ) (b : ℝ → ℝ) : g.normalIndex (g.flow s z) (fun t ↦ b (t + s)) = g.normalIndex z b` (lines 29–30)
- `normalIndex_reverse (b : ℝ → ℝ) : g.normalIndex (g.reverse z) (fun t ↦ b (-t)) = g.normalIndex z b` (lines 35–36)
- `negativeIndex_flow (s : ℝ) : g.negativeIndex (g.flow s z) ↔ g.negativeIndex z` (line 41)
- `negativeIndex_reverse : g.negativeIndex (g.reverse z) ↔ g.negativeIndex z` (line 48)

---

## 2. Comparison: $C^2$ vs. Smooth ($C^\infty$) Topology Formulations

| Aspect | $C^2$ formulation (`chartC2Topology`) | Smooth formulation (`chartCInftyTopology`) |
| --- | --- | --- |
| **Instance binding** | Must be introduced explicitly via `letI := ContMDiffRiemannianMetric.chartC2Topology (I := 𝓘(ℝ, B)) (M := M)` (not the scoped default). | Default `TopologicalSpace (SmoothMetric B M)` whenever `open scoped TauCeti.MetricCInfty` is active. |
| **Strength** | Strictly stronger statement (fewer open sets in $C^2$, so a $C^2$ neighborhood is automatically a $C^\infty$ neighborhood). | Strictly weaker; sufficient for `GE-S2-closed` alone, but **insufficient** for downstream $C^2$-perturbation consumers (`GE-S3-C2`, `GE-S3-hyper`, `GE-S3-mark`). |
| **Bridge** | `continuous_id_of_le chartCInftyTopology_le_chartC2Topology` pulls any `chartC2Topology` neighborhood of `g` back to a `chartCInftyTopology` neighborhood of `g` (or via `nhds_mono` / `Filter.Tendsto`). | Direct use in `GE-S2-closed` (`IsClosed {g : SmoothMetric B M | NoConjugatePoints g}` is stated in `TauCeti.MetricCInfty`). |

**Recommendation**: Freeze `GE-S2-persist` in `chartC2Topology` (matching `normalIndex_persists` and the blueprint statement "W of g (C²)"). In `GE-S2-closed`, instantiate `GE-S2-persist` at `(g, z)` to get a `chartC2Topology × UnitSphere g` neighborhood, restrict along the constant-direction section `h ↦ (h, z)`, and pull back along `continuous_id_of_le chartCInftyTopology_le_chartC2Topology` to obtain a `chartCInftyTopology` neighborhood of `g`.

---

## 3. Minimum Direct Statement Inputs for `GE-S2-persist`

1. **For the fixed-test persistence statement alone** (matching `normalIndex_persists`):
   - **Minimum direct `statement_inputs`**: `[GE-D2-index, GE-D2-radial]`.
   - Why minimal:
     - `GE-D2-index` provides `normalIndex` and transitively imports `SmoothMetric` (`GE-D1-metric`), `UnitSphere` (`GE-D1-sphere`), `geodesicFlow` (`GE-D1-flow`), and `baseProjection` (`GE-D1-base`).
     - `GE-D2-radial` provides `radial g h : UnitSphere g ≃ₜ UnitSphere h` (which is the Lean realization of $w \mapsto w / |w|_h$ on $S_gM$).
     - `chartC2Topology` is already available from `TauCeti` via `SmoothMetric`.
   - No `Fact (finrank ℝ B = 2)` is needed for `normalIndex_persists` (only `[FiniteDimensional ℝ B] [CompactSpace M] [T2Space M]`).

2. **Uncertainty / Contract Choice on the second sentence of `GE-S2-persist`**:
   - The blueprint node `GE-S2-persist` also states: *"Negative-test existence is invariant under all time shifts and reversal."*
   - If this invariance is bundled into the frozen declaration(s) of `GE-S2-persist`, then `GE-D1-reversal` (`GrassmannianYangyang.reversal`) is **not** currently listed in `statement_inputs` of `GE-S2-persist` (nor transitively in `GE-D2-index` / `GE-D2-radial`) and would need to be added as a direct statement input (alongside `GE-D1-flow`, which is already transitive via `GE-D2-index`).
   - Note that `GE-S2-closed` does **not** use time-shift or reversal invariance; only `GE-L2.3` (and possibly §3 consumers) use them.

---

## 4. Route from `GE-S2-persist` + `GE-S2-segment` to `GE-S2-closed`

Target frozen signature (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedNoConjugate.lean:17-23`):
```lean
theorem closedNoConjugate
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    IsClosed {g : SmoothMetric B M | NoConjugatePoints g}
```

**Order of steps**:
1. Reduce `IsClosed {g | NoConjugatePoints g}` to `IsOpen {g | ¬NoConjugatePoints g}` via `isOpen_compl_iff`, and characterize openness by `isOpen_iff_mem_nhds` at an arbitrary `g` with `¬NoConjugatePoints g`.
2. Unfold `NoConjugatePoints g` (`noConjugatePoints_iff`) to obtain `z : UnitSphere g` whose geodesic has conjugate points.
3. Apply the forward direction of `GE-S2-segment` at `(g, z)` to obtain `b : ℝ → ℝ` with `ContDiff ℝ ∞ b`, `HasCompactSupport b`, and `normalIndex g z b < 0`.
4. Apply `GE-S2-persist` (fixed-test persistence in `chartC2Topology`) at `(g, z, b)` to get `∀ᶠ p in 𝓝_{C² × S_gM} (g, z), normalIndex p.1 (radial g p.1 p.2) b < 0`.
5. Restrict along the continuous section `h ↦ (h, z)` from `(SmoothMetric B M, C∞)` to `(SmoothMetric B M, C²) × UnitSphere g`, using `(continuous_id_of_le chartCInftyTopology_le_chartC2Topology).prodMk continuous_const`, to obtain `∀ᶠ h in 𝓝_{C∞} g, normalIndex h (radial g h z) b < 0`.
6. For each `h` in that `C∞`-neighborhood, apply the reverse direction of `GE-S2-segment` at `(h, radial g h z)` with witness `b` to conclude `¬NoConjugatePoints h`.

**Expected obstacles**:
- Explicit `@` / `letI` topology disambiguation between `chartC2Topology` and `chartCInftyTopology` on `SmoothMetric B M` when composing `continuous_id_of_le chartCInftyTopology_le_chartC2Topology` with `prodMk continuous_const`.
- Ensuring `GE-S2-closed` uses `GrassmannianYangyang.normalIndex` and `GrassmannianYangyang.radial` consistently (both are definitionally/transparently aligned with `GrassmannianEquidistribution.SmoothMetric`).

---

## 5. Exact Remaining Blockers

1. **`GE-D2-index` is still `statement-specified`** (not yet `statement-frozen`), which blocks freezing `GE-S2-persist` (`statement-frozen` gate requires all `statement_inputs` frozen).
2. **`GE-S2-persist` is `statement-specified`** and requires an independent statement review before freezing (source-facing / used by other packages).
3. **`GE-S2-segment` is `statement-specified`** (also needed as a proof input to `GE-S2-closed`, conditional on `GE-X-morseIndex`).
4. **Named next obligation**: frozen `GE-S2-persist` child once `GE-D2-index` is frozen and the parent sketch of `GE-S2-closed` is checked.
