# Acceptance review: GE-S6-lift (special), v1

- Reviewer: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance; Dispatch `ctx_6deaaf14ad8e`, Task `task_b62c7519bacf`, terminal handle `structworker_e0782ab5-d814-4098-9e50-689bbda3efd0` (not a `term_…` handle, so the verdict line uses the Dispatch id).
- Independence: I authored nothing in package special. Recorded authors: codex (statement, frozen module, expansion) and antigravity (Lead 2, provider).
- Date: 2026-12-14
- Reviewed commit: `19c974468a5f4fab143711a585e77b0bf70d65df`

## Hashes

Pasted from `campaign_ops.py receipt-hashes --commit 19c974468a5f4fab143711a585e77b0bf70d65df ...`:

```
commit 19c974468a5f4fab143711a585e77b0bf70d65df
sha256 cc030947eacfe76676baac92e5350445844a34b48ac339b21286f7977e1b5c20  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicFibreLift.lean
sha256 d792ff6d66538889259ed0930932f84538353de7ef4f13a64fdbfdbacbf48345  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PeriodicFibreLift.lean
sha256 863e48bcb272fca3269f1e8945e0418d945fbff9d5dde31be9845b38c19aa543  blueprint/nodes/GE-S6-lift.md
sha256 0e5ca2b5d84b559e6e4a5a734b15a2c1797b0d7bbebb6790e2a8ea8be775b211  campaign/reviews/lead2-s6-lift-integration-v1.json
```

All four match the Task's hashes.

## Mechanical evidence I relied on and did not repeat

Integration manifest `campaign/reviews/lead2-s6-lift-integration-v1.json` (schema `campaign-integration-manifest/v2`, manifest commit `30a6b233f903…`, verdict PASS, `conditional_on: {}`). All checks pass or skip: lean, fingerprints, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes, config-pins. The only change from `30a6b233…` to `19c97446…` is the manifest itself plus unrelated campaign/blueprint files (`git diff --stat`). The Lean files and the node are the same. I did not rerun `check_blueprint.py --lean` or a build.

## History (provider vs freeze)

`git log` over the node and the two Lean files at the candidate commit:

- `e3587720b` 10:08 prepares the frozen statement (sorry stub)
- `83cff2ab5` 10:26 freezes the node (fingerprint `n1:00000000c5d5f310`)
- `f0921b359` 10:39 first adds the provider
- `e4c621a76` 10:40 links the frozen module: it adds `import …Provider…` and replaces `by sorry` with `Provider.periodicFibreLift g p hp hs ψ q`, and changes nothing in the statement (diff inspected)

The provider was added after the freeze. PASS.

## Source fidelity

Source: `paper/sections/06-conclusion.tex:62-71`. Nontrivial fibres are injective projections of transverse intervals, and a deck map identifying two of the vectors would have zero longitudinal shift and a fixed point. If a quotient point has period T>0, the time-T map preserves its fibre and has a fixed point there. Hence no stationary points, since a stationary point would give arbitrarily short positive periods upstairs.

Frozen statement: `periodicFibreLift` assumes a quotient `q : C(S,X)` that is surjective, semiconjugates `Φ` to `ψ` and has fibres equal to the synchronous-Busemann classes. It also assumes that every fibre is a subsingleton or homeomorphic to `Icc 0 1`. It concludes (1) `∀ y, ∀ T > 0, ψ T y = y → ∃ z, q z = y ∧ Φ T z = z` and (2) `∀ y, ¬∀ t, ψ t y = y`.

- F1 (fidelity, pass). Conclusions (1) and (2) are exactly the second paragraph of the node and lines 67-71 of the source: the fixed point is at the same time T, and no stationary points.
- F2 (decomposition, observation, not blocking). The node's first paragraph (deck map with zero shift and a fixed point, so the interval projects injectively) is not proved here. The fibre dichotomy enters as a hypothesis and is exported verbatim by `GE-S6-quotient`. Frozen `StripQuotient.lean` line 61 at the candidate has the identical conjunct `(∀ y : X, (q ⁻¹' {y}).Subsingleton ∨ Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc (0:ℝ) 1))))`, so the injectivity/deck argument belongs to that node. The proof outline says so ("The interval description is supplied for the given quotient"). The decomposition is sensible. Wording the Statement's first paragraph as context rather than as a claim of this node would be clearer, but the frozen statement and the source match.
- F3 (hypotheses). The binders and the quotient characterization are identical to `stripQuotient`, as the statement review already checked, so the consumers `GE-S6-nofocal` and `GE-S6-spec` can instantiate them. The hypothesis `q v = q w ↔ related v w`, together with `p`, `hp` and `hs`, is not used in the proof. That is fine: it keeps the interface uniform and does not weaken the statement.

## Proof route (provider)

- Step 1 (`exists_fixed_lift_of_fibre`). `Φ T` maps the fibre over y into itself: `q (Φ T z) = ψ T (q z) = ψ T y = y`. The restriction is continuous.
  - Subsingleton case: surjectivity gives `z₀` in the fibre, and `Φ T z₀` is in the fibre too, so they are equal.
  - Interval case: conjugate by the homeomorphism `e` to a self-map of `Icc 0 1`. The fixed point comes from `intermediate_value_Icc'` applied to `t ↦ h(projIcc t) − t`, which is ≥ 0 at 0 and ≤ 0 at 1. Pull back through `e.symm` and use `e.injective`.

  This is correct. It is the "interval fixed point theorem" of the source, and it does not use T>0.
- Step 2. `existsUniformPeriodLowerBound g` (GE-S6-lower, frozen: `∃ b, 0 < b ∧ ∀ γ : MarkedOrbit g, b ≤ γ.period`, for any compact smooth metric) is used in exactly this case. A stationary y returns at b/2. Step 1 gives z with `Φ (b/2) z = z`. Then `⟨z, b/2, half_pos, hz, g.exists_flow_ne z⟩ : MarkedOrbit g`, which is `(geodesicFlow g).PeriodicTrajectory` by the frozen `MarkedOrbit` abbrev. The same constructor pattern appears in several other accepted providers. This gives b ≤ b/2, a contradiction. It is correct and matches "arbitrarily short positive periods upstairs".
- Frozen inputs cited: GE-S6-lower (the exact statement used), GE-D1-orbit (field layout of `PeriodicTrajectory`) and `SmoothMetric.exists_flow_ne` (library). No property is attributed to a frozen definition beyond its Lean body.

## API and quality

Two short private helpers have docstrings and a module docstring. `omit` keeps the helper's instance assumptions minimal. Nothing is exported beyond the target. No issues.

## Verdict

| Node | Declaration | Verdict |
| --- | --- | --- |
| GE-S6-lift | `GrassmannianYangyang.periodicFibreLift` | **PASS** (unconditional; manifest `conditional_on` empty, holes check PASS) |

Findings: none blocking. F2 is an optional wording observation.

## Names

`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead2-s6-lift-acceptance-v1.md` (run in `formalization_Yangyang/`): `OK check-names: 1 file(s), 10 distinct name(s), 10 found in sources, 0 by Lean probe, 0 unresolved`.

## Not checked

- I did not rebuild or rerun `check_blueprint.py --lean` or the axiom check. I relied on the integration manifest above.
- I did not re-read the GR paper. The fibre dichotomy is the responsibility of GE-S6-quotient.
- I did not check whether the hypotheses are jointly satisfiable for a given g. They match the frozen `stripQuotient` output, which is reviewed there.
