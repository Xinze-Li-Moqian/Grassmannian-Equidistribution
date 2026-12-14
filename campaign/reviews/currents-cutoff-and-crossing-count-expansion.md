# Currents · Cutoff Revision, Mixed Crossing Count, Linkedness, Axis Counting, and Orbital Currents — expansion review

2026-12-13. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_6c2ca17860f7`, Dispatch `ctx_373ec3301142`, session `orca_session_id:4291276a-2727-42b3-a945-901440453f80`, terminal `structworker_d7f6593b-08e5-4fb9-84fe-26bdff4ac643`, assigning lead Run `run:run_9f77944b8d22` (source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdicts

- `GE-S4-test` (`GrassmannianYangyang.currentTestRepresentation`, cutoff revision): **PASS**
- `GE-S4-count` (`GrassmannianYangyang.mixedIntersectionBound`): **PASS**
- `GE-S4-linked` (`GrassmannianYangyang.linkedCrossingCriterion`): **PASS**
- `GE-S4-axes` (`GrassmannianYangyang.orientationCoverAxisCounting`): **PASS**
- `GE-S4-orbit` (`GrassmannianYangyang.orbitalCurrent`): **PASS**

## Candidate and evidence receipts

Candidate commit: `9fc9e3652f7ea18ce9add15e5eafdaa60bb8397e` (working-tree diff against candidate was empty for all 5 target node files before appending verdict lines).

Target node files, target frozen Lean files, and prior expansion review (computed by `campaign_ops.py receipt-hashes --commit 9fc9e3652f7ea18ce9add15e5eafdaa60bb8397e ...`):

```
commit 9fc9e3652f7ea18ce9add15e5eafdaa60bb8397e
sha256 bbde9cb92e4fd88f9b4c09d7c714a93216c749636d733092cb0e9157fbf521cb  blueprint/nodes/GE-S4-test.md
sha256 961addba1caeeed94d7ee91d6a5bd4ed55492d59575d28aa4f8cdd106a3ed7cf  blueprint/nodes/GE-S4-count.md
sha256 3ac71ed722cd1b13d7edf7dc12e0b5b4ae29f479b01c3e8b851fa0a3b0a9fae6  blueprint/nodes/GE-S4-linked.md
sha256 bd8ff16ff22d10dbf7bec24994f6ef6863aa8d1ac2c9af386a82a200f17c5073  blueprint/nodes/GE-S4-axes.md
sha256 a5ed13256d2ac4f3b3856a1118a62769a9b7be028f1a336a3122dec1995ad59d  blueprint/nodes/GE-S4-orbit.md
sha256 f0bcf9639d8075a878bb9a90589740a94527185b03cc2d2c575448618a9d4c6b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentTestRepresentation.lean
sha256 073ef4b69b4359265b2ebedbf4601c0993d2fce4cc66e49cdae1f88e38c21d74  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedIntersectionBound.lean
sha256 c55a75b36a52ef9f7ce305e6293dc269a1cc36e88cd13cddb6e035de2f2fe831  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean
sha256 41bbcecd5b2dbf96151be091d3df0c685677d9c0256ea9d15e253a41074108f3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverAxisCounting.lean
sha256 14a93ef3153787727e33d0ea0bde414a7f4e132ff2df18204d686b1f206bd0c2  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitalCurrent.lean
sha256 28c88c371c1f2f6dc0680e0234871c0422f6256af366c2a6ef2ab6c6b1b7789c  campaign/reviews/currents-tracking-and-comparison-expansion.md
```

Key pinned input files inspected (computed by `campaign_ops.py receipt-hashes --commit 9fc9e3652f7ea18ce9add15e5eafdaa60bb8397e ...`):

```
commit 9fc9e3652f7ea18ce9add15e5eafdaa60bb8397e
sha256 f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean
sha256 4da03cc3d7c3d5dc8ee2f51ff11688daf9eb7b64de30b51ae703df0e785c1f85  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean
sha256 7c4b93cdc426cd27780f4f8d12ffa0cd5d9d02b76d090cb9f602ea0ab980ffc3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentIntersection.lean
sha256 c207a18c2a2c5c0782c9d0f3b66d04b7551539e0443b279480870d88210f6f4b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedCurveCurrent.lean
sha256 efad294a29ec283188f4a9eb7cae084759abf5aafd5971c234932f09af750bd6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedTangenciesNull.lean
sha256 73281f0874ac80e392fa9e020bd97fbcdfb501a63d5328ae6692269a4e75b412  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean
sha256 b3fd1eb5f1d3e8a49a36aa91e4bf65b3a352ed5da36700d130a49118aa8a92fc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean
sha256 60d3a508990a2a5ec60549897847e6c9f3e3069834775af905ff0870ef6179a5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniversalCoverMinimization.lean
sha256 65171516d2e7e8c98802c9a3e0e86d0dba8a8ea512f560ca03382434f2ab5e49  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectingLinesDisjointEndpoints.lean
sha256 51faa953b035226cece86e2ec07caf65d8d1571330818ee5f4fd919f4211eb14  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean
sha256 881069cac1bd19a36f4ce892503f801accf7c8699321725c01eaef51e77bad5d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskGeometry.lean
sha256 a030f90949b2fef9300eb713e99c1aa36acbb4f05b06cdc4d25569340db381f0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Represents.lean
sha256 7bcf7377eeaa2adead629128bd1caa52688c087ec952a26e3b437adde6cb8a55  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformHyperbolicTracking.lean
sha256 3368d6a843dc8c599ddd06c92afb2b0ad38c3692f07a50f13f6042357dd7dae4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/JointEndpointContinuity.lean
sha256 253cb7de3ce73e4a54d8452b66c67d24a47b38bc661507ee1a21ff82a655490c  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/FreeClass.lean
sha256 7d7738a46c74830d8df2aebaf7ec621f4fe62781d8766b256542de6671fce79d  formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean
sha256 72a2e72b486151cbdb18d921a84d034d3f6bbf62f27918a10400ed3d0d5dc58d  formalization/GrassmannianEquidistribution/Topology/Covering/Loop.lean
sha256 4f9fcd3c2f471228f38c9e3416e28fb33a328c69a64ea2e2e0a3f223cf4a1fd2  formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean
```

Mechanical checks run:
- `check_blueprint.py --proof-layout GE-S4-test GE-S4-count GE-S4-linked GE-S4-axes GE-S4-orbit`: exit code `0`, `ok` for all 5 targets.
- `check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/currents-tracking-and-comparison-expansion.md ../campaign/reviews/currents-crossings-and-lifts-statement-v1.md ../campaign/reviews/currents-orientation-cover-statement-v1.md ../campaign/reviews/currents-continuity-length-orbit-statement-v1.md`: exit code `0`, `OK check-names: 4 file(s), 49 distinct name(s), 49 found in sources, 0 by Lean probe, 0 unresolved`.

## Finding-by-finding review

### 1. `GE-S4-test` (`GrassmannianYangyang.currentTestRepresentation`) — PASS

Comparison against the prior FAIL report (`campaign/reviews/currents-tracking-and-comparison-expansion.md`):

- **Prior FAIL finding resolved (Step 1 and Step 4):** Both inapplicable citations of `GE-S4-radon` have been removed.
  - *Step 1:* Replaces the `GE-S4-radon` reference with the self-contained Klein chord midpoint formula: for `‖a‖ = ‖b‖ = 1`, `‖(a + b)/2‖² = 1 - ‖a - b‖²/4`, and the inverse of the Poincaré-to-Klein radial map `z ↦ 2z/(1 + |z|²)` carries chord midpoints for `tsupport ψ` into a single compact hyperbolic ball. Combined with `GE-S4-track` (exact hypothesis match with `CurrentTestRepresentation.lean`), this yields the smooth cutoff `χ`, `r ∈ (0, 1)`, `T ≥ 2` on `{ψ ≠ 0}`, and uniform visit-time bounds.
  - *Step 4:* Uses local-lift uniqueness from `GE-S4-lift` (`TransverseDisintegration.lean`, applicable by conjugating the `UniversalCover o` deck action by `e : UniversalCover o ≃ₜ disk` to produce `deck : FundamentalGroup M o →* (disk ≃ₜ disk)`). Then applies Tonelli directly to the nonnegative integrand `ENNReal.ofReal |χ (c t).val * ψ (ends c) / T(c)|`: on `{ψ ≠ 0}` the denominator is positive and translation-invariant so the time integral equals `ENNReal.ofReal |ψ (ends c)|`, while both vanish on `{ψ = 0}`. Hence `∫⁻ x, ENNReal.ofReal |ψ x| ∂α = ∫⁻ z, ENNReal.ofReal |f (z.1, radial k g z.2)| ∂lift < ⊤` directly from boundedness of `|f|` on the compact support `K` and finite lifted mass on `K` (from a finite open injective sheet cover). Splitting `ψ` into positive and negative parts and applying the same Tonelli identity establishes the signed Bochner integral equality using only the hypotheses in `CurrentTestRepresentation.lean`.
- **Steps 2–3:** Unchanged from the verified sound argument (joint continuity via `GE-S4-end`, clamping the finite-interval denominator below by `δ = 1`, Tietze extension on the normal metrizable product, and multiplying by a disk cutoff).
- **Non-blocking notes:** `GE-S4-radon` remains in `proof_inputs` frontmatter though no longer cited; line 49–50 has a minor LaTeX escape split (`{psi` / `e0}`).

### 2. `GE-S4-count` (`GrassmannianYangyang.mixedIntersectionBound`) — PASS

- **Step 1 (countable transverse graph decomposition):** Extracts the oriented transverse representatives `τ₁, τ₂`, `initial₁, initial₂`, `ends₁, ends₂` from `liouvilleCurrent g p hp C.val` and `liouvilleCurrent h p hp K.val`. On the smooth second-countable lifted unit sphere bundles `I_g × I_h × ℝ × ℝ`, the incidence equation `Φ_g(ξ, s) = Φ_h(η, t)` in a local chart at any transverse crossing has invertible `(s, t)`-Jacobian (columns `c'(s)` and `-d'(t)` linearly independent). The implicit function theorem produces countably many local continuous graphs `σ_n : U_n → V_n` covering all transverse crossings. Disjointifying `B_n = G_n \ ⋃_{k < n} G_k` yields Borel graphs whose projections to `I_g × I_h` are Borel via the continuous inverse parametrization `(ξ, η) ↦ (ξ, η, σ_n(ξ, η))` prior to Borel restriction. Pulling back along the Borel map `(c, d) ↦ ((c 0, initial₁ c), (d 0, initial₂ d))` expresses the fiber count of transverse parameter pairs in any Borel triple set as a countable sum of Borel indicators, defining the countably additive triple measure by integration against `τ₁.prod τ₂`. Injectivity of each lifted line (`GE-S4-lift`) makes crossing points correspond bijectively to parameter pairs for each ordered pair of lines.
- **Step 2 (linked triple lower bound):** Countable intersection over `FundamentalGroup M o` using `GE-S4-lift` yields deck-invariant full-measure Borel supports where `ends₁, ends₂` agree with the genuine endpoints. Regularity on σ-compact `E` gives sigma-finiteness for `Measure.map_prod_map`. `GE-S4-tangent` (`MixedTangenciesNull.lean`) matches all hypotheses of `MixedIntersectionBound.lean` verbatim and gives a transverse crossing for `τ₂`-a.e. linked target line, so Tonelli bounds `i(C_g, C_h)` by the linked triple mass over `D`.
- **Step 3 (fundamental-domain switch):** `W ⊆ disk` is a Borel covering section built from finitely many open sheets and disjoint Borel base pieces (as in `GE-S4-domain`). Equivariance of both `ends₁ × ends₂` and the crossing point `c s = d t` under the deck action `(c, d, s, t) ↦ (T₁(δ) c, T₂(δ) d, s - a₁(δ, c), t - a₂(δ, d))` (which preserves `τ₁.prod τ₂` and the transverse crossing count) makes both the `D`-preimage and the `W`-crossing set Borel transversals of the same free diagonal action on good linked triples. Countable partitioning by `δ` equates their extended masses; dropping the linked condition only increases mass.
- **Step 4 (Crofton density on `W`):** Reparametrizing a fixed `g`-line by its smooth `h`-arclength (`σ'(s) = |c'(s)|_h > 0`) and covering by countably many framed intervals satisfies every hypothesis of `GE-S4-densityAngle` (`LiouvilleCrossingDensity.lean`, with `[Nonempty M]` from `o : M` and the lifted-product hypothesis supplied directly by `(endpointCurrent h p hp).2.1`). Integrating `|sin θ|/(2π)` over `(0, 2π)` gives `2/π` per `h`-arclength, hence `2|c'(s)|_h/π` per `g`-arclength. Tonelli and the product formula for `τ₁` express the full triple mass over `W` as `(2/π)` times the integral of `|·|_h` against `lift₁` restricted to `W ×ˢ univ`. Testing the open-sheet pushforward identity on each disjoint Borel base piece of `W` sums to `unnormalizedLiouville g`, giving the exact finite RHS of `MixedIntersectionBound.lean`.
- **Non-blocking note:** Cosmetic `\theta` escape typo (`	heta`) on line 55.

### 3. `GE-S4-linked` (`GrassmannianYangyang.linkedCrossingCriterion`) — PASS

- **Step 1 (uniqueness and transversality):** `GE-S4-min` (`UniversalCoverMinimization.lean`, matching `[Fact (finrank ℝ B = 2)]`, `hg : NoConjugatePoints g`, and `UniversalCover.proj` as a local Riemannian isometry for `g.universalCover o`) gives `dist (e.symm (c s)) (e.symm (c t)) = |t - s|` and bijective `riemannianExp`. Injectivity of `c, d` is immediate; two distinct meetings would give equal-length minimizing segments between the same two points, forcing equal initial velocities via injectivity of `riemannianExp` and hence `range c = range d` by geodesic IVP uniqueness. Coincident or opposite velocities at a meeting similarly force `range c = range d`, giving the exact `geodesicFlow g s v ≠ geodesicFlow g t w ∧ geodesicFlow g s v ≠ reversal g (geodesicFlow g t w)` clause of `LinkedCrossingCriterion.lean`.
- **Step 2 (simple closed-disk arcs):** The quadratic-coefficient representation uniquely determines the two distinct circle limits of each line, extending both to simple arcs in `closedDisk`. If the lines meet, `GE-S4-diverge` (`IntersectingLinesDisjointEndpoints.lean`, exact hypothesis match) guarantees disjoint endpoint sets.
- **Step 3 (Jordan separation equivalence):** Verified against pinned `TauCeti/Analysis/Complex/PlaneSeparation/JordanCurve.lean`: `IsJordanCurve.nonempty_filledHull_sdiff` and `IsJordanCurve.frontier_connectedComponentIn` provide a bounded complementary component `U_b` and the unbounded component `U_∞` both having frontier equal to the Jordan curve `J = c̄ ∪ A₁`. Near `A₂` (complementary open circle subarc) the disk lies in `U_∞`; near `int(A₁)` the disk lies in `U_b`. Alternating endpoints place the two ends of `d` in different components, forcing a meeting with `J ∩ disk = range c`. Conversely, a transverse crossing exchanges the two local sides of `c`, which meet both `U_b` and `U_∞`; uniqueness of crossing (Step 1) and disjointness of endpoints (Step 2) force the two ends of `d` onto opposite circle subarcs, matching the negative determinant-product condition in `CurrentIntersection.lean`.

### 4. `GE-S4-axes` (`GrassmannianYangyang.orientationCoverAxisCounting`) — PASS

- **Step 1 (cyclic primitive downstairs stabilizer):** Covering homotopy lifting makes `j = FundamentalGroup.map projection x` injective; the hypothesis `b ∉ range j` and two-coset decomposition give `[G : H] = 2` and normality of `H = range j`. From `(closedCurveCurrent hhat x upstreamBoundary).1 γ up`, the upstairs primitive root has distinct fixed circle endpoints `x, y`, defining `z : E` and (via `GE-S4-diskGeometry`) a unique auxiliary hyperbolic line `L`. Every `δ` with `action δ z = z` preserves `L` as a `d`-isometry (since deck maps are Riemannian isometries of `h.universalCover o` and preserve `e`-conjugated Poincaré distance) and acts by translation (reflections and zero translations fix a point of `L`, excluded by deck freeness). Proper discontinuity on compact subsegments makes the translation subgroup discrete and nontrivial (containing `j root_up ≠ 1`), hence infinite cyclic `⟨root⟩`. Primitivity of `root` in `FundamentalGroup M o` follows because `a ^ n = root` (`n ≥ 1`) commutes with `root`, preserves its attracting/repelling limits along iterates of `root` (via constant deck distance in the explicit disk metric), hence lies in `⟨root⟩`, forcing `n = 1`.
- **Step 2 & Step 3 (two-sided vs one-sided cases and measure identity):**
  - *Two-sided (`root ∈ H`):* `Stab(z) ⊆ H`, so `j root_up = root^{±1}` by upstairs primitivity and injectivity of `j`, giving the same multiplicity `m = m_up > 0`, disjointness of `orbit` and `action b '' orbit` (equality would put `b` in `Stab(z) ⊆ H`), and `down = up + up.map (action b)`.
  - *One-sided (`root ∉ H`):* `Stab(z) ∩ H = ⟨root²⟩`, so `j root_up = (root²)^{±1}`, giving `m = 2 m_up` (`Even m`). Normality of `H` writes `b = j η₁ * root`, so `action b '' orbit = orbit`, `up.map (action b) = up`, and `down = (2 m_up) • count|_orbit = up + up.map (action b)`.
- **Non-blocking notes:** `GE-S4-hyp` in `proof_inputs` is unused (not needed since `UniversalCover` freeness/isometry/properness hold without `surfaceEuler < 0`); prose names the stabilizer generator `$b$` whereas the Lean statement uses `b` for the coset representative and `root` for the generator; cosmetic `$bin H$` / `$b`+newline+`otin H$` escape typos on lines 45–48.

### 5. `GE-S4-orbit` (`GrassmannianYangyang.orbitalCurrent`) — PASS

- **Step 1 (ideal axis identification):** `(closedCurveCurrent g o boundary).2 γ α` gives `δ` with `Represents g δ γ` (`HasMonodromy UniversalCover.proj δ` or `δ⁻¹`) and `(closedCurveCurrent g o boundary).1 δ α` (`Primitive b`, `0 < m`, `b ^ m = δ^{±1}`, distinct fixed `x, y ∈ circle`). Lifting `t ↦ baseProjection g (geodesicFlow g t γ.point)` from the monodromy lift gives a lifted line `c` with `c(t + T) = deck_disk (δ^{±1}) (c t)`. Using `GE-S4-diskGeometry` for the auxiliary line `L` with ends `x, y`, `b` acts on `L` by nonzero translation, iterates `deck_disk (δ^k) (L 0)` tend to `{x, y}`, constant deck distance forces `c(k T)` to have the same Euclidean limits, and `GE-S4-track` (constant sequence `g`) identifies the ideal endpoints of `c` with `{x, y}`.
- **Step 2 (ideal vs actual stabilizer):** As in `GE-S4-axes`, the ideal stabilizer equals `⟨b⟩`. The actual-line stabilizer is a subgroup of the ideal stabilizer containing `b ^ m`, hence equals `⟨b ^ n⟩` for a positive divisor `n | m`. Deck freeness excludes reflections, so the actual-line stabilizer acts on `c` by translations; its least positive translation length `L` is the least positive period of the oriented downstairs orbit `t ↦ geodesicFlow g t γ.point` (by uniqueness of path lifting), giving `T / L = m / n`.
- **Step 3 (atomic transverse measure):** From `Orbital.lean`, `Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure` is `(1/2)` times the forward and reversed time measures on `[0, T]`, hence weight `T / (2 L) = m / (2 n)` per unit time on each primitive oriented period `[0, L)`. The forward and reversed oriented orbits are disjoint in `UnitSphere g` (a meeting would give `v = -v` at the midpoint), so the centered deck translates `S⁺` and `S⁻` are disjoint countable Borel sets in `C(ℝ, disk)`. Assigning `τ = (m / (2 n)) • Measure.count.restrict (S⁺ ∪ S⁻)` gives a sigma-finite measure whose product with `volume` maps to the exact local lift on every open injective sheet `W` (each primitive-period point over `p '' W` lifts uniquely into `W` via a unique deck translate). Flow and reversal invariance hold by `symmetrizedOrbit_flow` and `symmetrizedOrbit_reversal`.
- **Step 4 (fiber sum over unordered endpoints):** Since the actual-line stabilizer has index `n` in the ideal stabilizer, each distinct ideal-axis translate in `range (fun η ↦ action η {x, y})` has exactly `n` forward and `n` reversed centered lines in its `ends`-fiber, contributing total mass `2 n · (m / (2 n)) = m`, matching `axisMeasure x y hxy m = α`.
- **Non-blocking note:** `GE-S4-radon` and `GE-S4-hyp` in `proof_inputs` are unused.

## Evidence and limits

- Inspected exact committed blobs at `9fc9e3652f7ea18ce9add15e5eafdaa60bb8397e` for all 5 target node files and their frozen Lean declarations, plus pinned library sources (`FreeClass.lean`, `Orbital.lean`, `Loop.lean`, `OrientationLift.lean`, `TauCeti/Analysis/Complex/PlaneSeparation/JordanCurve.lean`), frozen input Lean files (`EndpointCurrent.lean`, `TransverseDisintegration.lean`, `CurrentIntersection.lean`, `ClosedCurveCurrent.lean`, `MixedTangenciesNull.lean`, `LiouvilleCrossingDensity.lean`, `IntersectionFundamentalDomain.lean`, `UniversalCoverMinimization.lean`, `IntersectingLinesDisjointEndpoints.lean`, `OrientationCover.lean`, `DiskGeometry.lean`, `Represents.lean`, `UniformHyperbolicTracking.lean`, `JointEndpointContinuity.lean`, `AuxiliaryHyperbolicModel.lean`, `LiouvilleCurrent.lean`, `GeodesicCurrent.lean`, `SymmetrizedOrbit.lean`, `MarkedOrbit.lean`), prior review `campaign/reviews/currents-tracking-and-comparison-expansion.md`, and source paper `paper/sections/04-currents.tex:1-260`.
- Ran `check_blueprint.py --proof-layout` on all 5 targets and `check_blueprint.py --check-names` on all 4 cited prior reviews.
- Per task instructions, ran no Lake builds or Lean compilation. Expansion review only: no status change, freeze, or Git commit was performed.
