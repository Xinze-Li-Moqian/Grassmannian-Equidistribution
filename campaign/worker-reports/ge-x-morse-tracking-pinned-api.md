# GE-X-morseTracking · pinned API preparation

Lead 8 worker 2, Codex / gpt-6.3-astra / low, worker_routine prepare, task_3e99ec998ec8, ctx_719ec8d0e0a6, session 9299bda7-221c-48d6-bf07-78ca3e0a6442. Read-only source search at brief base 53a4048bfbec. No compiler checks or independent review.

## Pin and inputs

The checkout root missed by the brief is formalization_Yangyang. Lean v4.37.0-rc2, manifest and local Mathlib HEAD a7bad5ae42e320dcf36ebf887120108d5239c727. SHA-256 values follow.

- formalization.json 87570e910564963291f44d17d6f34cbe3601663d5dddc01c42dc8919beb25d04
- blueprint/nodes/GE-X-morseTracking.md 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55
- lean-toolchain dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24
- lake-manifest.json 46d51ffe7cd25a57e5e8bd2329287202f7f3f5aec69a455ca5c41b7525ce1771
- GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean lines 13–22, 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4
- Node-recorded paper hash fa8de4ca01ade563a350edb665f8f2c5edc6b34509593eb9326dd163f5428e35 (web text consulted, hash not rechecked).

## Reusable signatures

Under Mathlib/Topology/MetricSpace, namespace Metric. GromovProduct.lean:37–58 (f671314f812084f18dee28dc48797f43a0c191c3ff31f63c02c1d7f1a4c96a3c), variables `{X : Type*} [PseudoMetricSpace X] (x y z : X)`.

- `gromovProduct (x y z : X) : ℝ`
- `gromovProduct_eq : gromovProduct x y z = (dist x y + dist x z - dist y z) / 2`
- `gromovProduct_comm : gromovProduct x y z = gromovProduct x z y`
- `gromovProduct_nonneg : 0 ≤ gromovProduct x y z`
- `gromovProduct_le_dist_left : gromovProduct x y z ≤ dist x y`
- `gromovProduct_le_dist_right : gromovProduct x y z ≤ dist x z`

Basepoint first. Translate the frozen product to `Metric.gromovProduct w x y` using distance symmetry. Import this file explicitly in a provider.

HausdorffDistance.lean:461,660–664,714–715,728–729,785–786 (d66f865cead114672dc78b88723f1ec637db49b82e5ac2489e5ceff5d501ac4a), variables `{α : Type u} {β : Type v} [PseudoMetricSpace α] [PseudoMetricSpace β] {s t : Set α} {Φ : α → β}`.

- `hausdorffDist (s t : Set α) : ℝ := ENNReal.toReal (hausdorffEDist s t)`
- `hausdorffDist_le_of_infDist {r : ℝ} (hr : 0 ≤ r) (H1 : ∀ x ∈ s, infDist x t ≤ r) (H2 : ∀ x ∈ t, infDist x s ≤ r) : hausdorffDist s t ≤ r`
- `hausdorffDist_le_of_mem_dist {r : ℝ} (hr : 0 ≤ r) (H1 : ∀ x ∈ s, ∃ y ∈ t, dist x y ≤ r) (H2 : ∀ x ∈ t, ∃ y ∈ s, dist x y ≤ r) : hausdorffDist s t ≤ r`
- `hausdorffDist_image (h : Isometry Φ) : hausdorffDist (Φ '' s) (Φ '' t) = hausdorffDist s t`

Use infDist for potentially discontinuous f. A reverse nearest point need not exist. Both sets are nonempty and bounded by the interval estimates, important when extracting information from toReal (infinite distance maps to zero). GE-S4-track.md:72 separately has compactness at C=0 and can extract witnesses before exhaustion.

## Search boundary and proposed dependencies

Targeted searches in pinned Topology, Geometry, Dynamics and Analysis for Gromov product/hyperbolicity, quasigeodesic, Morse lemma, tight span and injective hull, plus hyperconvex, tightspan, injectivemetric and geodesicspace in Topology/MetricSpace, found only the product file for these concepts. Public GitHub-indexed Lean 4 searches for Gromov hyperbolicity, Morse quasigeodesics and hyperconvex injective hulls surfaced [filling area](https://github.com/lowrank/gromov-filling-lower-bound) and [a project index](https://github.com/openai/math/blob/main/lean/formalization.yaml), no verified Lean match even for qualitative stability. Bounded discovery only. [Gouëzel's AFP](https://isa-afp.org/entries/Gromov_Hyperbolicity.html) is Isabelle/HOL. [Article pp. 1–3](https://arxiv.org/pdf/1810.04579) names Morse_Gromov_theorem' with 92, whereas the simplified argument gives 2460. An existential tracking radius or unspecified multiple is insufficient.

1. Proposed ambient extension child consumes only X, δ and the frozen four-point bound. Return a metric Y with isometry X → Y, the same four-point δ for all Y, and an endpoint-preserving unit-speed interval segment for every pair. The paper p. 3 invokes Bonk–Schramm. A tight span would need both its geodesicity and preservation of this exact δ. No matching pinned construction found. A local variant may restrict X to the union of both images first, then require this same extension contract there. An arbitrary normed embedding or just the supplied segment does not justify auxiliary projections and joins.
2. Geodesic ambient child consumes that segment family and frozen data, including arbitrary f. Separate short endpoints from the interpolation branch (p. 3 Lemma 2.1 requires endpoint separation ≥ ΔC, Δ > 1). Require quantitative projection/contraction estimates, optimized induction and two directed bounds with total budget 92 L²(C+δ) including approximation. The simplified constants cannot certify this child.
3. Detached provider consumes both children and transports the images back by hausdorffDist_image. Keep ray and line limits with GE-S4-track. Exact remaining blocker for pinned API gap adjudication is construction of the same-δ extension or a direct four-point replacement and the optimized quantitative geodesic theorem. Neither child is established by this search.
