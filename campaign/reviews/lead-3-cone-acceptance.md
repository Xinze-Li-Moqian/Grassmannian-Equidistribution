# Lead 3: GE-S3-cone acceptance review

## Reviewer provenance

- Reviewer identity: `ctx_56ba4ddcde0f` (Dispatch). Orca session orca_session_id:db52512a-084a-4d69-b802-e302a16aa2c9, Task task_8ac7041e51ad. `$ORCA_TERMINAL_HANDLE` is `structworker_7f69f394-d02b-42b8-8382-454c3ecd6e87`, which is not a `term_…` handle, so the Dispatch id is the registered identity.
- Configuration: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the analytic package. The recorded authors are codex/gpt-6.3-astra (ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193, ctx_8faa6c2760cb). I made no proof contribution, wrote no scratch proofs and ran no compiler experiments.
- Date: 2026-12-14.

## Reviewed candidate and committed receipts

Candidate commit `08e6093e25419a996a97433c2ae7424fc1ea1001` (Publish GE-S3-cone scoped integration manifest) on `formalize-thm11`. The hashes below are from committed blobs and were produced by `campaign_ops.py receipt-hashes --commit 08e6093e25419a996a97433c2ae7424fc1ea1001 campaign/reviews/lead-3-cone-integration.json blueprint/nodes/GE-S3-cone.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Cone.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Cone.lean paper/sections/03-conjugate-points.tex`:

```
sha256 0b45ed758fcb3f4253d46be5dc231530a2b26187938a61007ba8ee5579350825  campaign/reviews/lead-3-cone-integration.json
sha256 5e075ab57311c48228468a03b25f860b686caa7e442d1d6a95f381ee1a741673  blueprint/nodes/GE-S3-cone.md
sha256 cea82e716c7a78b258a5586869aa9de1dac1b00c8a1feb2464d025f500472062  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Cone.lean
sha256 298526393fe8dc428a5fdfdbcdf776994f3c1ec82818f36cff08740459bfb8ad  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Cone.lean
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
```

The manifest hash matches the one in the Task (0b45ed75…). The module, node and source hashes match the `file-hashes` entries of the manifest, which was generated at `bd78753b1`. Between `bd78753b1` and the candidate, `08e6093e2` adds only the manifest. In the working tree `blueprint/nodes/GE-S3-cone.md` and `formalization/` (the original library) are unmodified (`git status --short`). The only change I make to the node is the appended verdict line.

## Mechanical state taken from the manifest (not re-run)

The integration manifest (`campaign-integration-manifest/v2`, verdict PASS, `conditional_on: {}`) reports `lean: GE-S3-cone proved`. It also reports matching fingerprints (`n1:000000001d746130`), PASS for freeze-to-current, review chronology and provider chronology, no holes, no external stubs and a clean joint import. I did not repeat these checks.

**Conditional on external stubs:** none. The acceptance is not conditional.

## History check (proof README, "Review and parent closure")

`git log` on the node, frozen and provider files gives this order: freeze `8f540e7a8` (2026-12-13 22:11), then expansion `754524f9c`, then the expansion review `f246d620d`, then the first provider commit `ef725d0e0` (2026-12-14 03:31), then the link `c3dd63fad`. `git merge-base --is-ancestor 8f540e7a8 ef725d0e0` holds, so the provider does not predate the freeze. `git diff 8f540e7a8 08e6093e2` of the frozen module changes only two things: it adds `import GrassmannianYangyang.Provider.Paper.Cone`, and it replaces `by sorry` with `Provider.cone g o ha u`. The statement text is unchanged. `ef725d0e0` touches only the node and the new provider, so nothing under `formalization/` changed and the original source is adapted read-only.

## Source fidelity of the frozen statement

Source: `paper/sections/03-conjugate-points.tex:105–142` (the proof of lem:analytic, first paragraph, and eq:cutoff).

| Source claim | Frozen `GrassmannianYangyang.cone` | Judgement |
| --- | --- | --- |
| u is invariant with expansion ∑_{k≥1} a_k e^{ikθ}, and the coefficients are bounded on compacts | `Expansion u none`: `verticalModes`, `WeakFirstIntegral`, and in every `AngularFrame` measurable `a` that is area-a.e. bounded on each compact `K ⊆ c.U`. The partial sums use `a k` with phase `exp(I*((k+1)*angleCoord))` and are integrated against Liouville | Faithful. Lean mode k+1 with `a k` is the paper's mode k ≥ 1. `bound = none` makes the extra bound clause vacuous. |
| Work in analytic base/angle coordinates, with the chart pairing | `lawOn c u v`: `v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))` | Faithful to the Conventions (ρ lives inside the pairing). |
| u_N = χψ_N u is bounded in ℰ′ by a fixed C² seminorm | ∃ K compact ⊆ Ω, χ_n with tsupport ⊆ K and χ_n = 1 on W ∈ 𝓝 p. A test f with ‖D^j f‖ ≤ b on K for j ≤ 2 gives ‖v(χ_n f)‖ ≤ C b | Faithful, with C independent of n |
| In ξ_θ ≤ −c|ξ|: \|û_N\| ≤ C′(C′N)^N(1+\|ξ\|)^{−N} | `⟪ξ,L (0,1)⟫ ≤ -δ*‖ξ‖ → ‖cutoffFourier v (χ n) ξ‖ ≤ C*(C*n)^n/(1+‖ξ‖)^n` for n ≥ 1 | Faithful. `cutoffFourier` is `localFourier` at `(2π)⁻¹•ξ`, and `cutoffFourier_eq` makes it the pairing with `exp(-I⟪x,ξ⟫)`, which is the paper's negative phase. |
| WF_A(u) avoids ξ(V) < 0 | `⟪ξ,L (0,1)⟫ < 0 → (p, ξ) ∉ analyticWaveFront v` | Faithful. V = ∂θ is the chart direction `L (0,1)`. |

The constant C may depend on c, p and δ. The paper's constant depends on the chart, the coefficient bound and c (and on the base point through χ), so the quantifier order "∀δ ∃C ∀n ξ" matches "C independent of N and ξ". The statement lets χ depend on δ. The paper uses one δ-independent sequence, and the provider builds one too (`product_tests` comes before `intro δ`, and only the constant `Q` depends on δ). The frozen statement is therefore no stronger than the source and no weaker than the consumer needs. The hypotheses `verticalModes`/`WeakFirstIntegral` are not used by the proof (only `h.2.2`). They record the source context (u is invariant), and the consumer GE-S3-positive has them in hand. This is not a defect.

## Mathematical route, checked against the provider

1. **Base area normalization.** `angular_chart_density` takes ρ from `hasSmoothPositiveDensity_riemannianVolume` and shows that the Liouville pushforward through `c.chart L` is Lebesgue with density `A⁻¹·ρ(x)·(2π)⁻¹`, where `A = (area g).real univ`. This is the Conventions' ρ = √det g/(2πA_g). It is derived from `liouville_complex_integral`, `branch_integral` and the uniqueness lemma `map_restrict_source_eq_withDensity_of_forall_integral_eq`. Correct.
2. **Compact coefficient bound.** `local_modes_in_base` pulls the area-a.e. bound on the compact `e.symm '' K ⊆ c.U` back to Lebesgue-a.e. on K. It uses `hmap`, `ae_withDensity_iff'` and the strict positivity of ρ on the chart target, then multiplies by the continuous density bounded on K. This gives `LocallyBoundedModes`, and then `HasPositiveAngularExpansion v L b` with `b k = d·a k ∘ chart⁻¹`. No density multiplies v a second time, which matches node Step 1. Correct.
3. **Mode k+1 and the negative phase.** `HasPositiveAngularExpansion.pairing` uses `exp(I*((k:ℂ)+1)*θ)`, and `mode k t = exp(I*(k+1)*t)`. `separated_sum` splits `⟪e(x,θ),η⟫ = ⟪e(x,0),η⟫ + θ⟪e(0,1),η⟫`. Since `angularFourier ψ t = ∫ exp(-I t y) ψ y`, the angular frequency comes out as `⟪e(0,1),η⟫ − (k+1)`, which is the paper's ξ_θ − k after the index shift. I checked the sign by hand. On the cone, |τ| ≥ c‖ξ‖ + k + 1 (`norm_sum_positive_modes`, with c = min 1 δ ≤ 1). Correct.
4. **Two-derivative bound on a fixed compact.** `order_two_on_compact` integrates twice along V = e(0,1) for each mode (`integral_mode_second_vertical`, weight `primitiveWeight k = −(k+1)⁻²`). It bounds each term by `A‖V‖²R·vol(K)` and sums to a constant `Z = ∑‖primitiveWeight k‖ < ∞`. It does not differentiate the coefficients. K is a fixed compact `e '' (tsupport χ ×ˢ Icc a₀ b₀)` chosen before n. The cutoffs have uniform C² bounds (`uniform_product` from GE-S3-cut's bound for j ≤ 2), and the Leibniz rule (`norm_iteratedFDeriv_mul_le_of_tsupport_subset`) adds the factor 2²·D. The constant is independent of n. Correct; this matches the paper's "C∑k⁻²".
5. **Angular Fourier decay.** `angular_cutoffs_fourier` uses GE-S3-cut's `angularCutoffs`: there are C² bounds, and the order-(n+2) derivative is at most D(Dn)^n. It combines the trivial L¹ bound for |t| ≤ 1 with n+2 integrations by parts for |t| ≥ 1 (`pow_mul_norm_fourier_le_integral_norm_iteratedFDeriv`), which gives (1+|t|)^{n+2}|ψ̂_n(t)| ≤ C(Cn)^n. The sequence is reindexed by `max n 1`. The base transform is bounded uniformly in k and η by the L¹ bound (`bounded_baseTransform`, using a phase of modulus 1). Correct.
6. **One supported sequence in each cone, and the exclusion.** For ξ with ⟪ξ,V⟫ < 0, `exists_negative_cone` gives δ and an open conic Γ ∋ ξ inside the closed δ-cone. The sequence `v_n = cutoffTempered(Φ n)` has dsupport ⊆ K (`localized_support`), equals u on W (`restrictCLM_toDistribution_cutoffTempered`), has order 2 with a uniform constant, and its transform with the outer cutoff η (equal to 1 near K) is unchanged (`localized_fourier`). The decay is multiplied by ‖w‖^n ≤ (1+‖w‖)^n. All of this goes to the accepted criterion `analyticLocal` (GE-S2-WF-local). One Φ serves every cone. Correct; this is the paper's appeal to [SW, Prop. B.2].

Every frozen input cited by a step states the case used: GE-S3-cut supplies uniform low-order and (n+2)-order bounds with a common support and plateau, and GE-S2-WF-local supplies the sequence criterion. I found no property attributed to a frozen definition that does not follow from its body (`cutoffFourier`, `angularFourier`, `mode`, `HasPositiveAngularExpansion` were read at source).

## divByZero advisory

The manifest note says: "reviewer confirms intended Lean meaning of divByZero". The divisions and inverses on the route are:

- `C*(C*n)^n / (1+‖ξ‖)^n` in the frozen statement. The denominator is at least 1, so Lean's `x/0 = 0` never applies and the bound has its intended meaning.
- `A⁻¹` with `A = (area g).real univ` in the density. The provider proves `0 < A` (`area_open_pos`, `measure_ne_top`, `ENNReal.toReal_pos`), so Liouville is a genuine normalization and not a degenerate zero density.
- The Fourier scalings `(2π)⁻¹`, in `cutoffFourier` (`(2π)⁻¹•ξ`) and in `angularFourier` (`(2π)⁻¹*t`), with `Real.pi_ne_zero`/`hπ` used where they are inverted.
- `primitiveWeight k = −((k+1)²)⁻¹`, where k+1 ≠ 0 (`Nat.succ_ne_zero`).
- `C/c` and `B/c^N` with `c = min 1 δ > 0`.

The intended meaning holds everywhere. Advisory resolved.

I could not reproduce the advisory text with `check_blueprint.py --root "$PWD/blueprint" --review GE-S3-cone`. It exited 1 with "module file(s) not found" because it looks for the modules outside the `formalization_Yangyang` lake dir; the log is `formalization_Yangyang/.lake/logs/lead-3-cone-acceptance-review.txt`. I therefore read the frozen statement directly from the committed blob. The divisions in it are exactly those listed above.

## check-names

`check_blueprint.py --root "$PWD/blueprint" --check-names campaign/reviews/lead-3-cone-acceptance.md` exited 1: "40 of 41 name(s) unresolved, 1 found in sources, 0 by Lean probe". The log is `formalization_Yangyang/.lake/logs/lead-3-cone-acceptance-checknames.txt`. The checker does not search `formalization_Yangyang/` or its `.lake/packages` (the same lake-dir problem as above), and it does not handle namespace-relative or `private` names. I resolved every cited Lean name by grepping for its declaration:

- **This package's provider** (`Provider/Paper/Cone.lean`, private): `product_tests`, `angular_chart_density`, `local_modes_in_base`, `order_two_on_compact`, `angular_cutoffs_fourier`, `localized_support`, `localized_fourier`. The provider also defines private copies of `separated_sum`, `uniform_product` and `bounded_baseTransform`, which have namesakes in `WaveFrontSet/Angular.lean`.
- **The original `formalization/` library**: `WeakFirstIntegral`, `AngularFrame`, `cutoffFourier`, `cutoffFourier_eq`, `liouville_complex_integral`, `branch_integral`, `LocallyBoundedModes`, `norm_sum_positive_modes`, `exists_negative_cone`, `integral_mode_second_vertical`, `angularFourier`, `HasPositiveAngularExpansion` (its `pairing` field), `area_open_pos` and `norm_iteratedFDeriv_mul_le_of_tsupport_subset`.
- **TauCeti**: `localFourier`, `hasSmoothPositiveDensity_riemannianVolume`, `map_restrict_source_eq_withDensity_of_forall_integral_eq`, `pow_mul_norm_fourier_le_integral_norm_iteratedFDeriv` and `restrictCLM_toDistribution_cutoffTempered`.
- **Mathlib**: `ae_withDensity_iff'`, `ENNReal.toReal_pos`, `Real.pi_ne_zero` and `measure_ne_top`.
- **This project's frozen modules**: `verticalModes`, `angularCutoffs`, `analyticLocal` and `GrassmannianYangyang.cone`.

`formalization_Yangyang` and `longLine` are a path and a linter name, not declarations. The checker's failure is a tooling limitation, not an unresolved name.

## Findings

No blocking findings.

Non-blocking notes:
- N1 (API, nit): the `bound : Option ℝ` parameter of the frozen `Expansion` is used only with `none` here, so its clause is vacuous. This is harmless, but the clause is noise for readers of this statement.
- N2 (quality, frozen, reported only): the linter flags a `longLine` warning at `Frozen/Paper/Cone.lean:52`. The frozen text cannot change, so no action is needed.
- N3 (tooling): `check_blueprint.py --review` and the brief's "Toolchain and pins" line both fail to locate `formalization_Yangyang`. A skill_issue record is filed.

## Verdict

- GE-S3-cone v1: **PASS** (acceptance, not conditional on any external stub).

## Not checked

- I did not re-run `--lean`, the build, the fingerprints, the hole scan or the joint import. I relied on the manifest's PASS at `bd78753b1`, whose module hashes equal the candidate's.
- I did not run a Lean probe. I did not open the integration logs under `formalization_Yangyang/.lake/logs/integration-analytic/20261214T083337Z/`.
- I did not run a full axiom audit (`--deep`/`remote_verify.py`), as that belongs to the milestone.
- I did not re-review the upstream library lemmas (`analyticLocal`, `exists_negative_cone`, `branch_integral`, `hasSmoothPositiveDensity_riemannianVolume`) beyond their statements as used.
