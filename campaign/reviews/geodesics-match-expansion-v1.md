# Geodesics · GE-S5-match expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_d94e87d0b316`, Dispatch `ctx_da1930f88465`, session `orca_session_id:c505020f-8457-4526-81aa-3e43bb71485b`, terminal `structworker_2839025b-f187-4110-ba79-4bbb132ca109` (assigning lead coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `geodesics`.

## Per-node verdicts

- `GE-S5-match` (`GrassmannianYangyang.matchClass`): **PASS**

## Candidate receipt

```
commit 911ca5aced5e9e55839ae571dd7d9739460663ab
sha256 d282b53ddb32959419d7915da1fa9599459012d855574b2bc04cd62dd36acb70  blueprint/nodes/GE-S5-match.md
(computed by: campaign_ops.py receipt-hashes --commit 911ca5aced5e9e55839ae571dd7d9739460663ab blueprint/nodes/GE-S5-match.md)
```

Before appending the Review log line, the working-tree blob of `blueprint/nodes/GE-S5-match.md` had sha256 `d282b53ddb32959419d7915da1fa9599459012d855574b2bc04cd62dd36acb70`, matching candidate commit `911ca5aced5e9e55839ae571dd7d9739460663ab` identically.

Mechanical checks executed:
- Proof layout (`python3 .../check_blueprint.py --root ../blueprint --proof-layout GE-S5-match` from formalization_Yangyang): `ok GE-S5-match: Proof layout as the sketch gate requires` (exit 0).
- Cited statement-review report names (`python3 .../check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/geodesics-bridges-statement-v1.md` from formalization_Yangyang): `OK check-names: 1 file(s), 14 distinct name(s), 14 found in sources, 0 by Lean probe, 0 unresolved` (exit 0).
- Frozen statements and definition bodies checked via `check_blueprint.py --root ../blueprint --review <ID>` from formalization_Yangyang for `GE-S5-match`, `GE-S5-shrink`, `GE-S5-exist`, `GE-D5-class`, `GE-D1-reverse`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, and `GE-D1-sphere` (all exit 0, all consumer-use blocks elaborating downstream).

## Finding-by-finding review

### GE-S5-match (`GrassmannianYangyang.matchClass`) — PASS

Compared the expanded proof in `blueprint/nodes/GE-S5-match.md` against the source passage (`paper/sections/05-selection.tex:41-60`, `overleaf/sections/05-selection.tex:12`), the frozen target (`GrassmannianYangyang.matchClass`, fingerprint `n1:00000000b99038eb`), both proof inputs (`GE-S5-exist` / `GrassmannianYangyang.classMinimizer`, fingerprint `n1:00000000f0d24a00`, and `GE-S5-shrink` / `GrassmannianYangyang.sameTrace`, fingerprint `n1:00000000d99eae59`), all eight statement-input frozen definitions, and the three strict-library reuse citations at `2341bde9521b806f98ee4eb5721758549fff493b`.

- **Step 1 (Choose a representative and retain its marking).** Sound and matches both proof inputs with exact types and hypotheses. `GE-S5-exist` (`GrassmannianYangyang.classMinimizer g δ hd`) takes the exact same surface/metric/basepoint hypotheses and `hd : δ ≠ 1`, returning `γ : MarkedOrbit g` with `hγ : g.represents δ γ`. Since `GrassmannianYangyang.Represents g δ γ` unfolds to `g.represents δ γ ∨ g.represents δ⁻¹ γ`, `Or.inl hγ : Represents g δ γ`. For any `β : MarkedOrbit g` with `hβ : Represents g δ β`, `GE-S5-shrink` (`GrassmannianYangyang.sameTrace g δ hg hd γ β (Or.inl hγ) hβ`) applies with exact type match and yields `γ.period = β.period` and `Set.range (g.traversal γ) = Set.range (g.traversal β)`. Because `g.traversal γ u = g.base (g.flow (u * γ.period) γ.point)`, `T = γ.period = β.period > 0`, and both trajectories are `T`-periodic (`γ.apply_period`, `β.apply_period`), rescaling identifies `Set.range (g.traversal γ)` and `Set.range (g.traversal β)` with the base traces of the unit-speed geodesics `c(t) = g.base (g.flow t γ.point)` and `d(t) = g.base (g.flow t β.point)` over `[0, T]`.
- **Step 2 (Find a limiting visit of the second curve).** Sound and complete. Setting `x = c(0) = g.base γ.point`, the exponential map at `x` is a local diffeomorphism at `0` (`isLocalDiffeomorphAt_riemannianExp_zero`), yielding an open injectivity neighborhood of `0` in `TangentSpace 𝓘(ℝ, B) x`. Choosing `0 < tⱼ < T` with `tⱼ → 0` and `tⱼ c'(0)` in that injectivity domain ensures `c(tⱼ) ≠ x` (since `tⱼ c'(0) ≠ 0`). Range equality over `[0, T]` gives `sⱼ ∈ [0, T]` with `d(sⱼ) = c(tⱼ)`. Compactness of `[0, T]` yields a convergent subsequence `s_{φ(k)} → s ∈ [0, T]`, and continuity of `c`, `d` into the `T2Space` manifold `M` gives `d(s) = c(0) = x`. Completeness of the unit-speed geodesic flow on compact `M` ensures `d` is defined on all of `ℝ` around `s`, including the endpoint case `s = T` (or `s = 0`).
- **Step 3 (Compare velocities without choosing a branch at a crossing).** Sound and cleanly avoids any self-intersection assumption. Along the convergent subsequence, `tⱼ → 0` and `sⱼ - s → 0`, while both `c'(0)` and `d'(s)` have `g`-norm `1` (`γ.point` and `geodesicFlow g s β.point` lie in `UnitSphere g` over the same basepoint `x`). Thus for all sufficiently large indices both `tⱼ c'(0)` and `(sⱼ - s) d'(s)` lie in the injectivity domain of the exponential map at `0`. By `riemannianExp_smul`, `g.geodesic_unit`, and `Flow.map_add`, their exponential images are `c(tⱼ)` and `d(sⱼ)`, which are equal. Injectivity gives `tⱼ c'(0) = (sⱼ - s) d'(s)`. Taking norms gives `|sⱼ - s| = tⱼ > 0`, hence `sⱼ - s = ±tⱼ` and `d'(s) = ±c'(0)`, independent of whether `x` is a self-intersection point.
- **Step 4 (Return the required shift).** Sound and closes the exact frozen goal. Equality of basepoints (`g.base (geodesicFlow g s β.point) = x = g.base γ.point`) together with `d'(s) = ±c'(0)` yields `geodesicFlow g s β.point = γ.point ∨ geodesicFlow g s β.point = reversal g γ.point` directly (matching `g.line_eq_iff` and `GE-D1-reverse`). Flow uniqueness identifies the full trajectories after the shift and possible reversal, and `γ.period = β.period` from Step 1 fixes traversal multiplicity for arbitrary iterates. Returning `γ`, `hγ`, `γ.period = β.period`, and `s` proves `GrassmannianYangyang.matchClass` verbatim.
- **Reuse-map citations, source correspondence, and sketch readiness.** All three cited strict-library theorems exist at the exact recorded paths and line numbers at `2341bde9521b806f98ee4eb5721758549fff493b`:
  - `GrassmannianEquidistribution.SmoothMetric.line_eq_of_meet` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:28`)
  - `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70`)
  - `GrassmannianEquidistribution.SmoothMetric.exists_unique_geodesic` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:127`)
  Because `GE-S5-shrink` (`sameTrace`) already handles the unoriented predicate `Represents g δ _`, the expanded proof does not even need `represents_reverse` from `Orbit.lean`. The bypass of the paper's separate transverse-self-intersection lemma (`paper/sections/05-selection.tex:50-56`) via accumulating meetings is explicitly recorded in `Open issues` as a `[note]`. Every step is self-contained and detailed enough for a worker to write a Lean sketch without consulting the paper.

No defects found.

## Evidence and limits

- Inspected candidate `blueprint/nodes/GE-S5-match.md` at `911ca5aced5e9e55839ae571dd7d9739460663ab`, source passages in `paper/sections/05-selection.tex:41-60` and `overleaf/sections/05-selection.tex:12`, all ten input node files (`GE-S5-shrink`, `GE-S5-exist`, `GE-D5-class`, `GE-D1-reverse`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`), their elaborated Lean statements/bodies via `check_blueprint.py --review`, the cited statement review (`campaign/reviews/geodesics-bridges-statement-v1.md`), and the cited strict-library files (`Orbit.lean` at `2341bde9521b806f98ee4eb5721758549fff493b`, `Trace.lean`, `FreeClass.lean`, `SmoothMetric.lean`, `Geodesic.lean`).
- Did not write Lean proof code, run full Lake builds, edit any file outside `campaign/reviews/geodesics-match-expansion-v1.md` and the single appended Review log line in `blueprint/nodes/GE-S5-match.md`, or create any Git commit.
