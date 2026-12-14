# Special · Primitive expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_2159614208d3`, Dispatch `ctx_89b57ae28022`, session `orca_session_id:929169f2-1cf9-437e-ad8e-cb182b2166e5`, terminal `structworker_76017d92-f7f0-4109-986d-13fca2710209` (assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Independent copy targets: intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`) and orchestrator `dispatch:ctx_861905e8b1b9`. Authored nothing in `special`.

## Per-node verdict

- `GE-S5-primitive` (`GrassmannianYangyang.primitiveSymmetrization`): **PASS**

## Candidate receipt

```
commit 137ceb08abe9665b834175bca76d94eec0b9e09f
sha256 2cddd4403a2c19301f0e9ee9ace2a99165e4eee38d5b06ea511503703e98b093  blueprint/nodes/GE-S5-primitive.md
(computed by: campaign_ops.py receipt-hashes --commit 137ceb08abe9665b834175bca76d94eec0b9e09f blueprint/nodes/GE-S5-primitive.md)
```

Prior to appending the `expansion` Review log line, the working-tree blob of `blueprint/nodes/GE-S5-primitive.md` matched commit `137ceb08abe9665b834175bca76d94eec0b9e09f` (`sha256 2cddd4403a2c19301f0e9ee9ace2a99165e4eee38d5b06ea511503703e98b093`).

## Mechanical checks

- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S5-primitive`: exited 0 (`ok GE-S5-primitive: Proof layout as the sketch gate requires`).
- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-primitive.md` (run from `formalization_Yangyang`): exited 0 (`OK ../blueprint/nodes/GE-S5-primitive.md: 2 name(s) resolved, 0 unresolved`; `OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`).
- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review` (run from `formalization_Yangyang`) inspected for `GE-S5-primitive`, `GE-D1-sym`, and `GE-D1-orbit`: all `[statement checked]`.

## Finding-by-finding review (`GE-S5-primitive`)

Checked `blueprint/nodes/GE-S5-primitive.md` at `137ceb08abe9665b834175bca76d94eec0b9e09f` against:
- source passages `paper/sections/05-selection.tex:218-224` and `overleaf/sections/01-introduction.tex:104-120`;
- the frozen Lean statement `GrassmannianYangyang.primitiveSymmetrization` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimitiveSymmetrization.lean`) and elaborated `--review` output;
- the frozen geometry statement inputs (`SymmetrizedOrbit.lean`, `MarkedOrbit.lean`, `BaseProjection.lean`, `SmoothMetric.lean`, `UnitSphere.lean`, `GeodesicFlow.lean`, `Reversal.lean`, `Liouville.lean`) and their underlying definitions in `formalization/` (`Orbital.lean`, `SmoothMetric.lean`, `Borel.lean`, `Liouville.lean`) and `TauCeti` (`ClosedOrbit.lean`, `VolumeDensity/Support.lean`);
- the two `Adapt` citations in `## Lean correspondence` at commits `2341bde` and `836d63c`.

### Excluded smooth-return route check

Confirmed that `GE-S5-primitive` does **not** use the excluded smooth-return route (`GE-S5-prime`, `GE-S5-iterate`, `GE-S5-smoothReturn`, or any of their children). Its `proof_inputs` list is empty (`[]`), its `statement_inputs` are strictly the 8 audited geometry definitions, and the proof holds for any smooth metric `g : SmoothMetric B M` on any closed connected smooth 2-manifold `M` and any `a : MarkedOrbit g` without conjugate-point, Euler-characteristic, or hyperbolicity assumptions.

### Step-by-step verification

- **Step 1 (sound — Divide every marked period into primitive periods):** Sets `x = a.point`, `T = a.period`, and `P = a.primitive.period`. Verified in `TauCeti/Dynamics/Flow/ClosedOrbit.lean:475-489` that `Flow.PeriodicTrajectory.point_primitive` gives `a.primitive.point = x` and `Flow.PeriodicTrajectory.period_primitive` gives `a.primitive.period = Φ.minimalPeriod x > 0`. Return times `{t : ℝ | φ_t x = x}` form an additive subgroup by the flow axioms; since `T > 0` is a return time, `T ≥ P` and `T - ⌊T/P⌋P ∈ [0, P)` is a return time, hence `0`, yielding `T = nP` for a positive integer `n`. For `f : C(S, ℝ)` on compact `S` (`g.sphere_compact`), setting `F = (f + f ∘ R) / 2` and applying `GrassmannianEquidistribution.integral_symmetrizedOrbit` (`Orbital.lean:75`) gives `∫ f dσ_a = T⁻¹ ∫_0^T F(φ_t x) dt`. Splitting `[0, nP]` into `n` subintervals of length `P`, translating each to `[0, P]` using `φ_{t + kP} x = φ_t x`, and cancelling `n` yields `P⁻¹ ∫_0^P F(φ_t x) dt = ∫ f dσ_{a.primitive}`. Since continuous functions determine Borel probability measures on compact Hausdorff (metrizable) `S`, `σ_a = σ_{a.primitive}`, proving the first conjunct.
- **Step 2 (sound — Compare arbitrary markings of either orientation):** Directly uses the third conjunct's premise `b.point ∈ Φ.orbit a.point ∨ b.point ∈ Φ.orbit (reversal g a.point)` (writing `b.point = φ_s x` or `φ_s (R x)`). Translation by invertible `φ_s` commuting with `φ_t` preserves the return subgroup; velocity reversal satisfies `φ_t R = R φ_{-t}` (`SmoothMetric.flow_reverse`, `SmoothMetric.lean:108`) with involutive `R` (`SmoothMetric.reverse_involutive`), which negates and hence preserves the return subgroup. Therefore `b.point` has the same minimal positive period `P`. Applying Step 1 reduces `∫ f dσ_b` to `P⁻¹ ∫_0^P F(φ_t (b.point)) dt`. In Case 1 (`b.point = φ_s x`), the integrand is `F(φ_{t+s} x)`; in Case 2 (`b.point = φ_s (R x)`), `φ_t (φ_s (R x)) = R(φ_{-t-s} x)` and `F ∘ R = F` (by involutivity of `R`), so the integrand is `F(φ_{-t-s} x)`. Changing variables (`u = t + s` or `u = -t - s`) gives a forward integral over an interval `[c, c + P]` of length `P` in both cases (`[s, s + P]` or `[-s - P, -s]`). Reducing `c` modulo `P` and translating the piece beyond `P` back by `-P` using `P`-periodicity recovers `∫_0^P F(φ_u x) du`, proving `σ_b = σ_a` for every such `b` (the third conjunct).
- **Step 3 (sound — Separate the two measures by a Borel cylinder):** Sets the compact (hence closed, as `M` is `T2Space`) base trace `C = π(φ_{[0, T]} x)`. Subdividing `[0, T]` into finitely many closed subintervals each mapped into a single surface chart, the smooth coordinate curve on each subinterval has bounded derivative `≤ L`. Partitioning a subinterval of length `d` into `N` equal parts covers its coordinate image by `N` disks of radius `(L + 1) d / N`. For large `N`, these lie inside a fixed compact chart region where the smooth Riemannian area density (`riemannianVolume`, `Borel.lean:68`) is bounded. Since `finrank ℝ B = 2`, each disk has 2D Lebesgue measure `O((d/N)^2)`, so `N` disks have total area `≤ C' / N → 0`; taking the finite union gives `g.area C = 0`, hence `g.areaProbability C = 0`. By `SmoothMetric.liouville_base` (`Liouville.lean:47`), `(liouville g : Measure S) (π⁻¹ C) = g.areaProbability C = 0`. By `SmoothMetric.base_reverse` (`π ∘ R = π`) and `symmetrizedOrbit_map` (`Orbital.lean:53`), `(symmetrizedOrbit (reversal g) a : Measure S) (π⁻¹ C) = 1`, so `(π⁻¹ C)ᶜ` is measurable, `σ_a`-null, and has `m₀`-null complement `π⁻¹ C`. This matches `Measure.MutuallySingular (symmetrizedOrbit (reversal g) a : Measure S) m₀` in the exact stated order (the second conjunct).

### Reuse-map citations (`## Lean correspondence`)

Both `Adapt` citations were verified at their exact commits, paths, and line numbers and are accurately marked `Partial. The cited declarations cover ingredients only`:
- `GrassmannianEquidistribution.SmoothMetric.orbit_of_trace_subset` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:70` at `2341bde`) — verified; note that Step 2 already receives the orbit dichotomy directly from the frozen theorem's hypothesis.
- `GrassmannianEquidistribution.integral_symmetrizedOrbit` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:75` at `836d63c`) — verified and directly matches Step 1's integral formula.

No blocking findings; the expansion is mathematically sound, faithful to the source and frozen Lean statement, free of the excluded smooth-return route, and detailed enough for a Lean sketch without consulting the paper.

## What was not checked

- No Lean sketch, proof, or compiler experiment was written or compiled (`scope: expansion`).
- No full Lake build, milestone audit (`--deep`), or axiom-closure check was run.
- `--review` was run to completion on `GE-S5-primitive`, `GE-D1-sym`, and `GE-D1-orbit`; the remaining 6 audited geometry statement inputs (`GE-D1-base`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-reverse`, `GE-D1-liouville`) were verified by reading their frozen `.lean` modules and underlying definitions directly rather than waiting for full downstream consumer-use elaboration.
- No Git commit was created; only `campaign/reviews/special-primitive-expansion-v1.md` and the single `expansion` Review log line in `blueprint/nodes/GE-S5-primitive.md` were written.
