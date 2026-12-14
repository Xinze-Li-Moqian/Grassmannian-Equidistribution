# Acceptance review: geodesics / GE-S5-bumpIndex (v1)

- **Verdict:** GE-S5-bumpIndex — **PASS** (unconditional; conditional on no external stubs)
- **Reviewer identity:** ctx_eaa72e377035 (Dispatch). Agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance. Orca Task task_3270bce1939f.
- **Independence:** I authored nothing in the geodesics package and supplied no proof contribution.
- **Date:** 2026-12-14
- **Reviewed candidate commit:**
  c924fd0dc543fa004287a801ccc34306ae935668
- **Hashes** (computed by `campaign_ops.py receipt-hashes --commit c924fd0dc543fa004287a801ccc34306ae935668 ...`; working-tree bytes of the node, frozen and provider files checked identical with `shasum -a 256`):
  - sha256 9319e99449707428b63219ae780551510a80d08a911265e50f07fc5a2651a019  blueprint/nodes/GE-S5-bumpIndex.md
  - sha256 b3d73c09292d010ad9960d49efd407a1e66af1f00ea3d44b6e71a2031133e4ce  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/BumpIndex.lean
  - sha256 cfb4b221850471f8279a795cb51cc5729386a0874e61f6b807dd3325e9363a28  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/BumpIndex.lean
  - sha256 ea60098d9a2034ac33526d90ff9572759651b5b690648a715eb2ca47805a79e5  campaign/reviews/geodesics-bump-index-integration.json
  - sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
  - sha256 286b317b1161ff932a2a7bd4c3321da3777a1d89ad19cb3a50a01afd57527887  campaign/reviews/geodesics-periodic-children-expansion-v1.md

## Mechanical evidence reused (not repeated)

The scoped integration manifest `campaign/reviews/geodesics-bump-index-integration.json` (verdict PASS; lean check reports `GE-S5-bumpIndex: proved`; holes, import-closure, joint-import, provider-chronology and file-hashes PASS; `conditional_on: {}`) is reused. No `lake build` was run.

## Executed checks

1. Axioms, single-file elaboration against existing oleans (oleans newer than both sources: Frozen .lean 03:07:23 / .olean 03:07:27, Provider .lean 03:04:28 / .olean 03:04:42). Command: `cd formalization_Yangyang && lake env lean $TMPDIR/AxBump.lean` (imports `GrassmannianYangyang.Frozen.Paper.BumpIndex`, two `#print axioms`), exit 0, log `formalization_Yangyang/.lake/logs/bumpindex-acceptance/axioms.log`:
   - `'GrassmannianYangyang.bumpIndex' depends on axioms: [propext, Classical.choice, Quot.sound]`
   - `'GrassmannianYangyang.Provider.bumpIndex' depends on axioms: [propext, Classical.choice, Quot.sound]`
2. Name resolution: `cd formalization_Yangyang && python3 .../modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-bumpIndex.md`, exit 0:
   - `OK ../blueprint/nodes/GE-S5-bumpIndex.md: 7 name(s) resolved, 0 unresolved`
   - `OK check-names: 1 file(s), 7 distinct name(s), 7 found in sources, 0 by Lean probe, 0 unresolved`
3. History (`git log` of node, frozen and provider files). Statement freeze commit:
   0f892ad7b (2026-12-14 02:42:06)
   Expansion review publication commit:
   5ebad433d (03:06:02)
   Provider commit, the only commit touching the provider file:
   5bbd1d546 (03:06:34)
   Link commit:
   c10530fd6 (03:07:53)
   The provider postdates both the freeze and the expansion PASS. The link commit's diff to the frozen file only adds `import GrassmannianYangyang.Provider.Paper.BumpIndex` and replaces `by sorry` by the provider term; the frozen statement is unchanged.

## Finding-by-finding comparison

### (1) Source fidelity — PASS
Source `paper/sections/05-selection.tex:62-95`: a periodic (or, on a one-sided geodesic, antiperiodic in a parallel normal frame) normal Jacobi field J has zero periodic index for g by integration by parts, boundary terms cancelling; after the conformal bump the curvature increases by εχ (χ ≥ 0, nonzero, inside the arc), so I_{g_ε}(J,J) = −ε∫χ|J|² < 0 over all traversals, since a nonzero Jacobi field cannot vanish on an interval (eq:periodic-index).

Frozen `GrassmannianYangyang.bumpIndex`: T > 0, σ = −1 ∨ σ = 1 (periodic/antiperiodic scalar coefficient), ε > 0, `ContDiff ℝ ∞ y`, continuous K, χ, `(y 0, deriv y 0) ≠ (0, 0)` (nonzero field), `y T = σ * y 0`, `deriv y T = σ * deriv y 0`, `deriv (deriv y) t + K t * y t = 0` for all t, χ ≥ 0 on `Icc 0 T`, χ > 0 at some point of `Ioo 0 T`; conclusion the conjunction of the index identity `∫₀ᵀ (y')² − (K + εχ) y² = −ε ∫₀ᵀ χ y²` and `−ε ∫₀ᵀ χ y² < 0`. This matches the node statement verbatim and is a faithful scalar (rank-one normal bundle in a surface) form of eq:periodic-index; the generalization (χ need only be continuous, nonnegative on [0,T] and positive at one interior point) is weaker than the paper's χ and so covers the source instance. The node's conventions (integral over the entire marked traversal, no periodicity of χ needed) match "with the integral over all traversals". The expansion review (geodesics-periodic-children-expansion-v1.md, GE-S5-bumpIndex PASS, conditional on none) and statement review are consistent with this.

Non-blocking observation: `hode` is assumed on all of ℝ rather than on [0,T]; this is a stronger-than-needed hypothesis but is what the consumer GE-S5-periodic has for a Jacobi equation along a complete closed geodesic, so it is not a fidelity defect.

### (2) Proof route — PASS
Read `Provider/Paper/BumpIndex.lean` in full (180 lines, Mathlib imports only, no project imports).
- Step 1: `hasDerivAt_mul_deriv` gives (y y′)′ = (y′)² − K y² from the ODE; `integral_index_eq_zero` applies `intervalIntegral.integral_eq_sub_of_hasDerivAt`, giving y(T)y′(T) − y(0)y′(0) = (σ² − 1) y(0)y′(0) = 0 by case split on σ ∈ {−1, 1}. The main theorem splits the integrand into ((y′)² − K y²) + (−ε χ y²) by `ring`, uses `integral_add` (continuity ⇒ interval integrability) and `integral_const_mul`. Correct.
- Step 2: `ode_zero_at_zero_of_zero_in_Icc`: with E = y² + (y′)², E′ = 2(1 − K) y y′, and |2(1−K) y y′| ≤ L E on [0,T] with L = 1 + max C 0 bounding |1 − K|; hence G = e^{Lt} E has G′ ≥ 0 and is monotone on [0,T] (`monotoneOn_of_deriv_nonneg`), so E(0) = G(0) ≤ G(t₀) = 0 forces y(0) = y′(0) = 0. The inequality direction (forward monotonicity transporting vanishing at t₀ back to 0) is correct. `integral_chi_sq_pos`: χ > 0 on an open U ∋ t₀ inside (0,T); if y ≡ 0 on U then y(t₀) = 0 and y′(t₀) = 0 (y locally constant), contradicting `hinit` by the uniqueness lemma; so some t₁ ∈ U has χ(t₁) y(t₁)² > 0, and `integral_lt_integral_of_continuousOn_of_le_of_exists_lt` against 0 gives strict positivity. Multiplying by −ε < 0 concludes. Correct, and it follows the node's two-step proof (the node's "smaller closed interval" is replaced by Mathlib's pointwise strict-inequality lemma, an equivalent route).

### (3) Axioms — PASS
Both the frozen target and the provider depend only on [propext, Classical.choice, Quot.sound] (check 1). No `sorryAx`; unconditional.

### (4) check-names — PASS (check 2).

### API / quality
Helpers are `private` and self-contained; the public provider has the frozen signature exactly; the docstrings and the node's Lean correspondence section accurately describe the route (names verified by check-names). No findings.

## Per-node verdict

| Node | Frozen target | Fingerprint (from node) | Conditional on | Verdict |
|---|---|---|---|---|
| GE-S5-bumpIndex | GrassmannianYangyang.bumpIndex | n1:00000000d809e73e | none | **PASS** |

## Not checked
- No `lake build`, full rebuild or `--deep` audit; axioms were printed from existing oleans (timestamped newer than the sources), not a fresh compile.
- Did not recompute the fingerprint or re-run the integration manifest's mechanical checks; did not review other geodesics nodes or the consumer GE-S5-periodic's use of this statement.
