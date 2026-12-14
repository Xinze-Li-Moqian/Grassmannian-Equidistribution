# Acceptance review: GE-S2-gap v1 (package fourier)

- Reviewer: Dispatch `ctx_05b5118bf2fd`, Task `task_7a7b427ba786`, terminal handle `structworker_0a6f434b-f8df-4c4a-a457-0c001ab7a38b`; claude / claude-opus-5-5 / medium, role reviewer, stage acceptance. Authored nothing in fourier.
- Date: 2026-12-14
- Candidate: d7912064aa23e9512dd409f7fdfa848f9bcc6df4 (contained in main HEAD fe12d5b73628; `git diff d7912064aa23 HEAD` is empty and the working tree is clean for the node, frozen and provider files).
- Verdict: **GE-S2-gap: PASS** (unconditional; no external stubs).

## Hashes

From `campaign_ops.py receipt-hashes --commit d7912064aa23e9512dd409f7fdfa848f9bcc6df4 ...`:

| File | sha256 |
| --- | --- |
| campaign/reviews/lead-3-gap-integration.json | b6bfc0a0c511b38a5c192d9bb792d926f09479f43db4ba194e2c0d1446e57d68 |
| blueprint/nodes/GE-S2-gap.md | 243754b1deb89d20001d8fa6a0962d96160bbebcedf48fb999e1427b8ff5760c |
| formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Gap.lean | c7ac9532f50d26825898eee8b38034886939d032bcfb3a14fd657564c5145906 |
| formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Gap.lean | 54bdbb0c7b4ad0c3d5439e2e9b6b32c8943ac8ca768a2b9531f6d1bdc3d99c99 |
| formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean | 96eae8db606830d09cca4f75ddca762bf7e911279081d4ea8be64c7b2f0ba36d |
| overleaf/sections/02-preliminaries.tex | b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376 |
| paper/sections/03-conjugate-points.tex | 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8 |

The integration manifest hash matches the one quoted in the Task. Rerun of `check_blueprint.py --root blueprint --check-names campaign/reviews/lead-3-gap-integration.json`: `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved` (matches the quoted line). Manifest verdict PASS, all rows PASS or SKIP (baseline, consumer-uses, importers SKIP with stated reasons); `lean` row reports GE-S2-gap `proved`, conditional_on `{}`.

## Findings

1. **Linked type unchanged.** `git diff c65c2be43c34 d7912064aa23` (freeze commit to candidate) on the frozen module shows only the added `import GrassmannianYangyang.Provider.Paper.Gap` and `by sorry` replaced with `Provider.gap`. The theorem type is textually identical; the provider's `gap` has the same type verbatim. Fingerprint n1:00000000eb57c747 recorded = live per manifest.
2. **Chronology.** Provider first committed in 34a62a864 (2026-12-14 02:14), after the freeze c65c2be43 (2026-12-13 21:59); link in 9f787fe89. No provider/helper predates the freeze.
3. **Unconditionality.** The statement has no hypotheses beyond J open, K compact, K ⊆ J; no instance or stub input is used (the surface variables in the frozen file are not referenced by `gap`). Provider has no `sorry`/axiom (manifest `holes` PASS); imports only `Angular.Boundary` and two Mathlib modules.
4. **Source fidelity.** overleaf 02-preliminaries.tex:233–237: "on each compact subarc J′⋐J the kernel and each of its θ-derivatives converge to their values at r=1 uniformly for θ∈J′ and φ∉J." paper 03-conjugate-points.tex:32–35: the denominator stays away from zero for φ∉J, "The kernel and its angular derivatives thus converge uniformly there." The Lean statement: for every open J, compact K ⊆ J and every n, `angularHerglotzDerivative n r (θ−φ) → angularHerglotzDerivative n 1 (θ−φ)` uniformly on K ×ˢ Jᶜ as r → 1⁻. `angularHerglotzDerivative n r t = iteratedDeriv n (s ↦ radialHerglotz r (t + s)) 0` and `radialHerglotz_eq` gives (1 + r e^{it})/(1 − r e^{it}); differentiating in t is differentiating in θ for fixed φ, as in the source. The formalization is slightly more general (arbitrary open J, arbitrary compact K rather than an arc/subarc), which is a faithful strengthening. The measure hypothesis μ_y(J)=0 of the source concerns the integrated statement, not the kernel convergence, and is correctly absent. Uniformity is per order n, matching "each of its θ-derivatives".
5. **Complex-analytic recurrence and chain rule.** `kernelDerivative 0 z = (1+z)/(1−z)`, `kernelDerivative (n+1) z = z·i·(kernelDerivative n)′(z)`, i.e. Q_{n+1} = iz Q_n′, the node's (iz∂_z)^m K. Analyticity off z=1 is by induction (`AnalyticAt.deriv`). `rotate_kernelDerivative` proves `iteratedDeriv n (Q₀ ∘ γ) s = Q_n(γ s)` for γ(t) = z e^{it} wherever γ(s) ≠ 1: γ′(s) = γ(s)·i, so (Q_n∘γ)′(s) = Q_n′(γ s)·γ(s)·i = Q_{n+1}(γ s); the step correctly uses that the induction hypothesis holds on a neighbourhood of s (`eventually_ne` from continuity of γ) to rewrite the n-th iterated derivative before differentiating (`EventuallyEq.deriv_eq`). This is sound and mirrors the verified `kernel_rotation` in Boundary.lean. `angularDerivative_eq` identifies `radialHerglotz r (θ + s)` with Q₀(r e^{iθ} e^{is}) via `angularVector_add`/`angularVector_coe`, giving the closed form whenever r·e^{iθ} ≠ 1, including n = 0 and r = 1.
6. **Exclusion of the pole.** For (r,θ,φ) ∈ [1/2,1] × K × Jᶜ, θ − φ ≠ 0 because φ = θ would put φ ∈ K ⊆ J. `radial_off_diagonal` (r ≥ 0, t ≠ 0 ⇒ r e^{it} ≠ 1: the norm forces r = 1, then injectivity of `angularVector` forces t = 0) excludes the pole. The node's Step 1 phrases this as a positive minimum of |1 − z|; the Lean proof does not need the explicit minimum since it argues via continuity on a compact set, which is equivalent and cleaner.
7. **Compact uniform continuity on [1/2,1].** Continuity on Icc(1/2,1) ×ˢ (K ×ˢ Jᶜ) is proved pointwise as ContinuousAt of Q_n ∘ Z (Z continuous, Q_n analytic at Z(p) ≠ 1), transferred to `angularHerglotzDerivative` on a neighbourhood where Z ≠ 1 — a genuine neighbourhood (not just within the set), so no issue with the boundary. The set is compact (Jᶜ closed in the compact circle). `IsCompact.uniformContinuousOn_of_continuous` then `UniformContinuousOn.tendstoUniformlyOn` at the point 1 ∈ Icc gives uniform convergence along 𝓝[Icc (1/2) 1] 1 = 𝓝[≤] 1 (`nhdsWithin_Icc_eq_nhdsLE`, 1/2 < 1), restricted to 𝓝[<] 1 by monotonicity. Empty K or Jᶜ is handled automatically. The same route as the verified `uniform_herglotz_on_gap` (which uses Icc 0 1); the [1/2,1] choice is harmless.
8. **API / quality.** The provider essentially duplicates `GrassmannianEquidistribution.uniform_herglotz_on_gap` (Boundary.lean:137), whose type is identical; the provider could have been a one-line application of it. This is a minor redundancy (nit), not a defect: the node's Lean correspondence says "adapt", and private helpers are not exported. The frozen module imports `VerticalModes`, `ModeDensity`, `Measures.Borel` (GE-D2-mode statement input) unused by the statement; harmless, recorded only.

## Not checked

- I did not compile the modules or rerun the axiom probe; the reported axioms (propext, Classical.choice, Quot.sound) are taken from the Task and are not recorded in the integration manifest. The manifest `holes` row and `lean: proved` are relied on as mechanical evidence.
- Not a full build: the manifest notes the frozen/provider modules are not reached from the `GrassmannianYangyang` root; remote_verify.py remains the global check.
- Consumer GE-L2.7's use of this statement was not reviewed.
