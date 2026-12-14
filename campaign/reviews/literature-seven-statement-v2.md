# Statement Review: `literature-seven-statement-v2`

## Provenance and Scope

- **Package**: `literature`
- **Stage**: `statement` (independent pre-freeze statement review of 7 external literature stubs: 1 revised node `GE-T2.11` and 6 first-review nodes)
- **Reviewer**: `antigravity` / `Gemini 4 Neon (Medium)` / `default`
- **Dispatch ID**: `ctx_29d951274ecd`
- **Task ID**: `task_1b315fd82ed9`
- **Orca session ID**: `orca_session_id:7b72c542-418e-48ef-b347-6fb42756b377`
- **Terminal handle**: `structworker_4d68ee4f-0187-49b2-9c40-584daaf39937`
- **Review date**: `2026-12-13`
- **Independence**: Contributors recorded in brief are `codex/gpt-6.3-astra`; reviewer is `antigravity` and authored nothing in this package.
- **Candidate commit**: `ac6f248f903e35ffb584b1a16870318be09beeaf` (verified zero working-tree diff on all 7 Lean files and 6 node files relative to candidate commit; `blueprint/nodes/GE-T2.11.md` differed only by the prior review log line from `campaign/reviews/literature-eight-statement-v1.md`)
- **Lake directory**: formalization_Yangyang
- **Git commit policy**: Per reviewer role rules ("edit nothing else and commit nothing: the coordinator integrates"; "no canonical Git commit or state change is authorized by this review"), no Git commit was made in the shared checkout. Report and per-node Review log lines are written in the assigned checkout for coordinator integration.

## Candidate Blob Hashes

Computed by: `campaign_ops.py receipt-hashes --commit ac6f248f903e35ffb584b1a16870318be09beeaf blueprint/nodes/GE-T2.11.md blueprint/nodes/GE-T2.8.md blueprint/nodes/GE-X-blpExpansion.md blueprint/nodes/GE-X-blpSmoothProjection.md blueprint/nodes/GE-T2.10.md blueprint/nodes/GE-X-swCriterion.md blueprint/nodes/GE-X-swOperator.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGenericJets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSingularSupport.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalUniqueContinuation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWaveCriterion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWaveOperator.lean`

```text
commit ac6f248f903e35ffb584b1a16870318be09beeaf
sha256 d3848ca7f32275eb3b053fc65e2748dc6b6ccefcc1a373088c43b5776e7057ae  blueprint/nodes/GE-T2.11.md
sha256 24d13c53831a46e82292714c4c8f917d9aebab19308c7172e031c936df847f7b  blueprint/nodes/GE-T2.8.md
sha256 a703da8cae9a54b495815d61c86df40872869467c901f8b6548fa28840c99f43  blueprint/nodes/GE-X-blpExpansion.md
sha256 d30521a9fe0882dd959a07d051794848c693a0b749269dedced8b3c155feea0b  blueprint/nodes/GE-X-blpSmoothProjection.md
sha256 ff45049fbefeebd9c16750330511a02688da7e3ea05d93c45997c3c13788d510  blueprint/nodes/GE-T2.10.md
sha256 cf19d495450407a6a3e75e88930a8576b1aaed0558ecaded6b9f3fade091e518  blueprint/nodes/GE-X-swCriterion.md
sha256 5d5a53b5ddc39cfd81cb24d6e3f571c60f4e6a611ddc190b4c1fd78cea95764f  blueprint/nodes/GE-X-swOperator.md
sha256 a6caa5cdcaa223032fc92bf436ca2f301f1a6887a45ece98fe660a30f0d50433  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGenericJets.lean
sha256 897510411a374dae2c0c829564c21f4f43821aecd8e61d565c8a0a1709a92b2a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSingularSupport.lean
sha256 9a7f95ac50e1301e81d1939aa6615cb5a5fd8692eb6fe11527b660ebb1fe5c39  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalModeExpansion.lean
sha256 53eb9f8d8b42debd046d92a4a5fb61b320c4632325fd61b9eac613a26d1329d6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSmoothProjection.lean
sha256 a6620ed5bd175db6693ee606d260fb14d98067c2baa2d2db76e640403d574b6f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalUniqueContinuation.lean
sha256 24b72df57adc870a11806dec05de1da78b576c0eaca4c0fd6d002f57dfa76097  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWaveCriterion.lean
sha256 541176b1746166c7cc2a9b3da03c12e9d2f15c813ad087684cbf6f4b152c4f55  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWaveOperator.lean
```

## Summary of Verdicts

| Node | Lean declaration | Print check (`--review`) | Verdict |
| --- | --- | --- | --- |
| `GE-T2.11` | `GrassmannianYangyang.externalGenericJets` | Passed (0 elisions) | **PASS** |
| `GE-T2.8` | `GrassmannianYangyang.externalSingularSupport` | Passed (0 elisions) | **PASS** |
| `GE-X-blpExpansion` | `GrassmannianYangyang.externalModeExpansion` | Passed (0 elisions) | **PASS** |
| `GE-X-blpSmoothProjection` | `GrassmannianYangyang.externalSmoothProjection` | Passed (0 elisions) | **PASS** |
| `GE-T2.10` | `GrassmannianYangyang.externalUniqueContinuation` | Passed (0 elisions) | **PASS** |
| `GE-X-swCriterion` | `GrassmannianYangyang.externalWaveCriterion` | Passed (0 elisions) | **PASS** |
| `GE-X-swOperator` | `GrassmannianYangyang.externalWaveOperator` | Passed (0 elisions) | **PASS** |

---

## Detailed Node-by-Node Review

### 1. `GE-T2.11` (`GrassmannianYangyang.externalGenericJets`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-T2.11` exited 0 (`[statement checked]`, 0 elisions).
- **Revision check against `campaign/reviews/literature-eight-statement-v1.md`**:
  - Commit `ac6f248f903e35ffb584b1a16870318be09beeaf` modifies only line 75 of `ExternalGenericJets.lean`, replacing `(∀ᶠ z in 𝓝 0, F (j z) = j (G z))` with `GrassmannianEquidistribution.FlatJetThree (F ∘ j - j ∘ G)`.
  - `FlatJetThree` (verified in `formalization/GrassmannianEquidistribution/Analysis/Calculus/FlatJet.lean:20-22`) asserts vanishing of the value and the 1st, 2nd, and 3rd Fréchet derivatives at `0`.
  - Combined with `ContDiffAt ℝ 3 j 0`, `ContDiffAt ℝ 3 F 0`, `ContDiffAt ℝ 3 G 0`, `Function.Injective (fderiv ℝ j 0)`, and `centerForm g (c 0) (vel (c 0) ∘ s ∘ j)`, this enforces exact 3-jet conjugacy $J^3_0(F \circ j) = J^3_0(j \circ G)$ and first-order invariance `fderiv ℝ F 0 ∘ fderiv ℝ j 0 = fderiv ℝ j 0 ∘ fderiv ℝ G 0` (locking `q` to the exact number of conjugate pairs of unit-modulus multipliers), while eliminating the $r = 4$, $n \ge 2$ Darboux-on-center-manifold regularity obstruction identified in v1.
  - All other components (dimension `n + 1 ≥ 2`, regularity `4 ≤ r ≤ ∞`, Christoffel formula, unit-speed geodesic equation, transverse $C^3$ return section, `centerForm` sign matching $d\alpha = \sum dy_j \wedge dx_j$, 4-elementary condition, `β.det ≠ 0`, immersed weak-branch transversality including homoclinics, and $C^r$ residuality) remain intact and match Contreras, Annals of Mathematics 172 (2010), Theorem C(i), pp. 763–764, 766–770.
- **Consumer check**: Matches `GE-S3-select` (which specializes to `n = 1`, `r = ∞`, where `Center 1` and `Disk 1` both have real dimension 2).
- **Verdict**: **PASS**.

### 2. `GE-T2.8` (`GrassmannianYangyang.externalSingularSupport`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-T2.8` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: Bohr–Lefeuvre–Paternain (BLP), arXiv `2301.07391v3`, Corollary 4.2, p. 17 (quoted in node Statement; citing paper `paper/sections/02-preliminaries.tex:101-104`, `overleaf/sections/02-preliminaries.tex:245-252`).
  - Surface hypotheses: smooth closed oriented Riemannian surface (`[Fact (finrank ℝ B = 2)]`, `[IsManifold 𝓘(ℝ, B) ∞ M]`, `[CompactSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[MeasurableSpace M]`, `[BorelSpace M]`, `[Nonempty M]`, `g : SmoothMetric B M`, `o : Orientation 𝓘(ℝ, B) M (Fin 2)`). No extra curvature or connectedness restriction beyond `Nonempty M` (required by `ProbabilityMeasure` for `liouville g`; empty `M` is vacuous).
  - Distribution and invariance: `IsDistribution o u` and `WeakFirstIntegral o u` (`∀ f, SmoothTest o f → u (flowDerivative f) = 0`), matching $Xu = 0$ in $\mathcal{D}'(SM)$ since $X^* = -X$ for Liouville measure.
  - Smooth low modes and normalized Liouville law: `SmoothTest o a`, `SmoothTest o b`, `HasMode o u 0 (functionPairing m₀ a)`, `HasMode o u 1 (functionPairing m₀ b)` where `m₀ = (liouville g : Measure (UnitSphere g))`. Verified from `Projection.lean` and `Transport.lean` that `HasMode o u k v` (`∀ f, u (dualMode o k f) = v f`) corresponds under the sesquilinear pairing $\langle u, \phi \rangle_{\text{BLP}} = u(\bar{\phi})$ to $\langle v, \phi \rangle_{\text{BLP}} = \langle u, \phi_k \rangle_{\text{BLP}}$, i.e. $u_k = v$. Because `m₀` is a positive constant multiple of unnormalized Liouville volume, representing $u_0, u_1$ by smooth functions `a, b` against `m₀` is equivalent to $u_0 + u_1 \in C^\infty(M, \Omega_0 \oplus \Omega_1)$.
  - Conclusions: `K := singularSupport o m₀ u` (complement of the union of open sets on which `u` is represented by a smooth function against `m₀`) satisfies `IsClosed K`, `∀ t : ℝ, Φ t '' K = K`, and `∀ z ∈ K, ¬ HasConjugatePoints g (fun t ↦ baseProjection g (Φ t z))` (no nonzero Jacobi field along the full geodesic vanishing at two distinct real times).
- **Consumer check**: Matches `GE-S3-regular`.
- **Verdict**: **PASS**.

### 3. `GE-X-blpExpansion` (`GrassmannianYangyang.externalModeExpansion`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-blpExpansion` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: BLP, arXiv `2301.07391v3`, §2.1.2 after (2.5), p. 8 (quoted in node Statement; citing paper `paper/sections/02-preliminaries.tex:89-100`, `overleaf/sections/02-preliminaries.tex:146-157`).
  - Conjugated test convention: `anti := fun v f ↦ v (fun z ↦ conj (f z))` converts the project's complex-bilinear distribution `u` into BLP's sesquilinear pairing (linear in `u`, conjugate-linear in the test `f`).
  - Degree-$k$ components: yields `v : ℤ → D` with `IsDistribution o (v k)` and `HasMode o (v k) k (v k)` ($u_k \in \mathcal{D}'(M, \Omega_k) \subset \mathcal{D}'(SM)$).
  - Projection identity: `anti (v k) f = anti u (dualMode o (-k) f)` for every `SmoothTest o f`. Verified from `Projection.lean` (`dualMode_turn`, `turn_coe`) that `dualMode o (-k) f z = ∫ θ, e^{-ikθ} f(R_θ z) dθ/(2π)` lies in $\Omega_k = \ker(V - ik)$, so this matches $\langle u_k, \phi \rangle = \langle u, \phi_k \rangle$ verbatim.
  - Convergence: `HasSum (fun k ↦ anti (v k) f) (anti u f)` gives unconditional (absolute) summability over `ℤ` for each fixed smooth test `f`, justified on compact `SM` by rapid decay of `dualMode o (-k) f` in every $C^m$ seminorm and finite order of `u`.
- **Consumer check**: Matches `GE-S2-Fourier` and `GE-S2-Szego`.
- **Verdict**: **PASS**.

### 4. `GE-X-blpSmoothProjection` (`GrassmannianYangyang.externalSmoothProjection`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-blpSmoothProjection` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: BLP, arXiv `2301.07391v3`, §2.1.2 (2.4)–(2.5), p. 8 (quoted in node Statement).
  - Pointwise unconditional expansion: `∀ z : S, HasSum (fun k : ℤ ↦ dualMode o (-k) f z) (f z)` for every `SmoothTest o f`.
  - Smoothness and character: `SmoothTest o (dualMode o (-k) f)` and `∀ z : S, verticalDerivative o (dualMode o (-k) f) z = k * Complex.I * dualMode o (-k) f z`. Verified in `CircleAction.lean:58` (`turn_coe : turn o t z = rotate o t z`) and `Projection.lean:51` (`dualMode_turn`) that the sign matches $\Omega_k = \ker(V - ik)$ with `V = verticalDerivative o`.
  - Orthogonal projection in $L^2(SM, m_0)$: for every smooth `h` with `verticalDerivative o h = k * I * h`, `(∫ z, (f z - dualMode o (-k) f z) * conj (h z) ∂m₀) = 0`. Normalization of `m₀ = liouville g` scales the $L^2$ inner product by a positive constant and preserves orthogonality.
- **Consumer check**: Matches `GE-S2-Fourier`, `GE-S2-Szego`, and `GE-S2-low`.
- **Verdict**: **PASS**.

### 5. `GE-T2.10` (`GrassmannianYangyang.externalUniqueContinuation`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-T2.10` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: Strohmaier–Witten (SW), arXiv `2302.02709v2`, Proposition D.2, p. 36 (quoted in node Statement; citing paper `paper/sections/02-preliminaries.tex:258-265`, `overleaf/sections/02-preliminaries.tex:286-294`).
  - Manifold hypotheses: real-analytic Hausdorff second-countable manifold `N` (`[IsManifold 𝓘(ℝ, E) ω N]`, `[T2Space N]`, `[SecondCountableTopology N]`) of any finite dimension.
  - Distribution density & wavefront condition (`chartLaw u`): linear functional `u : (N → ℂ) →ₗ[ℂ] ℂ` whose restriction to each analytic chart `chartAt E x` is a distribution `v : 𝓓'(U, ℂ)` with `(p, ξ) ∈ analyticWaveFront v → (p, -ξ) ∉ analyticWaveFront v`. Analytic coordinate changes multiply densities by a nowhere-zero analytic absolute Jacobian and transform covectors linearly (commuting with negation), preserving $\mathrm{WF}_a(v) \cap (-\mathrm{WF}_a(v)) = \varnothing$.
  - Local hypersurface unique continuation (both sides): universally quantified over any locally defined $C^\infty$ hypersurface `(Z, x, ρ)` with `ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ) ∞ ρ x` and `mfderiv ρ x ≠ 0` (which suffices for Hörmander's support theorem via an inscribed tangent ball in $\{\rho < 0\}$). Yields open `U ∋ x` on which `Z ↔ ρ = 0` and both sides `U ∩ {ρ < 0}` and `U ∩ {0 < ρ}` are connected, such that `zeroOn u (U ∩ {ρ < 0})` implies `zeroOn u V` on an open `V` with `Z ∩ U ⊆ V ⊆ U`. Applying the universal statement to `-ρ` yields the symmetric side `U ∩ {0 < ρ}` as well.
  - Connected-manifold global conclusion: `ConnectedSpace N → ∀ u, chartLaw u → ∀ U, IsOpen U → U.Nonempty → zeroOn u U → zeroOn u univ`. Correctly concludes distributional vanishing `zeroOn u univ` (not pointwise vanishing on non-smooth functions).
- **Consumer check**: Matches `GE-S3-continue`.
- **Verdict**: **PASS**.

### 6. `GE-X-swCriterion` (`GrassmannianYangyang.externalWaveCriterion`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-swCriterion` exited 0 (`[statement checked]`, 0 elisions; division-by-zero and `Real.rpow` notices are benign: denominators are constant `(2 : ℝ) ≠ 0` and the `rpow` base is `2 * Real.pi > 0`).
- **Source comparison**: SW, arXiv `2302.02709v2`, §2.3 p. 9 and Appendix B Propositions B.1–B.2, pp. 32–33 (quoted in node Statement).
  - Setting: arbitrary finite-dimensional real inner product space `E`, arbitrary complex Hilbert space `H` (`[InnerProductSpace ℂ H] [CompleteSpace H]`), nonzero `ξ ≠ 0`, and Hilbert-valued distribution `u : (E → ℂ) →ₗ[ℂ] H` satisfying compact finite-order seminorm bounds.
  - FBI side (Prop. B.1, p. 32): cutoff `χ` smooth compactly supported with `χ = 1` near `p`, open `W ∋ p`, open cone `Γ ∋ ξ` (`0 ∉ Γ`), `C, δ > 0`, and `‖u (fun y ↦ χ y * exp((-‖η‖/2 * ‖x-y‖^2) - I * ⟪y-x, η⟫))‖ ≤ C * exp(-δ * ‖η‖)` for `x ∈ W`, `η ∈ Γ`.
  - Fourier-sequence side (Prop. B.2, p. 33): open `W ∋ p`, compact `K`, open cone `Γ ∋ ξ` (`0 ∉ Γ`), `v : ℕ → Func`, `m : ℕ`, `C > 0` such that for all `n ≥ 1`, `v n` satisfies the uniform compact-support bound `bound K m C (v n)` on all smooth functions (forcing `supp(v n) ⊆ K` and uniform boundedness in $\mathcal{E}'(E; H)$), `v n = u` on `test W`, and `‖y‖^n * ‖(2π)^(-d/2) • v n (fun x ↦ exp(-I * ⟪x, y⟫))‖ ≤ C * (C * (n + 1))^n` for `y ∈ Γ`.
  - Sign verification: independently tested on the 1D distribution $u(y) = (y + i 0)^{-1}$; both the FBI phase $-|\eta||x-y|^2/2 - i\langle y-x, \eta\rangle$ and the Fourier phase $-i\langle x, y\rangle$ give decay on $\eta < 0$ and non-decay on $\eta > 0$, confirming exact sign consistency between both sides of the equivalence.
- **Consumer check**: Matches `GE-L2.9`.
- **Verdict**: **PASS**.

### 7. `GE-X-swOperator` (`GrassmannianYangyang.externalWaveOperator`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-swOperator` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: SW, arXiv `2302.02709v2`, Appendix C, pp. 34–35 (quoted in node Statement).
  - Hypotheses: open `U : Opens E`, distributions `u w : 𝓓'(U, ℂ)`, order bound `m : ℕ`, finite sum of `n` terms with real-analytic coefficients `AnalyticOnNhd ℝ (a i) U` and constant-direction words `v i : List E` of length `≤ m`.
  - Transposed differential operator action: `ψ i = (v i).foldl (fun f d x ↦ -fderiv ℝ f x d) (fun x ↦ a i x * φ x)` and `w.complexPairing φ = ∑ i, u.complexPairing (ψ i)`. Integration by parts confirms this encodes $w = P u$ where $P = \sum_i a_i(x) \partial_{v_i}$ (with constant directional derivatives commuting).
  - Principal symbol & conclusion: for `(p, ξ) ∈ analyticWaveFront u` (which entails `p ∈ U` and `ξ ≠ 0`), either `(p, ξ) ∈ analyticWaveFront w` or `∑ i, (if (v i).length = m then a i p * ((v i).map (fun d ↦ I * ⟪ξ, d⟫)).prod else 0) = 0`. Under the negative Fourier phase $e^{-i\langle x, \xi\rangle}$, $\partial_d(e^{i\langle x, \xi\rangle}) = i\langle \xi, d\rangle e^{i\langle x, \xi\rangle}$, matching $\sigma_m(P)(p, \xi) = \sum_{|\alpha|=m} a_\alpha(p) (i\xi)^\alpha$ verbatim (including the `m = 0` case where the empty product is `1`).
- **Consumer check**: Matches `GE-L2.9`.
- **Verdict**: **PASS**.

## What Was Not Checked

- Original PDFs of the cited external papers (Contreras Annals 172, BLP arXiv `2301.07391v3`, Strohmaier–Witten arXiv `2302.02709v2`) are not present in the local checkout; verification was performed against the verbatim quotations and checked PDF SHA-256 records in the node files, the citing paper (`paper/sections/02-preliminaries.tex` and `overleaf/sections/02-preliminaries.tex`), the underlying Lean definitions in `formalization/GrassmannianEquidistribution/`, and direct mathematical derivation of every formula, sign, and regularity count.
- No proofs, `--lean` builds, or `--deep` axiom audits were run (out of scope for `statement` review of `external: true` stubs).
