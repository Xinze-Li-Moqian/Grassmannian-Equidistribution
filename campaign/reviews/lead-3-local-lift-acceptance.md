# Acceptance review: GE-S4-local (lead-3-local-lift-acceptance)

## Reviewer provenance

- Reviewer identity: ctx_ce0f7e7033b1 (Dispatch); Orca task task_43afcc523584; session orca_session_id:dbc00fe9-f0db-4a3d-8938-6b0499f825ca.
- Agent/model/effort: claude / claude-opus-5-5 / medium; role reviewer, stage acceptance.
- Assigned by Lead 3 (task_80c9e7134526 / ctx_f4d29d705b5e). Independence: I authored nothing in the currents package, and I made no proof contribution in this review.
- Date: 2026-12-14.

## Reviewed objects

- Candidate commit 5aaa4b388b1f4b57d214df0f631b6346ee775628 (Record scoped integration PASS for GE-S4-local). The manifest records commit 71a81580e4261063e89ab89eae3b9be61efd53fc; the candidate adds only the manifest on top of it.
- In the main checkout at HEAD 97becaec8905b9ec4e4dd2740b7a28d609aeb4f4 the files below are clean and have the same content as at the candidate (empty `git diff --stat` from the candidate to HEAD, empty `git status --short`), so my build and checker runs test the candidate bytes.

File hashes, computed by: campaign_ops.py receipt-hashes --commit 5aaa4b388b1f4b57d214df0f631b6346ee775628 formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalLiftConvergence.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LocalLiftConvergence.lean blueprint/nodes/GE-S4-local.md campaign/reviews/lead-3-local-lift-integration.json paper/sections/04-currents.tex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Radial.lean

| Path | sha256 |
| --- | --- |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalLiftConvergence.lean | 88d61180a577d5ae863e5ff57e1eb2d8e5497952c736f4bb8613ae5bfe4c7b5b |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LocalLiftConvergence.lean | 08d4a130487dc4fd5c99a6c7697f40c3646abf5e8a614c6790e02c51c980ad8e |
| blueprint/nodes/GE-S4-local.md | f66bbbcd65b906d75429fe2bb8bbf89ec262b792202831e1a1c575576495963d |
| campaign/reviews/lead-3-local-lift-integration.json | 50fd0e10dc549a6d6ffdbb12f745a6fefc5f140342d9fb3bd97ff8c3d8386bae |
| paper/sections/04-currents.tex | d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean | f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3 |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/Radial.lean | 86af4798ed25cf3fa27401be9832ab880bb6d5e62679dfec93b770d56fca8f8f |

The manifest sha256 equals the value in the Task. The manifest's file receipts for the frozen module, the provider, the node and `paper/sections/04-currents.tex` equal the values in this table.

## Commands executed

- `lake build GrassmannianYangyang.Frozen.Paper.LocalLiftConvergence` in formalization_Yangyang: exit 0, "Build completed successfully (10474 jobs)". Log: formalization_Yangyang/.lake/logs/lead-3-local-lift-acceptance/build.log.
- `lake env lean` on a scratch file that holds only `#print axioms GrassmannianYangyang.localLiftConvergence`: exit 0, output `[propext, Classical.choice, Quot.sound]`. No `sorryAx` and no project axiom. Log: formalization_Yangyang/.lake/logs/lead-3-local-lift-acceptance/axioms.log.
- `check_blueprint.py --root ../blueprint --lean GE-S4-local` from formalization_Yangyang: exit 0, `OK   GE-S4-local: proved`. Its only other output was unrelated WARN lines about constitutional launches. Log: formalization_Yangyang/.lake/logs/lead-3-local-lift-acceptance/lean.log.
- `git log` of the node, frozen and provider files, and `git diff` of the frozen module and the node from the freeze commit to the candidate.

## Conditional on external stubs

None. The manifest's `conditional_on` is `{}`, `--lean` reports `proved` unconditionally, and the axiom list contains no `sorryAx`.

## Findings

### 1. Chronology and the linking diff: PASS

- The freeze is c0968d40b8a927db2599fd640860e5e0ac62170d. The expansion verdict is e877d1d08 (ctx_2e8edb3cee52, PASS). The provider was first committed at 637a9db4b47fdbf8a8d1cf303989f825628f01b3 (the Antigravity proof worker ctx_a5d51c53cd4e), after both. No provider or helper Lean predates the freeze.
- `git diff 637a9db4b 5aaa4b388` on the provider is empty, so Lead 3 integrated the proof unchanged, as stated.
- From the freeze to the candidate, the frozen module changes in only two ways: the line `import GrassmannianYangyang.Provider.Paper.LocalLiftConvergence` is added, and `by sorry` becomes `Provider.localLiftConvergence g gSeq`. The binders, hypotheses and the three conclusions are byte-identical, and the fingerprint is still n1:00000000262d7183.
- After the freeze the node changed in these ways: status, provider and layer metadata; `proof_inputs: [GE-D1-base]`; the expanded proof steps; and the expansion log line. The Statement and Conventions sections are unchanged.

### 2. Source fidelity: PASS

The source is paper/sections/04-currents.tex:202-204, in the proof of lem:current-continuity:

> Joint continuity and the common compact support give uniform convergence of the integrands under radial identification. The lifted measures converge on compactly supported tests by a partition of unity in finitely many covering charts.

The frozen statement packages exactly what that sentence needs:

- **Hypotheses.** `(μ j).map (radial (gSeq j) g) → ν` in the `FiniteMeasure` topology, which is weak convergence against bounded continuous functions, i.e. "converge weakly after radial identification". Each lift j and the limit lift satisfy the local-lift relation `(endpointCurrent _ p hp).1`. That relation (frozen body in EndpointCurrent.lean) requires a.e. incidence `p y.1 = baseProjection y.2` and, on every open `W` where `p` is injective, the sheet identity `(μ.restrict (W ×ˢ univ)).map Prod.snd = ν.restrict (baseProjection ⁻¹' (p '' W))`.
- **Conclusions.**
  - (i) Convergence of the radially transported lifts on fixed continuous compactly supported tests.
  - (ii) A uniform finite mass bound on each compact set.
  - (iii) Convergence for continuous tests `fSeq j → f` uniformly on a common compact `K` that contains all the supports. This is the "uniformly converging integrands" use in the source.
- The flow and reversal invariance and the absence of conjugate points in lem:current-continuity are not hypotheses here. The step holds without them, so leaving them out only generalizes it. The same holds for the arbitrary finite-dimensional model space `B` in place of a surface. The Conventions paragraph on surfaces is shared package boilerplate and adds nothing the Lean needs.
- The node statement in prose ("A finite covering-chart partition ... reduces convergence of local lifts on compact tests to weak convergence downstairs. Uniform bounds there permit uniformly converging integrands. ... the full local lifts converge on every compactly supported continuous test upstairs") matches the three Lean conclusions.

### 3. Properties attributed to frozen inputs: PASS

- **"The radial homeomorphism preserves the base point"** (Step 1). `radial g r` is the abbrev `g.radial r` (Frozen/Geometry/Radial.lean). The provider uses `k.radial_base g`, which is `theorem radial_base (z : g.Sphere) : h.base (g.radial h z) = g.base z := rfl` at formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean:102. The property holds by definitional unfolding.
- **`baseProjection`** is the abbrev `g.base : C(UnitSphere g, M)`. Only its continuity is used.
- **The lifted relation.** The provider uses exactly its two conjuncts, as stated in the frozen body. `hlift.1` is incidence and `hlift.2 W hW hinj` is the sheet identity.

### 4. Radial transport of the sheet identities (Step 1, `localLiftTransport`): PASS

The map φ = (id, radial) satisfies φ⁻¹(W ×ˢ univ) = W ×ˢ univ, and Prod.snd ∘ φ = radial ∘ Prod.snd. The proof does the following:

- It restricts before mapping (`Measure.restrict_map`), maps the frozen identity forward by `radial`, and pulls the footpoint set back through `radial`, which preserves the footpoint (`radial_base`).
- This gives the reference-sphere sheet identity for `νk.map radial`.
- Incidence transfers through `ae_map_iff` on the closed (hence measurable) incidence set.

This is the correct argument, and the openness of `p '' W` (from the covering map being an open map) supplies the measurability it needs.

### 5. Finite sheet cutoff decomposition and extension by zero (Step 2): PASS

- **Sheet cover.** `exists_finite_sheet_cover` uses the local homeomorphism property of a covering map and a finite subcover of the compact disk projection of `tsupport f`. Injectivity of `p` on each chart source comes from `EqOn p e e.source` and `e.injOn`.
- **Cutoffs.** `exists_continuous_sum_one_of_isOpen_isCompact` gives χ_i with `tsupport χ_i ⊆ source_i` and Σχ_i = 1 on the projected support. The disk is locally compact as an open subset of ℂ.
- **Pieces.** Each piece χ_i(z.1)·f(z) is continuous, compactly supported, and has tsupport inside `source_i ×ˢ univ`. The pieces sum to f everywhere, since off `tsupport f` both sides are 0.
- **Extension by zero.** `sheetDescend` defines `h(e.symm(base v), v)` on `base⁻¹(e.target)` and 0 elsewhere. `continuous_sheetDescend` is correct:
  - on the open set `base⁻¹(target)` it agrees with a continuous composition;
  - off target, the point lies outside the compact (hence closed, `M` T2) set C = e(proj tsupport h) ⊆ target, and on the open complement `base⁻¹(Cᶜ)` the function is identically 0 (for `w` with base in target but not in C, `(e.symm(base w), w) ∉ tsupport h`).
- **Integral identity.** `integrable_and_integral_sheetDescend` rests on the a.e. equality `h = sheetDescend ∘ snd` on the restricted measure, which follows from incidence and `e.left_inv`. Integrability and the integral identity then come from the sheet identity through `integral_map`, and the set integrals agree with the full integrals because the supports lie inside the sheets.
- **Limit.** Weak convergence applies to the bounded continuous function `mkOfCompact (sheetDescend …)` on the compact reference sphere. Summing over the finitely many pieces gives conclusion (i).

### 6. Uniform compact mass bound (Step 3): PASS

- On each chart source, the sheet identity gives μ(source ×ˢ univ) = ν(base⁻¹(p '' source)) ≤ mass ν.
- Finite subadditivity then gives μ K ≤ n · mass for any K whose disk projection is covered by the n sheets.
- Total masses converge (`FiniteMeasure.continuous_mass`), so they are eventually bounded. M' = max(eventual bound, ν.mass, the finitely many earlier masses) bounds all of them and the limit.
- The bound n·M' is an `NNReal`, as the statement requires, and it covers the limit lift too.

### 7. Uniformly varying tests on a common compact support (Step 4): PASS

- For each j, the bound gives `IsFiniteMeasureOnCompacts (transport j)`, so continuous functions are integrable on compact K.
- Since both tsupports lie in K, the set integrals over K equal the full integrals.
- ‖∫_K (fSeq j − f)‖ ≤ δ · μ_j(K) ≤ δ · bound < ε, with δ = ε/(bound+1), for j past the uniform-convergence index.
- Adding the fixed-test limit from (i) gives (iii). The required `HasCompactSupport f` follows from `tsupport f ⊆ K` with K compact.

### 8. API and clarity: PASS, with one non-blocking remark

- The provider is cleanly factored into transport, sheet cover, descent, mass bound and two convergence lemmas that mirror Steps 1–4. All helpers are `private`, and the public theorem is exactly the frozen type.
- **Remark (no action required):** `localLift_tendsto_uniform` is stated for an arbitrary T2 Borel space and is a generally useful lemma. It could later be made public if GE-L4.1 needs it separately.
- The node's Lean correspondence section describes the provider accurately.

### 9. Committed receipts: PASS

- The manifest sha256 matches the Task value.
- The manifest's module, node and source receipts match my receipt-hashes output on the candidate.
- The manifest records 15 PASS and 2 SKIP (integration-baseline: no separately pinned library; consumer-uses: no definition or declared consumer use), with verdict PASS and `conditional_on` `{}`.
- I did not recompute the root, pin, config or evidence-file hashes in the manifest.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S4-local | PASS |

## Not checked

- No full build and no global axiom audit (remote_verify.py). The axiom check covers only `GrassmannianYangyang.localLiftConvergence`.
- I did not recompute the manifest's root, pin, config and evidence-file hashes. I did not re-run the integration script's quality, joint-import or importers checks; for these I rely on the manifest.
- I did not re-judge the statement or the expansion reviews of other currents nodes, nor GE-L4.1's use of this result.
- The import-closure note in the manifest says the frozen and provider modules are not yet reached from the root `GrassmannianYangyang`. That is outside the scope of this acceptance review and is left to the full build.
