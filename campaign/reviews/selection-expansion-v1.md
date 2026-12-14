# selection-expansion-v1: expansion review of GE-S5-distinct, GE-S5-residual, GE-S5-move

- Reviewer: Dispatch `ctx_390dd4e43afb`, Task `task_fcead79d5c5f` (Orca session 1ff61e00-fe8b-4257-9dce-e14649bb3f68; terminal handle `structworker_8aa190bc-8c57-436a-b578-4cbbb99fde6b`), claude / claude-opus-5-5 / medium, role reviewer, stage expansion. Authored nothing in package selection. No proof contribution, no scratch, no compiler runs.
- Assigning lead: selection lead Task task_c70209ce6078 / ctx_b40b550fd859 (lead Run run_d26569f797bd). Paper Run run_cef001381d97.
- Date: 2026-12-13. Scope: expansion.
- Candidate commit: 442c296bfb5a097be248d2960fc620a1a210667e. The working-tree copies of the three node files were identical to the candidate (`git diff --quiet 442c296bf -- ...` exit 0) before the verdict lines were appended.

## Candidate hashes

Pasted from `campaign_ops.py receipt-hashes --commit 442c296bfb5a097be248d2960fc620a1a210667e blueprint/nodes/GE-S5-distinct.md blueprint/nodes/GE-S5-residual.md blueprint/nodes/GE-S5-move.md`:

```
sha256 8f553215bf69c45724b284b35703c7770098e06c133aec5de61e985b4366806f  blueprint/nodes/GE-S5-distinct.md
sha256 d7e09b8c404398c6580a965a1919d857c84f583d8522f27984105d276294411f  blueprint/nodes/GE-S5-residual.md
sha256 e1ec98fd5aa8712d62226023c9e0b6b153f472ec0e8442d43ec82300ee583d54  blueprint/nodes/GE-S5-move.md
```

These match the hashes in the brief.

## Mechanical checks (executed)

- `check_blueprint.py --root blueprint --proof-layout GE-S5-distinct GE-S5-residual GE-S5-move`: `ok` for all three ("Proof layout as the sketch gate requires"), exit 0.
- `check_blueprint.py --root blueprint --review GE-S5-distinct`: `FAIL ... module file(s) not found` and "no review print". The checker cannot find the Lean project (the brief also reports "no lean-toolchain or lake-manifest.json found"). The frozen modules do exist under `formalization_Yangyang/GrassmannianYangyang/Frozen/`, so I read the Lean statements and definition bodies directly from those files and from the reused library `formalization/GrassmannianEquidistribution/`.
- `check_blueprint.py --root blueprint --check-names` on the three node files: `FAIL check-names: 3 file(s), 33 distinct name(s), 1 found in sources, 0 by Lean probe, 32 unresolved`. That list includes `GrassmannianYangyang.orbitPersistence`, which does exist in `Frozen/Paper/OrbitPersistence.lean`, so the failure comes from the same missing Lean root. I resolved the names by grep: `distinct_subsequence`, `trace_ne_univ`, `base_orbit_zero` (Theorem_1_4/Distinct.lean); `injective_subsequence_of_escape`, `residual_individual_of_selection` (Theorem_1_4/Residual.lean); `theorem14_of_selection` (Theorem_1_4/Proof.lean); `liouville_base`, `areaProbability_open_pos`, `base_reverse`, `symmetrizedOrbit_map`, `sphere_compact`, `radial_reverse`, `radialMap_inverse`, `integral_orbitProbability` (library definitions). In Mathlib: `tendsto_map_of_tendsto_of_continuous`, `le_liminf_measure_open_of_tendsto`, `eventually_lt_of_lt_liminf`, `strictMono_nat_of_lt_succ`, `IsCompact.exists_isMinOn`, `tendsto_one_div_add_atTop_nhds_zero_nat`, `squeeze_zero`, `mem_closure_of_tendsto`, and the Prokhorov instance `CompactSpace (ProbabilityMeasure E)`. I did not probe every name individually. See finding N-3.

## GE-S5-distinct: PASS

Frozen target `distinctOrbitImages` (χ, hg, `a : ℕ → MarkedOrbit g`, `h : Tendsto (symmetrizedOrbit (reversal g) (a n)) (𝓝 (liouville g))` ⊢ `∃ k, StrictMono k ∧ Injective (n ↦ baseProjection g '' (geodesicFlow g).orbit (a (k n)).point)`). The Frozen abbrevs unfold to the library objects `g.base`, `g.flow`, `g.reverse`, `g.liouville` and `Flow.PeriodicTrajectory`, so the library lemmas apply directly. `Nonempty M` (needed by `liouville`) follows from `ConnectedSpace M`.

- Step 1 (pushforward to `areaProbability`): correct. It uses continuity of `g.base` and `liouville_base`.
- Step 2 (trace closed and ≠ univ): correct. The trace is the image of a compact circle, and `trace_ne_univ` is the Sard rank bound for the geodesic base curve ℝ → M with dim M = 2. This matches the library proof.
- Step 3: correct. Positivity on open sets is `areaProbability_open_pos`. The zero mass comes from `symmetrizedOrbit_map` and `base_reverse` (π∘ι = π), giving `base_orbit_zero`.
- Step 4 (Portmanteau open-set liminf, then eventually A_n ≠ A_i): correct.
- Step 5 (recursive extraction): correct. I checked the argument (s(m) > m avoids A_j for j ≤ m, and k(r+1) = s(k(r))) against `injective_subsequence_of_escape`.
- Source correspondence (05-selection.tex:218-224): the paper argues "a fixed image determines one symmetrized probability, singular to m_g". The node uses the open-complement Portmanteau route instead. Both are valid, and the hypotheses χ and hg are correctly noted as unused.
- Finding N-1 (nit, non-blocking): the change of route is recorded as `[note]`, not `[rewritten]`. The paper's claim is true and has no gap, so this does not breach the gap rule.

## GE-S5-residual: PASS

Frozen target `residualApproximation`: χ, a continuous `d` on `ProbabilityMeasure (UnitSphere r)` with `hz` (nonnegative, zero iff equal), `hs` and `ht`; `E n` with threshold `1/(n+1)`; conclusion ∀n IsOpen ∧ Dense, plus witnesses on ⋂E. Here `O` is `interior (Set.ofPred ...)`. In current Mathlib `{g | P g}` elaborates to `Set.ofPred fun g ↦ P g` (Mathlib/Data/Set/Defs.lean:113), so the subtype in `orbitPersistence` and `proposition53` is syntactically the same as `O`.

- Step 1: correct. It takes the third conjunct of `weakContinuityMeasures r`, `Continuous (g ↦ (liouville g).map (radial g r))`, and composes it with `Subtype.val`.
- Step 2 (openness): correct. `orbitPersistence r g a V hV` gives exactly `∀ᶠ h in 𝓝 g, ∃ b, referenceOrbit r h.val b ∈ V` on the same subtype. The product-neighbourhood argument matches the library `residual_individual_of_selection`. The node uses `d` directly instead of the library's `metrizableSpaceMetric`, which is correct given `hc`.
- Step 3 (density): correct. `proposition53 χ r g` gives `h : ℕ → O`, `a`, `h_j → g` and `referenceOrbit r (h j).val (a j) → (liouville g.val).map (radial g.val r)`. This is the exact case used. Pairing it with Step 1 and `hz` gives d → 0.
- Step 4 (d → 0 implies weak convergence): correct. Compactness of `UnitSphere r` is `SmoothMetric.sphere_compact`, a scoped instance in `GrassmannianEquidistribution.SmoothMetric`, which the frozen file opens. The Mathlib Prokhorov instance then gives compactness of `ProbabilityMeasure`. The minimum on the closed complement gives δ > 0. The node calls the sphere instance only "`CompactSpace (UnitSphere r)`" without naming the theorem (nit).
- Step 5: correct (choice, squeeze, Step 4).
- Source (05-selection.tex:205-219): the paper's "witnessing orbit continues" is delegated to GE-S5-move and density to Prop 5.3, as the paper does. There are no hidden gaps, so empty Open issues is acceptable.

## GE-S5-move: PASS

Frozen target `orbitPersistence r : ∀ g : interior {g | NoConjugatePoints g}, ∀ a : MarkedOrbit g.val, ∀ U ∈ 𝓝 (referenceOrbit r g.val a), ∀ᶠ h in 𝓝 g, ∃ b, referenceOrbit r h.val b ∈ U`. It holds for every Euler characteristic.

- Step 1: correct. Frozen `emptyInteriorOfNonnegativeEuler (hχ : 0 ≤ surfaceEuler B M) : interior {g | NoConjugatePoints g} = ∅` is exactly the vacuous case. For χ < 0, `interior_subset` gives g ∈ N, and the GE-S5-axis Statement (d(γ̃(0), δⁿγ̃(0)) = nT for g ∈ N) at n = 1 gives d(x, δx) = T > 0, so δ ≠ 1. This supplies the nontrivial class that GE-S5-continue needs. GE-S5-axis is only statement-specified (no Lean), so I checked against its Statement text.
- Step 2: correct against the GE-S5-continue Statement (orbit and period continuous in h ∈ O, locally after choosing a section). From the library bodies: `radial g r` has inverse `radialMap r g`, so z(g) = radial(r,g) radial(g,r) z = z (`radialMap_inverse`). With T(g) = T this gives b(g) = a as a `PeriodicTrajectory` (fields point, period, period_pos, apply_period, exists_apply_ne; proof fields are irrelevant). The `exists_apply_ne` field is discharged by the nonstationarity remark (the base curve has unit speed). See finding N-2.
- Step 3: correct. The library body is `referenceOrbit r h b = (symmetrizedOrbit h.reverse b).map (h.radial r)`, with `symmetrizedOrbit = midpoint(orbitProbability, map reverse)` and `integral_orbitProbability` giving (1/T)∫₀ᵀ. Together with `radial_reverse` (radial∘ι_h = ι_r∘radial) and t = sT, the displayed formula follows exactly. Z(h,s) is the fourth conjunct of `weakContinuityMeasures r` composed with (h,s) ↦ (h, sT(h), y(h)). The tube lemma over [0,1] gives uniform closeness. Integrals against continuous tests determine the weak topology on the compact sphere. The neighbourhood is taken in V and hence in O. The argument is sound.
- Source (05-selection.tex:97-104, 211-214): the paper's continuation by the implicit function theorem on a section near the prescribed period, powers included, is represented through GE-S5-continue / GE-L5.2. The `[filled]` Open issue records the empty case, the nontrivial class and the normalisation.

## Findings

- N-1 (nit, GE-S5-distinct): the alternative route is tagged `[note]` rather than `[rewritten]`. Not blocking.
- N-2 (non-blocking interface constraint, GE-S5-move → GE-S5-continue): Step 2 needs specific outputs from GE-S5-continue, which is statement-specified and not frozen:
  - a relative neighbourhood V of g in O;
  - continuous y : V → S_rM and T : V → ℝ;
  - y(g) = radial(g,r) z and T(g) = T;
  - the exact hit φʰ_{T(h)}(radial(r,h) y(h)) = radial(r,h) y(h).

  The current continue Statement says this only informally ("orbit and period depend continuously … locally after choosing a section, up to shift and reversal"). The node's `[filled]` Open issue already states the requirement. When GE-S5-continue is frozen, its Lean statement must expose exactly these data, or GE-S5-move Step 2 must be re-reviewed.
- N-3 (mechanical, checker configuration): `--review` and `--check-names` fail because the checker finds no Lean project root, even for names that exist. I resolved the names manually by grep (listed above). This affects evidence tooling, not the mathematics.
- N-4 (nit, GE-S5-residual Step 4): name `SmoothMetric.sphere_compact` (a scoped instance) as the source of `CompactSpace (UnitSphere r)`.

## Not checked

- No Lean compilation or `#check` probes were run, and not every cited Mathlib or TauCeti name was probed one by one.
- The proofs of the inputs GE-S5-continue, GE-S5-axis, GE-L5.2, GE-P5.3, GE-S6-empty and GE-S2-cont were not reviewed. Only their Statements and frozen Lean were checked.
- Conditional-stub sets were not audited.
- `paper/main.pdf` was not compared against the `.tex` sources.
