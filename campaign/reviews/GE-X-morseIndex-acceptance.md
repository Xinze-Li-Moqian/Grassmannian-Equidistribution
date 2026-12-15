# Acceptance review: GE-X-morseIndex v1

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance. Registered identity `ctx_2cfb03638fc2` (Dispatch). Task `task_e39d91988a11`; Orca session `orca_session_id:73d6f8d7-986a-4a02-9f99-95990dd32f54`; terminal handle `structworker_3734e929-7468-4af1-8525-c9cd5b14fc2b`.
- Assigning lead: Lead 11 (source Task task_fbf7e30c7a21, Dispatch ctx_edc0242cca7e). Independent copy goes to paper coordinator Run `run:run_cef001381d97`.
- Independence: I authored nothing in the literature package and appear in none of its recorded launches. I am not the statement reviewer (`ctx_3014a426f9a7`).
- Date: 2026-12-14.

## Verdict

**GE-X-morseIndex: PASS.** The proof is complete and unconditional. The integration manifest has `conditional_on: {}` and `lean: proved`, so no external stubs are involved.

## Reviewed bytes

Candidate commit `7016b06e3a476ddc84d6644edded0f8ebc73fc36` (formalize-thm11). The working tree has no diff from it on the node, frozen and provider files.

```
commit 7016b06e3a476ddc84d6644edded0f8ebc73fc36
sha256 dbc8b8bc90aa07e35c89efde4bc066ac1aaf77d6ae8aa28c26db3fc8f89568a6  blueprint/nodes/GE-X-morseIndex.md
sha256 4ab8951d93e68960dff78df29ea0f853e01e609a8e33f0bb7933eab96d7e36b9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean
sha256 68b4bf97ea4da474ae1b09998f85a38c9df0a5213fbb3edc7506af04507499b0  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MorseIndex.lean
sha256 5966a5c846d1e7e2d32a8e38f5e9bad8174c6175e61258e2c9cf67c1913ea8db  formalization_Yangyang/GrassmannianPorted/Paper/External/MorseIndex.lean
sha256 c7d30320f273a8475d73b68a565e3828c1d1934b46771e09939ae59a8e764134  campaign/reviews/literature-integration-GE-X-morseIndex.json
(computed by: campaign_ops.py receipt-hashes --commit 7016b06e3a476ddc84d6644edded0f8ebc73fc36 blueprint/nodes/GE-X-morseIndex.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MorseIndex.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MorseIndex.lean formalization_Yangyang/GrassmannianPorted/Paper/External/MorseIndex.lean campaign/reviews/literature-integration-GE-X-morseIndex.json)
```

The first three hashes and the manifest hash equal the ones in the brief.

## Mechanical evidence reused (not repeated)

- `campaign/reviews/literature-integration-GE-X-morseIndex.json` (sha256 above) has verdict PASS at commit `22e894e0cf5c…`. That commit descends from the formalization commit `09b3d0ff8dab…` and is an ancestor of the candidate. `git diff --stat 22e894e0cf 7016b06e3a` shows no change to the node or to `formalization_Yangyang/`.
- Its checks report the following: lean `proved`; fingerprint recorded = live `n1:00000000a981ca77`; `freeze-to-current`, `review-chronology`, `provider-chronology`, `import-closure`, `holes`, `quality`, `joint-import` and `config-pins` all PASS.
- I ran no build, as instructed.

## Checks I ran

- **Name check.** I ran `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-X-morseIndex.md --import GrassmannianYangyang.Provider.Paper.MorseIndex` from `formalization_Yangyang/`. It exited 0 with `OK check-names: 1 file(s), 25 distinct name(s), 25 found in sources, 0 by Lean probe, 0 unresolved`. The log is `formalization_Yangyang/.lake/logs/acceptance-morseIndex/check-names-node.log`, sha256 `92f52430eb1c0768fd02c3923403649e6aae5611dc69fc3155a4ed0141908bdb`. The two cited reports (statement review and integration manifest) carry no `OK check-names` line of their own.
- **Source.** I downloaded `https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf` myself. Its `shasum -a 256` is `58a266e9668ef2268ff14044c30f1975a029a76c8ca3e7479ef59ebebffd80e6`, which equals the node's checked hash. I extracted PDF pages 113–118 with Ghostscript `txtwrite`.
- **History.** I ran `git log` on the node, frozen, provider and `Library/Jacobi/NormalFrame.lean` files.

## Findings

1. **Source fidelity: OK.** The text I extracted contains Definition 3.7.14 ("Let γ : [a,b] → M be a geodesic segment, and let H1(γ) be the Sobolev space of vector fields along γ …"). It also contains the definition "Ind(γ) = dimV(γ) … subspace of H1_0(γ) with maximal dimension so that the index form Iγ is negative definite", and Theorem 3.7.18 with "Ind(γ) = Σ_{t_j∈(a,b)} dim J(γ|[a,t_j])". So Ind(γ) > 0 holds iff some Y ∈ H¹₀(γ) has I_γ(Y,Y) < 0, and that holds iff some interior t_j is conjugate. This is exactly the frozen biconditional, with the right endpoint excluded (`∃ t ∈ Ioo a b`).
   - The frozen statement (`External.MorseIndex`) is byte-identical to the reviewed `formalization/GrassmannianEquidistribution/Paper/External/MorseIndex.lean` (sha256 d1952ddc…). Only a two-line port header and the import paths differ.
   - The specializations narrow PSU's theorem without changing its sense: dimension 2, a closed connected M, a smooth metric, a complete unit-speed geodesic, a parallel orthonormal frame, and C fixed only on [a,b]. The node's Conventions state them.
   - I agree with the statement review's analysis of the curvature sign and of the frame isomorphism H¹₀((a,b))² ≅ H¹₀(γ) (its findings 6–7).
   - The node's Statement prose matches the Lean predicate clause by clause.
2. **Mathematical route: correct.** The proof is the classical surface argument, in five steps.
   - Step 1 rotates to the adapted parallel frame (γ̇, E), with C_ij = e_i e_j K and K = Scal/2 = the Gaussian curvature.
   - Step 2 uses an orthogonal change of components: segmentIndex = ‖∇U₀‖² + dirichletIndex(K, U₁). Both directions of the existence equivalence are right; the converse takes V_i = e_i u.
   - Step 3 builds the normal Jacobi field J = jE with j'' = −Kj, j(a) = 0 and j'(a) = 1.
   - Step 4 (forward): a conjugate V on [a,c] is normal, because ⟨V,γ̇⟩ is affine and vanishes at a and c. Uniqueness then gives V = αJ, so j(c) = 0, and j'(c) ≠ 0 also by uniqueness. The truncation u = j·1_[a,c] lies in W^{1,2}_0 with zero energy. Its pairing with a bump h (h(c) = j'(c)) is j'(c)² > 0. So H − rU is negative for r = (|Q(H)|+1)/j'(c)². The algebra checks: Q(H − rU) = Q(H) − 2r·j'(c)² = Q(H) − 2(|Q(H)|+1) < 0.
   - Step 5 (reverse): with no interior conjugate point, j ≠ 0 on (a,b). The Picone identity φ'² − Kφ² = (φ²j'/j)' + j²((φ/j)')² holds on the support of each test φ. That support is compact in (a,b), so the boundary term integrates to 0 and Q(φ) ≥ 0. Density of test functions (`dirichletIndex_neg_iff`) then extends this to W^{1,2}_0.
   - No gap. Steps 4 and 5 identify conjugacy of t with the vanishing of j at t correctly in both directions.
3. **Proof completeness / correspondence: OK.** The provider's private lemmas follow the five Steps one for one:
   - `parallel_normal_frame_reduction` and `rotated_frame_curvature` are Step 1.
   - `segmentIndex_eq_add_dirichletIndex` and `exists_segmentIndex_neg_iff` are Step 2.
   - `normal_jacobi_scalar_data` is Step 3.
   - `interior_conjugate_gives_zero`, `truncated_jacobi_w1p0_zero_energy`, `exists_bump_test_at_point` and `scalar_dirichlet_neg_of_interior_zero` are Step 4.
   - `no_interior_conjugate_gives_ne_zero`, `scalar_jacobi_square_pointwise` and `scalar_index_nonneg_of_ne_zero_Ioo` are Step 5.
   - The main `morseIndex` composes them exactly as the Outline says. Every declaration the blueprint cites is used in the provider, and the name check resolves all 25 cited names.
   - `proof_inputs: []` is right: the proof uses only the TauCeti and project Jacobi/Sobolev library, and no other frozen node.
   - The provider has no `sorry`, `admit` or `axiom` (my grep agrees with the manifest's `holes` check).
4. **Frozen inputs and definitions: OK.** The statement uses TauCeti's `IsConjugateOn` (unfolded: endpoints in s, a ≠ b, a Jacobi field on s vanishing at both and nonzero somewhere). Steps 4 and 5 use exactly these properties. `SmoothMetric` (GE-D1-metric) supplies the Riemannian bundle; `HasConjugatePoints` (GE-D1-jacobi) is imported but is not needed by this statement. The statement review already noted this.
5. **Chronology: OK.**
   - The statement was frozen at `7b40f031a` (2026-12-13 17:01).
   - The provider was first committed at `a997f93b9` (2026-12-14 22:26) and linked at `09b3d0ff8`. The link diff only adds the provider import and replaces `by sorry` with `GrassmannianYangyang.Provider.morseIndex B M`.
   - `Library/Jacobi/NormalFrame.lean` was first committed at `832fb4b72` (2026-12-13 21:54), also after the freeze, and is a shared project library rather than package-only Lean.
   - No provider or helper predates the freeze.
6. **API: OK.**
   - The provider exposes one public theorem with the frozen signature; all helpers are `private`.
   - The unused instance hypotheses (`CompactSpace`, `SecondCountableTopology`, `ConnectedSpace`) come from the frozen signature and are harmless.
   - The private helper `scalar_index_nonneg_of_ne_zero_Ioo` (Picone nonnegativity) and the truncation lemmas are generic one-dimensional facts that other packages could reuse. Promoting them to the library is optional, not required.
7. **Minor (non-blocking): stale wording in the node's Lean correspondence.** It still says "Detached provider … Once reclassified and linked, the frozen body `by sorry` becomes `:= Provider.morseIndex B M`". At the candidate the frozen body is already linked. The "Key reused declarations" list names `IsJacobiFieldOn.inner_curveVelocityWithin_eq`, while Step 3 cites `…inner_alongCurveWithin_curveVelocityWithin_eq`. The provider uses both, so the list is merely incomplete. Suggested coordinator edit: reword the first paragraph to the linked state. This does not affect the verdict.

## Not checked

- No build or `#print` probe of my own. The `proved` status, fingerprint, holes, linters and chronology rest on the integration manifest, whose bytes I hashed.
- I did not read every tactic line of the 975-line provider. Lean's kernel guarantees the proof; I compared the declaration statements and the main composition with the blueprint.
- I did not check the paper or Overleaf lines (`02-preliminaries.tex`) separately beyond the statement review's reading.
- PSU page numbering: I confirmed the quoted text on PDF pages 113–118 but did not re-map each printed page number.
