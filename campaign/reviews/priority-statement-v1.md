# Statement Review: `priority-statement-v1` (`GE-D5-conformal`, `GE-S1-generic`)

## Provenance & Candidate

- **Reviewer identity:** `ctx_f8ea137ea341` (Antigravity / Gemini 4 Neon (Medium), effort `default`, role `reviewer`, stage `statement`)
- **Task / Dispatch / Session:** `task_bae48c84fb2a` / `ctx_f8ea137ea341` / `orca_session_id:c10f0c78-62df-4be4-ab4a-cd9c10d7d99b` (terminal handle `structworker_03cdcf50-46fc-442c-a61d-6c341360a163`)
- **Date:** 2026-12-13
- **Independence:** Authored no part of `geodesics` or `main` (recorded authors/contributors: `codex`).
- **Candidate commit:** `7ecf4bcda7cbc2af18af728e43209e28d78dfe8a` (`Prepare priority statement candidates for review`)
- **Candidate file hashes** (computed by `campaign_ops.py receipt-hashes --commit 7ecf4bcda7cbc2af18af728e43209e28d78dfe8a blueprint/nodes/GE-D5-conformal.md blueprint/nodes/GE-S1-generic.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalFamily.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericBase.lean`):
  - `2d5977d82c8517e48f5966aa7273ebe9dea45d14ee2d5dbbe3d88e7088cfee4b` `blueprint/nodes/GE-D5-conformal.md`
  - `239ff08ffb78122731b4cc927e3a7dd14a91e734291151453900abadc085eba1` `blueprint/nodes/GE-S1-generic.md`
  - `9e601af09bc149c94e4a12e03776ad5d5a96dea4411efab2f3e03f90ea55d335` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalFamily.lean`
  - `c313fbafa0f3a2a0d9765fa2a79cd74f3d038a84122ab52e8e5863fa9de93301` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GenericBase.lean`

## Verdicts Summary

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-D5-conformal` | `GrassmannianYangyang.conformalFamily` | **PASS** |
| `GE-S1-generic` | `GrassmannianYangyang.genericBase` | **PASS** |

---

## Node 1: `GE-D5-conformal` (`GrassmannianYangyang.conformalFamily`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-D5-conformal` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`) in statement or body, no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D1-metric` audited.
- Downstream consumer check: `1 consumer-use block(s) elaborate downstream` (`conformalFamily g f t = g.conformal (∑ i, t i • f i) := rfl`).

### Finding-by-finding comparison

1. **Positive dimension ($k \ge 1$):**
   - Source (`paper/sections/05-selection.tex:105-109`, `eq:conformal-family`): $g_t = e^{2\sum_{i=1}^m t_i f_i} g$ with $m \ge 1$ smooth real functions $f_1,\dots,f_m$.
   - Node Statement: "$t$ ranges over $\mathbb{R}^k$, $k \ge 1$."
   - Lean signature: `{m : ℕ} → [NeZero m] → (Fin m → ContMDiffMap 𝓘(ℝ, B) 𝓘(ℝ) M ℝ ∞) → (Fin m → ℝ) → SmoothMetric B M`.
   - Exact match: `[NeZero m]` enforces positive finite dimension $m \ge 1$.

2. **Conformal factor (metric vs length exponent):**
   - Source & Statement: $g_t = \exp(2\sum_i t_i f_i) g$, so $|v|_{g_t} = \exp(\sum_i t_i f_i(x))|v|_g$ and $ds_t = e^{u_t} ds_g$, $dA_t = e^{2u_t} dA_g$ with $u_t = \sum_i t_i f_i$.
   - Lean body: `GrassmannianEquidistribution.SmoothMetric.conformal g (∑ i : Fin m, HSMul.hSMul (t i) (f i))`.
   - Verified in `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:30-37`: `SmoothMetric.conformal g u` rescales `g` by `fun x ↦ Real.exp (2 * u x)`, giving `(g.conformal u).inner x v w = Real.exp (2 * u x) * g.inner x v w`.
   - Exact match: the argument `∑ i, t i • f i` is the logarithmic length scale $u_t$, and the metric inner product is scaled by $\exp(2 u_t)$.

3. **Domains, regularity, and unused surface hypotheses:**
   - Tests `f : Fin m → C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯` are smooth real-valued functions on $M$; parameters `t : Fin m → ℝ`.
   - Lean drops the unused surface-specific typeclasses (`FiniteDimensional`, `Fact (finrank ℝ B = 2)`, `CompactSpace`, `T2Space`, `SecondCountableTopology`, `MeasurableSpace`, `BorelSpace`, `ConnectedSpace`), leaving the exact minimal manifold hypotheses of `SmoothMetric B M`. This specializes cleanly to closed connected smooth 2-manifolds without restriction.

4. **Consumers:**
   - `GE-S6-flat` (`existsNonflatMetricInNeighborhood`) can instantiate `m = 1` (`NeZero 1`) for a single smooth test `f` along the conformal ray `t ↦ g.conformal (t • f)`.
   - `GE-L4.2` and the Section 5 selection consumers (`GE-S5-variation`, `GE-S5-log`, `GE-S5-penalty`, `GE-S5-moments`, etc.) consume `conformalFamily g f t` directly, with `@[expose] public` visibility confirmed by the downstream `consumer-uses` elaboration.

---

## Node 2: `GE-S1-generic` (`GrassmannianYangyang.genericBase`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S1-generic` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D1-metric`, `GE-D1-flow`, `GE-D1-orbit`, `GE-D1-projected`, `GE-D1-base`, `GE-D1-normal`, `GE-D1-sphere` — all `audited`.
- Conditional status: proof will be conditional on external stub `GE-X-liStaffa` (`by sorry`).

### Finding-by-finding comparison

1. **Ambient surface hypotheses:**
   - Source (`paper/sections/01-introduction.tex:12-15, 30-31`) & Conventions: $M$ closed, connected, smooth of real dimension two, possibly nonorientable, with Borel $\sigma$-algebra.
   - Lean binders: `{B : Type u_1} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type u_2} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]`.
   - Exact match: `modelWithCornersSelf` enforces no boundary, `ConnectedSpace M` provides `Nonempty M` (needed by `areaProbability`), and no orientability assumption is imposed. Identical to consumer `GE-S6-C` (`ResidualLineEquidistributedOnComplement.lean`).

2. **Residual set and metric topology:**
   - Lean: `∀ᶠ (h : SmoothMetric B M) in residual (SmoothMetric B M), ...`
   - Uses `SmoothMetric B M` with the scoped all-orders smooth metric topology (`open scoped GrassmannianEquidistribution.SmoothMetric`) and Mathlib's `residual` filter (meagre complement).
   - Matches Statement, Conventions, `paper/sections/01-introduction.tex:5-8`, `paper/sections/03-conjugate-points.tex:209-215`, and `paper/sections/06-conclusion.tex:19-23`.

3. **Quantifier order and simultaneous test sequence:**
   - Lean: `∃ (γ : ℕ → MarkedOrbit h), ProjectedEquidistributed γ (baseProjection h) (areaProbability h)`.
   - The single sequence `γ : ℕ → MarkedOrbit h` is chosen *after* the generic metric `h` and *before* the continuous test function `H : C(M, ℝ)` inside `ProjectedEquidistributed`.
   - Verified in `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean:23-27`: `ProjectedEquidistributed γ (baseProjection h) (areaProbability h)` requires that for every `H : C(M, ℝ)`, the cumulative ratio
     `(∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(γ j).period, H (baseProjection h (geodesicFlow h t (γ j).point))) / (∑ j ∈ Finset.range (n + 1), (γ j).period)`
     tends to `∫ x, H x ∂(areaProbability h : Measure M)` as `n → ∞`.
   - Each `γ j : MarkedOrbit h` is a nonstationary unit-speed periodic trajectory with positive marked period `(γ j).period > 0`, retaining full traversals, powers, and repetitions. `baseProjection h` is `(x, v) ↦ x` and `areaProbability h` is normalized area `dA_h / A_h`.
   - Exact match with Statement and Conventions.

4. **Consumers:**
   - `GE-S6-C` (`GrassmannianYangyang.residualLineEquidistributedOnComplement`): pulls back `residual (SmoothMetric B M)` to the open complement `C = {g | NoConjugatePoints g}ᶜ` and intersects with `GE-T1.3`, reusing the exact same witness `γ : ℕ → MarkedOrbit g.val`.
   - `GE-S3-select`: intersects this residual event with the generic jet/transversality residual event on nonempty open subsets of `C`.

---

## Scope Not Checked

- Proofs, axiom closures, and full builds were not checked (statement-stage review only; `GE-S1-generic` is a theorem stub `by sorry` whose proof is conditional on `GE-X-liStaffa`).
- Downstream providers and sketches of `GE-S6-flat`, `GE-S6-C`, `GE-S3-select`, and Section 5 consumers were not audited beyond statement-interface compatibility.
- Cross-Run delivery note: an incremental status send to `run:run_cef001381d97` while Dispatch `ctx_f8ea137ea341` was active returned a dispatch-run mismatch error (request ID `21815dc0-cd27-4494-b77a-8b4eb4113345`); incremental verdicts were delivered to `dispatch:ctx_6b3063b291d6` (`msg_666d23ed5a63`, `msg_281fb90f08a5`), and final report delivery to `run:run_cef001381d97` is performed after settling the worker task.
