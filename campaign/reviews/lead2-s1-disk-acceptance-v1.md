# Acceptance review: GE-S1-disk (`GrassmannianYangyang.diskLimit`)

- Scope: acceptance
- Verdict: **PASS** (GE-S1-disk), unconditional (no external stubs)
- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance
- Dispatch: ctx_0e94e12c86f6
- Task: task_21d59514879d
- Date: 2026-12-14
- Independence: I authored nothing in package main (no node text, Lean or evidence). No proof contribution, scratch or compiler experiment was made in this review.

## Reviewed commit

Candidate commit (main checkout HEAD):

d8c67140b4f8b2cc065be3d248767c8bf0d72172

## File hashes

Computed by `campaign_ops.py receipt-hashes --commit d8c67140b4f8b2cc065be3d248767c8bf0d72172 ...` on the committed blobs:

| sha256 | path |
| --- | --- |
| 18bc824b99bf4121db5495bb0ac3c8b7026cc7d4cd532fe7259e20d685951868 | blueprint/nodes/GE-S1-disk.md |
| 4a8b561bd585d897fc4144c5b8a0b9058e5967b288e4d71d2a2a2c5b505e7622 | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskLimit.lean |
| 44475b123c74433db2ded4158f9abaff9bbfce40d1052031da908570b5cefdd7 | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/DiskLimit.lean |
| 8f8a081ef2a83d0eb249e7f01a97d241e0a00ec789c35dd37c1beded1b3e93cc | campaign/reviews/lead2-s1-disk-integration-v1.json |

All four equal the hashes in the Task. `git status` shows the four files clean in the working tree.

## Mechanical state (reused, not repeated)

- `check_blueprint.py --root ../blueprint --lean GE-S1-disk`, run from the Lake dir formalization_Yangyang: exit 0, `OK   GE-S1-disk: proved`, plus the expected `WARN GE-S1-disk: reviewer confirms intended Lean meaning of divByZero` (addressed in F2 below). Log: `formalization_Yangyang/.lake/logs/acc-s1-disk/lean.log`. Run from the repo root the checker cannot find the module files; that is a working-directory matter, not a finding.
- `check_blueprint.py --check-names ../campaign/reviews/main-lineapplications-statement-v1.md ../blueprint/nodes/GE-S1-disk.md`: `OK check-names: 2 file(s), 33 distinct name(s), 33 found in sources, 0 by Lean probe, 0 unresolved`. Log: `formalization_Yangyang/.lake/logs/acc-s1-disk/names.log`.
- Integration manifest `campaign/reviews/lead2-s1-disk-integration-v1.json`: schema `campaign-integration-manifest/v2`, `"verdict": "PASS"`, `"failed": []`, `"conditional_on": {}`. Its `commit` field is 195db99e7ab4a3c3ad5a044da1d208186d163ba7, the parent of the candidate. `git diff --stat 195db99e7 d8c67140b` touches only the manifest file itself (424 insertions), so its module, node and pin hashes still apply at the candidate. Checks include lean `proved`, fingerprints (recorded = live `n1:00000000c34cb039`), freeze-to-current, review-chronology, provider-chronology, holes (no sorry/admit/axiom) and quality, all PASS.

## Findings

### F1. Source fidelity of the frozen statement: PASS

Source: `paper/sections/01-introduction.tex:47-53` ("in a smoothly bounded disk $D$ with a local orthonormal frame, the fraction of total length spent in $D$ with line angle in an interval $I$ modulo $\pi$ tends to $\Area_g(D)|I|/(\pi A_g)$. This follows by approximation since the boundary of the test set is $\Lambda_g$-null."), applied to the sequence of `thm:main` (`overleaf/sections/01-introduction.tex:28`).

Lean (`Frozen/Paper/DiskLimit.lean`) against the source, item by item:

- Hypothesis on the sequence: `h : ProjectedEquidistributed a (lineProjection g) (lineProbability g)` is the continuous-test limit (eq. grassmannian) with period-normalized cumulative quotient. `ProjectedEquidistributed`, `lineProbability` and `angularLaw` are `abbrev`s of the reused GrassmannianEquidistribution definitions (checked in the frozen Geometry modules).
- Domain: `D` measurable with `A (frontier D) = 0`. This strictly generalizes "smoothly bounded disk": a smooth boundary curve has area zero. Measurability is in fact not needed by the proof (provider line 627, `let _ := hd`); keeping it is harmless and matches the node text ("full measurable-domain hypothesis").
- Frame: `e : ∀ x, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x` with the Riemannian bundle instance from `g`, so each `e x` is a `g`-orthonormal frame. Only `ContinuousOn H (D ×ˢ univ)` is required of the frame, where `H (x,t)` is the line of the direction at angle `t`. A local smooth orthonormal frame on a neighborhood of `D` gives this, so the source case is included. Values of `e` off `D` are arbitrary and do not enter `W`; such a total `e` always exists pointwise, so the hypothesis is not vacuous on nonorientable `M`.
- Interval: `l ≤ r`, `r - l ≤ π`, and arbitrary `J` with `Ioo l r ⊆ J ⊆ Icc l r`. This covers every interval modulo `π` of angular length `|I| = r - l ∈ [0, π]` with any endpoint convention, as the node statement says. The `framedDirection` angle has period `2π` on directions and period `π` on lines (provider `framedLine_eq_iff`), so "angle modulo π" is correct.
- Measured quantity: the real mass of `W = H '' (D ×ˢ J)` under the pushforward to lines of `weightedProbability` over `range (n+1)` with weights `(a i).period` of `symmetrizedOrbit (reversal g) (a i)`. This is the fraction of total length through `j = N` spent in `D` with line angle in `I`: each symmetrized orbit is the normalized time average of the orbit and its reversal, both with the same line image, and the period weights undo the normalization. The statement review (`campaign/reviews/main-lineapplications-statement-v1.md`, ctx_7f92fae9ca38) found the same, and I agree.
- Limit: `(A).real D * (r-l) / (π * (A).real univ)`, which is `Area_g(D)|I|/(π A_g)`. The extra conjunct `Λ (frontier W) = 0` is the source's "boundary of the test set is Λ_g-null".

### F2. divByZero audit: PASS (intended meaning confirmed)

The only division with a possibly zero denominator is `/ (π * (A).real univ)`. `π > 0`. `A univ` is finite (finite measure on compact `M`) and nonzero by `g.area_ne_zero` (used at provider lines 597 and 683 for `M` compact, connected, nonempty). So `(A).real univ > 0` and `π * A.real univ > 0`. Lean's `x / 0 = 0` convention is never reached, and the Lean value is the mathematical one. `(r - l) / π` in the provider also has a positive denominator.

### F3. Mathematical correctness of the provider: PASS

I read all 748 lines of `Provider/Paper/DiskLimit.lean`. The route follows Steps 1-3 of the node.

- **Step 1.** `framedLine_eq_iff`: same line iff angles agree mod `π`. It is proved from `line_eq_iff` (same or reversed vector), `framedDirection_injective` and `framedDirection_add_pi`. `framedLineDescend` is the descent to `M × AddCircle π`. It is a global bijection (`framedLineDescend_bijective`): footpoint injectivity, then `framedDirection_range`. `interiorTrivialization` is continuous on `interior D × AddCircle π` because `id × mk` is a quotient map (the product of open quotient maps) and `hH` restricts to the interior. The inverse is continuous at each point by a compact neighborhood `K ⊆ interior D` and `homeoOfEquivCompactToT2`. This is exactly the node's argument and does not extend the frame across the frontier. Consequences: images of `interior D × U` are open for open `U`, and measurable for closed `U` as a difference of opens.
- **Step 2.** `haarAddCircle_mk_Ioo` gives normalized mass `(r-l)/π` through the fundamental domain `Ioc l (l+π)`, valid also for `r - l = π`. `frontier_mk_subset` puts the frontier of the image of `J` in `{l, r}`. `frontier_and_sandwich_W` shows `frontier W ⊆ N := π⁻¹(frontier D) ∪ Φ(interior D × {l,r})` and `E₀ ⊆ W ⊆ E₀ ∪ N`, with `E₀ = Φ(interior D × mk(Ioo l r))`. Above interior points it uses the open product images. Elsewhere it uses `closure W ⊆ π⁻¹(closure D)`. I checked the case split. A point of `frontier W` over `interior D` has angle in the closure of `mk J` (otherwise the open set `Φ(int D × (closure)ᶜ)` would meet `W` and contradict fibre injectivity) and not in its interior. So it lies in `{l, r}`.
- `fiber_line_law_eq` uses the second conjunct of the frozen `halfTurn` (GE-S1-frame): `∫_0^π h/π = ∫ f∘line d(angularLaw g x)` for every continuous `f` and every orthonormal `e x`. This is exactly the case used, with `e := e x`. It then extends to measures with `FiniteMeasure.ext_of_forall_integral_eq` on the metrizable compact line space (metrizability follows from compact + T2 + second countable).
- `lineProbability_apply_eq_lintegral` disintegrates `Λ` as `areaProbability.bind (x ↦ (angular x).map line)`, via `map_mixture` and `Measure.bind_apply`, with kernel measurability from `measurable_conditional_law`. GE-D1-angle (`angularLaw = g.angular`) is correctly listed as a proof input.
- `N` is null: the first piece has integrand the indicator of `frontier D`, which gives `areaProbability (frontier D) = 0` from `hb` after normalization. The second piece has every fibre inside two points, which have zero Haar mass. `Λ E₀ = ofReal((r-l)/π) · areaProbability(interior D)`, and `A (interior D) = A D` from `hb` by subadditivity (outer measure suffices). Unfolding `areaProbability = (mass)⁻¹ • area` and `mass = A.real univ` gives the claimed real mass.
- **Step 3.** `tendsto_projected_weightedProbability` turns `h` into weak convergence of the projected weighted probabilities, using `map_weightedProbability`, `integral_weightedProbability` and `period_mul_integral_projection` with `g.line_reverse` (reversal keeps the line). `diskLimit` then applies `ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto'` (portmanteau for null-frontier sets) and `ENNReal.tendsto_toReal`. No finite-stage boundary-avoidance assumption is needed, as the node says.

The argument is correct and complete for the frozen statement, including the degenerate cases `l = r` (`W` is a section, mass 0) and `r - l = π`.

### F4. Chronology: PASS

From `git log` of the node, frozen and provider files:

- Statement review published: 5b63717c35
- Freeze (statement `sorry`):

0516c4dee9de5367f3639e0c4a3286a259e6089b

- Expansion (Steps 1-3 text): 0dee0e019a (after the freeze)
- Provider first added:

0930393a4435888de7ea19b2105ff52bcea21ea3

- Node linked and marked formalized: bbfc20897
- Integration manifest committed: d8c67140b

The provider was first committed after the freeze, and it has a single commit. `git diff 0516c4dee9 d8c67140b` of the frozen module shows only three changes: the configured import substitution `GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability -> GrassmannianPorted...`, the added `import GrassmannianYangyang.Provider.Paper.DiskLimit`, and `by sorry` replaced by `Provider.diskLimit g a h D hd hb l r hl hr J hj hk`. The theorem statement is byte-identical to the frozen one. The fingerprint is unchanged (n1:00000000c34cb039). The proof is unconditional with zero stubs.

### F5. API and decomposition: PASS, with nits

- The decomposition matches the node's three steps. All helpers are `private`, and the only public declaration is `Provider.diskLimit`, whose signature matches the frozen one exactly. The Lean correspondence section of the node lists the helper names accurately (check-names resolved all 21).
- Nit (no action required): `hd` is unused in the provider (`let _ := hd`, line 627). The hypothesis is part of the frozen, source-reviewed statement and is harmless.
- Nit (no action required): node Step 2 cites "the disintegration underlying `SmoothMetric.integral_liouville` and `UnitTangent.framedLaw_eq`", but the Lean route uses `map_mixture`/`Measure.bind_apply` plus `halfTurn` directly. The prose does say "underlying", so this is a wording precision only.
- Nit: the frozen module has one long line (linter `longLine` at line 57). It is reported, not failed, for frozen modules, and it cannot be changed after the freeze.

## Per-node verdict

| Node | Verdict | Conditional on |
| --- | --- | --- |
| GE-S1-disk | PASS | none (unconditional) |

## Not checked

- I did not rebuild Lean, run the full build and axiom audit (`remote_verify.py`) or the integration check myself. I relied on the `--lean` result above (`proved`) and the committed PASS manifest.
- I did not re-review the internals of upstream frozen inputs (GE-S1-frame's `halfTurn` proof, the GE-D1-* definitions) beyond checking that the statements cited state the exact cases used, and that the `abbrev` bodies of `angularLaw`, `lineProbability` and `ProjectedEquidistributed` are what the provider uses.
- I did not re-derive the statement review's analysis of `weightedProbability` and `symmetrizedOrbit` internals beyond reading their use here.
