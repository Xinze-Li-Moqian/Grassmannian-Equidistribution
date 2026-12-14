# Acceptance Review: `fourier-wf-map-acceptance-v1` (`GE-S2-WF-map`)

## Identity and scope

- Reviewer: Dispatch `ctx_5baa391d0d84`, Task `task_ded0c49434da` (Orca session e36748f3-93d1-41ea-8de9-a126733fd2f3; terminal handle structworker_596d71df-8987-4baf-a09e-36da5a232f24, which is not a `term_…` handle, so the Dispatch id is the registered identity used in the Review log).
- Agent/model/effort: claude / claude-opus-5-5 / medium; role reviewer; stage acceptance.
- Assigning lead: Lead 7 (Task task_5dbc3fe000c8, Dispatch ctx_c7d0b222b5f9; review Run run:run_725f39f66e37).
- Independence: I authored nothing in the fourier package and made no proof contribution.
- Scope: acceptance of GE-S2-WF-map (step, formalized, unconditional, layer paper).

## Reviewed candidate

Candidate commit on formalize-thm11:

79e2df151856f8bcb17de08d07f6323c1791fa43

File hashes, computed by `campaign_ops.py receipt-hashes --commit 79e2df151856f8bcb17de08d07f6323c1791fa43 ...`:

- sha256 673eeaff75f57ddc0162b2cc13ca305af7d9c2f76df7051cbfd65dbac7f5c9eb  blueprint/nodes/GE-S2-WF-map.md
- sha256 5b953086cf2ba6bce874d620e549c3ee289d75668622cf15d9e91272a25c567d  blueprint/nodes/GE-D2-wave.md
- sha256 5d43cdf810b689cacf0682f209598777ecf532158ff8f2fb8a56f4301ec0359d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticMap.lean
- sha256 6cef82fe77cc7aa1a1308aa8fda0e18149de201c8dd22a6194ea482880e6147b  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticMap.lean
- sha256 370027379c8e5b59aae2b9b87688b58881b1eee50c8ef7eca29bf2d01b02cdcc  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AnalyticWaveFront.lean
- sha256 a913fbb9c623154db0f8dd4b2450dfcfed77f013248520121393f3ce754a687f  campaign/reviews/fourier-wf-map-integration.json
- sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
- sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex

`git diff --stat 79e2df1` over the node, frozen and provider files gave empty output in the working tree before I appended the Review log line.

Mechanical evidence reused, not repeated: the integration manifest campaign/reviews/fourier-wf-map-integration.json (schema campaign-integration-manifest/v2) has verdict PASS, `failed: []`, `conditional_on: {}`, and lean state `GE-S2-WF-map: proved`. It was generated at commit

ae91e41f151343f598173c0061964a60fa4a231d

and the candidate 79e2df1 only adds that manifest. I did not run lake build.

## Verdict

| Node | Lean target | Verdict |
| --- | --- | --- |
| GE-S2-WF-map | `GrassmannianYangyang.analyticMap` (provider `GrassmannianYangyang.Provider.analyticMap`) | **PASS** (unconditional) |

## Findings

### F1. Source fidelity: PASS

Source overleaf/sections/02-preliminaries.tex:276-281 (inside lem:analytic-wavefront, line 260) says, verbatim: "For an analytic diffeomorphism $f:Z'\to Z$ one has \[ \WF_A(f^*u)= \{(x,(D_x f)^*\xi):(f(x),\xi)\in\WF_A(u)\}. \]" paper/sections/02-preliminaries.tex:249-256 says "The analytic wavefront set transforms covariantly under analytic diffeomorphisms" and cites SW Section 2.3 and Appendix C.

The frozen statement assumes `restrictCLM u = e^* w` on an open `U ≤ Ω`, with `e` smooth both ways and analytic at `p` and `e.symm` analytic at `e p`. For `p ∈ U` it concludes `(p, ξ) ∈ WF_A u ↔ (e p, (D(e⁻¹)_{e p})† ξ) ∈ WF_A w`. Because `(D(e⁻¹)_{e p})†` inverts `(De_p)†`, `ζ = (De_p)† ξ'` exactly when `ξ' = (D(e⁻¹)_{e p})† ζ`, so this is the source's set equality read pointwise at x = p and restricted to `U`. Wavefront is local, so the global diffeomorphism case follows by covering. The convention matches GE-D2-wave ("Under analytic chart pullback by f use (x,Df(x)ᵀη) for (f(x),η)"). Both sides exclude zero covectors through the definition of `analyticWaveFront` (`chartAnalyticWaveFrontSet`: `p ∈ Ω ∧ ξ ≠ 0 ∧ ¬IsAnalyticDirection`). The statement review (ctx_40dcd2d61c14, campaign/reviews/fourier-wavefront-statement-v1.md) already passed this. I agree, and the frozen statement has not changed since then (see F4).

The node's prose statement matches the source formula word for word up to notation: "WF_A(f*w)={(x,(Df_x)ᵀξ) : (f(x),ξ)∈WF_A(w)}".

### F2. Mathematical correctness of the blueprint proof: PASS

- Step 1: Uses B = D(e⁻¹)(q) and A*B* = B*A* = I. Witnesses come from the GE-D2-wave criterion. This is correct and matches `exists_shifted_witness` and `separatedCone` in the provider.
- Step 2: The phase is i⟨e(x),η⟩ − i⟨x,ξ⟩ with gradient De(x)*η − ξ. At p it vanishes only for η = B*ξ. Compactness of the normalized frequencies gives the bound c(|η|+|ξ|) outside a conic neighborhood of Γ with |η| comparable to |ξ|. This is correct and matches the separated-cone conclusion `c(‖η‖+‖ζ‖) ≤ ‖(De_p)†ζ − η‖`.
- Step 3: Uses Ehrenpreis-type cutoffs and integration by parts with Cauchy estimates, giving C(CL)ᴸλ⁻ᴸ. This is the standard nonstationary-phase argument and is correct. The Lean code uses a lattice-expansion and conic-summation route (`exists_lattice_expansion`, `conic_product_estimate`, `analytic_bound_of_hasSum`) instead of a direct Fourier-inversion integral. This is the same estimate organized discretely. It is a legitimate formal variant, and the node's Lean correspondence names it.
- Step 4: Reverses the implication by pulling back by e⁻¹ on V = e(U), using the analyticity of e⁻¹ at q and A*η₀ = ξ₀. This is correct and matches the provider's `heq` and `compCLMOfOpenPartialHomeomorph_symm_apply_apply`.
- Nit (prose only): Step 2 writes "The distributions χ_L u have uniformly bounded order and support" but then uses ŵ_L. The localized distribution is w (the target), so "u" should read "w". This is cosmetic and does not affect the argument or the Lean code.

### F3. Reuse rule msg_54c1f3f45341 and API: PASS

- The provider's direct imports are WaveFrontSet.Analytic.LatticeExpansion, NonstationaryPhase, Witness, Analysis.Fourier.ConicSummation and two TauCeti modules. It does not import GrassmannianEquidistribution...Analytic.ChangeOfVariables or ...Analytic.Pullback. The direct imports of those four GE modules do not name either of them. I checked direct imports only; the full closure is covered by the manifest's import-closure and joint-import checks.
- The provider does not call `mem_chartAnalyticWaveFrontSet_iff_of_pullback`, `IsAnalyticDirection.pullback_cutoffs`, `pullback_estimate`, `restrict_cutoffs` or `isAnalyticDirection_restrict_iff`. Instead it ports their bodies as private theorems: `separatedCone`, `hasAnalyticCutoffs_of_restrict`, `pullbackAnalyticCutoffs` (a fused port of `pullback_estimate` + `pullback_cutoffs`), `mem_analyticWaveFront_of_pullback`, `isAnalyticDirection_of_restrict_domain` (one direction of `isAnalyticDirection_restrict_iff`) and `analyticMap`. These are stated against `analyticWaveFront`. This is the "rewrite or adapt, not link or wrap" mode the owner asked for, and the node's Lean correspondence states it accurately.
- API: the public provider surface is the single theorem `Provider.analyticMap`, with the frozen statement's exact signature. The helpers are private. The frozen body is exactly `Provider.analyticMap u`.
- Nit (frozen file, not a fault of the provider): the frozen module GrassmannianYangyang/Frozen/Paper/AnalyticMap.lean still has `public import ...WaveFrontSet.Analytic.ChangeOfVariables`, which has been there since the statement candidate e2c5894. This re-exports the original `mem_chartAnalyticWaveFrontSet_iff_of_pullback` to consumers such as GE-L2.9. The rule covers the provider, which complies. A future interface revision could narrow this import, presumably to the TauCeti module that defines `compCLMOfOpenPartialHomeomorph`; I did not verify which module that is. No action is required for this acceptance.
- Nit (frozen interface): the hypothesis `AnalyticAt ℝ e.symm (e p)` follows from `AnalyticAt ℝ e p` and invertibility (analytic inverse function theorem), so consumers must supply a redundant hypothesis. This is harmless and frozen.

### F4. Freeze/provider chronology: PASS

From `git log` on the node, frozen and provider files:

- The frozen statement was created in commit e2c58945e8b6c85437450b6c607a4d6a4844eea6 (2026-12-13 20:18 -0500), with body `by sorry`.
- The statement review was published in fa229faf595874ce6ee223728e87b5d34ced928d (20:34).
- The freeze was in dccd9863df93a770ceac7bfd9f523c55c862e821 (2026-12-13 20:36 -0500), fingerprint n1:00000000ba872eac.
- The expansion was in a36866be9744a4476e9faf66ea150d8c5fdfe5a3 (2026-12-14 01:16).
- The provider's first and only commit is cebcedd79498adac7ec0286fd072981f7516df4d (2026-12-14 02:07 -0500), which is after the freeze.
- The link was in ae91e41f151343f598173c0061964a60fa4a231d (02:08). Its diff on the frozen file only adds `import GrassmannianYangyang.Provider.Paper.AnalyticMap` and replaces `by sorry` with `Provider.analyticMap u`, so the statement is unchanged.
- Since the freeze, the node diff (dccd986..79e2df1) changes only status, layer/provider front matter, the Proof section and the Lean correspondence. The Statement and Conventions sections are unchanged.

## Not checked

- I did not run lake build, the axiom check or remote_verify.py. Compilation, holes, linters, fingerprints and import closure are taken from the PASS manifest.
- I did not check the transitive import closure of the provider by hand beyond the direct imports of its four GE imports.
- I did not check the internal correctness of the library lemmas the provider calls (`exists_lattice_expansion`, `conic_product_estimate`, etc.); they are compiled library code.
- GE-L2.9 consumer usage is out of scope.
- No package-internal children were frozen without a statement review; GE-S2-WF-map has no proof inputs.
