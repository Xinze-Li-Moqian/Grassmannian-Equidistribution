# Acceptance review: fourier / GE-S2-Fourier (transport modes)

- Reviewer: Dispatch `ctx_274e41bae513`, Task `task_cbe6954805c8`, Orca session `orca_session_id:f5aadd91-efb8-437c-94ff-2269d082b167` (terminal env `structworker_2571ad94-f516-433e-8cd5-736413c57cc2`); claude / claude-opus-5-5 / medium; role reviewer, stage acceptance. I authored nothing in the fourier package, its inputs or its stubs.
- Assigning lead: Lead 7 (review Run `run:run_725f39f66e37`); paper coordinator Run `run:run_cef001381d97`.
- Date: 2026-12-14
- Candidate: `78b261e611847be8135f451eaf169333168e5dc8` (branch formalize-thm11). Working tree shows no diff against the candidate for `blueprint/nodes/GE-S2-Fourier.md` or `formalization_Yangyang/GrassmannianYangyang/` (`git diff --quiet` exit 0).

## Verdict

| Node | Verdict |
| --- | --- |
| GE-S2-Fourier | **PASS, conditional on external stubs GE-X-blpExpansion and GE-X-blpSmoothProjection only** (not complete; not auditable while either stub remains) |

## Hashes (candidate blobs)

Computed by `campaign_ops.py receipt-hashes --commit 78b261e611847be8135f451eaf169333168e5dc8 ...`:

```
sha256 0d9700f695ce9191c4b4411b6221112fb9d100a51ef62f3d78c8f7250b82bb67  blueprint/nodes/GE-S2-Fourier.md
sha256 39a27804ffa403976b8b16891e4676de3e7e72809e7475020af889607a7d5378  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransportModes.lean
sha256 bfdbd645384b3785d54afde2c6e75555a1c260628690e068b154fc1d19e1093c  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/TransportModes.lean
sha256 9a7f95ac50e1301e81d1939aa6615cb5a5fd8692eb6fe11527b660ebb1fe5c39  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean
sha256 53eb9f8d8b42debd046d92a4a5fb61b320c4632325fd61b9eac613a26d1329d6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean
sha256 135d735f7d50cdc471ecd98afa61ab5aaef0d07fcdf7e3d709a36b299a026bdb  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedFrameBrackets.lean
sha256 b0f6b6290d485a97c4bcf1dba4fb85f156bcadb452173e4d227ad7dd5ce156c3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/VerticalModes.lean
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
sha256 d46e0df9742d80af529f4171e5ce592814fbad2ae27f5745dea5abd414711fea  campaign/reviews/fourier-transport-integration.json
sha256 8970719c90823835babe8c99cbf9cc3082a24fc62d67e9444c5372594b8bdffc  campaign/reviews/fourier-rules-statement-v1.md
```

Fingerprint `n1:000000005c661198`: taken from the integration manifest's `fingerprints` check (recorded = live). I did not rerun `--lean`.

## Mechanical evidence reused (not repeated)

- `campaign/reviews/fourier-transport-integration.json` (commit `7891e21202a7…`, verdict PASS). Its `node-gates` log line reads: `OK   GE-S2-Fourier: proved, conditional on external stub(s) GE-X-blpExpansion, GE-X-blpSmoothProjection (...)`, plus `WARN GE-S2-Fourier: reviewer confirms intended Lean meaning of divByZero`. Its `freeze-to-current` check reports freeze commit `22977b93ac36…` and frozen-module changes limited to "imports its provider" and "body links the provider". Candidate 78b261e6 adds only the manifest itself, so the Lean and node bytes are those of 7891e212.
- I reran `check_blueprint.py --root ../blueprint --review GE-S2-Fourier` (from `formalization_Yangyang`, exit 0): `[statement checked]`, with the elaborated statement printed and `divByZero: x / 0 = 0` listed for confirmation.
- I reran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/fourier-transport-integration.json ../campaign/reviews/fourier-rules-statement-v1.md`: `OK check-names: 2 file(s), 7 distinct name(s), 7 found in sources, 0 by Lean probe, 0 unresolved`. (Run from the repository root with `--root blueprint`, both `--review` and `--check-names` failed with "module file(s) not found" because they did not pick up the nested lake_dir. That is an invocation artefact, not a package defect.)

## Findings, one by one

### F1. Source fidelity: PASS

Sources read: overleaf/sections/02-preliminaries.tex:146-165 (eq:fourier at 158: `X=η₊+η₋`, `η±:Ω_k→Ω_{k±1}`, `(Xu)_k=η₊u_{k−1}+η₋u_{k+1}`) and paper/sections/02-preliminaries.tex:89-100 (eq:fourier: the same mapping property plus `Xu=0 ⟺ η₊u_{k−1}+η₋u_{k+1}=0 (k∈ℤ)`, "by testing against single modes").

Lean meaning, from the definition bodies in `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/{Transport,Projection,Functional}.lean` and `Frozen/Paper/VerticalModes.lean`:
- `mode k f = u (dualMode o k f)` with `dualMode o k f z = ∫ fourier k θ · f(turn θ z) d𝕙`. Thus `dualMode o k` projects onto fibre degree −k, and `mode k` is u_k under the complex-bilinear convention ⟨u_k,φ⟩=⟨u,φ_{−k}⟩. That convention is the node's, and the accepted GE-D2-mode uses it too.
- `η s f = (X f − s·i·H f)/2` with `H = horizontalDerivative = V∘X − X∘V = [V,X]`. So s=1 gives η₊=(X−iH)/2 and s=−1 gives η₋=(X+iH)/2, matching the source's η±=(X∓iH)/2.
- Clause 1, `HasMode o (f ↦ −mode k (η s f)) (k+s) (same)`: the functional f ↦ −u_k(η_s f) is η_s u_k, because the bilinear transpose of η_s is −η_s (X and H preserve Liouville; this is the node's stated convention). The clause says this functional lies in degree k+s, which is the source's η±:Ω_k→Ω_{k±1}. Every element of Ω_k is its own k-th mode, so stating it for u_k of a distribution u loses no generality.
- Clause 2, `u(X(dualMode k f)) = mode(k−1)(η₁f) + mode(k+1)(η₋₁f)`: this is −⟨(Xu)_k,f⟩ = −⟨η₊u_{k−1},f⟩ − ⟨η₋u_{k+1},f⟩, i.e. the overleaf identity (Xu)_k=η₊u_{k−1}+η₋u_{k+1} with both sides negated by the transpose sign.
- Clause 3, `WeakFirstIntegral o u ↔ ∀ k f, mode(k−1)(η₁f)+mode(k+1)(η₋₁f)=0`: this is the paper's equivalence, with Xu=0 tested weakly (u(Xf)=0 for all smooth f).
- Nit (non-blocking): the operator identity X=η₊+η₋ in eq:fourier is not a separate clause. With these definitions it holds by `ring` (the provider's `hX_split`), so nothing of substance is missing.
- Nit (non-blocking): clause 1 asserts the degree of the functional f ↦ −u_k(η_s f), not that it is a distribution. Its continuity is automatic, and no consumer reliance on a stated distribution property was seen in the target.

### F2. divByZero warning: intended, PASS

The only division is `/(2 : ℂ)` in the definition of η (the `--review` print shows the literal `(2 : ℂ)`). The divisor is a nonzero constant, so the `x / 0 = 0` convention never fires, and the Lean meaning equals the mathematical η±=(X∓iH)/2.

### F3. External stub conditionality: exactly GE-X-blpExpansion and GE-X-blpSmoothProjection, PASS

- Both stubs have `external: true`, are statement-frozen with a statement-review PASS (ctx_29d951274ecd, `campaign/reviews/literature-seven-statement-v2.md`), and are direct `proof_inputs` of the target.
- The provider imports exactly these frozen stubs plus `Frozen/Paper/OrientedFrameBrackets` (GE-S2-frame, audited and proved) and library modules. `grep` of the provider finds no `sorry`, `admit`, `axiom` or `native_decide`. The checker's `proved, conditional on external stub(s) GE-X-blpExpansion, GE-X-blpSmoothProjection` names exactly this pair.
- Faithfulness of the stubs to BLP §2.1.2: I checked this against the quoted source text in the stub nodes; I did not reopen the PDF.
  - `externalSmoothProjection`: for smooth f, the projections `dualMode o (−k) f` are smooth, satisfy V(·)=ik(·), are L²(m₀)-orthogonal complements against smooth Ω_k elements, and sum pointwise to f. This is BLP (2.4) together with the orthogonal-projection description. Pointwise convergence is a consequence of the smooth expansion and holds for smooth f on a compact bundle.
  - `externalModeExpansion`: for a distribution u there are degree-k distributions v_k with v_k(conj f)=u(conj(π_k f)) and ∑_k v_k(conj f)=u(conj f) as an unconditional `HasSum` over ℤ. This is BLP's ⟨u_k,φ⟩:=⟨u,φ_k⟩ (sesquilinear) and u=∑u_k. Unconditional summation is justified by the rapid decay of π_k φ in every C^m seminorm against a finite-order distribution, as the stub's Conventions note.
  - Each is used in the exact case stated: `.2 (−k)` / `.2 (−(k+s))` `.1` for smoothness of `dualMode o k f`, and the expansion applied to `conj h`, converted by `dualMode_conj` into `HasSum (k ↦ mode k h) (u h)`.

### F4. Proof route and API (Provider/Paper/TransportModes.lean): PASS

- The route matches the node's Proof section step by step:
  - Step 1: `chart_lieBracket_VX` and `horizontalDerivative_in_chart`. These transport `lieBracket ℝ V X w = H w` from GE-S2-frame, using component `.2.1 … .2.2.2.1` (the exact clause cited) along ι.
  - Step 2: `eta_rotate` and `fderiv_dualMode_in_chart`, with differentiation under the Haar integral; then `dualMode_eta`: `dualMode o k (η s f) = η s (dualMode o (k+s) f)`.
  - Step 3: the HasMode clause via `dualMode_dualMode`; the decomposition via `hX_split` and the additivity `hu.1` of u.
  - Step 4: the forward direction from Step 3; the reverse direction from the mode-expansion `HasSum`, reindexed by `Equiv.subRight 1` / `Equiv.addRight 1`, then `HasSum.unique`.
- The argument is mathematically correct. It is the standard derivation, made explicit in an angular chart: [V,η±]=±iη± in its rotation-equivariance form, with single-mode testing plus the distributional expansion.
- API: one public theorem `Provider.transportModes` whose type is syntactically the frozen statement. The helpers are `private`. The frozen file is a one-line delegation.
- Nit: GE-D1-liouville is listed in `proof_inputs` (added in a139/7891e212) but is not referenced by name in the provider. It enters only through the stubs' statement inputs (m₀). This over-declaration is harmless.

### F5. Freeze/provider chronology: PASS

`git log --follow` on the candidate:
- Frozen statement candidates: c1c8370b8 / 44ce31d51 / bf8634a6e (2026-12-13 20:10–20:25).
- Statement review published: 8a2d61bc2 (21:52).
- Freeze: **22977b93a (2026-12-13 21:58:40 −0500)**.
- The provider file first appears at **31d3e3dc7 (2026-12-14 00:42:35 −0500)**; `git show 22977b93a:…/Provider/Paper/TransportModes.lean` reports the path does not exist at the freeze.
- The frozen-module link commit is 7891e2120 (00:44:03).
- `git diff 22977b93a 78b261e61` on the frozen file shows only the provider import and the `by sorry` → `Provider.transportModes g o` body. The statement text is unchanged.

The provider postdates the freeze, so nothing was written against an unfrozen statement.

## Not checked

- I did not rerun `check_blueprint.py --lean`, any compilation, or an axiom audit. I relied on the integration manifest (build: false; the lean check is from its checker run).
- I did not open the BLP PDF; the stub fidelity in F3 rests on the quotes in the stub nodes and their prior statement review.
- Package nodes other than GE-S2-Fourier were not reviewed; they are listed under `not_covered` in the manifest.
- I did not check the downstream use by the consumers GE-S2-Szego and GE-S6-sphere.
