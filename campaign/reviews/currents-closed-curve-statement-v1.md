# Statement Review: `currents` — `GE-D4-curve` (v1)

## Provenance and Independence

- **Reviewer:** Antigravity (`antigravity` / `gemini-4-neon-medium` / effort `default`, human-readable: Gemini 4 Neon (Medium))
- **Role / Stage:** `reviewer` / `statement` (pre-freeze independent review)
- **Task / Dispatch:** `task_b6465f6b1d5f` / `ctx_e5459aab2bb6`
- **Orca Session / Terminal:** `orca_session_id:06ba48f3-b5a1-4dd2-838f-a9f07910bdcc` / `structworker_2b91b130-172a-43ca-90e9-04ec9876169d`
- **Assigning Lead:** Codex `gpt-6.2-sol` high (`task_746f5efa196d`, `ctx_ba9c3ab674ba`, Run `run_9f77944b8d22`)
- **Independent Copy Target:** intake `dispatch:ctx_6b3063b291d6` (fallback coordinator Run `run:run_cef001381d97`)
- **Independence:** Authored no part of `currents` or `GE-D4-curve` (recorded package contributors: `codex`).
- **Date:** 2026-12-13

## Reviewed Commit and File Hashes

- **Candidate commit:** `03b970590b6b547d45bf50436fcd18cffd8053ce` (`GE-D4-curve statement inputs: add GE-D1-metric, GE-D1-orbit (currents lead request)`)
- **Main checkout HEAD:** `ac72d86b034fa8a3f2ba27414ff943491e586fc6`
- **Committed blob hashes** (computed by `campaign_ops.py receipt-hashes --commit 03b970590b6b547d45bf50436fcd18cffd8053ce blueprint/nodes/GE-D4-curve.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedCurveCurrent.lean`):
  - `blueprint/nodes/GE-D4-curve.md`: `bd61eb3bcd675a12f30db25a8a75ff047eff5a24656ad2112b6b9c40387eaff2`
  - `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedCurveCurrent.lean`: `c207a18c2a2c5c0782c9d0f3b66d04b7551539e0443b279480870d88210f6f4b`
- **Elaborated statement print log** (validated by `check_blueprint.py --root blueprint --check-print formalization_Yangyang/.lake/logs/currents-GE-D4-curve-review.log`):
  - `formalization_Yangyang/.lake/logs/currents-GE-D4-curve-review.log`: `e71e87606a824f9ce0df0b789138ec4421b88628170f50643b8db8af9bd6a931` (`7448` bytes; `0` elisions in statement, `0` printer failures/fallbacks, `0` Lean errors; `4` elided proof subterms in definition body verified directly against `ClosedCurveCurrent.lean:40-45`).
  - `check_blueprint.py --root blueprint --check-names formalization_Yangyang/.lake/logs/currents-GE-D4-curve-review.log`: `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.

## Verdict Summary

| Node | Interface v | Target Declaration | Verdict |
| --- | --- | --- | --- |
| `GE-D4-curve` | 1 | `GrassmannianYangyang.closedCurveCurrent` | **PASS** |

## Detailed Review: `GE-D4-curve`

### Source and Node Comparison

- **Primary source:** `paper/sections/04-currents.tex:24-29` ("A nontrivial free homotopy class, taken up to inversion, defines a current $c$ by counting the distinct lifts of the primitive hyperbolic geodesic with the traversal multiplicity of the class") and `paper/sections/04-currents.tex:125-128` ("For the orbital measure of a closed geodesic $\gamma$, each orientation contributes half the traversal multiplicity on every lift, giving $\mathcal C_g(\nu_\gamma)=c$, the current of its class"); placeholder anchor at `overleaf/sections/04-currents.tex:1,16`.
- **Node statement (`blueprint/nodes/GE-D4-curve.md`):** Count distinct axes of the primitive hyperbolic geodesic with the traversal multiplicity of the given free class, up to inversion; for $\delta = \delta_0^m$ with primitive $\delta_0$ and $m \ge 1$, put mass $m$ on each point of the $\Gamma$-orbit of the unordered endpoints of the $\delta_0$-axis.

### Item-by-Item Checks

1. **Ambient surface hypotheses and carrier `E`:**
   - The signature matches `GE-D1-metric` (`SmoothMetric`), `GE-D1-orbit` (`MarkedOrbit`), and `GE-D5-class` (`Represents`) for a closed, connected, Hausdorff, second-countable smooth 2-manifold `M` with Borel $\sigma$-algebra, basepoint `o : M`, and boundary action `boundary : FundamentalGroup M o →* ((Metric.sphere (0 : ℂ) 1) ≃ₜ (Metric.sphere (0 : ℂ) 1))`.
   - The carrier `E = {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}` is definitionally identical to the carrier of `GrassmannianYangyang.geodesicCurrents` (`GE-D4-current`, fingerprint `n1:00000000b39408f3:000000005cf8f95c`).

2. **Primitive representative and fixed endpoint pair:**
   - `Primitive b` is defined as `b ≠ 1 ∧ ∀ (c : FundamentalGroup M o) (n : ℕ), c ^ n = b → n = 1`. Since `n = 0` contradicts `b ≠ 1` and negative powers reduce to positive powers of `c⁻¹`, this accurately captures primitivity in `FundamentalGroup M o`.
   - The local class-current relation requires `x y : circle`, `hxy : x ≠ y`, `boundary b x = x`, and `boundary b y = y`. For any nontrivial deck transformation of a closed hyperbolic surface (orientable or nonorientable, including glide reflections), the boundary action fixes exactly the two distinct endpoints of its axis, uniquely determining the unordered pair `(x + y, x * y) ∈ E`.

3. **Positive power, traversal multiplicity, and inversion invariance:**
   - The local class-current relation requires `0 < m` and `b ^ m = δ ∨ b ^ m = δ⁻¹`, and scales the counting measure by `(m : ℝ≥0∞)`.
   - Thus the relation on `δ` and `α` is invariant under replacing `δ` by `δ⁻¹`. Under conjugation `δ' = h * δ * h⁻¹`, replacing `(b, x, y)` by `(h * b * h⁻¹, boundary h x, boundary h y)` preserves `Primitive`, `0 < m`, fixed-point equations, and `range translate` (since right multiplication by `h` is a bijection on `FundamentalGroup M o`).
   - Repeating a traversal $n$ times replaces $m$ by $nm$ and multiplies the current by $n$. For torsion-free `FundamentalGroup M o` (as when $\chi(M) < 0$), the relation at `δ = 1` is uninhabited, matching the restriction to nontrivial free classes.

4. **Distinct translates counted once:**
   - `translate : FundamentalGroup M o → E` maps `γ` to the unordered endpoint pair `(x.val + y.val, x.val * y.val)` where `x = boundary γ a` and `y = boundary γ b`.
   - The local axis counting measure is `(m : ℝ≥0∞) • Measure.count.restrict (range translate)`. Because `range translate` is a `Set E`, stabilizer translates of `{a, b}` collapse to a single element in `range translate`, so each distinct translate in the $\Gamma$-orbit receives mass `m` (and points outside the orbit receive mass `0`). Swapping `a` and `b` yields the same `translate` and counting measure.

5. **Marked-orbit clause and `GE-D5-class`:**
   - The second projection is `fun γ α ↦ ∃ δ : FundamentalGroup M o, Represents g δ γ ∧ classCurrent δ α`, directly using the frozen `GrassmannianYangyang.Represents` (`GE-D5-class`, fingerprint `n1:00000000c0bb04ef:00000000d4063490`).
   - Because `Represents g δ γ` records the unoriented monodromy of the full marked period of `γ : MarkedOrbit g` without dividing by multiplicity, the marked-orbit relation preserves traversal multiplicity and agrees with `paper/sections/04-currents.tex:125-128`.

6. **Consumer usability:**
   - `currents-GE-D4-curve-review.log` confirms the `consumer-uses` block elaborates downstream for both projections `(closedCurveCurrent g o boundary).1 δ` and `(closedCurveCurrent g o boundary).2 γ`. The first projection does not depend on `g` in its value, so consumers varying the metric while holding a class fixed can reuse `.1` seamlessly.

## Scope Not Checked

- No Lake builds, cache fetches, or Lean proof/axiom audits were run (excluded by assignment and statement-review scope).
- Mechanical compilation, lint, post-edge statement check, and consumer-use elaboration were not re-executed; they were verified via the validated print log `formalization_Yangyang/.lake/logs/currents-GE-D4-curve-review.log` and `check_blueprint.py --check-print` / `--check-names`.
- No mathematical proofs (e.g., that the local axis counting measure is a Radon measure under a hyperbolic boundary action, or uniqueness of `α` for `δ ≠ 1`) were constructed or checked.
