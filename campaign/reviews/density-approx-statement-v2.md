# Independent Statement Review: `density-approx-statement-v2`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_87d623925ef0`
- **Agent / model / effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session / Terminal:** `task_58417eb0dc13` / `ctx_87d623925ef0` / `orca_session_id:9984ca2a-e070-43e9-9025-530b50f69abd` / `structworker_e2605072-1329-4d0e-b322-3bf828566078`
- **Date:** `2026-12-13`
- **Package / Stage:** `density` / `statement` (interface version 2, pre-freeze)
- **Independence:** Fresh session; authored nothing in `density` (package contributors recorded as `codex`).
- **Candidate commit:** `ecdbe64824ab93336fa2f08d4e220dcd840f4747` (`Prepare density approximation interface v2 for statement review`; verified zero diff between `ecdbe64824ab93336fa2f08d4e220dcd840f4747` and working tree on both reviewed files).

## Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit ecdbe64824ab93336fa2f08d4e220dcd840f4747 blueprint/nodes/GE-S3-approx.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticApproximation.lean`:

- `94a62e3b8b65b90bb116af47899877c03424c1440cd5c3dbf192f9ba7b8c121b`  `blueprint/nodes/GE-S3-approx.md`
- `09d658f07dbaef75a0fb7046b871fc992800edfe5e4687c60a76e4ddc49c2c53`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticApproximation.lean`

## Summary of Verdicts

| Node | Interface v | Declaration | `--review` | Elisions | Verdict |
| --- | --- | --- | --- | --- | --- |
| `GE-S3-approx` | 2 | `GrassmannianYangyang.analyticApproximation` | `[statement checked]` | 0 | **PASS** |

## Node Review

### `GE-S3-approx` — `GrassmannianYangyang.analyticApproximation` (v2) — **PASS**

- **Source:** `paper/sections/03-conjugate-points.tex:306-322` (`§3 prop:density`).
- **Status & Metadata:** Properly demoted to `status: statement-specified`, `interface_version: 2`, with stale v1 `lean_fingerprint` removed prior to re-freeze. `statement_inputs` (`GE-D1-metric`, `GE-D2-cover`, `GE-D1-sphere`) are all `audited`; `proof_inputs` (`GE-X-whitneyApproximation`) is `statement-frozen` (`external: true`).
- **Mechanical Check:** `check_blueprint.py --root ../blueprint --review GE-S3-approx` (run from `formalization_Yangyang/`) exited 0 with `[statement checked]` and zero elisions (`⋯`).
- **Statement-by-Statement Comparison:**
  1. **Ambient surface & fixed analytic atlas (`[IsManifold IB ω M]`):** Takes a closed, connected, Hausdorff, second-countable 2D smooth manifold `M` (`[Fact (finrank ℝ B = 2)]`, `[ChartedSpace B M]`, `[IsManifold IB ∞ M]`, `[CompactSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[MeasurableSpace M]`, `[BorelSpace M]`, `[ConnectedSpace M]`) with no orientation assumption, and adds `[IsManifold IB ω M]` on the exact same `M`, `TopologicalSpace M`, and `ChartedSpace B M` atlas. This fixes the real-analytic atlas of the model on which `g : SmoothMetric B M` lives.
  2. **Explicit analytic Euclidean embedding (`n`, `ι`, `hι`):** Takes `(n : ℕ)`, `(ι : M → EuclideanSpace ℝ (Fin n))`, and `hι : Topology.IsEmbedding ι ∧ ContMDiff IB 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ω ι ∧ ∀ x : M, Function.Injective (mfderiv IB 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ι x)`. This requires a topological embedding into finite-dimensional Euclidean space that is real-analytic in the same atlas `IB`/`ChartedSpace B M` and has injective tangent derivative everywhere (immersion). It matches the paper's analytic embedding $\iota : M \hookrightarrow \mathbb{R}^N$ (`paper/sections/03-conjugate-points.tex:310-313`), the witness produced by `GE-S3-model` (`GrassmannianYangyang.analyticModel`), and the embedding hypothesis consumed by `GE-X-whitneyApproximation` (`GrassmannianYangyang.externalWhitneyApproximation`). Making `(n, ι, hι)` explicit resolves the v1 gap where `GE-S3-model` only supplied a smooth diffeomorphism to some analytic manifold rather than an analytic embedding of the already-fixed atlas.
  3. **Finite-order chart neighborhood (`r`, `hr`, `U`, `hu`):** Takes `(r : ℕ)`, `(hr : 2 ≤ r)`, `(U : Set G)`, and `(hu : U ∈ @nhds (SmoothMetric B M) (chartCkTopology r) g)`. Verified in `TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean:112-115` that `chartCkTopology (r : ℕ∞)` is the initial topology of compact-open uniform convergence of chart derivatives of all orders $m \le r$. Explicit `@nhds (SmoothMetric B M) (chartCkTopology r) g` overrides the scoped $C^\infty$ topology and faithfully captures every finite-order $C^r$ ($r \ge 2$) neighborhood of $g_0$ (`paper/sections/03-conjugate-points.tex:307-308`).
  4. **Conclusion (`∃ k : G, k ∈ U ∧ k.IsAnalytic ∧ (orientationCover k).2.2.1.IsAnalytic`):** Produces a positive-definite smooth Riemannian metric `k : SmoothMetric B M` in `U` that is real-analytic in the fixed atlas (`SmoothMetric.IsAnalytic`, verified in `AnalyticMetric.lean:25-27`) and whose prescribed orientation-cover pullback `(orientationCover k).2.2.1` (definitionally `OrientationLift.metric k`, verified in `OrientationCover.lean:38`) is real-analytic in the lifted analytic atlas (`paper/sections/03-conjugate-points.tex:320-322`).
- **Assessment:** Exact match to `paper/sections/03-conjugate-points.tex:306-322`, the v2 node Statement, Conventions, `GE-S3-model` producer, `GE-X-whitneyApproximation` proof input, and `GE-P3.5` consumer. No conclusion is hidden in hypotheses, and no extraneous strengthening or weakening is introduced.

## What Was Not Checked

- Proofs, proof sketches, full `lake build`, and axiom closures (`--lean`, `--deep`) — out of scope for a pre-freeze `statement` review.
- Re-running `quality_report --linters` or single-file compilation (cited as already run on the candidate; statement elaboration was independently verified via `check_blueprint.py --review GE-S3-approx`).
