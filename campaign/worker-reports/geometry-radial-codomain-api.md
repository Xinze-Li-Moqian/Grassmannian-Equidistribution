# GE-D2-map Preparation: Radial Codomain, Unit Certification, and Base-Projection API

## Provenance and Scope

- **Worker**: agent `antigravity`, model Gemini 4 Neon (Medium), effort `default`, role `worker_hard`, stage `prepare`, pool index 1 of 2
- **Orca IDs**: Task `task_55024d75a71a`, Dispatch `ctx_31f10fc93855`, session `orca_session_id:ef810719-aff7-4f3d-a569-9627516872db`
- **Assigning lead**: geometry lead Task `task_2e3949f3de5f`, Dispatch `ctx_aa1c6a9af310`
- **Target**: `GE-D2-map` (`blueprint/nodes/GE-D2-map.md`, status `statement-specified`, interface version 1)
- **Scope**: Source and pinned API preparation only. No Lean files edited, no compiler runs, no proof/tactic blocks, no canonical record changes.
- **Versions**:
  - Working checkout HEAD at inspection: `2a34d364b2a3c30c351644eb0758d54f5d1347ac` (brief generated at `704bdfd7767b72ecb32bacc031c75d930cdf6256`; upstream `formalization/` declarations match pinned `836d63c`)
  - Lean toolchain (`formalization_Yangyang/lean-toolchain`): `leanprover/lean4:v4.37.0-rc2`
  - Pinned dependencies (`formalization_Yangyang/lake-manifest.json`): `GrassmannianEquidistribution` (`../formalization`), `TauCeti` (`c7c4564a2d2b8569c6b0b754ab2de02515355909`), `mathlib` (`a7bad5ae42e320dcf36ebf887120108d5239c727`)

## Inspected Input Files and SHA-256 Hashes

```text
778d79d4ba37d60e7e9f7503f73640c0913f66ea7f90fe2060f26fc2fef38b6c  blueprint/nodes/GE-D2-map.md
1efeaec7998f6cb779fe13c4d0d5195124a33880bde0ddac88535c51501e2e74  blueprint/nodes/GE-D2-normalize.md
4dc5b9ae9427cbb8afebb739cd2390f74a5c82e4119da1a7a6f76a9002eb5d09  blueprint/nodes/GE-D1-sphere.md
afac38d3c98f76fc0e76cc547a56df06d4e097dc8b821c97fc27e6a480c2ee86  blueprint/nodes/GE-D1-metric.md
b450df8c4f1c8c04e230a0c9886eb4fed08924cde8991115656816f078ff5b0c  blueprint/nodes/GE-D1-base.md
7fa2fd5189cda2b3e50041c70f29c78e3a2e4fcd931f7078b3d6c5dbc9b597b4  blueprint/nodes/GE-D2-radial.md
b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
7d9194023469b48ea1b4d7467b3e1c39570b7e0efa1a4a732372033c97522560  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean
51d03859eb62d017c7fb550ae51535a139c99264769c1c477c843e2217ed8745  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean
682943044fe421acd71b7d92092cafe8b34bf3b6a5334e27181389ce0f7d3cd5  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean
6d26457af2044e4edb1c564c025c790ac8de4d6334bd3ec86f74a2e6f3aaad97  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean
c4c8062ed9936768cfbc73581e26d40e374c9d869654ab0db1ed44ec181730a6  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean
5abc75f76275e1716ffe7287aca9d9fdd9dd459c135133558647ae81ab2d5ec5  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean
f6cd0013ead4ade99fbc99d40e92ae7d9078cbfe4500c29fe06555e30b336363  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean
d9c77f40016702c2fb51f7c6f6ff565744c0d1ee7b63da7565509f6f9a44e885  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NormalizeVector.lean
cb07c9cd1e9240a79b93af874cb049f5f62a20a437d214cb9781d2ed3fa68dc8  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean
86af4798ed25cf3fa27401be9832ab880bb6d5e62679dfec93b770d56fca8f8f  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Radial.lean
```

## Primary Source Locators

- `overleaf/sections/02-preliminaries.tex:18-21` (§2 `sec:measures`):
  > For weak convergence with varying metrics, identify the unit bundle $S_{g_*}M$ of a fixed reference metric $g_*$ with $S_gM$ by radial rescaling $(x,v)\mapsto(x,v/|v|_g)$. Write $Y=S_{g_*}M$ and give $\Prob(Y)$ the weak topology.
- `paper/sections/02-preliminaries.tex:4-9` (§2 `sec:measures`):
  > Fix a reference metric $g_*$ and identify its unit bundle $Y=S_{g_*}M$ with $S_gM$ by radial rescaling $v\mapsto v/|v|_g$. Projection and reversal are then fixed.
- `blueprint/nodes/GE-D2-map.md:19-21`:
  > For smooth metrics g and h map a g-unit vector into the h-unit bundle by h-normalization at the same footpoint.

## Pinned Existing Interfaces

### 1. Frozen Metric, Sphere, and Normalization Inputs

- **`GrassmannianYangyang.SmoothMetric`** (`GE-D1-metric`, accepted, `n1:000000001000e036:00000000174edb8f`)
  - File: `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/SmoothMetric.lean:16-20`
  - Transparent `abbrev` for `GrassmannianEquidistribution.SmoothMetric B M` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:30`), which is `ContMDiffRiemannianMetric 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)`.
  - Parameters: `(B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]`.

- **`GrassmannianYangyang.UnitSphere`** (`GE-D1-sphere`, accepted, `n1:0000000014f60fca:00000000b0c6afd2`)
  - File: `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean:17-22`
  - Transparent `abbrev` for `g.Sphere` (`SmoothMetric.lean:37-39`), which unfolds to:
    `letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩; UnitTangent 𝓘(ℝ, B) M`,
    where `GrassmannianEquidistribution.UnitTangent I M` (`Geometry/Manifold/Riemannian/UnitTangent.lean:28`) is the subtype `{z : TangentBundle I M // ‖z.snd‖ = 1}`.
  - Parameters: `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] (g : SmoothMetric B M) : Type (max u v)`.

- **`GrassmannianYangyang.normalizeVector`** (`GE-D2-normalize`, `statement-specified`, passed independent statement review `ctx_a7ed88c6ef20` in `campaign/reviews/geometry-statement-v1-batch1.md`, awaiting freeze)
  - File: `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/NormalizeVector.lean:16-20`
  - Transparent `abbrev` for `GrassmannianEquidistribution.SmoothMetric.normalizeVector` (`Paper/Definitions/Geometry/Radial.lean:49-50`):
    `⟨z.proj, (Real.sqrt (h.inner z.proj z.snd z.snd))⁻¹ • z.snd⟩`.
  - Parameters: `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] (h : SmoothMetric B M) (z : TangentBundle 𝓘(ℝ, B) M) : TangentBundle 𝓘(ℝ, B) M`.

### 2. Source Unit Certification and Non-Vanishing

Given `z : UnitSphere g` (equivalently `z : g.Sphere`):

1. **Ambient vector and subtype unit property**:
   - `z.val : TangentBundle 𝓘(ℝ, B) M`
   - `z.property : letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩; ‖z.val.snd‖ = 1`
2. **Norm-vs-inner-product equivalence** (`Paper/Definitions/Geometry/Geodesic.lean:27-30`):
   - `GrassmannianEquidistribution.SmoothMetric.unit_iff (g : SmoothMetric B M) (z : TangentBundle 𝓘(ℝ, B) M)`
   - Type: `(letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩; ‖z.snd‖ = 1) ↔ g.inner z.proj z.snd z.snd = 1`
   - Backed by `Bundle.ContMDiffRiemannianMetric.norm_sq` (`TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Basic.lean:121-126`), which evaluates `‖v‖ ^ 2 = g.inner x v v` under the fibre norm installed by `⟨g.toRiemannianMetric⟩`.
3. **Source inner-product unit certification** (`Geodesic.lean:35-37`):
   - `GrassmannianEquidistribution.SmoothMetric.unit_inner (g : SmoothMetric B M) (z : g.Sphere) : g.inner z.val.proj z.val.snd z.val.snd = 1`
4. **Source non-vanishing certification** (`Geodesic.lean:39-43`):
   - `GrassmannianEquidistribution.SmoothMetric.unit_ne_zero (g : SmoothMetric B M) (z : g.Sphere) : z.val.snd ≠ 0`
   - This is the exact precondition required to exclude the zero-vector junk value of `normalizeVector` and invoke `normalizeVector_unit`.

### 3. Destination Norm and Codomain Unit Certification

Applying `h.normalizeVector` (or `normalizeVector h`) to `z.val` for `z : UnitSphere g`:

1. **Destination fibre inner-product scaling** (`Paper/Definitions/Geometry/Radial.lean:42-44`):
   - `GrassmannianEquidistribution.SmoothMetric.fiber_square_smul (h : SmoothMetric B M) (x : M) (v : TangentSpace 𝓘(ℝ, B) x) (a : ℝ) : h.inner x (a • v) (a • v) = a ^ 2 * h.inner x v v`
2. **Destination inner-product unit certification** (`Radial.lean:52-54`):
   - `GrassmannianEquidistribution.SmoothMetric.normalizeVector_unit (h : SmoothMetric B M) (z : TangentBundle 𝓘(ℝ, B) M) (hz : z.snd ≠ 0) : h.inner z.proj (h.normalizeVector z).snd (h.normalizeVector z).snd = 1`
   - Applied as `h.normalizeVector_unit z.val (g.unit_ne_zero z)`.
3. **Destination bundle-norm certification (codomain subtype membership)**:
   - `(h.unit_iff (h.normalizeVector z.val)).mpr (h.normalizeVector_unit z.val (g.unit_ne_zero z))`
   - Certifies `(letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨h.toRiemannianMetric⟩; ‖(h.normalizeVector z.val).snd‖ = 1)`, which is the exact subtype predicate of `UnitSphere h` (`h.Sphere`).
   - **Norm disambiguation**: The norm `‖·‖` in `UnitSphere h` is the fibre norm from `RiemannianBundle.mk h.toRiemannianMetric` (NOT the model-space norm on `B` and NOT `g`'s metric norm), matching `h.inner` via `Bundle.ContMDiffRiemannianMetric.norm_sq`.
4. **Upstream target definition** (`Radial.lean:74-75`):
   - `GrassmannianEquidistribution.SmoothMetric.radialMap (g h : SmoothMetric B M) (z : g.Sphere) : h.Sphere`
   - Defined directly by `⟨h.normalizeVector z.val, (h.unit_iff _).mpr (h.normalizeVector_unit _ (g.unit_ne_zero z))⟩`.
   - Definitional value identity: `(g.radialMap h z).val = h.normalizeVector z.val` (`rfl`).
   - Algebraic inverse (`Radial.lean:77-78`): `GrassmannianEquidistribution.SmoothMetric.radialMap_inverse (g h : SmoothMetric B M) (z : g.Sphere) : h.radialMap g (g.radialMap h z) = z`.

### 4. Base-Coordinate Projection Interfaces

There are two compatible base-projection levels, both definitionally equal to `z.val.proj`:

1. **Raw tangent-bundle footpoint (`Bundle.TotalSpace.proj`)**:
   - `(h.normalizeVector z.val).proj = z.val.proj` (`rfl`)
   - `(g.radialMap h z).val.proj = z.val.proj` (`rfl`)
2. **Frozen continuous footpoint projection (`GE-D1-base`, accepted, `n1:00000000a7ca59f0:00000000b8bca3b8`)**:
   - `GrassmannianYangyang.baseProjection` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/BaseProjection.lean:17-22`), transparent `abbrev` for `GrassmannianEquidistribution.SmoothMetric.base` (`SmoothMetric.lean:41-43`), which delegates to `GrassmannianEquidistribution.UnitTangent.footpoint` (`Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean:26-28`).
   - Type: `(g : SmoothMetric B M) → C(UnitSphere g, M)`, with underlying map `fun z ↦ z.val.proj`.
   - Preservation identity for `radialMap`: `baseProjection h (radialMap g h z) = baseProjection g z` (equivalently `h.base (g.radialMap h z) = g.base z`) holds definitionally (`rfl`), with **no** `[FiniteDimensional ℝ B]` requirement.
   - Contrast with `GrassmannianEquidistribution.SmoothMetric.radial_base` (`Radial.lean:102`, `h.base (g.radial h z) = g.base z := rfl`), which routes through the homeomorphism `g.radial h` (`GE-D2-radial`) and therefore inherits `[FiniteDimensional ℝ B]`.

## Required vs. Unnecessary Instance Arguments

| Declaration | `{B} [NormedAddCommGroup B] [InnerProductSpace ℝ B]` | `[FiniteDimensional ℝ B]` | `{M} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]` | `[T2Space M]` / `[CompactSpace M]` / `[Fact (finrank ℝ B = 2)]` |
| --- | :---: | :---: | :---: | :---: |
| `SmoothMetric` (`GE-D1-metric`) | Required | **Not required** | Required | Not required |
| `UnitSphere` (`GE-D1-sphere`) | Required | **Not required** | Required | Not required |
| `baseProjection` / `SmoothMetric.base` (`GE-D1-base`) | Required | **Not required** | Required | Not required |
| `normalizeVector` (`GE-D2-normalize`) | Required | **Not required** | Required | Not required |
| `unit_iff`, `unit_inner`, `unit_ne_zero` | Required | **Not required** | Required | Not required |
| `fiber_square_smul`, `normalizeVector_unit` | Required | **Not required** | Required | Not required |
| **`radialMap` (`GE-D2-map`)** | **Required** | **Not required** | **Required** | **Not required** |
| `radialMap_inverse` | Required | **Not required** | Required | Not required |
| `continuous_radialMap`, `radial` (`GE-D2-radial`), `radial_base` | Required | **Required** | Required | Not required |

**Key verification of `[FiniteDimensional ℝ B]` omission**: Although `Radial.lean:20` declares `variable [FiniteDimensional ℝ B]` at section top, `unit_iff` (`Geodesic.lean:27`), `unit_inner` (`Geodesic.lean:35`), `unit_ne_zero` (`Geodesic.lean:39`), `fiber_square_smul` (`Radial.lean:42`), `normalizeVector_unit` (`Radial.lean:52`), and `radialMap_inverse` (`Radial.lean:77`) all explicitly `omit [FiniteDimensional ℝ B]`. Because `radialMap_inverse` calls `h.radialMap g (g.radialMap h z)` without `[FiniteDimensional ℝ B]`, and every symbol in `radialMap`'s type and body omits it, `GrassmannianEquidistribution.SmoothMetric.radialMap` does **not** take `[FiniteDimensional ℝ B]`. Only continuity (`continuousAt_normalizeVector` → `continuous_metric_pairing` → `continuous_metricTensor_chartCk`) introduces `[FiniteDimensional ℝ B]`, which is why `GrassmannianYangyang.radial` (`Frozen/Geometry/Radial.lean:19`) includes it while `GrassmannianYangyang.radialMap` should omit it.

## Proposed Candidate Contract and Consumer Interface

- **Proposed declaration**: `GrassmannianYangyang.radialMap` in `GrassmannianYangyang.Frozen.Geometry.RadialMap` as a transparent `abbrev` reusing `g.radialMap h`:
  - Signature: `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] (g h : SmoothMetric B M) (z : UnitSphere g) : UnitSphere h`
  - Argument order `(g h : SmoothMetric B M)` matches both upstream `g.radialMap h` and frozen `GrassmannianYangyang.radial g r` (`GE-D2-radial`).
- **Suggested `consumer-uses` checks** (all without `[FiniteDimensional ℝ B]`):
  1. Underlying tangent vector equals `normalizeVector h z.val`: `(radialMap g h z).val = normalizeVector h z.val` (`rfl`).
  2. Base-coordinate preservation: `(radialMap g h z).val.proj = z.val.proj` (`rfl`), and (if `BaseProjection` is imported in the consumer block) `baseProjection h (radialMap g h z) = baseProjection g z` (`rfl`).
  3. Destination unit norm / inner product certification: `h.inner z.val.proj (radialMap g h z).val.snd (radialMap g h z).val.snd = 1` (via `h.unit_inner (radialMap g h z)` or `h.normalizeVector_unit z.val (g.unit_ne_zero z)`).
  4. Two-sided inverse by swapping metrics: `radialMap h g (radialMap g h z) = z` (via `g.radialMap_inverse h z`).
- **Child/consumer relationship note**:
  - `GE-D2-map` has `statement_inputs: [GE-D2-normalize, GE-D1-sphere, GE-D1-metric]`.
  - `GE-D2-radial` (`GrassmannianYangyang.radial`, already `accepted` as constitutional) currently lists `statement_inputs: [GE-D1-sphere, GE-D1-metric]` and wraps `g.radial r` whose `toFun` is `g.radialMap r`. Keeping `GE-D2-map` as the non-topological sphere-to-sphere map without `[FiniteDimensional ℝ B]` is fully compatible with `GE-D2-radial` (where `radial g r z = radialMap g r z` holds definitionally once `[FiniteDimensional ℝ B]` is in scope).

## Single-Module Cache Dependencies for the Final Candidate

For a single-module compile of `GrassmannianYangyang/Frozen/Geometry/RadialMap.lean` via `lake env lean -R . -o ...`:

1. **Frozen campaign modules (`formalization_Yangyang/.lake/build/lib/lean/GrassmannianYangyang/Frozen/Geometry/`)**:
   - `SmoothMetric.olean` — **present** (10,432 B, `Dec 13 15:42`)
   - `UnitSphere.olean` — **present** (10,904 B, `Dec 13 15:42`)
   - `NormalizeVector.olean` — **present** (12,928 B, `Dec 13 16:46`; compiled after `NormalizeVector.lean` at `16:26`). *Dependency order*: if `RadialMap.lean` imports `GrassmannianYangyang.Frozen.Geometry.NormalizeVector` (recommended so the frozen module graph mirrors `statement_inputs: [GE-D2-normalize, GE-D1-sphere, GE-D1-metric]`), `NormalizeVector.olean` must remain compiled ahead of `RadialMap.lean`.
   - `BaseProjection.olean` — **present** (26,376 B, `Dec 13 15:44`). Optional: only needed if the candidate file or `consumer-uses` block imports `BaseProjection` directly to state `baseProjection h (radialMap g h z) = baseProjection g z`.
2. **Upstream strict-library modules (`formalization/.lake/build/lib/lean/GrassmannianEquidistribution/`)**:
   - `Paper/Definitions/Geometry/Radial.olean` — **present** (161,176 B, `Dec 13 14:29`)
   - `Paper/Definitions/Geometry/Geodesic.olean` — **present** (145,248 B, `Dec 13 14:29`; public transitive import of `Radial.lean`)
   - `Paper/Definitions/Geometry/SmoothMetric.olean` — **present** (193,440 B, `Dec 13 14:29`)
   - `Geometry/Manifold/Riemannian/UnitTangent.olean` — **present** (151,728 B, `Dec 13 14:27`)
   - `Geometry/Manifold/Riemannian/UnitTangent/Reversal.olean` — **present** (116,296 B, `Dec 13 14:27`)
3. **Summary**: No missing upstream `.olean` cache blocker (unlike `GE-D1-curve`). All required `.olean` artifacts are already cached locally.

## Remaining Blocker and Uncertainties

- **Gate blocker**: `GE-D2-normalize` is currently `status: statement-specified` (passed independent statement review `ctx_a7ed88c6ef20` in `campaign/reviews/geometry-statement-v1-batch1.md`, pending canonical freeze publication by the coordinator). `GE-D2-map` cannot pass the `statement-frozen` gate until `GE-D2-normalize` is frozen.
- **No mathematical or API uncertainty**: Upstream `SmoothMetric.radialMap` (`Radial.lean:74-75`) matches the source formula `(x, v) ↦ (x, v / |v|_h)` verbatim, requires no extra instances beyond `SmoothMetric`/`UnitSphere`/`normalizeVector`, and is already compiled in the pinned cache.
