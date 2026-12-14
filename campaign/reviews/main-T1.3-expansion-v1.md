# Independent Expansion Review: GE-T1.3 (main-T1.3-expansion-v1)

## Provenance and Scope

- **Target node:** `GE-T1.3` (Theorem 1.3 · Generic rigidity on $\mathcal C$, package `main`, constitutional, difficulty `hard`, interface version `1`)
- **Review scope:** `expansion`
- **Reviewer identity:** `ctx_c4fe6d5d43f9`
- **Reviewer provenance:** agent `antigravity`, model Gemini 4 Neon (Medium), effort `default`, Task `task_cd379cb12355`, Dispatch `ctx_c4fe6d5d43f9`, Orca session `orca_session_id:e00d2223-e169-4a04-9cfb-3bd9259a67b1`, terminal handle `structworker_bcd7c517-b674-4d49-9ed1-92615d20c922`
- **Independence:** Authored nothing in package `main` or `GE-T1.3` (expansion authored by math orchestrator `codex`, dispatch `ctx_dfc79ede02f1`).
- **Date:** 2026-12-14

## Reviewed Candidate and Hashes

- **Candidate commit:** `e8590fa720d1ff42233990219ee979d766de1c5b`
- **Node blob hash** (computed by `campaign_ops.py receipt-hashes --commit e8590fa720d1ff42233990219ee979d766de1c5b blueprint/nodes/GE-T1.3.md`):
  - `f9f9c72de9dd75e6ac28ee77ddd764e712669a1dd0afff337b38da69693198d2  blueprint/nodes/GE-T1.3.md`
- **Working-tree diff prior to appending Review log:** empty (`git diff e8590fa720d1ff42233990219ee979d766de1c5b -- blueprint/nodes/GE-T1.3.md` exited 0 with no output).
- **Frozen declaration:** `GrassmannianYangyang.theorem13` in `GrassmannianYangyang.Frozen.Paper.Theorem13` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem13.lean`), fingerprint `n1:000000000fe2dab4`.

## Mechanical Checks

1. **Proof layout gate** (`python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-T1.3`):
   - Exit code 0: `ok GE-T1.3: Proof layout as the sketch gate requires`
2. **Name resolution check** (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-T1.3.md`):
   - Exit code 0: `OK ../blueprint/nodes/GE-T1.3.md: 5 name(s) resolved, 0 unresolved`
   - `OK check-names: 1 file(s), 5 distinct name(s), 5 found in sources, 0 by Lean probe, 0 unresolved`
3. **Frozen Lean statement inspection** (`cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review <ID>`):
   - `GE-T1.3` (`GrassmannianYangyang.theorem13`): `[statement checked]`, zero elisions.
   - `GE-P3.5` (`GrassmannianYangyang.proposition35`): `[statement checked]`, zero elisions.
   - `GE-S3-Gdelta` (`GrassmannianYangyang.uniquenessGdelta`): `[statement checked]`, zero elisions.
   - `GE-S3-project` (`GrassmannianYangyang.projectUnique`): `[statement checked]`, zero elisions.

## Finding-by-Finding Comparison

### 1. Step 1: Choose a weak metric only on a nonempty domain
- **Source & Lean correspondence:** The paper (`paper/sections/03-conjugate-points.tex:332–338`) fixes a weak metric $d_w$ on $\operatorname{Prob}(Y)$ for a reference sphere bundle $Y$. In Lean, `GE-S3-Gdelta` (`GrassmannianYangyang.uniquenessGdelta`) takes a reference metric `r : SmoothMetric B M` and a function `d : ProbabilityMeasure (UnitSphere r) → ProbabilityMeasure (UnitSphere r) → ℝ` satisfying continuity (`Continuous (Function.uncurry d)`), nonnegativity and zero-detection (`0 ≤ d u v ∧ (d u v = 0 ↔ u = v)`), symmetry (`d u v = d v u`), and triangle inequality (`d u w ≤ d u v + d v w`).
- **Correctness & completeness:**
  - Splitting on whether `C := ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ` is empty cleanly avoids requiring a separate existence proof of a smooth metric on `M`: if `C` is empty, the universal predicate on `C` holds vacuously and hence holds eventually in `residual C`.
  - When `C` is nonempty, picking `r : C` supplies `r.val : SmoothMetric B M`. `UnitSphere r.val` is defined as `r.val.Sphere` (`GrassmannianYangyang/Frozen/Geometry/UnitSphere.lean:22`), which is compact (`SmoothMetric.sphere_compact`), $T_2$, and second-countable (hence metrizable; `SmoothMetric.lean` also imports `TauCeti.Topology.FiberBundle.Countable` and `Mathlib.MeasureTheory.Measure.LevyProkhorovMetric`).
  - The explicit construction via a countable dense sequence $(f_j)$ in the uniform unit ball of $C(S_rM, \mathbb{R})$ and $d(\mu, \nu) = \sum_{j=0}^\infty 2^{-j-1} |\int f_j\,d\mu - \int f_j\,d\nu|$ is mathematically sound: each term is bounded by $2^{-j}$, so uniform convergence (`continuous_tsum`) yields continuity of uncurried `d` on the weak product topology; nonnegativity, symmetry, and subadditivity follow termwise; vanishing forces agreement on $(f_j)$, hence on the unit ball by uniform approximation, hence on all $C(S_rM, \mathbb{R})$ by scaling, hence $\mu = \nu$.
- **Finding:** No issues. Detailed enough for a Lean sketch without reading the paper.

### 2. Step 2: Restrict uniqueness to C and prove residuality
- **Frozen-input exact-case check:**
  - `GE-S3-Gdelta` (`GrassmannianYangyang.uniquenessGdelta`) uses the exact same typeclass hypotheses on `B` and `M` (`u, v`, `finrank ℝ B = 2`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, `ConnectedSpace M`) as `GE-T1.3`. Its third conjunct is `IsGδ {h : SmoothMetric B M | admissible h = {liouville h}}`.
  - Pulling back along the continuous subtype inclusion `Subtype.val : C → SmoothMetric B M` gives `IsGδ {g : C | admissible g.val = {liouville g.val}}`.
  - `GE-P3.5` (`GrassmannianYangyang.proposition35`) uses the exact same typeclass hypotheses on `B` and `M` and states `Dense {g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ | admissible g.val = {liouville g.val}}`, matching the pulled-back set verbatim.
  - A dense $G_\delta$ set in `C` is a countable intersection of dense open sets in `C`, whose complements are nowhere dense in `C`, so its complement is meagre in `C` and the set belongs to `residual C` (`residual_of_dense_Gδ`; no `BaireSpace` hypothesis is needed for membership in `residual C`).
- **Source correspondence:** Matches `paper/sections/03-conjugate-points.tex:339–345`.
- **Finding:** No issues.

### 3. Step 3: Quantify over sequences after fixing the metric
- **Frozen-input exact-case check:**
  - Fixing `g : C` in the residual set from Step 2 gives `hg : admissible g.val = {liouville g.val}`, which directly proves the first conjunct of `GE-T1.3`.
  - For any `γ : ℕ → MarkedOrbit g.val` with `hγ : ProjectedEquidistributed γ (baseProjection g.val) (areaProbability g.val)`, `GE-S3-project` (`GrassmannianYangyang.projectUnique`) has the exact same typeclass hypotheses on `B` and `M`, takes `g.val`, `hg`, `γ`, `hγ`, and its second conjunct is verbatim `ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val)`.
  - Applying `Filter.Eventually.mono` (`filter_upwards`) yields the full conclusion of `GE-T1.3` on the single residual set from Step 2.
- **Source correspondence:** Matches `overleaf/sections/01-introduction.tex:97–102`, `paper/sections/01-introduction.tex:142–152`, and `paper/sections/03-conjugate-points.tex:347–360`.
- **Finding:** No issues.

### 4. Reuse-map Citations and Inputs
- Verified at commit `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8`:
  - `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:60` (`GrassmannianEquidistribution.theorem13_of_density`): directly analogous assembly from `IsGδ`, `Dense`, `residual_of_dense_Gδ`, and the projection lemma. Apt.
  - `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Rigidity.lean:34` (`GrassmannianEquidistribution.theorem13`): top-level rigidity wrapper supplying `proposition35`. Apt.
  - `formalization/ExternalInputs/DensityApplications.lean:64` (`ExternalInputs.theorem13`): specialization plugging in external literature inputs. Apt.
- All proof inputs (`GE-P3.5`, `GE-S3-Gdelta`, `GE-S3-project`) and statement inputs are frozen and sufficient; no missing frozen inputs or unlabelled source gaps.

## Per-Node Verdict

- **GE-T1.3:** **PASS**

## What Was Not Checked

- Did not write or compile a Lean sketch or provider for `GE-T1.3`.
- Did not re-audit the internal proofs of `GE-P3.5`, `GE-S3-Gdelta`, `GE-S3-project`, or their transitive upstream dependencies/external stubs.
- Did not run `check_blueprint.py --lean` or `--deep` axiom closure audits.
