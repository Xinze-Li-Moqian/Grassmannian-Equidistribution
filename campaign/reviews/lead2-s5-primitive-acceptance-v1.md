# Acceptance review: GE-S5-primitive (special)

## Provenance

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance
- Dispatch: ctx_9bddbfe74b02
- Task: task_ab9c32573c77
- Orca session: orca_session_id:f51ebd6d-4e70-4b4b-8d2b-49951d6d9289
- Independence: I authored nothing in package special (no launch record names this session).
- Date: 2026-12-14

## Reviewed commit and file hashes

Candidate commit:
e8a78bdce982432d50af751f81f7cc8af5372247

Command: `campaign_ops.py receipt-hashes --commit e8a78bdce982432d50af751f81f7cc8af5372247 <4 paths>`

- sha256 3282910feb2de8fd90e751e2ce47f7cba26b53b1d35827c63913f4e41b050ada  blueprint/nodes/GE-S5-primitive.md
- sha256 a5a179ed5509fbe6115831441a93438d6b3d297384435388e093013a1234de04  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimitiveSymmetrization.lean
- sha256 6fa6da2162eba1a30e3bb92dd632d032c02d813e148317309e691c9ab7051c65  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PrimitiveSymmetrization.lean
- sha256 cebbc0eb334c052b479cc9ecb8d8b681debce641a7277cde446e60370dd46b25  campaign/reviews/lead2-s5-primitive-integration-v1.json

All four match the Task's receipt. `git diff --stat` between the candidate and the current checkout HEAD shows no change to these four paths.

## Verdict

- GE-S5-primitive: **PASS** (unconditional; the manifest's `conditional_on` is empty and its `holes` check reports no sorry/admit/axiom in the package modules).

## 1. Source fidelity of the frozen statement

Source: paper/sections/05-selection.tex:218-224 ("A fixed geometric image determines one symmetrized probability, independent of orientation and iteration, and this probability is singular with respect to $m_g$ ... Pass ... to primitive representatives") and overleaf/sections/01-introduction.tex (eq:orbital, $\eta_\gamma=\ell^{-1}\nu_\gamma$ with the symmetric integrand $\tfrac12(\phi(\gamma,\dot\gamma)+\phi(\gamma,-\dot\gamma))$; thm:individual at line 113).

- `symmetrizedOrbit (reversal g) a` unfolds (frozen abbrevs, then `GrassmannianPorted/Paper/Definitions/Measures/Orbital.lean`) to `midpointProbability (orbitProbability a) ((orbitProbability a).map g.reverse)`, and `orbitProbability a` is Haar probability on `AddCircle a.period` pushed by `a.circleMap`, i.e. time average over the marked period divided by the marked period (`integral_orbitProbability`). This is exactly $\eta_\gamma$ of eq:orbital, with marked period retaining powers, as the node's Conventions say.
- Conjunct 1, `σ a = σ a.primitive`: `Flow.PeriodicTrajectory.primitive` (TauCeti ClosedOrbit.lean:475) keeps the point and replaces the period by `minimalPeriod`. This is "independent of iteration / pass to primitive representatives". Faithful.
- Conjunct 2, `Measure.MutuallySingular (σ a) m₀` with `m₀ = liouville g`: order σ ⟂ m_g as in "singular with respect to $m_g$". Faithful.
- Conjunct 3, any `b` with `b.point` on the forward orbit of `a.point` or of `reversal g a.point` has the same σ: covers arbitrary time shift, arbitrary marked period (iterate) and orientation. Faithful to "independent of orientation and iteration".
- Note (not a defect): the paper speaks of a fixed *geometric image*; the Lean statement parametrizes by flow orbit up to reversal. The bridge (same image ⇒ same orbit up to reversal, by geodesic uniqueness) is named in the node (`orbit_of_trace_subset`) and was accepted in the statement review campaign/reviews/special-leaves-statement-v1.md. The node has no consumers, so no downstream reliance is affected.
- The statement drops χ(M)<0 and uses only closed connected smooth surface hypotheses: a harmless generalization.

## 2. Mathematical correctness of the provider

Lean `--lean` already reports `proved` (manifest check `lean`: `"GE-S5-primitive": "proved"`); I judged the route, not compilation.

- Step 1 (`intervalIntegral_nat_mul_period`, `orbitProbability_eq_primitive`): `apply_eq_self_iff_exists_zsmul` gives `a.period = k * P` with `P` the minimal period. Positivity of both periods gives `k > 0`, so `k` lifts to ℕ. For each bounded continuous test, `integral_orbitProbability` turns both sides into normalized interval integrals, and the n-fold periodic splitting lemma cancels `k`. `FiniteMeasure.ext_of_forall_integral_eq` then concludes. Correct, and matches the node's Step 1 (T = nP, split into n intervals).
- Step 2 (`orbitProbability_vadd`, `orbitProbability_eq_of_mem_orbit`, `reverseMarkedOrbit`, `orbitProbability_reverseMarkedOrbit`, `symmetrizedOrbit_eq_of_mem_orbit_or_reverse`): translation gives `circleMap (s +ᵥ a) = Φ s ∘ circleMap a`, so the law is the flow pushforward, invariant by `flow_map_orbitProbability`. For `b` on the forward orbit, `b.primitive = s +ᵥ a.primitive` uses `minimalPeriod_apply` (the minimal period is constant along an orbit), then Step 1 on both ends. Reversal: `reverseMarkedOrbit` has law equal to `(orbitProbability a).map R`, using `g.flow_reverse` (φ_t R = R φ_{-t}) and Haar invariance under negation. A `b` on the reversed orbit then has σ_b equal to the midpoint of R_*μ and μ, by `reverse_involutive` and `midpointProbability_comm`. Correct. The route differs cosmetically from the node prose (the prose uses F∘R = F and a change of variables), but it uses the same facts: φ_t R = R φ_{-t}, invariance of the minimal period, and Step 1.
- Step 3 (`area_baseTrace_eq_zero`, `mutuallySingular_symmetrizedOrbit_liouville`): the base trace is the image of the null set ℝ×{0} ⊂ ℝ² under the smooth map (t,u) ↦ π(φ_t x) into a 2-manifold. `TauCeti.IsNullSet.image_of_mdifferentiableOn` (dimension hypothesis finrank(ℝ×ℝ)=2 ≤ finrank B = 2) makes the trace chartwise null, and `TauCeti.IsNullSet.riemannianVolume_eq_zero` gives `g.area C = 0`. The trace is closed because it is the compact image of the circle. With `g.liouville_base` (the base marginal of Liouville is normalized area), m₀(π⁻¹C) = 0. With `symmetrizedOrbit_map` and `g.base_reverse` (πR = π), σ_a(π⁻¹Cᶜ) = μ_a(π⁻¹Cᶜ) = 0, since `circleMap` lands in π⁻¹C. The witness set (π⁻¹C)ᶜ gives σ_a ⟂ m₀ in the stated order. Correct. The node's Step 3 prose sketches a hand-made covering argument, while the Lean uses the library null-image lemma (a Sard-type result in equal dimension). The two are mathematically equivalent and the library route is preferable.
- Frozen inputs used in the exact case: `liouville_base` (`g.liouville.map g.base = g.areaProbability`), `symmetrizedOrbit_map` (needs q∘R = q, supplied by `g.base_reverse`) and `flow_map_orbitProbability`. Each is applied exactly as stated in its source file, which I read.

## 3. Chronology, API, manifest

- Freeze commit 3c39bf29a78dea49ff83f8752a8f61d1bbacecfa (2026-12-14 10:22:38 -0500).
- Provider first added in a16e25857dd031295ca3e3f65d6b915e0385e016 (2026-12-14 14:03:25 -0500), after the freeze. `git log` shows no earlier commit of the provider path.
- Frozen module diff 3c39bf29..e8a78bdc: only `+import GrassmannianYangyang.Provider.Paper.PrimitiveSymmetrization` and `by sorry` → `Provider.primitiveSymmetrization g a`. The statement is unchanged.
- No smooth-return / excluded route: the provider imports only the frozen geometry modules, TauCeti null-set/volume modules and Mathlib.
- API: one public theorem plus private helper lemmas organized by proof step; module docstring and per-lemma docstrings present. `omit` lists trim unused instances. Reasonable decomposition.
- lead2-s5-primitive-integration-v1.json: schema campaign-integration-manifest/v2, `"verdict": "PASS"`, `"failed": []`, `conditional_on` {}. Checks: status, node-gates, lean (proved), fingerprints (n1:00000000276f15fe recorded = live), freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes and config-pins all PASS. Three are SKIP with stated reasons (integration-baseline, consumer-uses, importers). The file hashes it records for the three module/node files equal the candidate hashes above.

## Findings

- F1 (nit, no action required): the node's Step 2 and Step 3 prose describe a hand-made change-of-variables and covering argument, while the Lean uses reversed-marking plus midpoint commutativity and the library null-image lemma. The Lean correspondence section names the actual lemmas, so a reader can follow it. Optionally align the prose on a later edit.
- F2 (tooling, not a package defect): `check_blueprint.py --check-names blueprint/nodes/GE-S5-primitive.md` (with and without `--import GrassmannianYangyang.Provider.Paper.PrimitiveSymmetrization`) exited 1 here with "0 found in sources, 0 by Lean probe, 20 unresolved" and "NOTE no build output, so the Lean probe does not import". The source scan found nothing at all, even for names plainly present. I therefore resolved each cited name by hand:
  - The private provider lemmas and both module names are in the candidate provider/frozen files.
  - `GrassmannianEquidistribution.integral_orbitProbability`, `symmetrizedOrbit_map` → GrassmannianPorted/Paper/Definitions/Measures/Orbital.lean.
  - `GrassmannianEquidistribution.SmoothMetric.liouville_base` → GrassmannianPorted/Paper/Definitions/Measures/Liouville.lean:49.
  - `TauCeti.IsNullSet.image_of_mdifferentiableOn` → TauCeti/Geometry/Manifold/Measure/Differentiable.lean:67.
  - `TauCeti.IsNullSet.riemannianVolume_eq_zero` → TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Null.lean:65.
  - `MeasureTheory.FiniteMeasure.ext_of_forall_integral_eq` → Mathlib/MeasureTheory/Measure/FiniteMeasure.lean:379.

  All resolve. The checker's failure appears environmental (sandboxed session); I did not confirm the cause.

## Not checked

- I did not recompile any module or rerun `check_blueprint.py --lean` or the integration check; I relied on the PASS manifest, whose recorded file hashes match the candidate.
- I did not run the full build or the axiom audit (remote_verify.py).
- I did not re-review the statements of the input nodes GE-D1-*. I read their frozen Lean bodies only as far as needed to unfold the definitions used here.
