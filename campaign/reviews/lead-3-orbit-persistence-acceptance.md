# lead-3-orbit-persistence-acceptance: acceptance review of GE-S5-move v1

- Reviewer: Dispatch `ctx_7c8a7a6ed6c2`, Task `task_1f253c6a7e43` (Orca session `orca_session_id:24ec890d-4c41-4846-8301-b9106b0a5e30`; terminal handle `structworker_b9569ee9-7e64-4f9e-8bd9-e53886dd9f4f`), antigravity / Gemini 4 Neon (Medium) / default, role `reviewer`, stage `acceptance`. Authored nothing in package `selection`; no proof contribution, no scratch, no edits outside owned review files.
- Assigning lead: Lead 3 (`run:run_6736d41a99ff`, coordinator session `orca_session_id:8e99e1d1-67a7-4863-bf09-3a983c128420`). Independent copy address: intake `dispatch:ctx_6b3063b291d6` (paper coordinator Run `run:run_cef001381d97`).
- Date: 2026-12-14. Scope: `acceptance`.
- Candidate commit: `5620cec692db290ed7871c120104106c39b00e01` ("Lead 3: publish GE-S5-move scoped integration manifest", contained in main HEAD `49f19756d1a9131e05903c17b7700a3caf3f8c88`).
- Integration manifest: `campaign/reviews/lead-3-orbit-persistence-integration.json` (generated at commit `2a450785ec5850108938d181a6d6c2246da8e9cb`, `verdict: "PASS"`, `failed: []`, including `config-pins: PASS`).

## Per-node verdict

- **`GE-S5-move` v1 (`GrassmannianYangyang.orbitPersistence`): PASS** — accepted as **conditional on external stub `GE-X-symplecticReturn`** (proved modulo cited results frozen as `by sorry`; not complete and not audited while `GE-X-symplecticReturn` remains).

## Candidate hashes and receipts

Pasted from `campaign_ops.py receipt-hashes --commit 5620cec692db290ed7871c120104106c39b00e01 blueprint/nodes/GE-S5-move.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitPersistence.lean campaign/reviews/lead-3-orbit-persistence-integration.json`:

```text
commit 5620cec692db290ed7871c120104106c39b00e01
sha256 078a4bd593c7c655162c7df67789b074039bf237f79f2389dbd8ef7cf0cc8b91  blueprint/nodes/GE-S5-move.md
sha256 ba44c273ba917510d6d3a185f646cd76740c4ec4fe68f0c9d429713e2abe8d19  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean
sha256 94544332fd4d4a0e12563945fc6d34fbcd098a0f4ab0abfe66263dfff85a61f9  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitPersistence.lean
sha256 ca6295ee78b51f9fa7331c490bbbc7a89d4558c0e4ebc90a1cacc93355dd35a8  campaign/reviews/lead-3-orbit-persistence-integration.json
```

All four hashes match the brief and `campaign/reviews/lead-3-orbit-persistence-integration.json`.

### Executed mechanical receipts

1. **`campaign_ops.py check-receipt campaign/reviews/lead-3-orbit-persistence-integration.json`**: `check-receipt: 20 hash claims, 0 mismatches, 20 unchecked` (JSON places file keys on preceding lines; the target hashes were independently verified via `receipt-hashes` above).
2. **`check_blueprint.py --root ../blueprint --lean GE-S5-move`** (run from `formalization_Yangyang`):
   `OK   GE-S5-move: proved, conditional on external stub(s) GE-X-symplecticReturn (proved modulo cited results frozen as 'by sorry'; not complete)` (exit 0). Live fingerprint confirmed `n1:000000007575dedd` (matching `blueprint/nodes/GE-S5-move.md` and `lead-3-orbit-persistence-integration.json`).
3. **`check_blueprint.py --root ../blueprint --review GE-S5-move`** (run from `formalization_Yangyang`): exit 0; elaborated statement matches `Frozen/Paper/OrbitPersistence.lean`, all 6 statement inputs are `audited`, and `Conditional` lists solely `GE-X-symplecticReturn`.
4. **`check_blueprint.py --root ../blueprint --check-names`** on cited review reports and manifest:
   - `campaign/reviews/constitutional-statement-B.md`: `OK` (50 resolved, 0 unresolved).
   - `campaign/reviews/selection-expansion-v1.md`: `OK` (40 resolved, 0 unresolved).
   - `campaign/reviews/lead-3-orbit-persistence-integration.json`: `OK` (0 resolved, 0 unresolved).
   - `campaign/reviews/constitutional-statement-A.md`: 17/18 resolved; `MeasureTheory.ProbabilityMeasure.instTopologicalSpace` (line 79) was flagged unresolved because it is a Mathlib auto-generated instance name not found by text grep and the Lean probe failed on an unrelated TauCeti import (`TauCeti.Analysis.Calculus.TangentCon`). Non-blocking (see finding N-2).
5. **Hole check**: `grep -En '\b(sorry|admit|axiom)\b'` on `Frozen/Paper/OrbitPersistence.lean` and `Provider/Paper/OrbitPersistence.lean` returned no matches (`NO HOLES`).

## Chronology, unchanged statement, and import hygiene

- **Freeze**: `4d31009c15c0f180bff5944ff5d0aaf2a55ebf7f` ("Freeze the 27 constitutional statements (dual review PASS)", following dual constitutional statement reviews `ctx_848429e196ad` and `ctx_9b788ceac6d7`).
- **Expansion review**: `32816a5d5388cc5d2885d24a2cc8286330e0eb7d` (`ctx_390dd4e43afb`, `campaign/reviews/selection-expansion-v1.md`, PASS).
- **Provider first committed**: `7ba1781c9c37c4ad705333b17fe262e20f16ec23` (strictly post-freeze; verified with `git merge-base --is-ancestor`).
- **Self-import removal**: `42d47ce39665c114f75ab777a177d483400d9f5d` replaced `public import GrassmannianYangyang.Frozen.Paper.OrbitPersistence` in `Provider/Paper/OrbitPersistence.lean` with the five underlying frozen geometry imports (`ReferenceOrbit`, `MarkedOrbit`, `NoConjugatePoints`, `SmoothMetric`, `GeodesicFlow`). Verified `Provider/Paper/OrbitPersistence.lean` imports only those five geometry modules, the three frozen paper inputs (`OrbitContinuation`, `LiftedAxis`, `WeakContinuity`), and `TauCeti.Geometry.Manifold.Topology` — no import cycle and no new holes.
- **Linking and `GE-S6-empty` edge removal**: `5dce4a70db71ecbdb3d6adc7dfccf376aa125fdb` linked `Frozen/Paper/OrbitPersistence.lean` to `Provider.orbitPersistence r`, set `status: formalized`, and removed the unused `GE-S6-empty` from `proof_inputs`.
- **Unchanged statement since freeze**: `git diff 4d31009c15c0f180bff5944ff5d0aaf2a55ebf7f..5620cec692db290ed7871c120104106c39b00e01 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitPersistence.lean` changes only two things: adds `import GrassmannianYangyang.Provider.Paper.OrbitPersistence` and replaces `:= by sorry` with `:= Provider.orbitPersistence r`. All binders, instances, hypotheses, and conclusion are byte-for-byte identical.

## Finding-by-finding mathematical and source comparison

Source: `paper/sections/05-selection.tex:97-104` (continuation of a marked geodesic in a nontrivial free homotopy class near its prescribed period, including powers, with continuous orbit and period) and `paper/sections/05-selection.tex:211-214` (openness of $E_k$ in $\mathcal O$ via continuation of a witnessing orbit and weak continuity of its normalized orbital measure).

1. **Nontrivial monodromy from lifted axis and positive marked period (`nontrivial_monodromy_of_markedOrbit`, lines 141–179; `loopLength_const`, lines 52–61)**:
   - Given `g ∈ O` (`hg := interior_subset g.property : NoConjugatePoints g`) and `a : MarkedOrbit g`, the traversal `t : unitInterval ↦ g.traversal a t.val` is continuous and closed (`a.apply_period`), so `HasMonodromy.exists_of_loop` over `UniversalCover.isQuotientCoveringMap` yields `δ : FundamentalGroup M a.point.val.proj` with `g.represents δ a`.
   - If `δ = 1`, `GrassmannianYangyang.liftedAxis g δ hg a` (`GE-S5-axis`) gives a lift `c` and `⨅ p, g.loopLength (proj ∘ p) = ENNReal.ofReal (1 * a.period)` over piecewise-$C^1$-projected continuous lifts from `c 0` to `δ^1 • c 0 = c 0`. The constant lift `fun _ ↦ c 0` is admissible and has `g.loopLength = 0` (`loopLength_const`), forcing `ENNReal.ofReal a.period ≤ 0`, contradicting `a.period_pos`. Thus `δ ≠ 1`. Exact and sound.
2. **Continuation with same marked orbit at `g` and continuous period and initial point (`orbitPersistence`, lines 241–242, 250–251)**:
   - Applies `GrassmannianYangyang.orbitContinuation g.val g.property δ hδ_ne a (Or.inl hδ)` (`GE-S5-continue`), which yields an open neighborhood `V ⊆ O` of `g.val`, marked orbits `b : ∀ k : V, MarkedOrbit k.val`, exact match at `g` (`b gV = a` via `hbg gV rfl`), continuous period `hb_per : Continuous (fun k : V ↦ (b k).period)`, and continuous radially transported point `hb_pt : Continuous (fun k : V ↦ radial k.val g.val (b k).point)`. This matches `GE-S5-continue`'s frozen statement and discharges expansion finding N-2.
3. **Radial composition, inverse cancellation, and reversal commutation (`radial_comp`, lines 31–43; `radial_symm_cancel`, lines 45–50; lines 121–125, 243–248)**:
   - `radial_comp` proves `radial g r (radial k g z) = radial k r z` from positivity of `(Real.sqrt (g.inner ...))⁻¹` and `r.fiber_square_smul`, allowing `hb_pt` to be composed with `(radial g.val r).continuous` to get `hy_cont : Continuous (fun k : V ↦ radial k.val r (b k).point)`.
   - `radial_symm_cancel` (`k.radialMap_inverse r z`) cancels `radial r k (radial k r z) = z` when rewriting `Z` in terms of the radially conjugated flow.
   - Reversal commutation `radial k r (reversal k w) = reversal r (radial k r w)` uses `k.radial_reverse r`.
4. **Rescaling of the normalized orbital law to `[0, 1]` (`integral_referenceOrbit_eq`, lines 101–139)**:
   - Pulls `∫ z, F z ∂(referenceOrbit r k γ)` back along `k.radial r` via `integral_map_probability`, expands `symmetrizedOrbit (reversal k) γ` via `integral_symmetrizedOrbit`, commutes `radial` with `reversal`, and rescales `[0, γ.period]` to `[0, 1]` via `intervalIntegral.integral_comp_mul_right` with `γ.period ≠ 0` (`γ.period_pos.ne'`), cancelling `γ.period` cleanly against `γ.period⁻¹`. Matches `referenceOrbit` and `symmetrizedOrbit` bodies and `paper/sections/01-introduction.tex:154-161`.
5. **Weak continuity via tube lemma and bounded continuous tests (`continuous_intervalIntegral_zero_one`, lines 63–99; `continuous_referenceOrbit_of_family`, lines 181–223)**:
   - Joint continuity of `Z(k, s) = radial k.val r (geodesicFlow k.val (s * (b k).period) (b k).point)` uses the fourth conjunct of `GrassmannianYangyang.weakContinuityMeasures r` (`GE-S2-cont`) composed with `(k, s) ↦ (k.val, s * (b k).period, radial k.val r (b k).point)`.
   - `continuous_intervalIntegral_zero_one` establishes continuity of `x ↦ ∫ s in 0..1, f (x, s)` for continuous `f : X × ℝ → ℝ` via `generalized_tube_lemma isCompact_singleton isCompact_Icc` on `{p | |f p - f (x₀, p.2)| < ε / 2}`.
   - `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto` reduces weak continuity of `k ↦ referenceOrbit r k.val (b k)` to continuity of its integrals against arbitrary `F : BoundedContinuousFunction (UnitSphere r) ℝ`, proved by combining `integral_referenceOrbit_eq` and `continuous_intervalIntegral_zero_one`.
6. **Pullback of the weak neighborhood to `O` (`orbitPersistence`, lines 252–262)**:
   - Continuity at `gV` with `b gV = a` makes `{k : V | referenceOrbit r k.val (b k) ∈ U}` a neighborhood of `gV` in `V`. Writing an open subneighborhood `W = Subtype.val ⁻¹' W₀`, intersecting `W₀ ∩ V` (open in `SmoothMetric B M`, containing `g.val`), and pulling back along `continuous_subtypeVal : O → SmoothMetric B M` yields `∀ᶠ h : O in 𝓝 g, ∃ b : MarkedOrbit h.val, referenceOrbit r h.val b ∈ U`.
7. **Direct treatment for any Euler characteristic and removal of `GE-S6-empty`**:
   - The proof quantifies directly over `g : interior {g | NoConjugatePoints g}` with no Euler-characteristic hypothesis or case split (`Nonempty M` is obtained from `⟨a.point.val.proj⟩`). For `χ(M) ≥ 0`, `O = ∅` so the quantification holds vacuously without invoking `GE-S6-empty`.
   - Removing `GE-S6-empty` from `GE-S5-move`'s `proof_inputs` preserves the proof and preserves Theorem 1.1 closure (`GE-T1.1` → `GE-S6-O` → `GE-T1.4`, where `GE-T1.4` retains `GE-S6-empty` in its `proof_inputs`).

## External stub condition

- **`GE-X-symplecticReturn`** (via `GE-S5-continue` → `GE-L5.2`) is the sole external stub recorded by `check_blueprint.py --lean GE-S5-move` and `lead-3-orbit-persistence-integration.json`.
- Verified `blueprint/nodes/GE-X-symplecticReturn.md` has `external: true` and its frozen declaration `GrassmannianYangyang.externalSymplecticReturn` (`Frozen/Paper/ExternalSymplecticReturn.lean`, statement review v3 PASS) faithfully states Contreras, *Annals of Mathematics* 172 (2010), §2, pp. 766–767 (transverse hypersurface `σ` on `U ⊆ ker λ_θ = θ⊥ ⊕ θ⊥`, local return diffeomorphism `(P, Q)` with hitting time `δ`, preservation of `ω = dλ` by `D_0 P`, and normal Jacobi field action `(J(0), D_t J(0)) ↦ (J(a), D_t J(a))`).

## Non-blocking observations

- **N-1 (prose nit, `blueprint/nodes/GE-S5-move.md`)**: The prose Outline, Step 1, and Lean correspondence still mention `GE-S6-empty` and the sketch-stage note "`Frozen/Paper/OrbitPersistence.lean` stays at `by sorry` until children are formalized". The front matter (`status: formalized`, `proof_inputs` without `GE-S6-empty`) and Lean files are accurate; not blocking.
- **N-2 (tooling note, `--check-names`)**: `constitutional-statement-A.md:79` cites the Mathlib auto-generated instance name `MeasureTheory.ProbabilityMeasure.instTopologicalSpace`, which source-grep cannot match when the Lean probe fails on an unrelated TauCeti import. Does not affect `GE-S5-move` validity.

## Not checked

- Did not re-run a full `lake build` or remote axiom audit (`remote_verify.py`); relied on the committed scoped integration manifest (`lead-3-orbit-persistence-integration.json`) and live `check_blueprint.py --lean GE-S5-move`.
- Did not re-audit the internal proofs of already accepted/audited upstream inputs (`GE-S5-continue`, `GE-S5-axis`, `GE-S2-cont`, geometry definitions) beyond checking their frozen statements and referenced library lemma signatures.
- Did not compare `paper/main.pdf` visually against `paper/sections/05-selection.tex` (source provenance SHA256 was checked in the integration manifest).
