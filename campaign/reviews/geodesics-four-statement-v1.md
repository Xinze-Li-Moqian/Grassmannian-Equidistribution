# Geodesics · Four statement v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_a30b50c72051`, Dispatch `ctx_859bf9102eea`, session `orca_session_id:ab2069a0-f029-40a1-b64a-64c1bd3555df`, terminal `structworker_932ee95e-5db1-4591-b0d4-451d08230a50`, Run `run_539726ab26c3` (assigning lead coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`). Authored nothing in `geodesics`.

## Per-node verdicts

- `GE-S5-exist` (`GrassmannianYangyang.classMinimizer`): **PASS**
- `GE-L5.1` (`GrassmannianYangyang.minimizingPeriod`): **PASS**
- `GE-L5.2` (`GrassmannianYangyang.uniqueNondegenerate`): **PASS**
- `GE-S5-axis` (`GrassmannianYangyang.liftedAxis`): **PASS**

## Candidate receipt

```
commit df0cd0fa1856f38b99b5f7930477c7587ccadc7a
sha256 d60fa35f7b4ee93d6badea8ae3847bd9957172e727b55941d81b11921a0d0b8b  blueprint/nodes/GE-S5-exist.md
sha256 46f338f80cf484d7eb7f24591aa5b66fc906f9e8f9037bc53d900a51f75b0603  blueprint/nodes/GE-L5.1.md
sha256 5fa0770683b18b8205617e8bcd5c467e1eb0ba5df14038dc1ab50b8fc456f799  blueprint/nodes/GE-L5.2.md
sha256 f5b6f27ca6a593ddfe0defb90fe0f22a26a62ec21d62247566125526c084bad1  blueprint/nodes/GE-S5-axis.md
sha256 d534400fce883ae92092083559c03e9cc80fd04ce9640cab804569d1cdb26beb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClassMinimizer.lean
sha256 404171a2b3b1f295298198daa397beb9920b7cf42f041dac0760d90a19f8dc48  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MinimizingPeriod.lean
sha256 64e131ae6127fa1cde55e76ef5be40609ab3ce049124d4cfa04a238f0f8889b6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean
sha256 419610ef1f565550edc85e0d63bcdb02c31687ddf0ccbbfce9e01770d81252b1  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean
(computed by: campaign_ops.py receipt-hashes --commit df0cd0fa1856f38b99b5f7930477c7587ccadc7a blueprint/nodes/GE-S5-exist.md blueprint/nodes/GE-L5.1.md blueprint/nodes/GE-L5.2.md blueprint/nodes/GE-S5-axis.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClassMinimizer.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MinimizingPeriod.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean)
```

Working-tree blobs of all eight candidate files matched `df0cd0fa1856f38b99b5f7930477c7587ccadc7a` (`git diff df0cd0fa1856f38b99b5f7930477c7587ccadc7a -- ...` empty prior to appending the four Review log lines).

Validated print logs (generated sequentially via `check_blueprint.py --root ../blueprint --review <ID>` from `formalization_Yangyang` and validated via `check_blueprint.py --root blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-exist-review.log: 1974 bytes uncompressed, sha256 02b70cfc00b05f4b4dfe949b083b4ace19dda612c92861b3d4b3a2990c0f2c6e; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-L5.1-review.log: 1993 bytes uncompressed, sha256 35b2738e3de1f0b8b563eb3b1e0fc7a5c25eae895579250772d8d7de68a55ad3; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-L5.2-review.log: 3854 bytes uncompressed, sha256 ade171499ccbc1861c82ca99749cb3f0fbd155d62ec0221334261e7a605fe415; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-axis-review.log: 4530 bytes uncompressed, sha256 b49c7544cd1dd420bc07e1766321f284184ed11f74b32dbfbf869efb4636d72a; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-S5-exist (`GrassmannianYangyang.classMinimizer`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-exist-review.log` (0 elisions) against `blueprint/nodes/GE-S5-exist.md`, source passage (`overleaf/sections/05-selection.tex:12`, `paper/sections/05-selection.tex:33-39`), statement inputs (`GE-D5-class`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`), library definitions (`FreeClass.lean`, `Loop.lean`), and consumers (`GE-S4-crofton`, `GE-S5-log`, `GE-S5-match`, `GE-S5-variation`).

- **Ambient hypotheses and generalization.** Takes a 2-dimensional real inner product space `B` (`Fact (finrank ℝ B = 2)`), a compact, connected, Hausdorff, second-countable, smooth boundaryless manifold `M` (`IsManifold 𝓘(ℝ, B) ∞ M`, `BorelSpace M`), an arbitrary `g : SmoothMetric B M`, basepoint `o : M`, and nontrivial `δ : FundamentalGroup M o` (`δ ≠ 1`). Omitting `NoConjugatePoints` and `χ(M) < 0` matches `variant: generalized` and the node Statement ("Every nontrivial class at a compact connected metric has a closed geodesic representative").
- **Representative and minimality.** Concludes `∃ γ : MarkedOrbit g, g.represents δ γ ∧ ∀ c : ℝ → M, IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧ HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ c t.val) → ENNReal.ofReal γ.period ≤ g.loopLength c`. Because `γ : MarkedOrbit g` is a nonstationary unit-speed closed geodesic with `γ.period > 0`, `ENNReal.ofReal γ.period` is its exact finite positive length. The oriented witness `g.represents δ γ` immediately implies unoriented `Represents g δ γ` (`Or.inl`), and minimizing over all piecewise `C¹` competitors with monodromy `δ` also minimizes over monodromy `δ⁻¹` by loop reversal. Matches `paper/sections/05-selection.tex:33-39` and all four consumers.

No defects found.

### GE-L5.1 (`GrassmannianYangyang.minimizingPeriod`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-L5.1-review.log` (0 elisions) against `blueprint/nodes/GE-L5.1.md`, source passage (`overleaf/sections/05-selection.tex:6-9`, `paper/sections/05-selection.tex:9-25`), statement inputs (`GE-D5-class`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`), and consumers (`GE-S4-crofton`, `GE-S5-log`, `GE-S5-periodic`, `GE-S5-shrink`).

- **Hypotheses, arbitrary deck element, and no Euler characteristic restriction.** Assumes `hg : NoConjugatePoints g` on a closed connected smooth surface `M`, with completely arbitrary `δ : FundamentalGroup M o` (no `δ ≠ 1` or `χ(M) < 0` restriction; for `δ = 1`, `g.represents 1 γ` is vacuous under `NoConjugatePoints g`). Matches `variant: project` and Statement ("No Euler characteristic bound is required").
- **Multiplicities and competitor class.** `γ : MarkedOrbit g` carries its full marked period `γ.period > 0` without dividing by multiplicity, and `hγ : g.represents δ γ` evaluates `HasMonodromy` on `g.traversal γ` over the entire marked period. Every competitor `c : ℝ → M` satisfying `IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧ HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ c t.val)` satisfies `ENNReal.ofReal γ.period ≤ g.loopLength c`. Matches the Statement, Conventions ("After choosing orientations and initial lifts, both lifted traversals must end at δ applied to their respective initial points"), Open issues (piecewise `C¹` scope), and all consumers.

No defects found.

### GE-L5.2 (`GrassmannianYangyang.uniqueNondegenerate`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-L5.2-review.log` (0 elisions) against `blueprint/nodes/GE-L5.2.md`, source passage (`overleaf/sections/05-selection.tex:12-16`, `paper/sections/05-selection.tex:27-95`), statement inputs (`GE-D5-class`, `GE-D1-region`, `GE-D2-return`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`, `GE-D1-reverse`), and consumer (`GE-S5-continue`).

- **Metric domain and generalization.** Assumes `hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` in the scoped smooth metric topology (`TauCeti.MetricCInfty` / `SmoothMetric`), matching `g ∈ O = int N` without `χ(M) < 0` (`variant: generalized`). Unused section variables `o` and `δ` do not appear in the elaborated signature.
- **Existence and uniqueness up to shift and reversal.** First conjunct quantifies over every basepoint `x : M` and nontrivial `a : FundamentalGroup M x` (`a ≠ 1`), asserting `∃ γ : MarkedOrbit g, g.represents a γ` such that for every `β : MarkedOrbit g` with unoriented `Represents g a β` (`g.represents a β ∨ g.represents a⁻¹ β`), `γ.period = β.period` (preserving marked multiplicity) and `∃ s : ℝ, geodesicFlow g s β.point = γ.point ∨ geodesicFlow g s β.point = reversal g γ.point` (same unit-speed orbit up to time shift and reversal).
- **Nondegeneracy of every closed geodesic and every positive iterate.** Second conjunct quantifies over every `γ : MarkedOrbit g` and asserts both `g.NondegenerateReturn γ.point γ.period` and `∀ n : ℕ+, g.NondegenerateReturn (γ.iterate n).point (γ.iterate n).period`, where `NondegenerateReturn` excludes multiplier `1` (`GE-D2-return`) and `n : ℕ+` covers all positive iterates (`n ≥ 1`). Directly supplies what `GE-S5-continue` requires. (Proof-level conditionality on external stubs `GE-X-greenLine`, `GE-X-primeReturnPerturbation`, `GE-X-symplecticReturn` does not affect the unconditional statement.)

No defects found.

### GE-S5-axis (`GrassmannianYangyang.liftedAxis`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-axis-review.log` (0 elisions) against `blueprint/nodes/GE-S5-axis.md`, source passage (`overleaf/sections/05-selection.tex:6`, `paper/sections/05-selection.tex:14-19`), statement inputs (`GE-D5-class`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`), and consumers (`GE-S5-displacement`, `GE-S5-move`).

- **Lift existence for the marked geodesic (both orientations) and competitor.** Under `hg : NoConjugatePoints g` and arbitrary `δ : FundamentalGroup M o` (no `δ ≠ 1` or `χ(M) < 0` restriction, matching `variant: generalized` and consumer `GE-S5-move` Step 1):
  1. `g.represents δ γ → ∃ c : ℝ → UniversalCover o, lifts c`, where `lifts c` requires `Continuous c`, `∀ t : ℝ, UniversalCover.proj (c t) = baseProjection g (geodesicFlow g t γ.point)`, and `c γ.period = δ • c 0`. Because `δ` is arbitrary, applying the theorem at `δ` or `δ⁻¹` covers both orientations of `γ`.
  2. For any competitor `b : ℝ → M` and `a : FundamentalGroup M o` with `a = δ ∨ a = δ⁻¹`, `IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 b 0 1`, and `HasMonodromy (UniversalCover.proj (x₀ := o)) a (fun t ↦ b t.val)`, there exists `p : ℝ → UniversalCover o` with `Continuous p`, `EqOn (UniversalCover.proj ∘ p) b (Icc 0 1)`, and `p 1 = a • p 0` (covering both orientations; when `a = δ⁻¹`, reversing `p` yields a lift from `p 1` to `δ • p 1`).
- **Equivariance and fixed-endpoint upstairs distance.** For any `c` with `lifts c`:
  1. `∀ t : ℝ, c (t + γ.period) = δ • c t` (axis translation equivariance on all of `ℝ`).
  2. `∀ n : ℕ`, the infimum of `g.loopLength (UniversalCover.proj ∘ p)` over continuous `p : ℝ → UniversalCover o` with fixed lifted endpoints `p 0 = c 0`, `p 1 = δ ^ n • c 0`, and `IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (UniversalCover.proj ∘ p) 0 1` equals `ENNReal.ofReal (n * γ.period)`. This matches the Conventions ("fixed endpoints ... infimum of lengths on [0,1] of projected piecewise C¹ paths with continuous lifts joining those endpoints") verbatim, holds at `n = 0` via the constant path `c 0`, and gives `d(c 0, δ^n • c 0) = nT` for all `n ≥ 1` (including `n = 1` used by `GE-S5-move`).
- **Checker lint note.** The `check_blueprint.py --review` reminder `invZero: 0⁻¹ = 0` is benign: `Inv.inv` acts on `FundamentalGroup M o` (group inversion `δ⁻¹`), not a numeric ring.

No defects found.

## Evidence and limits

- Checked candidate blobs at `df0cd0fa1856f38b99b5f7930477c7587ccadc7a` (`blueprint/nodes/GE-S5-exist.md`, `blueprint/nodes/GE-L5.1.md`, `blueprint/nodes/GE-L5.2.md`, `blueprint/nodes/GE-S5-axis.md`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClassMinimizer.lean`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MinimizingPeriod.lean`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean`, `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiftedAxis.lean`).
- Checked source passages in `paper/sections/05-selection.tex` and `overleaf/sections/05-selection.tex`, statement input nodes (`GE-D5-class`, `GE-D1-orbit`, `GE-D1-metric`, `GE-D2-return`), underlying definitions (`FreeClass.lean`, `Loop.lean`, `Represents.lean`, `HasMultiplier.lean`), and consumer nodes (`GE-S4-crofton`, `GE-S5-log`, `GE-S5-match`, `GE-S5-variation`, `GE-S5-continue`, `GE-S5-displacement`, `GE-S5-move`).
- Incremental verdicts sent to intake `dispatch:ctx_6b3063b291d6`: `GE-S5-exist` (`msg_2bf62a0d1e9a`), `GE-L5.1` (`msg_6b8e2892e586`), `GE-L5.2` (`msg_d9bc4b5b5b9d`), `GE-S5-axis` (`msg_d7a65fd076f3`). Direct cross-Run copy to `run:run_cef001381d97` from active Dispatch `ctx_859bf9102eea` (in `run_539726ab26c3`) returned `dispatch_run_mismatch` (request ID `599e3da2-973a-4dc9-8872-c7c8b1b3e6c1`); independent final_result copy will be sent after settling `worker_done`.
- Did not run any full Lake build, parallel build, `lake update`, `cache get`, or edit `formalization/`. Did not create a Git commit in the shared checkout (per reviewer role rules; coordinator/intake integrates). Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
