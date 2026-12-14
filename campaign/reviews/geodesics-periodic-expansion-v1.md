# Expansion Review: `geodesics-periodic-expansion-v1`

## Provenance & Reviewed Artifacts

- **Reviewer:** Antigravity (Gemini 4 Neon Medium), effort `default`, role `reviewer`, stage `expansion`
- **Task / Dispatch / Session:** `task_40e3ae8907a7` / `ctx_3878c0a90f0d` / `orca_session_id:7c620624-22b1-4a02-8953-9700b82754e2` (terminal handle `structworker_dfe2042f-0794-4422-9683-ccc341a120d7`)
- **Independence:** Fresh session; authored nothing in package `geodesics`. Expansions authored by `codex` (`dispatch:ctx_dfc79ede02f1`).
- **Candidate commit:** `6ffe741679cef099c8e84270f61d80c7a08d0cd0`
- **Reviewed node blobs** (verified by `campaign_ops.py receipt-hashes --commit 6ffe741679cef099c8e84270f61d80c7a08d0cd0 blueprint/nodes/GE-S5-periodic.md blueprint/nodes/GE-L5.2.md`, matching working tree):
  - `blueprint/nodes/GE-S5-periodic.md`: `2e83ec90bd14d7ba82ffbd4fde26c7e5b75ebe51216bf13b28934a3cc3f55dde`
  - `blueprint/nodes/GE-L5.2.md`: `5785eb174e0db0a2bb1b126185cf3be5783ac7d8d717562dc0b7aac1277b2500`
- **Source passages inspected:** `paper/sections/05-selection.tex:1-120` (specifically lines `27-95`), `overleaf/sections/05-selection.tex:1-32` (specifically lines `12-16`).

## Mechanical Checks

1. **Proof layout gate** (`python3 .../check_blueprint.py --proof-layout GE-S5-periodic GE-L5.2`):
   ```
   ok GE-S5-periodic: Proof layout as the sketch gate requires
   ok GE-L5.2: Proof layout as the sketch gate requires
   ```
2. **Name resolution** (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-periodic.md ../blueprint/nodes/GE-L5.2.md`):
   ```
   OK ../blueprint/nodes/GE-S5-periodic.md: 1 name(s) resolved, 0 unresolved
   OK ../blueprint/nodes/GE-S5-periodic.md / GE-L5.2.md -> OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved
   ```
   (Exact output: `OK ../blueprint/nodes/GE-S5-periodic.md: 1 name(s) resolved, 0 unresolved`, `OK ../blueprint/nodes/GE-L5.2.md: 3 name(s) resolved, 0 unresolved`, `OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.)

## Verdicts Summary

| Node | Frozen Lean target | Verdict |
| --- | --- | --- |
| `GE-S5-periodic` | `GrassmannianYangyang.periodicNondegenerate` | **PASS** |
| `GE-L5.2` | `GrassmannianYangyang.uniqueNondegenerate` | **PASS** |

---

## Finding-by-Finding Review

### 1. `GE-S5-periodic` — **PASS**

**Frozen target inspected:** `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicNondegenerate.lean:29-32`:
`periodicNondegenerate (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) (γ : MarkedOrbit g) : g.NondegenerateReturn γ.point γ.period` (where `NondegenerateReturn p T := ¬ g.HasMultiplier p T 1`, verified in `Multipliers.lean:45`).

**Proof inputs inspected (frozen Lean statements):**
- `GE-S5-periodicJacobi` (`PeriodicJacobi.lean:31-44`)
- `GE-S5-self` (`SelfPairs.lean:28-35`)
- `GE-S5-Fermi` (`FermiControls.lean:35-59`)
- `GE-S5-periodicIndex` (`PeriodicIndex.lean:32-44`)
- `GE-S5-bumpIndex` (`BumpIndex.lean:16-24`)
- Definitions: `HasMultiplier.lean`, `MarkedOrbit.lean`, `ConformalFamily.lean`, `Conformal.lean`, `NoConjugatePoints.lean`.

**Step-by-step verification:**
- **Step 1 (Twisted scalar Jacobi solution at marked period `T`):** Assuming `g.HasMultiplier γ.point γ.period 1`, `periodicJacobi` applies directly with exact matching surface/metric typeclasses and no primeness or Euler characteristic hypothesis. It returns `σ ∈ {-1, 1}`, smooth parallel unit normal `N` along `c`, and smooth `y : ℝ → ℝ` with `(y 0, deriv y 0) ≠ (0, 0)`, `N(t + T) = σ • N(t)`, `y(t + T) = σ * y(t)`, `y'(t + T) = σ * y'(t)`, and `y''(t) + (g.scalarCurvature (c t) / 2) * y(t) = 0` for all `t : ℝ`. Exact match.
- **Step 2 (Primitive orbit & curvature bump on an embedded arc):** The period subgroup of `geodesicFlow g` at `γ.point` is closed in `ℝ`, contains `T > 0`, and is discrete at `0` by local injectivity of the unit-speed geodesic `c`, yielding minimal period `T₀ > 0` with `T = n T₀` (`n ≥ 1`). Forming the primitive `MarkedOrbit g` `γ₀` at `γ.point` with period `T₀` satisfies `selfPairs`'s exact hypothesis `γ₀.period = (geodesicFlow g).minimalPeriod γ₀.point`. Finiteness of `pairs` gives an open interval `I ⊆ Ioo 0 T₀` avoiding the first-coordinate projections of `pairs`, so `∀ s ∈ I, ∀ t ∈ Ico 0 T₀, c s = c t → s = t`. Extending a smooth nonnegative bump supported compactly in `I` (positive at some `t₀ ∈ I`) `T₀`-periodically gives `χ` satisfying all hypotheses of `fermiControls` for `m = 1`, and since `t₀ ∈ I ⊆ (0, T₀) ⊆ (0, T)`, `t₀ ∈ Ioo 0 T` with `0 < χ t₀`. Exact match.
- **Step 3 (Conformal perturbation preserving the entire marked geodesic and parallel transport):** Applying `fermiControls` to `γ₀`, `m = 1`, `I`, and `χ` produces `f : Fin 1 → Tests` such that for `hε := conformalFamily g f (fun _ ↦ ε) = g.conformal (ε • f 0)` and every `t : ℝ`, `u (c t) = 0`, `mfderiv u (c t) = 0`, the metric chart values and first chart derivatives of `hε` and `g` coincide at `c t`, and `hε.scalarCurvature (c t) / 2 = g.scalarCurvature (c t) / 2 + ε * χ t` (note `c` for `γ₀` equals `c` for `γ` on all of `ℝ` since `γ₀.point = γ.point`). Continuity of `ε ↦ g.conformal (ε • f 0)` in the `C^∞` metric topology (`SmoothMetric.continuous_conformal_ray` in `Conformal.lean:68-71`) with `conformal_zero` and openness of `interior {k | NoConjugatePoints k}` yields `ε > 0` with `hε ∈ O`. Equal metric and first chart derivatives along `c` preserve unit speed, zero covariant acceleration (`D_t c' = 0`), and covariant differentiation (`D_t N = 0`), so ODE uniqueness gives the marked `hε`-orbit `β` at the full period `T` with identical base curve `c` and the same `hε`-parallel unit normal `N` with holonomy sign `σ`. Exact match.
- **Step 4 (Index comparison and contradiction):** `hε ∈ O ⊆ {h | NoConjugatePoints h}` satisfies `periodicIndex` for `hε, β, σ, N, y`, yielding `0 ≤ ∫ t in 0..T, (y'(t))^2 - (K_g(c(t)) + ε χ(t)) y(t)^2`. Applying `bumpIndex` with `T = γ.period > 0`, `σ`, `ε > 0`, `y`, `K := fun t ↦ g.scalarCurvature (c t) / 2` (continuous), and `χ` (continuous, nonnegative, positive at `t₀ ∈ (0, T)`) yields that the exact same integral equals `-ε ∫ t in 0..T, χ(t) y(t)^2 < 0`. Contradiction rules out multiplier `1`. Exact match.
- **Coverage & sketch readiness:** Both positive iterates (`T = n T₀`, `n ≥ 1`) and one-sided orbits (`σ = -1`, handled uniformly by `σ^2 = 1` in `periodicJacobi`, `periodicIndex`, `bumpIndex`) are cleanly covered with no Euler characteristic or orientability restriction. Source correspondence to `paper/sections/05-selection.tex:50-56, 62-95` is faithful, and every step is concrete enough for a Lean sketch without consulting the paper.
- **Non-blocking note:** The Outline and Step 4 mention `[GE-L5.1](GE-L5.1.md)` only as background explanation for how `GE-S5-periodicIndex` is proved; `GE-S5-periodic` itself only invokes `GE-S5-periodicIndex`, so `proof_inputs` is accurate.

### 2. `GE-L5.2` — **PASS**

**Frozen target inspected:** `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueNondegenerate.lean:33-40`:
`uniqueNondegenerate (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})` asserting the conjunction of class uniqueness (using `g.represents` and `Represents`) and nondegeneracy for every `γ : MarkedOrbit g` and every `γ.iterate n` (`n : ℕ+`).

**Proof inputs inspected (frozen Lean statements):**
- `GE-S5-match` (`MatchClass.lean:28-33`)
- `GE-S5-periodic` (`PeriodicNondegenerate.lean:29-32`)
- Reuse-map citation: `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Proof.lean:23` (`GrassmannianEquidistribution.lemma52`).

**Step-by-step verification:**
- **Step 1 (Uniqueness for every nontrivial class):** `matchClass g a hg ha` has the exact type of the first conjunct of `uniqueNondegenerate` (same `g.represents a γ`, `Represents g a β`, `γ.period = β.period`, and `geodesicFlow g s β.point = γ.point ∨ geodesicFlow g s β.point = reversal g γ.point`), covering nonprimitive classes and multiplicity. Exact match.
- **Step 2 (Nondegeneracy at `γ`):** `periodicNondegenerate g hg γ` has the exact type `g.NondegenerateReturn γ.point γ.period`. Exact match.
- **Step 3 (Nondegeneracy at all positive iterates):** For every `n : ℕ+`, `γ.iterate n : MarkedOrbit g`, so `periodicNondegenerate g hg (γ.iterate n)` has the exact type `g.NondegenerateReturn (γ.iterate n).point (γ.iterate n).period`. Exact match.
- **Reuse-map citation & source correspondence:** The Lean correspondence accurately cites `GrassmannianEquidistribution.lemma52` at `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Proof.lean:23` solely for the outer quantifier structure while noting that the nondegeneracy conjunct now follows the paper's periodic-index route (`paper/sections/05-selection.tex:62-95`) rather than the old external-input route (`External.GreenLine`, `External.PrimeReturnPerturbation`) and that the former `ExternalInputs.lemma52` is not a premise. Variant `generalized` (dropping `χ(M) < 0`) is accurately documented and satisfied by both inputs. Fully ready for a Lean sketch.

---

## What Was Not Checked

- Did not run `lake env lean` compilation or `check_blueprint.py --review` (a multi-node `--review` loop was cancelled to respect the heavy-load single-file constraint); all Frozen `.lean` statements and underlying definitions were inspected directly on disk.
- Did not review the internal proof expansions of the three newly frozen children (`GE-S5-periodicJacobi`, `GE-S5-periodicIndex`, `GE-S5-bumpIndex`); their frozen statements were taken as given per the task brief.
- Did not inspect `TauCeti/Dynamics/Flow/ClosedOrbit.lean` directly for the internal implementation of `minimalPeriod` and `iterate` (relying on the audited `GE-D1-orbit` interface and frozen signatures in `SelfPairs.lean` and `UniqueNondegenerate.lean`).
