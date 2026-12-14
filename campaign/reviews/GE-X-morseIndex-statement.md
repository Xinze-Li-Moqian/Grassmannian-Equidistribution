# Statement review: GE-X-morseIndex v1

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage statement. Registered identity `ctx_3014a426f9a7` (Dispatch). Task `task_1d8a8ffd338f`; Orca session `orca_session_id:8afc9381-f217-468c-85b1-fe63288cf686`; terminal handle `structworker_06c9ea05-fed3-4a57-a53c-16ffcddb1f59`.
- Independence: I authored nothing in the literature package. Package authors recorded in launches are codex/gpt-6.3-astra (ctx_f2436e50323e, ctx_621695412063).
- Assigning lead: Run `run:run_ddd112c20fc9` (source Task task_4932eea95e05, Dispatch ctx_ecf3b2e00f26). Copy to paper coordinator Run `run:run_cef001381d97`.
- Scope: the statement only (external stub). This is no proof verdict, and it does not freeze anything.
- Date: 2026-12-13.

## Verdict

**GE-X-morseIndex: PASS.**

## Reviewed bytes

Candidate commit `1cc9fe37b2307ec56156172403bba89330704e66` (formalize-thm11). The working tree has no diff from this commit on the three candidate files.

```
commit 1cc9fe37b2307ec56156172403bba89330704e66
sha256 f4c9c928a4510a3c288643dbe1436a93538e6a146be5ca28a7eb39a318145241  blueprint/nodes/GE-X-morseIndex.md
sha256 15d9a948a06d22b70eb3e0cbb2cbf119707a494e9533a584625e0a24c391ce98  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean
sha256 d1952ddc3ee92b990b7d5a3fd87594f52144e5087e6c7186614d044c6a020556  formalization/GrassmannianEquidistribution/Paper/External/MorseIndex.lean
sha256 a907e99e57b7131b011d3df322917fc37b94e1558b084cf9d8d959f1af8ec632  blueprint/nodes/GE-D1-jacobi.md
sha256 afac38d3c98f76fc0e76cc547a56df06d4e097dc8b821c97fc27e6a480c2ee86  blueprint/nodes/GE-D1-metric.md
(computed by: campaign_ops.py receipt-hashes --commit 1cc9fe37b2307ec56156172403bba89330704e66 blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization/GrassmannianEquidistribution/Paper/External/MorseIndex.lean blueprint/nodes/GE-D1-jacobi.md blueprint/nodes/GE-D1-metric.md)
```

Source: I downloaded `https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf` myself. Its `shasum -a 256` is `58a266e9668ef2268ff14044c30f1975a029a76c8ca3e7479ef59ebebffd80e6`, which matches the node. I extracted the text with Ghostscript `txtwrite` (PDF pages 95–120). The book's pages 97–100 are PDF pages 115–118.

## Mechanical receipts

- `python3 …/check_blueprint.py --root ../blueprint --no-build --review GE-X-morseIndex`, run in `formalization_Yangyang/`, exited 0 with `[statement checked]`. Its output has sha256 `6f37c636356635c33b0a100309f23b5bb3be58b11921b10f424e25dca0db78f1`, byte-identical to the supplied `.lake/logs/jacobi/morse-review-candidate.log` (same sha256). The theorem print has zero `⋯` and no fallback marker. Its type is `∀ B … M [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M], GrassmannianEquidistribution.External.MorseIndex B M`, with universes `u, v` and the smooth model `modelWithCornersSelf ℝ B` at `⊤`.
- The checker print stops at the predicate name, so I made a targeted statement-only record: `#print GrassmannianEquidistribution.External.MorseIndex` and `#print …segmentIndex`, with `pp.proofs false` and `pp.funBinderTypes true`, run through `lake env lean` against the built oleans (exit 0). The output (scratchpad, sha256 `ed40e672aa6221540971f31e793b8a476e07238b582529be6b912e043300aa75`) has exactly one `⋯`: the elided proof field `is_open'` of `{ carrier := Set.Ioo a b, is_open' := ⋯ }`. That is a proof, so the record is complete. I also printed the constituent definitions `W1p0`, `w1p0Submodule`, `W1p`, `W1p.gradient`, `W1p.value`, `BoundedContinuousFunction.mulLpL`, `IsConjugateOn`, `IsJacobiFieldOn`, `IsGeodesicCurve(On)`, `curveVelocity`, `CovariantDerivative.curvatureOperator` and `SmoothMetric`, and read `alongCurve` (TauCeti `AlongCurve/Basic.lean:184`) and `curvatureTensor_apply` (`Curvature/Tensor.lean:166`).
- `--check-names`: this report cites no packet or report that carries an `OK check-names` line, so nothing applied.

## Source quotations (PSU 2022 author edition, PDF sha256 above)

- §3.7.1, p. 90: "Let (M,g) be a Riemannian manifold, and let γ : [a,b] → M be a geodesic segment." "Below we write D = ∇_{γ̇(t)} for the covariant derivative along γ(t) and use the curvature operator R_γJ := R(J,γ̇)γ̇ where R(X,Y)Z is the Riemann curvature tensor of (M,g)." Lemma 3.7.2: "D_t²J(t)+R_γJ(t)=0". The proof (p. 91) uses "D_tD_sW−D_sD_tW=R(∂_tγ,∂_sγ)W".
- Def. 3.7.4, p. 91: "γ(a) and γ(b) are conjugate along γ if there is a nontrivial Jacobi field J : [a,b] → TM along γ satisfying J(a) = J(b) = 0."
- Def. 3.7.14, p. 97: "Let γ : [a,b] → M be a geodesic segment, and let H¹(γ) be the Sobolev space of vector fields along γ equipped with the norm ‖Y‖_{H¹(γ)} = (∫_a^b (|Y(t)|² + |D_tY(t)|²) dt)^{1/2}. Define H¹₀(γ) = {Y ∈ H¹(γ); Y(a) = Y(b) = 0}. The index form of γ is the bilinear form I_γ(Y,Z) = ∫_a^b (⟨D_tY,D_tZ⟩ − ⟨R_γY,Z⟩) dt defined for Y,Z ∈ H¹₀(γ)."
- p. 99: "Ind(γ) = dim V(γ), Ind₀(γ) = dim V₀(γ), where V(γ) (resp. V₀(γ)) is a subspace of H¹₀(γ) with maximal dimension so that the index form I_γ is negative definite (resp. negative semidefinite)."
- Thm. 3.7.18, pp. 99–100: "Let γ : [a,b] → M be a geodesic segment. Then there are at most finitely many times a < t₁ < … < t_N ≤ b so that γ(t_j) is conjugate to γ(a) along γ. The indices Ind(γ) and Ind₀(γ) are finite, and they satisfy Ind(γ) = Σ_{t_j∈(a,b)} dim J(γ|[a,t_j]), Ind₀(γ) = Σ_{t_j∈(a,b]} dim J(γ|[a,t_j])."
- Also relevant, Prop. 3.7.17, p. 99: "If γ : [a,b] → M is a geodesic segment having an interior point conjugate to γ(a), then there is X ∈ H¹₀(γ) with I_γ(X,X) < 0".

## Findings, one by one

1. **Derivation from the source.** Ind(γ) > 0 holds iff some Y ∈ H¹₀(γ) has I_γ(Y,Y) < 0: such a Y spans a negative-definite line, and conversely a nonzero negative-definite subspace contains one. By the first equality of Thm. 3.7.18, Ind(γ) > 0 holds iff some t_j ∈ (a,b) is conjugate to a, because each dim J(γ|[a,t_j]) ≥ 1 by Def. 3.7.4. So the biconditional is exactly what the source proves, with the right endpoint excluded. The forward direction is also Prop. 3.7.17. OK.
2. **Right endpoint excluded.** Lean has `∃ t ∈ Set.Ioo a b, IsConjugateOn … γ (Set.Icc a t) a t`, which uses the open interval, so this is the strict index Ind and not Ind₀. A conjugacy at b alone gives no negative direction, as the Normalization says. OK.
3. **Conjugacy predicate.** The predicate `IsConjugateOn I γ s a b` unfolds to `a ∈ s ∧ b ∈ s ∧ a ≠ b ∧ ∃ V, IsJacobiFieldOn I γ V s ∧ V a = 0 ∧ V b = 0 ∧ ∃ t ∈ s, V t ≠ 0`, with s = Icc a t. That is PSU Def. 3.7.4 on γ|[a,t]. `IsJacobiFieldOn` asks for C² regularity within s, the geodesic condition on s and `D²V + R(V,γ̇)γ̇ = 0` with within-derivatives. PSU asks for a smooth Jacobi field, which is equivalent: a C² solution of this linear ODE along the smooth geodesic is smooth. `UniqueDiffOn (Icc a t)` holds for a < t, so the within-derivatives are not junk. OK.
4. **Both Dirichlet traces.** The domain is `Fin 2 → W1p0 volume ⟨Ioo a b, _⟩ 2`. Here `W1p0` is the closure of the test-function range in W^{1,2}(Ioo a b) (`(W1p.ofTestFunctionₗ mu Omega p).range.closure`), i.e. H¹₀((a,b)), and both endpoint traces vanish. Both components lie in it, which is H¹₀(γ) after the frame. OK.
5. **The quadratic form (segmentIndex).** `Σ_i ‖W1p.gradient (V i)‖² − Σ_{i,j} ⟪mulLpL (volume.restrict Ioo a b) 2 (C i j) (value V_i), value V_j⟫`. In L²((a,b)) these are Σ∫_a^b|V_i'|² (weak derivative, real-valued gradient) and Σ∫_a^b C_ij V_i V_j. The measure is restricted to (a,b), so the values of C outside [a,b] do not matter; C is fixed only on Icc a b, which suffices. OK.
6. **The exact usual specialization.** Write Y = Σ V_i P_i with (P_0,P_1) parallel and orthonormal on [a,b]. Then D_tY = Σ V_i' P_i, so |D_tY|² = Σ|V_i'|², and ⟨R_γY,Y⟩ = Σ V_iV_j⟨R(P_i,γ̇)γ̇,P_j⟩ = Σ C_ij V_iV_j. This gives I_γ(Y,Y) = segmentIndex C V. The map V ↦ Y is an isomorphism H¹₀((a,b))² ≅ H¹₀(γ), since dim M = 2 (`finrank ℝ B = 2`) and the frame is a basis of every T_{γ(t)}M. The frame spans all of TM, not only the normal bundle, which matches PSU's H¹(γ) of all vector fields. Lean requires P_i smooth (`ContMDiffAt … ∞`) and parallel (`alongCurve (leviCivitaConnection) γ (P i) t = 0`) at each t ∈ Icc a b, and orthonormal on Icc a b. These hypotheses can be met: parallel transport along the complete geodesic gives such a frame. OK.
7. **Curvature sign.** `curvatureOperator X Y σ = ∇_X∇_Yσ − ∇_Y∇_Xσ − ∇_{[X,Y]}σ`, and `curvatureTensor_apply` identifies the pointwise tensor with it. PSU's convention D_tD_s − D_sD_t = R(∂_t,∂_s) is the same. The Lean Jacobi equation `D²V + R(V,γ̇)γ̇ = 0` matches PSU Lemma 3.7.2 term by term, and C_ij = ⟨R(P_i,γ̇)γ̇,P_j⟩ is PSU's ⟨R_γP_i,P_j⟩. On a surface this gives C_ii = K(1 − ⟨P_i,γ̇⟩²) with K the Gaussian curvature, so I_γ = ∫|DY|² − K|Y^⊥|², the classical sign. OK.
8. **Hypotheses.** PSU assumes only a Riemannian manifold and a geodesic segment. The stub adds: M closed (compact, T2, second countable), connected, of dimension 2, with a smooth metric (`SmoothMetric` = `ContMDiffRiemannianMetric … ⊤`); γ a complete geodesic on ℝ with unit speed; a < b. Each addition only weakens the claim, so it is a specialization. No hypothesis PSU needs is missing: the geodesic is smooth (`IsGeodesicCurve` gives C² plus the geodesic equation, and smoothness follows) and the metric is smooth. OK.
9. **Normalization notes.** The node states every change: the sign of the first index only, the frame transfer to two components, the right endpoint excluded, weak derivatives with both traces zero, and a frame of any orientation that need not contain γ̇. Each is correct. The node is explicit that the manuscript does not cite PSU and that PSU is a project substitute; this is honest. The manuscript text (`paper/sections/02-preliminaries.tex:50-55`) uses the index theorem in the same sense. OK.
10. **The node Statement against Lean.** The prose Statement matches the elaborated predicate clause by clause. That includes C_ij bounded continuous on ℝ and constrained only on [a ≤ s ≤ b], V ∈ H¹₀((a,b);ℝ)², and conjugacy along γ|[a,t] for t ∈ (a,b). The node's Lean correspondence block copies the predicate body accurately. OK.
11. **Notes, not defects.** (a) The library predicate `HasConjugatePoints` (GE-D1-jacobi) is not used here. The stub uses the underlying `IsConjugateOn` on a segment, which is the right primitive for PSU's segment notion and agrees with GE-D1-jacobi's Lean correspondence. Linking full-line conjugacy to segment conjugacy is the consumer's job (GE-S2-segment). (b) The frozen file sits at `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean`. The brief's "not found" refers to the main checkout's relative lookup, and the file exists at the candidate commit. (c) The theorem asks for `[CompactSpace M] [SecondCountableTopology M] [ConnectedSpace M]` but not `finrank = 2`; dimension 2 is the first premise of the predicate, which is equivalent.

## Not checked

- No proof verdict; the stub stays an open external obligation.
- I did not unfold `alongCurve`'s chart construction or `curvatureValue` (private) beyond the library lemmas `alongCurveWithin_univ` and `curvatureTensor_apply`. I relied on their docstrings and these lemmas for the meanings "covariant derivative along γ" and "pointwise curvature tensor".
- I did not check that `SmoothMetric` supplies `IsContMDiffRiemannianBundle` with the intended metric beyond the successful elaboration.
- I did not check the Overleaf lines `overleaf/sections/02-preliminaries.tex:90-97` separately.
- There was no shared rebuild, as instructed. The targeted `#print` record is kept in my session scratchpad, not under `.lake/logs/`, because this assignment owns no other files.
