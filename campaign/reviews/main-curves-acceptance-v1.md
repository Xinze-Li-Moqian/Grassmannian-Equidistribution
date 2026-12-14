# Acceptance review: GE-S1-curves (package main), v1

- Reviewer: Dispatch `ctx_b771b35d95b4`, Task `task_d007e8352a61`, Orca session `orca_session_id:d7190a66-696e-411c-81ce-0284b80ae1dd`; claude / claude-opus-5-5 / medium; role reviewer, stage acceptance. I authored nothing in package main.
- Date: 2026-12-14
- Candidate: `06c49e6f6b4cdabf83450dee7934c0216dea54bb` (Record GE-S1-curves scoped integration evidence). Main checkout HEAD at review time: `b5833bd6ed3aeae89272b0dbf14c2326007a0afe`. `git diff --stat 06c49e6f6b HEAD` shows no change to the node, the frozen and provider modules, the six frozen geometry inputs or the GE-D1-* input nodes; none of these paths is modified in the working tree.

## Hashes

Computed by `campaign_ops.py receipt-hashes --commit 06c49e6f6b4cdabf83450dee7934c0216dea54bb ...`:

```
sha256 43bf5bc25d9c95d5a76711ab26f5dc3af2a989e3b2050a63c21f115dd3f30893  blueprint/nodes/GE-S1-curves.md
sha256 8bf4d9f39f1dc8a8f2f35c32be62b8729e5941f24214af9286c3b02333baff11  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClosedGeodesicOrbits.lean
sha256 01937f52fe8ad634ff6fa956a663dfffb62f6d3cc751392c6e5999e2ba4a247e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean
sha256 e134bf34440f228a55335b3c03c0b1512fdd930e4fee22070663437c2356c500  campaign/evidence/main-curves-integration.json
sha256 f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex
```

## Mechanical checks (rerun, receipts)

- `check_blueprint.py --root ../blueprint --lean GE-S1-curves` (from `formalization_Yangyang`): exit 0, `OK   GE-S1-curves: proved` (log `formalization_Yangyang/.lake/logs/acc-curves-lean.log`). Not conditional on any external stub (integration manifest `conditional_on: {}`).
- `check_blueprint.py --root ../blueprint --check-names ../campaign/evidence/main-curves-integration.json ../blueprint/nodes/GE-S1-curves.md ../campaign/reviews/main-curves-statement-v2.md`: exit 0, `OK check-names: 3 file(s), 23 distinct name(s), 23 found in sources, 0 by Lean probe, 0 unresolved` (log `.lake/logs/acc-curves-names.log`). Note: run from the repository root, the same command fails to resolve every name because it cannot find the Lake project; the project notes in formalization.json say to run check_blueprint from `formalization_Yangyang`, and from there it passes.
- Axioms, `lake env lean` on a scratch file importing `GrassmannianYangyang.Frozen.Paper.ClosedGeodesicOrbits` (exit 0, log `.lake/logs/acc-curves-axioms.log`):
  - `'GrassmannianYangyang.closedGeodesicOrbits' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.closedGeodesicOrbits' depends on axioms: [propext, Classical.choice, Quot.sound]`
- Reuse rule: the import closure of the frozen module, checked in Lean through `env.header.moduleNames`, contains no module with `Section02` in its name (`Section02 modules in closure: 0 []`, log `.lake/logs/acc-curves-imports.log`). The provider imports only the six frozen geometry modules; its one textual `Section02` mention is in the module docstring.
- `campaign_ops.py check-receipt campaign/evidence/main-curves-integration.json`: `14 hash claims, 0 mismatches, 14 unchecked`. The file hashes in the manifest that I recomputed above (node, frozen, provider, 02-preliminaries, paper intro) agree with it.
- Chronology: freeze commit `7a3fedc8d` is an ancestor of provider commit `2f1e66846` (provider added after the freeze); the link commit is `15cc72bb7`. `git diff 7a3fedc8d HEAD` of the frozen module shows only the provider import and the replacement of `by sorry` by `Provider.closedGeodesicOrbits g`; the node's Statement and Conventions are unchanged since the freeze (only status, provider fields, Proof and Lean correspondence changed).

## Source fidelity

Source: overleaf/sections/01-introduction.tex:25-43 (thm:main: nonconstant closed geodesics parametrized by g-arclength, ℓ_g counting each traversal, integrals ∫_0^{ℓ_g(γ_j)} H(γ_j(s), [γ̇_j(s)]) ds), overleaf/sections/02-preliminaries.tex:64-69 (γ_{x,v}(t) = π(φ_t(x,v)), γ(0)=x, γ̇(0)=v), paper/sections/01-introduction.tex:47-49 (repetitions allowed, each traversal contributes its full length).

1. Forward direction. For every `γ : MarkedOrbit g` (TauCeti `Flow.PeriodicTrajectory` of `geodesicFlow g`: point, period > 0, return, nonstationary), `c t = baseProjection g (geodesicFlow g t γ.point)` satisfies `IsClosedGeodesic g c γ.period` (positive period, `Function.Periodic`, geodesic on all of ℝ, unit speed), the velocity lift `(φ_t z).val = (c t, ċ t)` for all t, length `∫_0^T ‖ċ‖ = T`, and for every `f : C(M, ℝ)` the arclength integral of `f ∘ c` equals the time integral of `f ∘ π ∘ φ_t z` over [0, T]. This matches the node statement and the source's γ_{x,v} = π∘φ_t. Periodicity in ℝ is the faithful encoding of "descends to ℝ/Tℤ". T is the marked period, not necessarily minimal, which matches "counting each traversal".
2. Converse. For every c, T with `IsClosedGeodesic g c T` there is a marked orbit with period exactly T, the same velocity lift, and the test-function identity. The node statement asks for "a marked orbit with that period"; the velocity lift ties the orbit to c. The length identity is not restated in the converse, but it follows at once from the unit-speed clause of the hypothesis, so nothing is lost.
3. Base tests: the node says "continuous base test"; Lean quantifies over `C(M, ℝ)`. Matching. The Grassmannian test H of thm:main is not part of this node (it belongs to consumers GE-S1-generic / GE-T1.1); that is a decomposition choice, not a fidelity gap.

Verdict on fidelity: the frozen statement says what the node and the source say. The statement reviews (fail at main-pair-statement-v1, pass at main-curves-statement-v2) precede the freeze.

## Properties attributed to frozen definitions

- `MarkedOrbit` = `(geodesicFlow g).PeriodicTrajectory`; TauCeti fields `point, period, period_pos, apply_period, exists_apply_ne` (`TauCeti/Dynamics/Flow/ClosedOrbit.lean:320-327`). The proof uses `period_pos` and `apply_period`, and builds `exists_apply_ne` from `SmoothMetric.exists_flow_ne`, which is a proved theorem in `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:113` (not a Section02 module).
- `IsClosedGeodesic` unfolds to the four conjuncts destructured in Step 2 and built in Step 1; this matches its body in `Frozen/Geometry/ClosedGeodesic.lean`.
- `geodesicFlow g = g.flow = UnitTangent.flow`, `baseProjection g = g.base = UnitTangent.footpoint`, `UnitSphere g = g.Sphere = UnitTangent`; unit speed from subtype membership is what Step 1 uses, and that follows from the bodies.

## Proof correspondence

- Step 1 ↔ `flow_eq_velocity_lift` + `orbit_to_closedGeodesic`: projection equals `maximalGeodesic` via `UnitTangent.velocity_lift`; unit speed from the sphere membership rewritten by the lift; periodicity from `Flow.map_add` and `apply_period`; geodesic property from `UnitTangent.geodesic`. Matches.
- Step 2 ↔ `closedGeodesic_to_orbit`: z = (c 0, ċ 0); uniqueness via `IsGeodesicCurveOnFrom.eq_maximalGeodesic_of_univ`; return by the translation chain rule `curveVelocity_comp_add_right` and `funext hper`, then `Subtype.ext`; nonstationarity from `exists_flow_ne`. Matches the blueprint argument; the blueprint's informal justification of nonstationarity (unit speed) is realized by a library lemma, which is fine.
- Step 3 ↔ `hlen`, `hint`, `hpt`: pointwise rewrite of speed to 1 and `intervalIntegral.integral_const`. Matches.

The route is direct and sensible; no detour through the strict library's Section02 closed-geodesic lemmas (the Outline names them only as models).

## Findings

No blocking findings.

Nits (non-blocking, no action required for acceptance):
- N1. `Provider.closedGeodesicOrbits` keeps `have _ := hdim; have _ := h2; let _ := hm; have _ := hb; have _ := hc` to consume instance binders that the private lemmas `omit`. It works and the linter passes; a reader may find it odd. A comment, or stating the public theorem with the same `omit`s if the frozen signature allowed, would be clearer. The frozen signature includes these instances, so the shims are a consequence of the frozen interface, not an error.
- N2. The `Lean correspondence` section and Outline cite names (`trajectory_isClosedGeodesic`, etc.) that are not used by the provider; check-names resolves them, and the Outline presents them as models only. Fine as is.
- N3 (process). `check_blueprint.py --check-names` and `--lean` only resolve names when run from `formalization_Yangyang` with `--root ../blueprint`; run from the repository root they report every name unresolved / module files not found. The documented invocation passes.

## Verdict

- GE-S1-curves: **PASS** (unconditional; not conditional on any external stub).

## Not checked

- No full build or remote axiom audit (`remote_verify.py`); only single-module elaboration of the scratch axiom/import probes against existing build outputs.
- Did not independently rerun the quality linters, joint-import or holes scans of the integration manifest; relied on its PASS for those mechanical checks.
- Did not read the full TauCeti / strict-library proofs of `UnitTangent.velocity_lift`, `UnitTangent.geodesic`, `eq_maximalGeodesic_of_univ`, `curveVelocity_comp_add_right`; their statements as used type-check and the axiom set is standard.
- Did not re-derive the PDF; source fidelity was judged from the .tex sources named in the node.
