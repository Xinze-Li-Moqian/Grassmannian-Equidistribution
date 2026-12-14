# Geodesics · GE-S5-shrink expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_b5d4f44e7282`, Dispatch `ctx_ef8b9a00f17e`, session `orca_session_id:40653cbe-7fc5-4df7-a3cc-a475f535b008`, terminal `structworker_6476f689-9b8a-44db-aedb-7ad14206031d` (assigning lead coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `geodesics`.

## Per-node verdicts

- `GE-S5-shrink` (`GrassmannianYangyang.sameTrace`): **PASS**

## Candidate receipt

```
commit 48e2bd6b0c6b541cc594f377ca6ab7ed332bc3f0
sha256 6fb5c8f31cd1ec0550e299d28081897f8f01796b119a124b280a046e3b1f2120  blueprint/nodes/GE-S5-shrink.md
(computed by: campaign_ops.py receipt-hashes --commit 48e2bd6b0c6b541cc594f377ca6ab7ed332bc3f0 blueprint/nodes/GE-S5-shrink.md)
```

Before appending the Review log line, the working-tree blob of `blueprint/nodes/GE-S5-shrink.md` had sha256 `6fb5c8f31cd1ec0550e299d28081897f8f01796b119a124b280a046e3b1f2120`, matching candidate commit `48e2bd6b0c6b541cc594f377ca6ab7ed332bc3f0` identically.

Mechanical checks executed:
- Proof layout (`python3 .../check_blueprint.py --proof-layout GE-S5-shrink`): `ok GE-S5-shrink: Proof layout as the sketch gate requires` (exit 0).
- Cited statement-review report names (`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/geodesics-bridges-statement-v1.md` from formalization_Yangyang): `OK check-names: 1 file(s), 14 distinct name(s), 14 found in sources, 0 by Lean probe, 0 unresolved` (exit 0).
- Frozen statements and definition bodies checked via `check_blueprint.py --root ../blueprint --review <ID>` from formalization_Yangyang for `GE-S5-shrink`, `GE-L5.1`, `GE-D5-class`, `GE-D1-region`, `GE-D5-conformal`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, and `GE-D1-sphere` (all exit 0, all consumer-use blocks elaborating downstream).

## Finding-by-finding review

### GE-S5-shrink (`GrassmannianYangyang.sameTrace`) — PASS

Compared the expanded proof in `blueprint/nodes/GE-S5-shrink.md` against the source passage (`paper/sections/05-selection.tex:41-48`, `overleaf/sections/05-selection.tex:12`), the frozen target (`GrassmannianYangyang.sameTrace`, fingerprint `n1:00000000d99eae59`), the proof input `GE-L5.1` (`GrassmannianYangyang.minimizingPeriod`, fingerprint `n1:000000002768ee5a`), all eight statement-input frozen definitions, and the four strict-library reuse citations at `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8`.

- **Step 1 (Orient competitors consistently and compare periods).** Sound and matches `GE-L5.1` exactly. `GrassmannianYangyang.Represents` unfolds to `g.represents δ _ ∨ g.represents δ⁻¹ _`. For `γ` representing `α ∈ {δ, δ⁻¹}`, the traversal `d` of `β` is smooth (hence `IsPiecewiseContMDiffOn` of order `1` on `[0, 1]`) with constant speed `S = β.period > 0` and monodromy `α` or `α⁻¹`. Reversing `d` via `s ↦ d (1 - s)` when `β` has monodromy `α⁻¹` reverses a lift from `y` to `α⁻¹ • y` into a lift from `α⁻¹ • y` to `y = α • (α⁻¹ • y)` (monodromy `α`), preserves smoothness, and preserves `g.loopLength` by change of variables. Since `g ∈ interior {k | NoConjugatePoints k}` implies `NoConjugatePoints g`, `GrassmannianYangyang.minimizingPeriod` applies with exact type match (no `δ ≠ 1` side condition is needed for `GE-L5.1`), giving `ENNReal.ofReal T ≤ ENNReal.ofReal S`, hence `T ≤ S` since `S > 0`. Symmetrically `S ≤ T`, so `L = T = S`.
- **Step 2 (Separate an excess point from the other full trace).** Sound and complete. By `γ.apply_period` and `β.apply_period`, both traversals are `1`-periodic, so `Set.range` equals the continuous image of `[0, 1]`, which is compact and hence closed in the `T2Space` manifold `M`. Assuming `range c` meets `(range d)ᶜ` (open), a smooth nonnegative bump `f` supported in a relatively compact coordinate ball inside `(range d)ᶜ` and positive at the excess point vanishes on an open neighborhood of `range d`. Continuity and `1`-periodicity give a closed subinterval of `(0, 1)` of positive length on which `f ∘ c ≥ b > 0`, handling the seam case `s = 0` or `s = 1` cleanly. (Implementation note: in Lean, `exists_contMDiffMap_zero_one_nhds_of_isClosed` and `intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt`, as in `Trace.lean`, also realize this directly without constructing an explicit coordinate ball.)
- **Step 3 (The changed metric retains the second marked orbit).** Sound and matches `GE-D5-conformal` and `GE-D1-region`. Setting `h = g.conformal ((-ε) • f)` (inner product `exp(-2εf) g`), continuity of the conformal ray into the smooth metric topology (scoped MetricCInfty) and openness of `O = interior {k | NoConjugatePoints k}` yield `ε > 0` with `h ∈ O ⊆ N`. Because `f` vanishes on an open neighborhood of `range d`, `f` and its derivative vanish along `range d`, so `h` agrees with `g` and has the same geodesic spray on that neighborhood. Thus the underlying tangent vector of `β.point` is `h`-unit, ODE uniqueness identifies the `h`-geodesic flow trajectory with `β`'s trajectory at all times (including the marked return at `L`), yielding an `h`-marked orbit `β'` with period `L`, traversal `d`, and the same deck monodromy `α'`.
- **Step 4 (The first traversal is a strictly shorter competitor).** Sound and closes the contradiction via `GE-L5.1`. Smoothness and monodromy of `c` are metric-independent. By `conformal_inner` and constant `g`-speed `L`, the `h`-length of `c` is `ENNReal.ofReal (L * ∫ s in 0..1, exp(-ε f(c(s))))`, which is strictly less than `ENNReal.ofReal L` since `L > 0`, `exp(-ε f(c(s))) ≤ 1` everywhere, and `exp(-ε f(c(s))) ≤ exp(-ε b) < 1` on the positive-length subinterval from Step 2. Reversing `c` if its monodromy is `(α')⁻¹` preserves `h`-length and aligns monodromy with `β'`. Applying `GrassmannianYangyang.minimizingPeriod` at `h` (`NoConjugatePoints h`) forces `ENNReal.ofReal L ≤ h.loopLength c`, contradiction. Thus `range c ⊆ range d`, and interchanging `γ` and `β` gives `range c = range d`, completing both conjuncts while retaining arbitrary marked periods.
- **Reuse-map citations and sketch readiness.** All four cited strict-library theorems exist at the exact recorded paths and line numbers at `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8`:
  - `GrassmannianEquidistribution.SmoothMetric.trace_subset` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean:59`)
  - `GrassmannianEquidistribution.SmoothMetric.traversal_lt_of_shrink` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean:39`)
  - `GrassmannianEquidistribution.SmoothMetric.conformal_same_orbit` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:29`)
  - `GrassmannianEquidistribution.SmoothMetric.same_period` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:69`)
  They implement the oriented case (`g.represents δ _`), and the Outline accurately directs adapting them to the unoriented `Represents` predicate. No source gaps exist; every step is detailed enough for a worker to write a Lean sketch without consulting the paper.

No defects found.

## Evidence and limits

- Inspected candidate `blueprint/nodes/GE-S5-shrink.md` at `48e2bd6b0c6b541cc594f377ca6ab7ed332bc3f0`, source passages in `paper/sections/05-selection.tex:41-48` and `overleaf/sections/05-selection.tex:12`, all nine input node files (`GE-L5.1`, `GE-D5-class`, `GE-D1-region`, `GE-D5-conformal`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`), their elaborated Lean statements/bodies via `check_blueprint.py --review`, and the cited strict-library files (`Trace.lean`, `Preserve.lean`, `Length.lean`, `Conformal.lean`, `FreeClass.lean`, `SmoothMetric.lean`, `Loop.lean`).
- Did not write Lean proof code, run full Lake builds, edit any file outside `campaign/reviews/geodesics-shrink-expansion-v1.md` and the single appended Review log line in `blueprint/nodes/GE-S5-shrink.md`, or create any Git commit.
