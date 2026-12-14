# lead-3-orbit-continuation-acceptance: independent acceptance review of GE-S5-continue v1

- Reviewer: Dispatch `ctx_c346701b6fa3`, Task `task_3ca0857ad2e1`, terminal `structworker_eb560945-4175-4e2a-9797-396ff047d21f` (Orca session `a4aa1f66-0f47-4d34-a880-8d659d2c8e45`). Agent claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the selection package, in GE-L5.2 or in the reused Lead 2 provider and helper. I made no proof contribution and wrote no proof scratch.
- Scope: acceptance of GE-S5-continue (`GrassmannianYangyang.orbitContinuation`), interface version 1.
- Candidate: `94d803c6981ab8ca516840e37016e0875a1366b0` (Publish GE-S5-continue scoped integration manifest). Its only change is the manifest. The manifest itself was generated at `a38051123180b4a3c1c8da253ab51a736555ccbd`. Main checkout HEAD at review time: `021a2b4e01e1d72627c71dc740fdec8929537032`.
- Date: 2026-12-14

## Hashes

### Committed receipts at the candidate

Computed by `campaign_ops.py receipt-hashes --commit 94d803c6981ab8ca516840e37016e0875a1366b0 campaign/reviews/lead-3-orbit-continuation-integration.json blueprint/nodes/GE-S5-continue.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitContinuation.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitContinuation.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitContinuation/RadialSpray.lean paper/sections/05-selection.tex formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean blueprint/nodes/GE-L5.2.md`:

```
sha256 c12486f39ecb5e950db320e1a5f37d533bee02dc604692fee7061d047d9e2ab3  campaign/reviews/lead-3-orbit-continuation-integration.json
sha256 a3059ed41d272b00a0d967466d953f6fd79ab864f2192199223ac91e8d651ce1  blueprint/nodes/GE-S5-continue.md
sha256 3bec81232ab56bd2296e24af940184a9bca5105aa7f43579d24f8fbe2f244ed6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitContinuation.lean
sha256 12ab85b5acf991facb689481d47bcf52f65ee28a905dc81b5e4cad745f52e7e8  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitContinuation.lean
sha256 6cf365a098501f0dac5236d22f963511eab35be5a0800e6e34046897a3f18790  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitContinuation/RadialSpray.lean
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean
sha256 5ba4cbde6243cff55c7c5d95243e95df81a14b6e9fc3915984dfb4a366d2d4b9  blueprint/nodes/GE-L5.2.md
```

- The manifest hash equals the Task's `c12486f39ecb5e950db320e1a5f37d533bee02dc604692fee7061d047d9e2ab3`.
- The node hash starts `a3059ed41d272b00`, as the brief gives.
- The manifest's `file-hashes` check records the same sha256 for the frozen module, the provider, the RadialSpray helper, the node and `paper/sections/05-selection.tex`.

### Working tree

- `git diff --stat 94d803c69 HEAD` on the node, the frozen module, the provider and the helper is empty.
- `git status --short` on those paths and on `paper/sections/05-selection.tex` printed nothing (exit 0).
- So the working-tree bytes of the reviewed files equal the committed bytes above.
- The working tree has 237 unrelated uncommitted paths (GE-S3-*, campaign state, other providers). I did not touch them.
- My own writes are working-tree only and uncommitted: this report and one appended Review log line in `blueprint/nodes/GE-S5-continue.md`.

## Mechanical receipts I ran

- `lake build GrassmannianYangyang.Frozen.Paper.OrbitContinuation` (from `formalization_Yangyang/`, normal Lake, one Lean process, single module):
  - Exit 0, `Build completed successfully (13710 jobs)`.
  - The only warning is `GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean:27:8: declaration uses 'sorry'`.
  - Log: `formalization_Yangyang/.lake/logs/acceptance-GE-S5-continue-ctx_c346701b6fa3.log` (sha256 10b080a0fa03509b79b67346c9ea8675f2a7f856715c0ec32336d0b3a55d06c1, from `shasum -a 256`).
- `#print axioms GrassmannianYangyang.orbitContinuation` through `lake env lean` on a scratch file in `$TMPDIR` (not in the repository) printed `[propext, sorryAx, Classical.choice, Quot.sound]`.
  - The manifest's `lean` check (deep mode) traces the `sorryAx` to the stub. It reports `GE-S5-continue formalized, conditional on external stub(s) GE-X-symplecticReturn`.
  - `holes` reports no sorry, admit or axiom in the package's modules. `grep` for `sorry|admit|axiom` in the provider and the helper finds nothing.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-continue.md ../campaign/reviews/lead-3-orbit-continuation-integration.json` (from `formalization_Yangyang/`) printed:
  `OK check-names: 2 file(s), 42 distinct name(s), 42 found in sources, 0 by Lean probe, 0 unresolved`
- On this report: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-3-orbit-continuation-acceptance.md` printed `OK check-names: 1 file(s), 58 distinct name(s), 58 found in sources, 0 by Lean probe, 0 unresolved`. An earlier draft named a provider-local `let` binding and failed with 1 unresolved; I reworded that line.
- I reused the rest of the manifest (verdict PASS) rather than repeating it. It covers node gates, fingerprints (recorded = live `n1:0000000083751f06`), freeze-to-current, review chronology, import closure, provider chronology, joint import, quality, config pins and source provenance.

## Conditional on external stubs

- GE-S5-continue is accepted only as **conditional on GE-X-symplecticReturn**. It is never complete.
- The stub reaches the target through GE-L5.2 (`uniqueNondegenerate`, accepted, itself conditional on the same stub). The provider uses it once: `((GrassmannianYangyang.uniqueNondegenerate g hg).2 a).1` gives `g.NondegenerateReturn a.point a.period`.
- GE-X-symplecticReturn is `external: true` with the frozen body `by sorry` (`externalSymplecticReturn`). The build log shows the only `sorry` warning in that module. Its cited statement (Contreras, Annals 172 (2010), §2 pp. 766–767) passed independent statement review v3 (`ctx_3541524a39d7`, `campaign/reviews/dynamics-symplectic-return-statement-v3.md`). I read the frozen Lean statement. It states the cited construction: the section on ker λ_θ, the local return diffeomorphism with differentiable hitting time, preservation of dλ, and the Jacobi-field identity. I did not re-review it against the PDF.

## History and chronology (proof README, "Review and parent closure")

`git log` of the node, frozen module, provider and helper:

- `82c56502e`: frozen statement candidate added.
- `909da0cda` / `2dee126af`: statement review v1 PASS (`ctx_034e80d71319`), then the freeze.
- `34fe0af3e`…`a504003b9`: expansion v3 FAIL, revision, expansion v5 PASS (`ctx_7bce2a557c92`).
- `5f2fcc1fd` "Lead 2: add GE-S5-continue provider": the provider and the RadialSpray helper are both first added here (`--diff-filter=A`). This is after the freeze `2dee126af`, so they do not predate it.
- `97a5b98f9`: link to the provider, add GE-D1-reverse.
- `52d214d6a`: formalized.
- Since the freeze, the frozen module changed only by `import GrassmannianYangyang.Provider.Paper.OrbitContinuation` and by replacing `by sorry` with `Provider.orbitContinuation g hg δ hd a ha`. The statement text is unchanged.
- Since the expansion PASS, the node changed only in frontmatter (status, proof inputs, provider fields) and in Lean correspondence. Its Statement, Conventions and Proof are unchanged.

## Source fidelity (paper/sections/05-selection.tex:97-104)

The source says: "Since the linearized return has no eigenvalue one, the implicit function theorem on a transverse section continues the marked geodesic, using the return near the prescribed period even for a power. The orbit and period depend continuously on the metric and smoothly in smooth finite-dimensional families. The class is locally constant, so uniqueness identifies the local branches up to parametrization."

| Source element | Lean (`orbitContinuation`) | Verdict |
| --- | --- | --- |
| h ∈ 𝒪, the smooth interior | `hg : g ∈ interior {k ∣ NoConjugatePoints k}`; `U` open, `g ∈ U`, `U ⊆ interior …` | match |
| fixed nontrivial class, marked geodesic, powers kept | `δ ≠ 1`, `a : MarkedOrbit g`, `Represents g δ a` (full traversal, unoriented) | match |
| continuation of the marked geodesic near the prescribed period | `(e ▸ b k) = a` when `k.val = g`, so `T(g) = a.period` exactly; continuity of the period | match |
| transverse section / return | explicit hit `geodesicFlow k.val (b k).period (b k).point = (b k).point`; continuous section point `radial k.val g (b k).point` in the fixed sphere | match, in a stronger form |
| continuity in the metric | `Continuous` on `U` with the `SmoothMetric` (C^∞ chart) topology | match |
| smoothly in smooth finite-dimensional families | jointly C^∞ families `h : ℝ^d → U` give `ContDiff ℝ ∞` period and `ContMDiff` point in `TM` | match |
| class locally constant | `∀ k : U, Represents k.val δ (b k)` | match |
| uniqueness identifies branches | not in the conclusion; one branch is exposed. The proof-side local uniqueness is used in the smooth-family step | fine |

I agree with statement review v1. Its finding C-1 (the unused χ(M)<0 hypothesis is dropped, which is vacuous by GE-S6-empty) is recorded in the node's Open issues as `[note]`.

## Mathematical route and API (the actual Lean proof)

1. **Fixed-sphere radial conjugation (helper `RadialSpray.lean`).**
   - `unitSphereChartedSpace` and `unitSphere_isManifold` give `UnitSphere g` its smooth regular-level 3-manifold structure from TauCeti's sphere bundle. `unitSphere_isSmoothEmbedding_val` gives the smooth embedding into `TM`.
   - `radialSpray g p₀ k` is the push-forward of `k`'s geodesic spray, at the `k`-normalized point, by the smooth retraction `retractToSphere g` onto `UnitSphere g`.
   - `flowOf_radialSpray` proves its flow is `radial k g ∘ geodesicFlow k t ∘ radial g k`. It does this by checking the integral-curve property and using uniqueness on the compact sphere. This is the fixed-sphere conjugation the node's ψ_k describes.
   - `contMDiff_radialSpray_family` gives joint C^n dependence on a C^{m₀} family of metrics.
2. **Return-derivative bridge (`exists_transverse_nondegenerate_section`, `returnDerivative_no_eig_one`).**
   - `straightening_flowCoordinates` builds an explicit `FlowCoordinates (geodesicFlow g) a.point (ℝ × ℝ)` from `TauCeti.exists_partialDiffeomorph_mfderiv_eq_const`. The provider then proves `Regular` (through `retractToSphere`) and `DifferentiableAt (e.poincare a.period) 0`, so `g.ReturnChart a.period e`.
   - Suppose `TauCeti.returnDerivative` for the clock `e.clock` had eigenvalue 1:
     - `range_returnDerivative_le_ker` puts the eigenvector in `ker dφ`, and `straightening_slice_surj` lifts it through `mfderiv e.slice 0`.
     - `flowTransition_eq_slice_poincare` and the chain rule turn it into a fixed vector of `fderiv (e.poincare a.period) 0`. `mfderiv_slice_injective` is used here.
     - `Planar.multiplier_ofReal` with `hasMultiplier_iff` then contradicts `NondegenerateReturn`.
   - This is a correct and chart-explicit replacement for the paper's implicit "linearized return has no eigenvalue one".
3. **Continuity in the metric topology (`continuation_on_banach_cone`).**
   - The metrics are mapped into the open positive-definite cone `Ω₂` of the Banach space of C² symmetric sections, with a finite-atlas norm (`completeSpace_finiteAtlas`).
   - `continuous_toC2_finiteAtlas` proves that the map to the C² section space (a local `let` in the provider) is continuous from `chartCInftyTopology`. It goes through `chartC2Topology_eq_finiteAtlasTopology` and `chartCInftyTopology_le_chartC2Topology`.
   - The radial spray is C¹ jointly on `Ω₂ × UnitSphere g`. `TauCeti.exists_contMDiffAt_closedOrbit_continuation (n := 1)` gives C¹ (hence continuous) `τ, c` with exact return, the same clock level and a nondegenerate return near the image of `g`.
   - `banach_open_nhds_of_continuation` pulls this back to an open `U₀ ⊆ 𝒪`. The flow identity is converted by `flowOf_radialSpray`.
   - So the proof works in C² with a parameter-continuous IFT, which is a legitimate strengthening of the paper's continuity in the smooth topology.
4. **Class preservation (`monodromy_open_subnhds`).**
   - The traversal is `k.base (k.flow (s·T k) (radial g k (y k)))`. It is jointly continuous by `Library.Measures.continuous_geodesic_from_reference`, and it closes up by the hit equation.
   - `HasMonodromy.eventually_of_continuous` with the universal-cover quotient covering map gives an open `U ⊆ U₀` on which `δ` or `δ⁻¹` monodromy persists. This is exactly `Represents`.
5. **Smoothness along finite-dimensional families (`smooth_continuation_along_family`).**
   - `continuous_smoothMetric_of_contMDiff` shows that a jointly C^∞ family is continuous into `SmoothMetric`.
   - At each `t₀`, `exists_contMDiffAt_closedOrbit_continuation (n := ⊤)` on the family spray gives C^∞ `τh, ch`. Its local-uniqueness clause (same clock level, closed orbit, near `(t₀, T, y)`) identifies them with the continuous branch near `t₀`.
   - The point in `TM` is `normalizeVectorOfMetric` of the smooth `y`, which is C^∞ by `contMDiffAt_normalizeVectorOfMetric`.
6. **Assembly (`orbitContinuation`).**
   - `b k := ⟨radial g k (y k), T k, …⟩`. `apply_period` comes from the conjugated hit, `exists_apply_ne` from `k.exists_flow_ne`, and `period_pos` from the continuation (this resolves expansion nit N2).
   - The initial match comes from `T g = a.period`, `y g = a.point` and `radial_self`.
   - `radial k g (b k).point = y k` comes from `radialMap_inverse`.

Every property attributed to a frozen definition follows from its body as used: the fields of `MarkedOrbit`, the `Represents`/`HasMonodromy` disjunction, `radial_self`/`radialMap_inverse`, and `ReturnChart`/`HasMultiplier`. The frozen input GE-L5.2 is used in the exact case `(… ).2 a).1`, nondegeneracy at `a.point, a.period`, and this needs no iterate clause because `a` already carries its marked period.

## Findings

- **F-1 (non-blocking, documentation).** The node's Proof Steps 2 and 4 describe a hand-rolled route:
  - the variational ODE with Grönwall, a Newton contraction on a closed ball (`ContractingWith.fixedPoint`), and a separate finite-dimensional C^∞ implicit function theorem;
  - the Lean proof instead uses the Banach-cone C² continuation `TauCeti.exists_contMDiffAt_closedOrbit_continuation` (n = 1 and n = ∞) and its local-uniqueness clause.
  - Both routes are mathematically valid, and the node's Lean correspondence section names the actual route accurately. Only the prose Steps now describe a proof not taken.
  - Recommendation: at the next node revision, align Steps 2 and 4 with the Lean route, or mark them as the informal argument.
- **F-2 (non-blocking, carry-over of expansion nit N1).** Step 1 still writes `a.closes`. The field is `apply_period`, and the Lean proof uses `a.apply_period`.
- **F-3 (non-blocking, quality).** The provider is 1255 lines, above the 1000-line guideline (manifest `quality` warning `file_long@1255`). A split into the bridge section and the continuation section would help readers. It does not affect correctness.
- **F-4 (non-blocking, observation).**
  - The proof input GE-D1-reverse (added at `97a5b98f9`) is not used directly by the provider. It enters only through GE-L5.2's frozen statement, whose class conjunct mentions `reversal`. The declared edge is harmless.
  - The hypothesis `_hd : δ ≠ 1` is unused in the proof, as statement review C-3 anticipated.
- **F-5 (non-blocking, observation).** The frozen module, provider and helper are not imported by the root `GrassmannianYangyang` (manifest `import-closure` note). The full build and axiom check must name them explicitly. This is the coordinator's integration matter.

No blocking finding.

## Verdict

- GE-S5-continue (`GrassmannianYangyang.orbitContinuation`, interface v1): **PASS (acceptance), conditional on external stub GE-X-symplecticReturn**. It is not complete, and it is not audited while the stub remains.

## Not checked

- I did not run a full build or `remote_verify.py`. I relied on the single-module build and the manifest's deep axiom tracing for the conditional attribution.
- I did not read the TauCeti source of `exists_contMDiffAt_closedOrbit_continuation`, `exists_partialDiffeomorph_mfderiv_eq_const`, `returnDerivative`/`range_returnDerivative_le_ker` or the finite-atlas Banach structure. I took their meaning from their names, from their use in the provider and from type checking.
  - `grep -rln sorry` over `.lake/packages/TauCeti/TauCeti` hits only unrelated algebraic-geometry and ring-theory files.
  - The axiom print shows no axiom other than `sorryAx`, which the checker traces to the stub.
- I did not read the helper lines 105–440 (chart-metric and Christoffel coordinate lemmas) line by line. They are type-checked and sorry-free.
- I did not re-review GE-X-symplecticReturn against the Contreras PDF, or GE-L5.2's proof. Both are outside this package and have their own reviews.
- I did not open `overleaf/sections/05-selection.tex:19-21` beyond confirming that it holds only the `INSERT HERE — Continuation …` placeholder before `prop:selection`.
