# selection-expansion-v2: expansion review of GE-S5-normalize and GE-P5.3

## Identity and scope

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage expansion (fresh session; authored nothing in package selection).
- Task / Dispatch: task_40799d712bff / ctx_ae3be21d5d2a (Orca session 80c3aa5c-17c3-490c-a115-71e957c6887c). Verdict-line identity: `ctx_ae3be21d5d2a`.
- Source provenance: lead selection task_c70209ce6078 / ctx_b40b550fd859, paper Run run_cef001381d97.
- Scope: `expansion` for GE-S5-normalize (n1:000000006c90add4) and GE-P5.3 (n1:00000000fa227152, constitutional).
- Date: 2026-12-13.

## Reviewed bytes

Candidate commit 82d91527275232e94adb8cd42e3a64fd7c089bf7. Hashes from `campaign_ops.py receipt-hashes --commit 82d91527275232e94adb8cd42e3a64fd7c089bf7 blueprint/nodes/GE-S5-normalize.md blueprint/nodes/GE-P5.3.md paper/sections/05-selection.tex`:

- sha256 0e9fa46c8599125139c773d98342ee7dae9ecba80c88ebf9d928a815b117f176  blueprint/nodes/GE-S5-normalize.md
- sha256 e1c1125c394651aa0c754ccbd71444075c5d1e316b950aceb2d4dc2221b41ead  blueprint/nodes/GE-P5.3.md
- sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex

Both node files are unmodified in the working tree relative to the candidate (`git diff --stat 82d91527 -- <both nodes>` empty) before my verdict lines were appended.

## Mechanical check

From `formalization_Yangyang/`: `python3 .../check_blueprint.py --root ../blueprint --proof-layout GE-S5-normalize GE-P5.3`, exit 0:

```
ok GE-S5-normalize: Proof layout as the sketch gate requires
ok GE-P5.3: Proof layout as the sketch gate requires
```

`--review` was run for GE-S5-normalize, GE-P5.3, GE-D4-mass, GE-S4-hyp and GE-D2-ref; the Lean statements and definition bodies quoted below are from that output. No cited report/packet names are used by either Proof, so no `--check-names` run was needed.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S5-normalize | PASS |
| GE-P5.3 | PASS |

## GE-S5-normalize: step-by-step

The frozen statement (from `--review`): for `[Nonempty M]`, `r g`, `h : ℕ → SmoothMetric`, `a n : MarkedOrbit (h n)`, `w` with `∀ n, 0 < w n`: if
`Tendsto (n ↦ FiniteMeasure.map ((w n * (a n).period).toNNReal • (symmetrizedOrbit (reversal (h n)) (a n)).toFiniteMeasure) (radial (h n) r)) atTop (𝓝 ((unnormalizedLiouville g).map (radial g r)))`
then `Tendsto (n ↦ referenceOrbit r (h n) (a n)) atTop (𝓝 ((liouville g).map (radial g r)))` in `ProbabilityMeasure (UnitSphere r)`.

- Step 1. Correct. `referenceOrbit` is an abbrev for `GrassmannianEquidistribution.SmoothMetric.referenceOrbit r g a := (symmetrizedOrbit g.reverse γ).map (g.radial r)` (`formalization/.../Definitions/Measures/ReferenceOrbit.lean:24-26`); `reversal`, `radial`, `symmetrizedOrbit` are abbrevs in `Frozen/Geometry/`. `FiniteMeasure.map_smul (c : ℝ≥0) (hf : AEMeasurable f ν)` exists (Mathlib `FiniteMeasure.lean:930`). The toFiniteMeasure/map commutation holds on underlying measures (`ProbabilityMeasure.toMeasure_map` and `FiniteMeasure.toMeasure_map` are both `ν.toMeasure.map f`). Measurability: `radial` is a homeomorphism and the sphere carries `borel` (`Definitions/Measures/Borel.lean:32,36`), so continuity gives measurability. Positivity of `c_n` from `hw n` and `period_pos` is right.
- Step 2. Correct. `unnormalizedLiouville g = (area g).mass • (liouville g).toFiniteMeasure` matches the `--review` body of GE-D4-mass exactly. `area` is an abbrev for `g.area`; `GrassmannianEquidistribution.SmoothMetric.area_ne_zero` exists under `[Nonempty M]` (`Borel.lean:78-84`).
- Step 3. Correct. `FiniteMeasure.toMeasure_normalize_eq_of_ne_zero` exists (`ProbabilityMeasure.lean:511`); the cancellation `c⁻¹ • c • μ = μ` for `c ≠ 0` in `ℝ≥0` is right. Nit N1 below on the nonemptiness lemma name.
- Step 4. Correct. `FiniteMeasure.tendsto_normalize_of_tendsto (μs_lim : Tendsto μs F (𝓝 μ)) (nonzero : μ ≠ 0)` exists with exactly this shape (`ProbabilityMeasure.lean:605`).
- Step 5. Correct: pointwise rewrites of both sides give the frozen conclusion verbatim.
- Source: `paper/sections/05-selection.tex:201-202` ("Dividing by total mass cancels the weights and yields η_{γ_m} ⇀ L_g/A_g = m_g"). The expansion is faithful and fills the only implicit detail (A_g ≠ 0) explicitly. No source gap requiring an Open issue.
- Standard: every step names its Mathlib/project lemmas and the definitional unfoldings; a worker can formalize it without the paper.

## GE-P5.3: step-by-step

The frozen statement (from `--review`): under `[ConnectedSpace M]` and `surfaceEuler B M < 0`, for every `r` and `g : interior {NoConjugatePoints}` there exist `h : ℕ → interior{…}` and `a n : MarkedOrbit (h n)` with `Tendsto h atTop (𝓝 g)` and `Tendsto (n ↦ referenceOrbit r (h n) (a n)) atTop (𝓝 ((liouville g).map (radial g r)))`.

- Step 1 (GE-S4-hyp). The call `auxiliaryHyperbolicModel x₀ hχ` matches the frozen signature (`(x₀ : M) → surfaceEuler B M < 0 → …`, same instance context incl. `ConnectedSpace M`). `ConnectedSpace` carries `Nonempty`, so `x₀` exists. Nit N2 on the wording of what the frozen conclusion provides.
- Step 2 (GE-S5-current, statement-specified). Matches the specified statement ("one sequence w_n c_n → C_g such that F_n(h) → ℓ_h(C_g) for every h ∈ N") and source lines 128-141. `g ∈ O ⊆ N` is the right side condition.
- Step 3 (GE-S5-diagonal, statement-specified). Matches the specified statement (strictly increasing n(m), h_m ∈ O → g smoothly, ν_m = w_{n(m)} ν_{γ_{c_{n(m)}}(h_m)}, π_*ν_m ⇀ dA_g, 𝒞_{h_m}(ν_m) → C_g) and source lines 178-193. Writing ν_m = (w·period)•symmetrizedOrbit is consistent with the convention "ν_γ is symmetrized time". The subtype lift via `tendsto_subtype_rng` is the correct tool. `symmetrizedOrbit_flow` and `symmetrizedOrbit_reversal` exist (`Definitions/Measures/Orbital.lean:59,67`) and are used this way in `Section01/Theorem_1_3/WeakLimits.lean:70-72`.
- Step 4 (GE-S5-limit, statement-specified). Matches the specified statement ("ν_m ⇀ L_g on the radially identified bundle") and its conventions (push by `radial`, no Jacobian), and source lines 195-200. The displayed limit is exactly the hypothesis shape of the frozen GE-S5-normalize (with the `.toNNReal` coercion implicit in Step 3's ν_m; the frozen form is fixed by GE-S5-normalize, so the later GE-S5-limit Lean statement must be chosen in that form, which Step 4 states).
- Step 5 (GE-S5-normalize, frozen). Instantiation `r, g.val, m ↦ (h m).val, a, m ↦ w_{i(m)}` against the frozen signature: the hypothesis `∀ n, 0 < w n` is supplied from Step 2; `[Nonempty M]` comes from `ConnectedSpace M`; the conclusion is literally the second conjunct of `proposition53`, coerced through `Subtype.val`. Correct.
- Source correspondence: the decomposition current → diagonal → limit → normalize follows `paper/sections/05-selection.tex:127-202` in order; the existing Open issue (χ<0 convention) is accurate. No unrecorded source gap at this level: the analytic content (uniform convergence, penalty maximizers, angular rigidity) sits in the specified inputs, whose own expansions are out of scope.
- Standard: each step names the input applied, its hypotheses and the exact type of its output; formalizable without the paper, given the inputs' statements.

## Findings

No blocking finding.

- N1 (nit, GE-S5-normalize Step 3). `IsProbabilityMeasure.nonempty` does not exist in the pinned Mathlib; the lemma is `MeasureTheory.nonempty_of_isProbabilityMeasure` (used e.g. `Mathlib/Probability/ProductMeasure.lean:266`). The step offers "or `(liouville r).nonempty`"; the mathematical route is right, only the name is off.
- N2 (nit, GE-P5.3 Step 1). The justification says GE-S4-hyp provides a "free, properly discontinuous, cocompact deck action on the closed disk and ideal boundary circle". In the frozen conclusion, freeness, the finiteness condition on compact sets and cocompactness are stated for the deck action on `TauCeti.UniversalCover x₀`; on `closedDisk` and `unitCircle` only equivariant homeomorphism actions (`action`, `boundary`) compatible with `e` are given (the circle action is not free). Nothing downstream in this Proof depends on the misattribution.
- N3 (nit, both). Step 1 of GE-S5-normalize and Step 3 of GE-P5.3 write `symmetrizedOrbit(ι_{h}, a)`; the frozen argument is `reversal h` (GE-S5-normalize's own justification uses the right name). Notation only.

## Not checked

- Expanded proofs of the inputs GE-S5-current, GE-S5-diagonal, GE-S5-limit, GE-S4-hyp (out of scope; only their statements were compared).
- No Lean compilation was run; lemma existence was checked by grep in the pinned Mathlib and the `formalization/` tree.
- The truncated middle part of the GE-S4-hyp `--review` output was read only as far as shown (lines covering the closed-disk/boundary compatibility, isometry, freeness, proper discontinuity and cocompactness clauses).
