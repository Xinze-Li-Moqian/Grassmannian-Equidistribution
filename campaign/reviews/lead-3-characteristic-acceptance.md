# Lead 3: GE-S2-WF-X acceptance review

## Verdict

| Node | Declaration | Verdict |
| --- | --- | --- |
| GE-S2-WF-X | `GrassmannianYangyang.characteristic` | PASS |

The candidate is accepted unconditionally. The integration manifest records `"conditional_on": {}`, so no external stub condition applies.

## Reviewer provenance

- Reviewer identity (verdict line): `ctx_eab99c189814` (Dispatch id). Orca session `orca_session_id:2e9e9295-efd1-4ed2-8f38-09dcc4738369`, Task `task_cedc34533ff6`. `$ORCA_TERMINAL_HANDLE` in this session is `structworker_3fa0f21a-a04f-4bb0-87e6-30fce1049eae`, not a `term_…` handle, so the Dispatch id is used.
- Configuration: agent `claude`, model `claude-opus-5-5`, effort `medium`, role `reviewer`, stage `acceptance`.
- Independence: this session authored nothing in the fourier package and made no proof contribution. Package authors recorded at launch: antigravity/gemini-4-neon-high (ctx_b954643b78ba, ctx_c7d0b222b5f9), codex/gpt-6.3-astra (ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193, ctx_8faa6c2760cb). Source lead task_80c9e7134526 / ctx_f4d29d705b5e.

## Reviewed versions

- Candidate commit: `2afdc14af784b425aa517488d2471d6ec77faf70` (Publish lead-3-characteristic-integration.json (GE-S2-WF-X)). It is an ancestor of main checkout HEAD `7e9d85eb6f50bf7383f06192d56bcea5b3f65ad4`.
- The manifest's `commit` field is `38e682212761a3827475c123502e459ae905ef0e`. Its file-hashes check names `cbd919536b9a9ce66ae060cf0bd8d7a7c978251a`, which is an ancestor of `38e682212`, and `38e682212` is an ancestor of the candidate. `git diff --stat 38e682212761a 2afdc14af` shows no change under `formalization_Yangyang/` or in the GE-S2-WF-X, GE-D2-wave and GE-D1-flow node files.

### Committed-blob receipts

Output of `campaign_ops.py receipt-hashes --commit 2afdc14af784b425aa517488d2471d6ec77faf70 …`:

```
sha256 9814a0ee076486894e45e36ae932273913814cc547ddd268ea804f1caaf6407b  campaign/reviews/lead-3-characteristic-integration.json
sha256 0b83e1e340dd681ee2658bed127b7106a8754fd6b57acf8ae41fff7c98cbaa65  blueprint/nodes/GE-S2-WF-X.md
sha256 7436786af4115d83c02a0970c510b91ba8a09ef598fa12a18504d20a6f4e56ec  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Characteristic.lean
sha256 840eab4d090dc765c3eef4b4b5da4470fb3daeb14fd46484d76da7e66d2cafd7  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Characteristic.lean
sha256 c2f4484f55a83abf68b4d59793ad2bf8b48fdd1e8247cf3303d95419184a455b  formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean
sha256 8fa36ee6fc9abbf91558505568f589126a22b477d8318bfdd0f8dc2cea68d7cc  campaign/reviews/fourier-wavefront-statement-v1.md
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 5b953086cf2ba6bce874d620e549c3ee289d75668622cf15d9e91272a25c567d  blueprint/nodes/GE-D2-wave.md
sha256 de19b6199dc60ff9cb5234c9de524de77cb947fcc17ed59d66f385ba9b1db942  blueprint/nodes/GE-D1-flow.md
```

The manifest SHA256 matches the value in the Task (`9814a0ee…6407b`). Every module, node and evidence hash recorded inside the manifest (frozen `7436786a…`, provider `840eab4d…`, node `0b83e1e3…`, VectorField.lean `c2f4484f…`, statement review `8fa36ee6…`, overleaf preliminaries `b211f564…`) equals the committed blob above.

### Working-tree hashes (not receipts)

`shasum -a 256` in the main checkout before writing this report gives the same values for `blueprint/nodes/GE-S2-WF-X.md` (`0b83e1e3…`), the frozen module (`7436786a…`) and the provider (`840eab4d…`). `git status` lists none of these three files, and nothing under `formalization/GrassmannianEquidistribution/Analysis/Distribution`, as modified. After this review the node file in the working tree differs from the receipt only by the appended acceptance line.

## Checks executed

1. Focused axiom check in the normal Lake environment (`formalization_Yangyang`, no density-deps), one Lean process, no build:
   `printf 'import GrassmannianYangyang.Frozen.Paper.Characteristic\n#print axioms GrassmannianYangyang.characteristic\n' | lake env lean --stdin`
   Exit 0. Log `formalization_Yangyang/.lake/logs/lead-3-characteristic-acceptance/axioms.log`:
   `'GrassmannianYangyang.characteristic' depends on axioms: [propext, Classical.choice, Quot.sound]`.
   This used the existing oleans (both module oleans timestamped 2026-12-14 02:58, after the provider commit `f3e3479a3` at 02:57:28, and the sources are unchanged since).
2. `git diff f1451369d 2afdc14af -- …/Frozen/Paper/Characteristic.lean`: the only changes since the freeze are the added `import GrassmannianYangyang.Provider.Paper.Characteristic` and the body `by sorry` replaced by `Provider.characteristic u`. The statement is byte-identical.
3. History: `git log` on the node, frozen and provider files gives freeze `f1451369d` (2026-12-13 20:35), expansion `163eb2f47`, provider first added in `f3e3479a3` (2026-12-14 02:57), link `1f9f054c7`. `git merge-base --is-ancestor f1451369d f3e3479a3` succeeds: the provider postdates the freeze.
4. Holes: `grep` for `sorry`, `admit` and `axiom` declarations over the upstream helper files the provider imports (Transport, AnalyticTransport, TestFunction/*, WaveFrontSet/Analytic/{Symbol,TransportIdentity,WeightedLeibniz,Basic,VectorField}, WaveFrontSet/{CutoffTest,FourierConvention}) returns nothing. `git diff --stat 836d63c HEAD -- formalization/GrassmannianEquidistribution/Analysis/Distribution` is empty, so the upstream sources are those at `836d63c` named in the node.
5. `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-3-characteristic-integration.json ../campaign/reviews/fourier-wavefront-statement-v1.md`, run from `formalization_Yangyang` (log `formalization_Yangyang/.lake/logs/lead-3-characteristic-acceptance/check-names.log`), exit 1:
   `OK ../campaign/reviews/lead-3-characteristic-integration.json: 0 name(s) resolved, 0 unresolved`
   `FAIL ../campaign/reviews/fourier-wavefront-statement-v1.md: 2 of 13 name(s) unresolved: Distribution.lineDerivOp (line 47); MeasureTheory.volume (line 77)`
   The Lean fallback probe failed on an import clash (`import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt'`). See finding F1. Run from the repository root, the same command reports no build output and leaves all 13 names unresolved. That is because it runs from the wrong directory, not a defect in the evidence.

## Finding-by-finding comparison

### Source fidelity of the statement

The source is overleaf/sections/02-preliminaries.tex:281–284: "If $Pu=0$ for a linear differential operator with analytic coefficients, then $\WF_A(u)$ lies in the zero set of the principal symbol of $P$". The paper uses it at paper/sections/03-conjugate-points.tex:144–145 ("Analytic elliptic regularity for $X$ gives $\WF_A(u)\subset\{\xi(X)=0\}$"). The node states the first-order homogeneous case $P=X$, whose principal symbol is $i\xi(X)$, so its zero set is $\{\xi(X_z)=0\}$. This is exactly the case the consumer GE-S3-positive uses.

The Lean statement works in a finite-dimensional real chart $\Omega\subseteq E$ with $u\in\mathcal D'(\Omega,\mathbb C)$. `SolvesAnalyticTransport u X` means $X=\sum_i a_i v_i$ on $\Omega$ with constant $v_i$ and $a_i$ analytic on $\Omega$, and $\sum_i a_i\,\partial_{v_i}u=0$ distributionally. For $(p,\xi)\in$ `analyticWaveFront u` the conclusion is $\langle X p,\xi\rangle=0$. `analyticWaveFront` is the frozen GE-D2-wave definition, `chartAnalyticWaveFrontSet`: $p\in\Omega$, $\xi\neq0$ and failure of the bounded-sequence criterion with the negative phase. That matches the source lemma's SW B.2 criterion. Identifying the covector with $E$ by the inner product makes $\langle X p,\xi\rangle$ the pairing $\xi(X_p)$. Every analytic vector field on a chart of a finite-dimensional space has such an expansion over a basis, so the hypothesis covers the source's case. The statement review `fourier-wavefront-statement-v1.md` already passed it. I agree, and the frozen statement has not changed since.

### The mathematical route

The provider `GrassmannianYangyang.Provider.characteristic` follows the node's Proof steps 1–4.

- **Localization of the weak equation (Step 1).** `localize_transport` (Transport.lean:47) multiplies the whole equation by one test function $\chi$ equal to one near $p$. It produces globally smooth $b_i=\chi a_i$ with $b_i=a_i$ near $p$ and $\sum_i b_i\,\partial_{v_i}u=0$. The proof is the `smulLeftCLM χ` image of the original equation and adds no lower-order terms, as the Lean proof's `congr; ext; simp [b, mul_assoc]` shows. The germs agree, so $b_i$ is analytic at $p$ (`(analytic i p hWF.1).congr (hgerm i)`) and $X p=\sum b_i(p)v_i$ (`hsymbol`). The localization is correct: the distribution is never extended outside $\Omega$, and only the coefficients change, away from $p$.
- **Inverse symbol (Step 1, continued).** `exists_inverse_symbol` (Symbol.lean:88) gives $U\in\mathcal N(p)$, $W\in\mathcal N(\xi)$ and $C\ge1$. For every $w\in W$ and $x\in U$ it gives $\langle\sum a_i(x)v_i,w\rangle\,G_w(x)=1$ and $\|D^j(a_iG_w)(x)\|\le C\,C^j j!$, with $C$ uniform in $w\in W$. This is the uniform analytic bound on $K\times$cap in the node.
- **The same cutoff sequence on the whole cone.** `exists_weighted_cutoffs hp hU` (DerivativeCutoff.lean:116) picks one `CutoffSequence` `s` with `s.K ⊆ U`. It depends only on $p$ and $U$. The constant $D$ from `CutoffSequence.Weighted.scaled` depends only on `s`, $C$ and $q=2m$, and the order $m$ and constant $A$ from `exists_cutoffFourier_bound u s.subset` depend only on `s.K`. The cone $\Gamma=\{\eta:\exists r>0,\ r^{-1}\eta\in B(\xi,\delta)\}$ with $B(\xi,\delta)\subseteq W$ (`open_radial_cone`) is open and conic and contains $\xi$. Each $\eta\in\Gamma$ is written $\eta=r w$ with $w\in W$, and $1+\|\eta\|\le L\max(1,r)$. Only then is the per-$\eta$ estimate applied, with the fixed `s.φ N`. The witness `⟨s, Γ, …, F, …⟩` of `HasAnalyticCutoffs` is therefore one sequence for every $\eta\in\Gamma$, as required.
- **Iterating the transposed equation (Step 3).** `cutoffFourier_iterate_transportStep` (TransportIdentity.lean:72) gives the exact identity $\hat{(T^k\varphi)}(rw)=(ir)^k\hat\varphi(rw)$. Its hypothesis needs the symbol to be inverted only on `tsupport φ`, which holds because `s.support N ⊆ s.K ⊆ U`. `iterate_transportStep_bound` (WeightedLeibniz.lean:126) bounds the iterates using `hq : 2C(N+2m) ≤ DN` from `scaled`. In `radial_fourier_estimate` the iterate count is $k\in\{0,N+m\}$ (namely $k=0$ when $r\le1$) and derivatives go up to order $j\le m$, for a total of at most $N+2m$, which is the excess `scaled` controls.
- **Polynomial loss (Step 4).** The radial estimate gives $\max(1,r)^{N+m}|\hat u_N(rw)|\le A\,D(P\,DN)^{N+m}(DN)^m(1+\|\eta\|)^m$. `absorb_polynomial_loss` uses $1+\|\eta\|\le L\max(1,r)$ and divides by $(1+\|\eta\|)^m$, which cancels the order-$m$ loss in $\eta$. The resulting factor $N^{2m}$ is bounded by $(2^{2m})^N$ (`N.lt_two_pow_self`), which gives $(1+\|\eta\|)^N|\hat u_N(\eta)|\le F(FN)^N$ with $F=\max(B,Q)$ independent of $N$ and $\eta$. I checked the `calc` chain step by step and it is correct.
- **Conclusion.** `HasAnalyticCutoffs.isAnalyticDirection` (Basic.lean:87) turns the product estimate into the frozen definition's bounded-sequence witness (`s.localized u`, one fixed cutoff $\chi\equiv1$ near `s.K`). It uses $\|\eta\|^N\le(1+\|\eta\|)^N$ and $D(DN)^N\le D(D(N+1))^N$. This contradicts `hWF.2.2`, which completes the argument.

### Comparison with the original VectorField.lean (read-only)

The provider is a faithful adaptation of `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean` (blob `c2f4484f…`). The private helpers `open_radial_cone`, `absorb_polynomial_loss`, `radial_fourier_estimate` and `noncharacteristic_cutoffs` are renamed copies of `cone_over`, `absorb_loss`, `radial_bound` and `analyticCutoffs_of_transport`, with identical bodies. `Provider.characteristic` merges the original `inner_eq_zero_of_analytic_vector_field`, `inner_eq_zero_of_analytic_transport_on` and `SolvesAnalyticTransport.characteristic` into one proof. It rewrites with `hsymbol` instead of `simp_rw` and changes no hypotheses. The provider does not import VectorField.lean. It imports only the same helper modules (DerivativeCutoff, WeightedCutoff, Symbol, TransportIdentity), so it does not depend on the original's public theorems.

### API and decomposition

There is one frozen theorem. The provider exposes only `Provider.characteristic`, and all helpers are `private`. No package-internal child nodes or helper modules were frozen without their own statement review. Each frozen input is used in the stated case: `analyticWaveFront` is unfolded by `change` to `chartAnalyticWaveFrontSet`, which is its Lean body.

### Findings

- **F1 (non-blocking, in prior cited evidence, not in the candidate).** `check-names` leaves 2 names in `campaign/reviews/fourier-wavefront-statement-v1.md` unresolved: `Distribution.lineDerivOp` (line 47) and `MeasureTheory.volume` (line 77). By hand I confirmed the intended declarations exist. `lineDerivOp` is the `LineDeriv` class operation with a distribution instance at `.lake/packages/mathlib/Mathlib/Analysis/Distribution/Distribution.lean:263`, so it should be written `LineDeriv.lineDerivOp`. `volume` is `MeasureTheory.MeasureSpace.volume`, exported by `export MeasureSpace (volume)` (MeasureSpaceDef.lean:370), so `MeasureTheory.volume` elaborates in Lean but the textual pass does not resolve it. The Lean fallback probe could not run because of an unrelated TauCeti/Mathlib import clash in the probe's root import set. Neither name is in the candidate's Lean or in the integration manifest. Correcting the spelling in the statement review is optional and does not affect this verdict.
- **F2 (non-blocking, observation).** GE-D1-flow is listed as a statement input, and the frozen module publicly imports `GrassmannianYangyang.Frozen.Geometry.GeodesicFlow`, but the statement is stated for an arbitrary $X$ and does not use `geodesicFlow`. This is consistent with the Conventions ("Write X for the geodesic generator") and was accepted at the statement stage. It is noted only as unused API weight.
- **F3 (non-blocking, prose).** Proof Step 4 says that for $r\le1$ the argument uses "the fixed outer test times e". The Lean proof instead uses the same `s.φ N` with zero iterations ($k=0$) and the uniform order-$m$ bound. Step 2's "through k=L" corresponds to derivative order $N+2m$ in Lean. The route is the same, and these are differences of description only.

No blocking findings.

## What I did not check

- I did not repeat the integration checks (structure, fingerprints, quality linters, joint import, config pins). I relied on the PASS manifest and only confirmed its hashes against the committed blobs.
- I did not run a full Lake build or the global axiom audit (`remote_verify.py`). The axiom check above covers only `GrassmannianYangyang.characteristic`, using existing oleans.
- I read the upstream helpers `exists_inverse_symbol`, `iterate_transportStep_bound`, `exists_weighted_cutoffs` and `CutoffSequence.Weighted.scaled` at the level of their statements and the parts of their proofs shown above, not line by line. Their correctness rests on the Lean kernel (the axiom check shows no `sorryAx`).
- I did not consult SW Proposition B.2 or Hörmander directly. The source comparison is against the overleaf/paper passages cited in the node.
