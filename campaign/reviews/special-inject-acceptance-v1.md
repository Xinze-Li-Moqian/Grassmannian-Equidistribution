# special-inject-acceptance-v1: acceptance review of GE-S6-inject

## Identity and provenance

- Reviewer: Dispatch `ctx_5b5e8f3d632a`, Task `task_2b4fdec7be49`, Orca session `orca_session_id:41fe8d82-8361-4b0d-964a-ba1db80365f6`.
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in package special. I made no proof contribution and wrote no proof-shaped scratch or compiler experiments.
- Date: 2026-12-14.

## Reviewed candidate and hashes

Candidate commit `d434cab5addc84d46a44f82d9dfdaf30a2987404` on `formalize-thm11`. Those paths have no working-tree changes against the candidate (`git diff --stat d434cab5addc -- blueprint/nodes/GE-S6-inject.md formalization_Yangyang/GrassmannianYangyang/` is empty).

Output of `campaign_ops.py receipt-hashes --commit d434cab5addc84d46a44f82d9dfdaf30a2987404 ...`:

```
sha256 413a5595f013a72c29ea5ba3c4c32ce3bd2560c26ba74af52f26a41135d2dffe  blueprint/nodes/GE-S6-inject.md
sha256 1266a51bcd08fe9ab3145f8444a6b9b779c8176eeb47f7369f887783915bb768  blueprint/nodes/GE-X-BLP-genusZero.md
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 0cc73b90ba8695eb15f22f600973b5241e7fe9d18b3ce3841e1ed7dc5f3439b0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LoweringInjective.lean
sha256 19f9f25df18bf0ded152f9021da183443af552af1a24f297e6c68e7c4b9a7cf7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalBLPGenusZero.lean
sha256 536d0017022795c3062f8ea80f70d8f0f73e4d84ba07345c89d4a8592f1fadd8  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LoweringInjective.lean
sha256 cbc4585afb3e991e15befacadfc73a4c2c141a0a9a9da489f4a5faafc7eb5d68  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LoweringInjective/ChartDistribution.lean
sha256 ae2394bcf318b0a98512ff31e2daec992565989087576a4b2de98d9e40a4108b  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LoweringInjective/EllipticRegularity.lean
sha256 f691ca46757ff93fda41802589379f07c6b856d9d7544ebe07a909e70da7b8f0  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LoweringInjective/LiouvilleDensity.lean
sha256 8bb6cc54731d106a7edbefda6e2c08c3546a6d9bb1cea792b080677ba76de11a  campaign/evidence/special-inject-integration.json
```

All module, node and source hashes equal the ones in `campaign/evidence/special-inject-integration.json` (manifest verdict PASS at `af1360c8c692`, file-hashes check at `9af51f34e`).

## Executed receipts

All commands were run from `formalization_Yangyang/`, one at a time. Logs are in `formalization_Yangyang/.lake/logs/special-inject-acceptance-v1/`.

- `check_blueprint.py --root ../blueprint --lean GE-S6-inject --no-build`: exit 0. `OK   GE-S6-inject: proved, conditional on external stub(s) GE-X-BLP-genusZero (proved modulo cited results frozen as `by sorry`; not complete)`. It also printed `WARN GE-S6-inject: reviewer confirms intended Lean meaning of divByZero` and two WARN lines about unrelated constitutional launches. Log: `lean.out`.
- `check_blueprint.py --root ../blueprint --review GE-S6-inject`: exit 0. Log: `review.out`.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S6-inject.md`: exit 0. `OK check-names: 1 file(s), 16 distinct name(s), 16 found in sources, 0 by Lean probe, 0 unresolved`. Log: `check-names-node.out`.

## Findings

### 1. Source fidelity: PASS

The source (`paper/sections/06-conclusion.tex:115-123`) says the following inside the proof of cor:sphere: "the operator η₋ on Ω_k is injective for k≥1 since the sphere has no nonzero holomorphic k-differentials. Elliptic regularity gives the same injectivity on distributions." The node statement is that claim for every smooth metric on S². The frozen theorem `GrassmannianYangyang.loweringInjective` expresses it as follows:

- **Sphere.** M is a closed, connected, smooth surface with `surfaceEuler B M = 2` and an orientation `o`. Such an M is S². S² is orientable, so requiring an orientation `o` loses no case. The orientation is needed anyway to define V, H and the modes.
- **Degree-k distribution.** `(verticalModes g o w).1` unfolds to `IsDistribution o w`, and `HasMode o w k w` means `w (dualMode o k f) = w f` for every smooth test. This is fibre degree k under the bilinear pairing. With the test character e^{ikθ}, a smooth F with VF = ikF satisfies ∫F·P_k f = ∫F f, so the convention is consistent.
- **η₋w = 0.** The hypothesis is `w ((X f + i H f)/2) = 0` for all smooth tests, with H = [V,X] (`horizontalDerivative` = V(Xf) − X(Vf)). X, V and H preserve Liouville measure, so the transpose of (X+iH)/2 is −(X+iH)/2 and the hypothesis is exactly η₋w = 0 in the weak sense. The sign matches the BLP convention η₋ = (X − iX_⊥)/2 with X_⊥ = [X,V], which is (X + i[V,X])/2. It also matches `Kminus` in the stub.
- **Conclusion.** `w f = 0` for every smooth test, which is w = 0.

**divByZero note.** The only division is `HDiv.hDiv (…) (2 : ℂ)` (see `--review` output). The divisor is the literal 2 in ℂ and is never zero, so the `x / 0 = 0` convention never applies. The intended meaning, multiplication by 1/2 as in η₋ = (X+iH)/2, holds. No finding.

### 2. External stub: PASS (conditional)

The target is accepted as **conditional on exactly GE-X-BLP-genusZero**, not as complete. `--lean` reports that stub and no other.

`externalBLPGenusZero` freezes BLP Lemma 2.2(i). For each integer k it gives smooth kernels `Kplus` and `Kminus` of the raising and lowering operators on smooth degree-k functions. `Kplus` has a basis indexed by `Fin (2k+1).toNat` and `Kminus` one indexed by `Fin (1−2k).toNat`. These are (2k+1)_+ and (1−2k)_+, the dimensions of holomorphic sections of κ^{∓k} on P¹. The node's quotation and hypotheses (closed oriented genus 0) match this. The owner checked the quotation (msg_fec860923d5f), and the stub has a separate statement PASS from ctx_a97267b33ce0. I did not open the BLP PDF myself.

The provider uses only the `Kminus` clause, with k ≥ 1, so the index type is `Fin 0` and the basis is empty. This is the exact case the proof cites.

### 3. Proof correspondence (4 provider files against Steps 1–4): PASS, with one nit

**Step 1: weak equations.** This is `ChartDistribution.lean` and the first half of `EllipticRegularity.lean`.
- `chartDistribution` pulls w back to a TauCeti distribution on each angular chart. Continuity comes from `testNull_extendChartTest` together with the `TestNull` clause of `IsDistribution`.
- `verticalDerivative_chart`, `flowDerivative_chart` and `horizontalDerivative_chart` give the frame fields in chart coordinates.
- `dualMode_verticalDerivative` proves P_k(Vf) = −ik·P_k f by integration by parts on the circle.
- `weak_vertical_mode_eq` derives w(Vf + ikf) = 0 from `HasMode`.
- These match Step 1, with P = V+ik and Q = (X+iH)/2.

**Steps 2–3: regularity.** This is `EllipticRegularity.lean`, in particular `exists_local_smooth_density_in_chart`. The Lean route differs from the node's prose. The prose proves rapid Fourier decay by hand and builds a Fejér-kernel reconstruction. The Lean instead applies TauCeti's microlocal elliptic regularity at each covector ξ ≠ 0:
- If ⟨∂_θ, ξ⟩ ≠ 0, it uses the vertical equation, whose principal symbol is nonzero there.
- Otherwise it uses the lowering equation. Its symbol ⟨X,ξ⟩ + i⟨H,ξ⟩ is nonzero because X, H and ∂_θ span (`lowering_principalSymbol_ne_zero`, via `frame_span`).
- This gives an empty wave-front set at w₀, hence w₀ is outside the singular support and a smooth local density exists.

This route is mathematically correct. It is the same ellipticity of the combined system that the node's outline states, and it is the route the node's "Lean correspondence" section describes. The local densities are divided by the intrinsic positive frame density `chartDensity` = |frameDet|⁻¹ (`LiouvilleDensity.lean`), not by the Liouville measure. Overlap agreement is `local_density_overlap_eq`. Gluing builds a global smooth `F` with `SmoothTest o F`.

**Step 4: smooth kernel and conclusion.**
- `ibp_V_chart`, `ibp_X_chart` and `ibp_H_chart` give zero-divergence integration by parts against `chartDensity`. The base divergence identities are in `base_frame_div` and the angular derivative is in `chartDensity_X_angle_deriv`, matching the node's α(Jv) cancellation.
- `global_vertical_pde_at` and `global_lowering_pde_at` give VF = ikF and (XF + iHF)/2 = 0 pointwise.
- Then F ∈ `Kminus`. The basis has index type `Fin 0`, so F = 0.
- `distrib_eq_zero_of_tsupport_subset_patch` and `distrib_eq_zero_of_local_vanish` (a finite smooth partition of unity) give w f = 0.
- This matches Step 4.

**Nit N1 (non-blocking).** The prose of Steps 2–3 describes a hand-made Fourier-series regularity proof and a global representation w(f) = ∫F f dm_g. The Lean never builds either. It uses TauCeti wave-front regularity, the frame density in place of m_g, and local vanishing once F = 0. The node's Lean correspondence section states the actual route accurately, so this is a documentation mismatch only. The proof prose could be aligned later.

### 4. Reuse rule: PASS

The provider imports the following:
- frozen statement-input modules;
- `Frozen.Paper.ExternalBLPGenusZero`;
- its own three helper submodules under `Provider/Paper/LoweringInjective/`;
- `GrassmannianPorted.*` modules;
- Mathlib and TauCeti.

It imports no `Paper.Section*` module and no Provider module of another node. Neither the direct imports nor the manifest's transitive provider import list contains `Frozen.Paper.ExternalLiouville` (the GE-X-liouville stub). `Frozen.Geometry.Liouville` is the definition node, not the stub. `--lean` confirms that the stub closure is GE-X-BLP-genusZero only.

**Nit N2.** `LiouvilleDensity.lean` defines a frame density, not the Liouville measure, so the file name is slightly misleading. It is 1203 lines, which triggers the linter's file-length warning.

### 5. Chronology: PASS

`git log` on the node, the frozen module, the provider and the helper directory shows this order:
1. Freeze at `2ae8f5174` (2026-12-14 10:19 −0500), after the statement review verdict at `f59ec0ab5`.
2. Expansion review PASS at `47323cf87`.
3. Provider and all three helpers first committed at `afaec1c2a` (15:22).
4. Link at `9af51f34e` (15:24).

From the freeze to the candidate, the frozen module changed in only two ways: it now imports the provider, and `by sorry` was replaced by `Provider.loweringInjective g h o`. The statement text is byte-identical. The node's Statement section did not change. Only the frontmatter (status, proof_inputs, provider fields) and the Proof and Lean correspondence sections were edited.

### 6. Holes and axioms: PASS

There is no sorry, admit, axiom, native_decide, implemented_by or extern keyword in the 4 provider files. The only `sorry` in the closure is the frozen external stub.

### 7. API: PASS

The interface (a degree-k distribution with a weak lowering hypothesis, concluding vanishing on smooth tests) is what GE-S6-sphere needs for the induction on u_k in eq:fourier. Helpers are package-internal and sensibly split by step.

## Verdict per node

- **GE-S6-inject: PASS**, conditional on external stub GE-X-BLP-genusZero only, not complete. Two nits (N1, N2) are non-blocking.

## Not checked

- I did not open the BLP PDF (arXiv 2301.07391v3). For the stub's fidelity to Lemma 2.2(i) I relied on the owner check and the separate statement review.
- I did not rebuild any module (`--no-build`). The full build and axiom audit (remote_verify) were not run.
- I did not read every line of the 3305 provider lines. I read the statements and the key proofs: assembly, regularity, principal symbol, IBP signatures and chart distribution. The checker's `proved` result covers kernel correctness.
- I did not check consumer use by GE-S6-sphere, which is statement-frozen and outside this scope.
