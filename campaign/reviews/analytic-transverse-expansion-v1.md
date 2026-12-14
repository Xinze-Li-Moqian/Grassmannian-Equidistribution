# Independent Expansion Review: `analytic-transverse-expansion-v1`

## Provenance and Scope

- **Package**: `analytic`
- **Stage / Scope**: `expansion` (pre-sketch independent expansion review; node difficulty `hard`, threshold `hard`)
- **Target**: `GE-S3-transverse` (`GrassmannianYangyang.crossings`, `blueprint/nodes/GE-S3-transverse.md`, `status: statement-frozen`, `interface_version: 1`, `lean_fingerprint: n1:00000000af8c524b`)
- **Reviewer**: `ctx_d675dda62ac4` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_1e950aeecfa9`, Dispatch `ctx_d675dda62ac4`, Orca session `orca_session_id:2a5acf92-1ff3-4a61-983b-768567cb83d2`, terminal handle `structworker_2e41066c-2e8c-43e5-88e6-4d7a48b6076f`)
- **Independence**: Confirmed. The expansion was written by `codex/gpt-6.3-astra` (math orchestrator, `ctx_dfc79ede02f1`), and all prior package contributors recorded in launches are `codex`. This reviewer authored nothing in `analytic`.
- **Candidate commit**: `281384570d040318eaf1da52c7dbcf73b8634605` (*orchestrator: expansion GE-S3-transverse* on `formalize-thm11`).
- **Candidate file hash** (computed by `campaign_ops.py receipt-hashes --commit 281384570d040318eaf1da52c7dbcf73b8634605 blueprint/nodes/GE-S3-transverse.md`):
  - `blueprint/nodes/GE-S3-transverse.md`: `ffbf92fa4c6330b757a6763c08a618abf176bae8888bbe2ca1218c44e36f3ae2`
  - Verified identical to the working-tree file prior to appending the `expansion` Review log line.
- **Primary source**: `paper/sections/03-conjugate-points.tex:176-192` (`prop:analytic`, `overleaf/sections/03-conjugate-points.tex:93`), `paper/main.pdf` (sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Mechanical Checks

1. **Proof layout**:
   - Command: `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S3-transverse`
   - Result: exit code `0` — `ok GE-S3-transverse: Proof layout as the sketch gate requires`.
2. **Name resolution**:
   - Command (from `formalization_Yangyang/`): `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-transverse.md`
   - Result: exit code `0` — `OK ../blueprint/nodes/GE-S3-transverse.md: 4 name(s) resolved, 0 unresolved` (`OK check-names: 1 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`).
3. **Frozen Lean declarations inspected via `--review`**:
   - Ran `check_blueprint.py --root ../blueprint --review` on `GE-S3-transverse`, `GE-X-symplecticReturn`, `GE-X-abbondandoloMajer`, `GE-D2-KS`, `GE-D2-return`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-orbit`, and `GE-D1-sphere`, and inspected the underlying `GrassmannianEquidistribution` definitions (`FlowCoordinates`, `Regular`, `ReturnChart`, `HyperbolicReturn`, `HasTransverseHomoclinic`, `TransverseBranches`, `BranchCurve`, `StableBranch`, `StableGerm`, `trappedStable`, `Approaches`).

## Verdict Summary

| Node | Lean Declaration | Scope | Verdict | Summary |
| --- | --- | --- | --- | --- |
| `GE-S3-transverse` | `GrassmannianYangyang.crossings` | `expansion` | **PASS** | All six steps are mathematically sound, match the exact elaborated Lean statements of `GE-S3-transverse` and all listed inputs (`GE-X-symplecticReturn`, `GE-X-abbondandoloMajer`, `GE-D1-*`, `GE-D2-*`), handle negative multipliers and the weak `BranchCurve` differentiability hypothesis cleanly, and are detailed enough for a Lean sketch without consulting the paper. |

---

## Step-by-Step Verification (`GE-S3-transverse`)

### Step 1: Work in the given chart — **PASS**
- Uses `ha : g.IsAnalytic`, `a : MarkedOrbit g`, and `he` (`g.ReturnChart a.period e`, `ContMDiffAt ... ω` of `e.slice` into `TangentBundle`, and `FlowCoordinates.time`).
- Checked against `FlowCoordinates.Regular` (`DifferentiableSection.lean:27-29`): the ambient `MDifferentiableAt` extension `F : TM → Plane` of `e.project` satisfies `DF(p) ∘ Ds(0) = id` (from `project_slice`) and `DF(p)(X(p)) = 0` (from `project_orbit`), while `X(p) ≠ 0` by unit speed (`p ∈ g.Sphere`). Thus `(τ, y) ↦ φ_τ(e.slice y)` is analytic with invertible derivative at `(0, 0)` into the 3-dimensional analytic unit bundle `S_gM`, so `e` (including `e.clock` and `e.project`) is locally analytic by the analytic inverse function theorem.
- `P = e.poincare T` fixes `0`, has return time `T - e.clock(φ_T(s y)) ∈ (T/2, 2T)` near `0`, and `y ↦ e.project(φ_{-T}(s y))` gives its local analytic inverse germ by the flow law and local shift-invariance of `e.project`.

### Step 2: Produce local stable and unstable graphs — **PASS**
- **Exact-case check of `GE-X-symplecticReturn` (`GrassmannianYangyang.externalSymplecticReturn`)**: verified against `--review GE-X-symplecticReturn`. The stub applies to any closed smooth 2-manifold (`Fact (finrank ℝ B = 2)`), `g : SmoothMetric B M`, and `γ : g.flow.PeriodicTrajectory` (`a : MarkedOrbit g`). Step 2 uses only the actual Option B stub fields (`σ : Nθ → g.Sphere`, its horizontal/covariant-vertical derivative at `0`, the local return map, hitting time `δ → T`, and preservation of `ω(w₁, w₂) = ⟨w₁.2, w₂.1⟩ - ⟨w₁.1, w₂.2⟩` on `Nθ = θ⊥ × θ⊥`) and does not assume any bundled `FlowCoordinates`.
  - *Minor advisory note (non-blocking)*: Step 2 denotes the return map from `GE-X-symplecticReturn` by `Q` to avoid colliding with `P = e.poincare T` from Step 1, whereas `externalSymplecticReturn` names the return map `P` and its inverse `Q`. This is clear from context ("return Q") and poses no ambiguity for a sketcher.
- Conjugacy `H ∘ Q = P ∘ H` near `0` (where `H = e.project ∘ σ` has invertible derivative at `0` because `im Dσ(0) = ker λ_p` is complementary to `ℝ · X(p) = ker DF(p)|_{T_p S_gM}`) transfers `det(DQ(0)) = 1` to `det(DP(0)) = 1`.
- Combined with `hh : g.HyperbolicReturn a.point a.period` and `he.1 : g.ReturnChart a.period e`, the eigenvalues of `DP(0)` are distinct real reciprocals `λ_s, λ_u` with `0 < |λ_s| < 1 < |λ_u|` (explicitly covering negative multipliers).
- **Exact-case check of `GE-X-abbondandoloMajer` (`GrassmannianYangyang.externalStableGraph`)**: verified against `--review GE-X-abbondandoloMajer`. Instantiated with `A = ℝ`, `B = ℝ` (with `ℝ × ℝ` carrying the max norm), `k = ω` (`1 ≤ ω`), and local analytic `OpenPartialHomeomorph` representatives of `P` in eigenbasis coordinates and `P⁻¹` with factors exchanged; both `‖a‖ < 1` and `‖b⁻¹‖ < 1` hold.
- Local contraction of the stable coordinate on the graph yields uniform convergence of iterates on a smaller graph segment. Choosing the forward ball so its image in `e`'s coordinates lies inside `closedBall 0 r` and the germ neighborhood from `he` forces the forward graph into `y = 0`, where regularity and the 1D inverse function theorem cover a neighborhood of `0` in `y = 0`.

### Step 3: Justify trapping at late visits — **PASS**
- Applies uniformly to both forward (`φ`, `P`) and reverse (`φ_rev`, `P⁻¹`) directions.
- `Γ` is an embedded circle (discrete stabilizer containing `T` via local injectivity of `t ↦ φ_t p` in `e`), so a small closed section disk meets `Γ` only at `p`. The compact set `s(P(B) \ int(B))` misses `Γ`, yielding an open tube `U` of `Γ` disjoint from it; induction then keeps all subsequent returns inside `B`, and `∑ τ_k ≥ n(T/2) → ∞` plus compactness forces `P^[n](y) → 0` for any approaching trajectory, placing it on the Step 2 graph.
- Conversely, on the uniformly contracting graph segment from Step 2, the `[0, 2T]` tube lemma and the uniform upper return-time bound `2T` yield uniform tail entry into any tube of `Γ` (`StableGerm`) and pointwise `Approaches`.

### Step 4: Recover an unstable arc at the homoclinic point — **PASS**
- Unpacks `ht : g.HasTransverseHomoclinic a.point` (`q ∉ Γ`, `Approaches` at `atTop` and `atBot`, and `TransverseBranches` probe `L : TM → ℝ` with reverse `BranchCurve` `d` at `q`).
- Correctly handles the fact that `BranchCurve` only gives `MDifferentiableAt` at `0` (not `C^1` on a neighborhood): trapping `φ_{-s}(d u)` near `u = 0` at a late reverse visit `s` past `StableGerm`'s entry time (with margin for `|e.clock|`) puts `e.project(φ_{-s}(d u))` on the contracting segment of the local inverse stable graph. Expressing `d` near `0` via its two smooth surface parameters (clock and graph coordinate), both differentiable at `0` by ambient differentiability of `d` and Step 1 analyticity of `e`, and replacing them by their affine first jets produces a smooth (`C^ω`, hence `C^1`) arc `D` through `q` with the exact same velocity (hence the same nonzero probe derivative) whose nearby points approach `Γ` at `atBot`.

### Step 5: Project at forward visits and prove transversality — **PASS**
- Arbitrarily late forward visits `φ_t q` near `p` (inside the analytic domain of `e` and small enough that the mark lies in the Step 2 contracting forward graph neighborhood of `0` in `y = 0`) give marks `(x, 0)` with `x ≠ 0` (since `q ∉ Γ`) and `x → 0`.
- `c(u) = e.project(φ_t(D u))` is smooth near `0` with `c(0) = (x, 0)`, and `e.slice(c u)` approaches `Γ` at `atBot` by finite time shift `t - e.clock(φ_t(D u))`.
- Transversality `(deriv c 0).2 ≠ 0` is proved cleanly by contradiction: if `(deriv c 0).2 = 0`, replacing `c` by `(c₁(u), 0)` preserves the velocity at `0`; restoring the varying clock `κ(u) = e.clock(φ_t(D u))` and undoing `φ_t` produces a smooth arc `D̃` through `q` with the same velocity as `D` that is a forward `BranchCurve` (by the uniform forward graph estimate in Step 3 under locally bounded time shifts `κ(u) - t`), contradicting `HasDerivAt (L ∘ (·.val) ∘ D̃) 0 0` versus the nonzero probe derivative of `D`.

### Step 6: Select the sequence — **PASS**
- Recursively selecting marks with `0 < |x_n| < 1/(n+1)` and `|x_n| < |x_{n-1}|/2` yields `Function.Injective x`, `Tendsto x atTop (𝓝 0)`, and `∀ n, x n ≠ 0` independently of multiplier signs, with the germ properties of each `c_n` preserved under arbitrary extension outside the local parameter neighborhood.

## Reuse-Map Citations (`Lean correspondence`)

- `GrassmannianEquidistribution.FlowCoordinates.frequent_marks` at `formalization/GrassmannianEquidistribution/Dynamics/Flow/HomoclinicReturns.lean:43` (`836d63c`): verified exact file, commit, and line number; apt for trapping forward marks and adapting the same mechanism to trap the reversed branch germ at a late visit.
- `GrassmannianEquidistribution.constant_at_transverse` at `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Transverse.lean:23` (`836d63c`): verified exact file, commit, and line number; apt as the strict-library reference whose transversality mechanism is adapted here to retain transverse `C^1` arcs at individual marks.

## Source Correspondence & Open Issues

- Faithful to `paper/sections/03-conjugate-points.tex:176-192` (`prop:analytic`), expanding its compressed homoclinic-return argument into self-contained steps sufficient for a Lean sketch without needing the paper.
- No source gaps or mathematical defects were found; leaving `Open issues` empty is appropriate.

## What Was Not Checked

- No Lean proof sketch, provider code, `lake build`, or axiom audit was written or run (out of scope for `expansion` review).
- The frozen statements of `GE-S3-transverse` and its inputs were inspected for exact-case compatibility with the expanded proof, not re-audited as standalone statement reviews.
