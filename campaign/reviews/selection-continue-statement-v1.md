# selection-continue-statement-v1: independent statement review of GE-S5-continue

- Reviewer: Dispatch `ctx_034e80d71319`, Task `task_fc1b810dad93`, terminal `structworker_91d625ae-9484-420d-b53d-6f757c699fc4` (Orca session `facdce17-0e2d-45eb-8419-f50559fd1c29`); agent claude / claude-opus-5-5 / effort medium, role reviewer, stage statement.
- Independence: I authored nothing in the selection package.
- Scope: statement only, before the freeze. No proof verdict.
- Reviewed commit: `1c405f6463a27fc2afd709f0147a968643938375`. The working tree had no diff from it on the two target paths.
- Date: 2026-12-13

## Candidate hashes

Computed by `campaign_ops.py receipt-hashes --commit 1c405f6463a27fc2afd709f0147a968643938375 blueprint/nodes/GE-S5-continue.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitContinuation.lean paper/sections/05-selection.tex`:

```
sha256 96de88665510b08344eaefdadbdd3042c436b492b5289780a616a022a176e70d  blueprint/nodes/GE-S5-continue.md
sha256 ff43b36d64b51a3f11aaf94c5903811304f282940361562860730efe7c9cc68f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitContinuation.lean
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
```

The first two match the hashes given in the Task.

## Mechanical receipt

`(cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review GE-S5-continue --no-build)` exited 0 with `[statement checked]`. The print is complete: it has no `⋯` and no printer-failure or fallback marker. Every binder, universe, instance and coercion is shown. Log: `formalization_Yangyang/.lake/logs/review-GE-S5-continue-ctx_034e80d71319.log` (sha256 9715c9a920c2134ebc0465ca12ef5f066d8e5074d53e4b3e1c4f826b60d03314, from `shasum -a 256`). This review cites no other report or packet, so no `--check-names` run was needed.

## Definitions read (frozen inputs, read from source)

- `MarkedOrbit g` is `(geodesicFlow g).PeriodicTrajectory`. Its fields are `point`, `period`, `period_pos`, `apply_period` and `exists_apply_ne`, so it carries the full positive marked period.
- `Represents g δ γ` is `g.represents δ γ ∨ g.represents δ⁻¹ γ`. Here `represents` is `HasMonodromy` of the entire rescaled traversal `s ↦ base(φ_{sT} point)` on [0,1], lifted to the universal cover at `o`. There is no division by multiplicity, so the class is unoriented and powers are kept.
- `radial k g : UnitSphere k ≃ₜ UnitSphere g` is the positive radial identification. `SmoothMetric` carries the all-orders (C^∞) chart topology from audited GE-D1-metric.

## Comparison with the source (paper/sections/05-selection.tex:97-104) and the node's Statement

| Source / Statement element | Lean | Verdict |
| --- | --- | --- |
| h ∈ 𝒪 = smooth interior of the no-conjugate-points locus | `hg : g ∈ interior {k ∣ NoConjugatePoints k}`; `U` open, `g ∈ U`, `U ⊆ interior …` | match |
| fixed nontrivial class, marked geodesic including multiplicity | `δ : FundamentalGroup M x`, `δ ≠ 1`, `a : MarkedOrbit g`, `Represents g δ a` (full traversal, so powers are kept) | match |
| "the class is locally constant" | `∀ k : U, Represents k.val δ (b k)` | match |
| continuation of the given marked orbit, "near the prescribed period even for a power" | `e ▸ b k = a` when `k.val = g` gives exact initial match and `T(g) = T`. Together with continuity of the period and the full-class `Represents`, this rules out jumping to an earlier return | match |
| return on the section (exact hit) | `geodesicFlow k.val (b k).period (b k).point = (b k).point` (redundant with `apply_period`, but explicit as N-2 asks) | match |
| orbit and period continuous in the metric, "locally after choosing a section" | `Continuous (k ↦ (b k).period)`; `Continuous (k ↦ radial k.val g (b k).point)` lands in the fixed sphere `UnitSphere g`. A section point, not only the orbit set, is continuous. This is stronger than "up to shift" but is exactly what a fixed-section IFT gives | match (strong, provable form) |
| "smoothly in smooth finite-dimensional families" | For every `d` and `h : ℝ^d → U` whose metric coefficients are jointly `C^∞` as a section of the bilinear-form bundle over `ℝ^d × M`: `ContDiff ℝ ∞` period and `ContMDiff` section point `(b (h t)).point.val` in `TM` | match |
| "uniqueness identifies the local branches up to parametrization" | Proof-side (GE-L5.2). It is not needed in the conclusion, because one branch `b` is exposed | fine |

The Statement's "up to shift and reversal" is a weaker formulation than the Lean form. Lean fixes one branch with a continuous section point, which is the "locally after choosing a section" reading. The Lean conclusion implies the informal one.

## Consumers

- GE-S5-move Step 2, finding N-2 in `campaign/reviews/selection-expansion-v1.md`:
  - Relative neighbourhood V of g in 𝒪: given by the open `U ⊆ interior …`.
  - Continuous section points y(h) in a fixed sphere: given as `radial k g (b k).point ∈ UnitSphere g`. For a different reference r, compose with the fixed homeomorphism `radial g r`. Positive radial normalisations compose, so this equals `radial k r`.
  - Continuous T(h) with T(g) = T and y(g) = the transport of z: given by the continuity clauses and the initial match.
  - Exact hit equation: given by the explicit hit clause.
  - All four N-2 data are exposed.
- GE-S5-variation: the smooth-family clause gives ℓ_{g_t} = period of `b (h t)`, `C^∞` in t, for families such as g_t = e^{2Σtᵢfᵢ} g. The hypothesis is the joint smoothness of the metric family, which this conformal family satisfies.

## Findings

- C-1 (non-blocking, documentation): the Lean statement has no χ(M) < 0 hypothesis. The node's Conventions say "Work under the standing χ(M)<0 hypothesis".
  - The Lean statement is a generalization, not a mismatch. For χ(M) ≥ 0 the hypothesis `hg` is unsatisfiable (GE-S6-empty: 𝒪 = ∅), so the extra cases are vacuous.
  - The intended proof input GE-L5.2 (`uniqueNondegenerate`) is itself frozen without χ: its node says "The proof needs no χ bound".
  - The consumer GE-S5-move also uses an all-Euler form.
  - Recommendation: the lead may add one sentence to the Conventions or Lean correspondence, for example "the Lean statement drops the unused Euler hypothesis, as GE-L5.2 does". This does not affect the verdict.
- C-2 (non-blocking, observation): the hit-equation clause duplicates the `apply_period` field of `MarkedOrbit`. It is harmless and was requested explicitly by N-2.
- C-3 (non-blocking, observation): `δ ≠ 1` is implied by `Represents g δ a` for a metric without conjugate points (GE-S5-axis). Keeping it as a hypothesis is harmless and matches the source's "nontrivial class".

No blocking finding.

## Verdicts

- GE-S5-continue (`GrassmannianYangyang.orbitContinuation`): **PASS** (statement).

## Not checked

- The proof, or whether it can be proved, beyond plausibility of the IFT route. I ran no compiler experiments.
- The `--no-build` print reflects the module as last elaborated in the local build. I did not rebuild.
- I read the `Flow.PeriodicTrajectory` field list from a local log copy (`.lake/logs/review-assistant/retrefs`), not from the TauCeti package source.
- I did not open the cited overleaf lines (overleaf/sections/05-selection.tex:19-21). I compared against paper/sections/05-selection.tex:97-104, which the inventory cites.
