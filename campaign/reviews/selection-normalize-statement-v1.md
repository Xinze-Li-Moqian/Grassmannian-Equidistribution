# selection-normalize-statement-v1 — independent statement review of GE-S5-normalize

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage statement
- Task task_a876bfe9125a, Dispatch ctx_04c5ad818c23, Orca session orca_session_id:6b25cf2a-bb51-40a1-97d9-9a3162daa738 (terminal handle env value: structworker_933853e4-babe-44bf-b718-06273f5815fb)
- Assigning lead: selection lead task_c70209ce6078 / ctx_b40b550fd859; paper Run run_cef001381d97
- Independence: I authored nothing in package selection.
- Date: 2026-12-13
- Scope: statement (pre-freeze). No proof verdict.

## Candidate

Candidate commit a8aacadcb5c4d1314556d1a2fa5ecf9114912840. Hashes (computed by: campaign_ops.py receipt-hashes --commit a8aacadcb5c4d1314556d1a2fa5ecf9114912840 blueprint/nodes/GE-S5-normalize.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalizeWeightedOrbits.lean):

- sha256 01ecdf20241b4eb60eed53b45824ccae31abdc7f51132982b1262e847ec49fc8  blueprint/nodes/GE-S5-normalize.md
- sha256 efb2289252b099d9f92571109d116f02df865aab94d0206b72f9b9f6bb5924af  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalizeWeightedOrbits.lean

`git diff a8aacadcb HEAD` and `git status` on both paths were empty at review time, so the working-tree print below is of the candidate bytes.

## Mechanical print

Command: `(cd formalization_Yangyang && python3 .../modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S5-normalize --no-build)`, exit 0, header `[statement checked]`. The print has zero `⋯`, no printer fallback marker; every type, universe, instance and coercion is shown. Statement inputs all audited except GE-D4-mass (statement-frozen).

Elaborated statement (summary of the print): for a 2-dimensional compact Hausdorff second-countable smooth manifold M (Borel, nonempty), metrics `r g`, a sequence `h : ℕ → SmoothMetric`, marked orbits `a n : MarkedOrbit (h n)`, weights `w : ℕ → ℝ` with `∀ n, 0 < w n`:

    Tendsto (n ↦ ((w n * (a n).period).toNNReal • (symmetrizedOrbit (reversal (h n)) (a n)).toFiniteMeasure).map ⇑(radial (h n) r))
      atTop (𝓝 ((unnormalizedLiouville g).map ⇑(radial g r)))
    → Tendsto (n ↦ referenceOrbit r (h n) (a n)) atTop (𝓝 ((liouville g).map ⇑(radial g r)))

## Definitions consulted (bodies read)

- `referenceOrbit r g a` := `(symmetrizedOrbit g.reverse a).map (g.radial r)` (formalization/.../Measures/ReferenceOrbit.lean) — the normalized η_γ transported to the r-sphere.
- `symmetrizedOrbit R γ` := midpoint of the orbit probability and its reversal push-forward — η_γ, a probability measure.
- `unnormalizedLiouville g` := `(area g).mass • (liouville g).toFiniteMeasure` — L_g = A_g·m_g.
- `liouville g` — normalized Liouville probability m_g.
- `radial g r : UnitSphere g ≃ₜ UnitSphere r` — a homeomorphism, so `map` is the genuine push-forward (no junk value from a non-measurable map).
- `area g` := Riemannian volume, with `area_open_pos` (IsOpenPosMeasure); with `Nonempty M` its mass A_g > 0.

## Finding-by-finding comparison

1. Source (paper/sections/05-selection.tex:186,195-202): ν_m = w_{n(m)} ν_{γ_m}, ν_m ⇀ L_g on Y; "Dividing by total mass cancels the weights and yields η_{γ_m} ⇀ L_g/A_g = m_g." Lean hypothesis: w n · ℓ(a n) · η_{a n} = w n ν_{a n} (ν_γ = period·η_γ, symmetrized time measure), transported to the fixed bundle of r, converges to L_g transported. Conclusion: η_{a n} transported converges to m_g transported. Match. The diagonal indexing m ↦ n(m) is absorbed into an arbitrary sequence, which is harmless.
2. "On every fixed reference bundle" (Statement): `r` is arbitrary and both sides are pushed by `radial · r`. Match.
3. Coercion `Real.toNNReal (w n * period)`: exact because w n > 0 (hw) and period > 0. No truncation.
4. Truth of the implication: total mass of the hypothesis sequence converges to A_g = (area g).mass > 0 (area open-positive, M nonempty), so dividing by it gives the conclusion. The statement is true as stated and does not rely on the omitted context (h_m → g, invariance, Prop. angular), which belongs to GE-S5-limit. It is not stronger than the source's step.
5. Node Statement/Conventions: "Divide by the mass converging to A_g>0. The factors wₙℓₙ cancel…; η_{γ_m}=ν_m/ν_m(Y) ⇀ m_g." Matches the Lean statement (mass convergence is derived, not assumed — consistent with the prose). Conventions (g fixed, w_n>0, ν_γ symmetrized time, η_γ its normalization, marked periods retain powers via `MarkedOrbit.period`) agree.
6. Consumer fit (GE-P5.3): conclusion is expressed with frozen `referenceOrbit` and `liouville`, the objects GE-P5.3 uses. I did not re-review GE-P5.3's statement.

Non-blocking notes: the Lean correspondence prose mentions GE-S2-weak/GE-L2.1 for the weak topology while the statement uses only Mathlib's `FiniteMeasure`/`ProbabilityMeasure` topologies; no extra input is needed. No cited report/packet with names, so no `--check-names` run was required.

## Verdict

- GE-S5-normalize (`GrassmannianYangyang.normalizeWeightedOrbits`): **PASS** (statement).

## Not checked

Proof, axiom closure, compilation beyond the checker's statement check (`--no-build`), the consumer GE-P5.3's own statement, and the paper PDF beyond paper/sections/05-selection.tex:180-202.
