# selection-final8-statement-v1: independent statement review of the 8 remaining selection nodes

- Reviewer: Dispatch `ctx_9443b6a176cf`, Task `task_e55513ecd407`, Orca session `c3f194f7-b861-403a-b547-75ec92be0a42`; claude / claude-opus-5-5 / effort medium, role reviewer, stage statement. I authored nothing in the selection package.
- Assigning lead: selection lead Task `task_c70209ce6078` / `ctx_b40b550fd859` (lead Run `run_d26569f797bd`); paper coordinator Run `run_cef001381d97`; intake `dispatch:ctx_6b3063b291d6`.
- Date: 2026-12-13. Scope: `statement` only. I give no verdict on any proof.
- Candidate commit: `32d87e5dd689d6d766c494db06654045b4686330`. `git diff 32d87e5dd -- <the 16 paths>` and `git status --short` on them were both empty, so the working-tree files I ran `--review` on are byte-identical to the candidate blobs.

## Candidate hashes

Pasted from `campaign_ops.py receipt-hashes --commit 32d87e5dd689d6d766c494db06654045b4686330 <16 paths>`:

```
sha256 4149976b4b455ddeca287b0a2742966c3223068aa8ba5d0aee3ba8cbbcae05d8  blueprint/nodes/GE-S5-log.md
sha256 2a2128355a1ea21a470ed8b241f97f4fb7124c208ece43034eb04fe3ca935a3e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalLogComparison.lean
sha256 d8eb4c65e9d215372e6740023372aca2d0692998ac58d1149e52bbcb62ae852b  blueprint/nodes/GE-S5-variation.md
sha256 d6471914ef1591c4e94cbe31315773308455a038c4d8a592d4c03cca49500d96  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConformalLengthVariation.lean
sha256 97a377c6b58e8f1d9a5f52f88d59faa962e980ec21e7c1010c0678ad4a09b55d  blueprint/nodes/GE-S5-limit.md
sha256 cb9bed1af9b4fcb5e7fc9cdb7d3ca2fc24f38a5eda746c19b07419e5b9be9419  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiagonalMeasureLimit.lean
sha256 3e49d0ee53910be90718d4a109abfca729f00f0349d5d200bbbaf16277b6d53b  blueprint/nodes/GE-S5-current.md
sha256 d0c8b671801628c8fb1d53d2f49ecc42e423f3f99b15be04506d6a8aa1d2a782  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/FixedCurveCurrentSequence.lean
sha256 8eb43e3ce63ab550cfabf0faa424e34934e58dd83eb99de16f36f64b146b331f  blueprint/nodes/GE-S5-uniform.md
sha256 ca3fe961ea22af61cfb9edf895313a8eb8b1159655c8fa8f2e297a420a4401d6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformLengthConvergence.lean
sha256 6e071287cec41b726b61aecd4cf08aba54bc6b6a8a0ed01aa5556c7179aaf52d  blueprint/nodes/GE-S5-penalty.md
sha256 6062a65f4252fcf586505d47a58a3b66bd19bd2788e9e943defc44657d8f4bdd  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PenaltyMaximizers.lean
sha256 d4189774b0f525e40c5ab80724c628a43044fce3425bb2330f786b72443efa53  blueprint/nodes/GE-S5-moments.md
sha256 42e618da5762885c7e42d25931c6060582a4c4a3704cd42e17f5535889e47a39  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SimultaneousMoments.lean
sha256 38d3716ddd2ed778560aa75d5b029038fc022bf2c539109924a4c19a10bc10a2  blueprint/nodes/GE-S5-diagonal.md
sha256 48616fbb94309a1dbef301b1e2c50598f1a87c263d70f6ee49bf4290143f594c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiagonalSelection.lean
```

## Mechanical receipts

For each ID I ran `(cd formalization_Yangyang && python3 …/check_blueprint.py --root ../blueprint --review <ID> --no-build)`. All 8 exited 0 and printed `[statement checked]`. Each print has zero `⋯` and no printer-fallback marker. The only caveats printed were divByZero and `Real.sqrt` (all 8), plus `Real.log` (GE-S5-log). I judged each one below.

## Shared frame (all 8)

All eight use the same auxiliary hyperbolic-model block that the frozen `GE-S4-crofton` uses:
- `hAux` supplies the universal-cover Riemannian bundle.
- `e`, `p` and `hp` give the disk covering, with the Poincaré-distance identity `2 arsinh(|z−w|/√((1−|z|²)(1−|w|²)))`.
- `deck`, `boundary` and `action` are compatible.
- `D` is a Borel fundamental domain for the linked pairs.

GE-S5-limit uses a reduced form: no deck or boundary, and an arbitrary `Γ`/`action`. That `action` enters only the topology `(geodesicCurrents action).2`, which is `TopologicalSpace.induced` by integrals of compactly supported tests and does not depend on `action`, so it is harmless. The hyperbolic-model hypothesis can only be met when χ(M)<0, which encodes the standing assumption of §5. O is spelled `interior {k | NoConjugatePoints k}`. g_t is `conformalFamily g f t = g.conformal (∑ tᵢ•fᵢ)`, whose inner product is `exp(2·∑tᵢfᵢ)·g` (`conformal_inner`). This is eq:conformal-family.

Frozen definitions I checked, as they are used here:
- `closedCurveCurrent … .1 δ α` does not depend on the metric. It is m times the counting measure on the translates of the primitive axis, with b^m=δ^{±1}, so the class is unoriented and powers keep their multiplicity.
- `currentLength = (π/2)·i(α,C).toReal`.
- `GE-S4-crofton` turns `currentLength h … α C_h` into the marked period for any h without conjugate points.
- `endpointCurrent(h).2.2 ν α` includes `NoConjugatePoints h`, reversal symmetry of ν, flow invariance of ν, and α = the endpoint pushforward.
- `symmetrizedOrbit` is the ½/½ mixture of the period probability and its reversal, so `period • symmetrizedOrbit` = ν_γ, which agrees with GE-D1-sym and GE-S4-orbit.
- `unnormalizedLiouville = A_g·liouville` = L_g, which agrees with GE-D4-mass.

## Per-node findings

### GE-S5-log: PASS
- Source (05-selection.tex:143-154): `|log F_n(g_t) − log F_n(g_a)| ≤ ‖∑(t_i−a_i)f_i‖_∞`.
- Lean: for any a and t with g_a, g_t ∈ O, and any nontrivial δ, any closed-curve current α of δ, any Liouville currents C_a and C_t, and any b>0: `|log(b·ℓ_t) − log(b·ℓ_a)| ≤ ⨆ x, |∑(t i − a i)·f i x|`.
  - b stands for the weight w_n. Quantifying over every class, every b and every pair a, t in O (not only in a ball) matches "constant one independent of class and weight". The comparison argument is pointwise, so the wider range is still true.
- `Real.log` caveat: by Crofton, together with the existence of a class geodesic (GE-S5-exist), both lengths equal positive periods, so `log 0` never occurs.
- `⨆ x : M`: the function is continuous on a compact nonempty M, so it is bounded above and the real iSup is the sup norm. The `abs` inside matches ‖·‖_∞.

### GE-S5-variation: PASS
- Source eq:length-variation: `∂_{t_i} ℓ_{g_t}(c) = ∫_{γ_c(g_t)} f_i ds_{g_t}`.
- Lean: g_t ∈ O, coordinate i, nontrivial δ with current α, and any `MarkedOrbit γ` of g_t that `Represents` δ (or δ⁻¹, over the full marked traversal, so powers count). For any L that agrees, for s near 0, with `currentLength(g_{update t i (t i + s)}) α` for every Liouville current, and given that Liouville currents exist near 0: `HasDerivAt L (∫_0^{period γ} f_i(π(φ^{g_t}_u γ.point)) du) 0`.
  - `update t i (t i + s)` is the i-th coordinate ray.
  - The geodesic flow has unit speed on the unit sphere bundle of g_t, so du = ds_{g_t}.
  - The integral is over the full marked period with no normalization, which matches the node's Statement.
- The claim that every representing γ gives the same value relies on the paper's uniqueness of the class geodesic in O (05-selection.tex:103-104). It is the same uniqueness the source uses, so it is not an added assumption.

### GE-S5-limit: PASS
- Source (195-200): metrics h_n → g in O, with measures that project to dA_g and whose currents converge to C_g. Any weak limit is invariant and reversal symmetric, projects to dA_g, and has current C_g, so it equals L_g. Hence the whole sequence converges.
- Lean hypotheses:
  - `h n ∈ O`, `h n → g`, and g ∈ O.
  - `endpointCurrent(h n).2.2 (ν n) (α n)`, which supplies invariance, symmetry and absence of conjugate points.
  - `π_*(ν n) → area g`, which also bounds the masses.
  - `liouvilleCurrent g C` and `α n → C` in the vague topology.
- Lean conclusion: `(ν n).map (radial (h n) r) → (unnormalizedLiouville g).map (radial g r)`, on the fixed reference bundle of r.
- It is faithful to the source. The reference-bundle transport is the paper's convention (GE-D2-radial) for convergence on Y when the metric varies.

### GE-S5-current: PASS
- Source eq:approx-current and eq:length-limit: individual closed-curve currents c_n with weights w_n>0 and w_n c_n → C_g, and `w_nℓ_h(c_n) → ℓ_h(C_g)` for every h ∈ 𝒩.
- Lean: there exist w, δ and c with w>0, δ_n ≠ 1, and c_n a closed-curve current of δ_n. Also `ofReal(w n)•c n → C_g` in the `geodesicCurrents` (vague) topology, set by `letI`. For every h with `NoConjugatePoints h` (that is, 𝒩) and every Liouville current C_h, `w n · currentLength h (c n) C_h → currentLength h C_g C_h`.
  - One sequence works for every h, with "classes and weights fixed as the metric varies". The order of the quantifiers is correct.
  - The `∀ D` before the `∃` is harmless.

### GE-S5-uniform: FAIL
- Source (148-156): "Choose a closed ball B_r … so small that [the family] lies in O on an open neighborhood of B_r. Convergence in (length-limit) is uniform on this ball." Uniformity is asserted for the chosen ball. The log-comparison argument gives it on every closed ball that lies in O.
- Lean: from the GE-S5-current data, `∃ R > 0` such that the closed R-ball maps into O and `TendstoUniformlyOn F L atTop (closedBall 0 R)`.
- Finding U1 (blocking):
  - The existential R is strictly weaker than the source, and it is too weak for the declared consumer.
  - `GE-S5-penalty` (proof inputs GE-S5-uniform, GE-L4.2, GE-S4-crofton) is stated for an arbitrary R>0 with `hBall`. Its proof needs uniform convergence on that given ball `K = closedBall 0 R`.
  - The output of GE-S5-uniform says nothing about any ball larger than its own unspecified R. So GE-S5-penalty, as specified, cannot be derived from its declared inputs.
- Required fix: take `(R : ℝ) (hR : 0 < R) (hBall : closed R-ball ⊆ O)` as hypotheses, exactly as in GE-S5-penalty and GE-S5-moments, and conclude `TendstoUniformlyOn F L atTop (closedBall 0 R)`.
  - This is what the source says, and it is true: F_n(g) → A_g > 0, and eq:log-comparison holds pairwise on the compact ball inside O, which gives boundedness and equicontinuity.
  - A closed ball whose image lies in the open set O has an open neighborhood in O, because its image is compact and the family is continuous. So `hBall` matches the paper's "open neighborhood of B_r".
- Everything else in the print is faithful: the EuclideanSpace parameter ball, and `L t` = ℓ_{g_t}(C_g) and `F n t` = w_nℓ_{g_t}(c_n) for every Liouville current. `h1` (some fᵢ ≡ 1) is unused here but harmless.

### GE-S5-penalty: PASS (statement), with an advisory on its proof route
- Source eq:penalty and the following display: `Q_n(t) = F_n(g_t) − ∫ e^{∑t_if_i} dA_g − |t|²`, the limit Q ≤ −|t|² with Q(0)=0, maximizers t_n → 0, and t_n interior for large n.
- Lean: K is the closed ball of radius R in EuclideanSpace (Fin m), with g_t ∈ O on K. Q n t = F n t − ∫ exp(∑ t i·f i x) d(area g) − ‖t‖².
  - ‖·‖ is the Euclidean norm, as the print shows `t : EuclideanSpace ℝ (Fin m)`, which matches |t|².
  - Conclusion: (i) every Q_n has a maximizer on K, and (ii) any sequence of maximizers tends to 0 and is eventually in the open ball, `‖t n‖ < R`.
  - It is faithful and true, given eq:conformal-bound (GE-L4.2) and Crofton for Q(0)=0.
- Advisory P1 (not a statement defect): two proof-route gaps.
  - The proof needs the corrected GE-S5-uniform (U1).
  - Part (i) needs continuity of t ↦ F_n(t) on K, which is eq:log-comparison (GE-S5-log). GE-S5-log is not among Penalty's declared proof inputs, and the GE-S5-uniform conclusion does not supply continuity of each F_n. Add GE-S5-log to `proof_inputs`, or include continuity of each F_n in GE-S5-uniform's conclusion.

### GE-S5-moments: PASS
- Source eq:moments: `w_n ∫_{γ_{c_n}(g_{t_n})} f_i ds = ∫ f_i e^{∑(t_n)_jf_j} dA_g + 2(t_n)_i → ∫ f_i dA_g`.
- Lean: for any maximizers t_n of Q_n on K, and any marked orbits `a n` of g_{t_n} that represent δ_n, define `I n i = w n ∫_0^{period} f_i(π φ_u (a n).point) du`. Then eventually `I n i = ∫ f_i·exp(∑ t n j·f j) dA_g + 2·t n i` for every i, and `I n i → ∫ f_i dA_g`.
  - Signs and the factor 2 match ∂_i of eq:penalty: ∂_i ∫ e^{∑tf} = ∫ f_i e^{∑tf}, and ∂_i ‖t‖² = 2t_i.
  - "Eventually" corresponds to "interior for large n".
- The statement is vacuous if no representing orbit exists. That is acceptable, since GE-S5-diagonal must produce the orbits (via GE-S5-exist and GE-S4-orbit).

### GE-S5-diagonal: PASS
- Source (179-193): indices n(m) strictly increasing, metrics h_m → g smoothly, geodesics γ_m, ν_m = w_{n(m)}ν_{γ_m}, and eq:diagonal: `π_*ν_m ⇀ dA_g` and `𝒞_{h_m}(ν_m) = w_{n(m)}c_{n(m)} → C_g`.
- Lean: from the GE-S5-current data, there exist a StrictMono index map i, metrics `h m ∈ O`, marked orbits `a m` of `h m`, and `h → g` in the SmoothMetric (smooth) topology, with `ν m = toNNReal(w(i m)·period)•symmetrizedOrbit(a m)`, which is w_{n(m)}ν_{γ_m}. The conclusions are:
  - `endpointCurrent(h m).2.2 (ν m) (ofReal(w(i m))•c(i m))`
  - `π_*(ν m) → area g`
  - `ofReal(w(i m))•c(i m) → C_g`
- It is faithful. Its outputs match the hypotheses of GE-S5-limit exactly: ν, α = w c, the base projection, the convergence of currents, and h ∈ O with h → g.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-S5-log | PASS |
| GE-S5-variation | PASS |
| GE-S5-limit | PASS |
| GE-S5-current | PASS |
| GE-S5-uniform | FAIL (U1: the existential radius is weaker than the source and insufficient for GE-S5-penalty) |
| GE-S5-penalty | PASS (advisory P1: proof inputs) |
| GE-S5-moments | PASS |
| GE-S5-diagonal | PASS |

## Not checked

- No proofs.
- No compilation beyond `--review --no-build`.
- No axiom closure.
- I did not re-review the frozen input definitions (GE-D4-*, GE-D5-*, GE-S4-crofton, GE-S5-normalize, GE-D1-*). I read them only to interpret the eight prints.
- I did not check `overleaf/` against `paper/`.
- No cited reports or packets are named in this review, so there was nothing to pass to `--check-names` beyond this file.
