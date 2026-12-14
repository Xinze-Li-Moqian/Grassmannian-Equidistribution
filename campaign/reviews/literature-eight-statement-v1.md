# Statement Review: `literature-eight-statement-v1`

## Provenance and Scope

- **Package**: `literature`
- **Stage**: `statement` (independent pre-freeze statement review of 8 external literature stubs)
- **Reviewer**: `antigravity` / `Gemini 4 Neon (Medium)` / `default`
- **Dispatch ID**: `ctx_1a861a7d3a9e`
- **Task ID**: `task_2717648ff7f5`
- **Orca session ID**: `orca_session_id:e9703f3f-8d1b-4ff0-8afb-fd4f31bfbf29`
- **Terminal handle**: `structworker_91427a80-ddb8-4e78-ab25-0646a918b4d3`
- **Review date**: `2026-12-13`
- **Independence**: Contributors recorded in brief are `codex/gpt-6.3-astra`; reviewer is `antigravity` and authored nothing in this package.
- **Candidate commit**: `f3ab8eef4553d3527045a687220e9aa0aab15052` (verified zero working-tree diff on all 8 node files and all 8 Lean files relative to candidate commit)
- **Lake directory**: formalization_Yangyang
- **Git commit policy**: Per reviewer role rules ("edit nothing else and commit nothing: the coordinator integrates"; "no canonical Git commit or state change is authorized by this review"), no Git commit was made in the shared checkout. Report and per-node Review log lines are written in the assigned checkout for coordinator integration.

## Candidate Blob Hashes

Computed by: `campaign_ops.py receipt-hashes --commit f3ab8eef4553d3527045a687220e9aa0aab15052 blueprint/nodes/GE-X-liStaffa.md blueprint/nodes/GE-X-whitneyEmbedding.md blueprint/nodes/GE-X-whitneyApproximation.md blueprint/nodes/GE-X-contrerasOliveira.md blueprint/nodes/GE-X-abbondandoloMajer.md blueprint/nodes/GE-T2.11.md blueprint/nodes/GE-X-greenLine.md blueprint/nodes/GE-X-primeReturnPerturbation.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiStaffa.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyEmbedding.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyApproximation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalHomoclinics.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalStableGraph.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGenericJets.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGreenLimits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalPerturbSegments.lean`

```text
commit f3ab8eef4553d3527045a687220e9aa0aab15052
sha256 7e6d8f785daf476c3723899bfa0b31fa7e6be92299303650013c54300bdb2d11  blueprint/nodes/GE-X-liStaffa.md
sha256 6970cb5b130423854ff933d5c76a2ad7c8799ae5dae5e87a49c441fa053b8f57  blueprint/nodes/GE-X-whitneyEmbedding.md
sha256 6a8641ce3640fba2a32a0eaf4df332eac4f9ea43912f49813caecccd084303d3  blueprint/nodes/GE-X-whitneyApproximation.md
sha256 6e5d22e17d6bb2c184f59251e441c338df7a5357dbe615f15e15431bcdbc7a21  blueprint/nodes/GE-X-contrerasOliveira.md
sha256 eae773fe020b55342ec0ca59d891c28658ba143ff02d878d557aa5fca817c684  blueprint/nodes/GE-X-abbondandoloMajer.md
sha256 d3848ca7f32275eb3b053fc65e2748dc6b6ccefcc1a373088c43b5776e7057ae  blueprint/nodes/GE-T2.11.md
sha256 d9d6fc27af9e3266da432e56b671486ef85c9e3b7d919d85214c56264f6a8577  blueprint/nodes/GE-X-greenLine.md
sha256 4cef9c02df56eaa36ae1cf57960c4b58e5d244ad71d5416c3bfc6b20c29f07d7  blueprint/nodes/GE-X-primeReturnPerturbation.md
sha256 23615fa10fb71bb0bef734dcacd030c6626dacfb8492ce5d5b73ea30f3a6dd1c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiStaffa.lean
sha256 2769fb0ab43f2b22769f8db99c8f2cd5e68eda1981bc8cd2520f5ccc1145afb9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyEmbedding.lean
sha256 2b802daed3c84aaf6bc90b79d115e2ff1595fa2b3ba6483eec883065ec1ceaf7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalWhitneyApproximation.lean
sha256 6d11ac833068dd344f859a413e91acd04100e92338e24bcc5525a731f7604420  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalHomoclinics.lean
sha256 09359de392769fec1531dbc4bc248c28093faeb2438d2621b08b232b74a95d2d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalStableGraph.lean
sha256 6d0b0fbe09ea9331f75d303aea064f1aa73f0815b7f4de9d151352956bded6cd  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGenericJets.lean
sha256 0ae7c72ef7c05e9c3a97fbee02fb6c0cddb7264e6a0e241e83d0fda4ca34635a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGreenLimits.lean
sha256 6a3a461339572f40284176b02c1f9f606f5cdc0eb05dbd1cbf1de0a0394cc246  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalPerturbSegments.lean
```

## Summary of Verdicts

| Node | Lean declaration | Print check (`--review`) | Verdict |
| --- | --- | --- | --- |
| `GE-X-liStaffa` | `GrassmannianYangyang.externalLiStaffa` | Passed (0 elisions) | **PASS** |
| `GE-X-whitneyEmbedding` | `GrassmannianYangyang.externalWhitneyEmbedding` | Passed (0 elisions) | **PASS** |
| `GE-X-whitneyApproximation` | `GrassmannianYangyang.externalWhitneyApproximation` | Passed (0 elisions) | **PASS** |
| `GE-X-contrerasOliveira` | `GrassmannianYangyang.externalHomoclinics` | Passed (0 elisions) | **PASS** |
| `GE-X-abbondandoloMajer` | `GrassmannianYangyang.externalStableGraph` | Passed (0 elisions) | **PASS** |
| `GE-T2.11` | `GrassmannianYangyang.externalGenericJets` | Passed (0 elisions) | **FAIL** |
| `GE-X-greenLine` | `GrassmannianYangyang.externalGreenLimits` | Passed (0 elisions) | **PASS** |
| `GE-X-primeReturnPerturbation` | `GrassmannianYangyang.externalPerturbSegments` | Passed (0 elisions) | **PASS** |

---

## Detailed Node-by-Node Review

### 1. `GE-X-liStaffa` (`GrassmannianYangyang.externalLiStaffa`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-liStaffa` exited 0 (`[statement checked]`, 0 elisions; single division-by-zero notice).
- **Source comparison**: Li–Staffa, arXiv `2205.13694v3`, Theorem 1.1, pp. 1–2 (quoted in node Statement).
  - Manifold hypotheses: closed smooth 2-manifold (`[Fact (finrank ℝ B = 2)]`, `[IsManifold 𝓘(ℝ, B) ∞ M]`, `[CompactSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[Nonempty M]`), with no orientation, curvature, or prime-orbit restriction.
  - Genericity: `∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M)` matches Baire-generic in the $C^\infty$ topology on Riemannian metrics.
  - Sequence and multiplicity: `∃ a : ℕ → MarkedOrbit h` supplies a single sequence of nonstationary closed unit-speed geodesics retaining full marked periods `(a j).period > 0` with multiplicity in both numerator and denominator.
  - Quantifiers & limit: `∀ f : M → ℝ, ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f → Tendsto ... (𝓝 (∫ x, f x ∂(areaProbability h : Measure M)))`. One sequence works simultaneously for all smooth real test functions; `Finset.range (n + 1)` has `n + 1 ≥ 1` strictly positive terms, so the denominator `∑ j ∈ Finset.range (n + 1), (a j).period` is strictly positive and division by zero never fires.
- **Consumer check**: Matches `GE-S1-generic` (extension to continuous tests happens outside the stub).
- **Verdict**: **PASS**.

### 2. `GE-X-whitneyEmbedding` (`GrassmannianYangyang.externalWhitneyEmbedding`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-whitneyEmbedding` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: Whitney, Annals 37 (1936), §8, Theorem 1, p. 654 (quoted in node Statement).
  - Generality: arbitrary finite-dimensional model space `E` (`m = finrank ℝ E ≥ 0`), Hausdorff second-countable boundaryless $C^r$ manifold `M` (`[T2Space M] [SecondCountableTopology M]`, `modelWithCornersSelf ℝ E`), for all `r : WithTop ℕ∞` with `1 ≤ r` and `r ≤ ∞` (all finite integers $r \ge 1$ and $\infty$). No unnecessary compactness assumption.
  - Conclusion: real-analytic (`IsManifold IE ω N`, where `ω = Top.top : WithTop ℕ∞`) $m$-manifold `N`, $C^r$-diffeomorphism `M ≃ₘ^r⟮IE, IE⟯ N`, and real-analytic topological embedding and immersion `ι : N → EuclideanSpace ℝ (Fin (2 * finrank ℝ E + 1))`.
- **Consumer check**: Matches `GE-S3-model` (specializing to $m = 2$, $r = \infty$ outside the stub).
- **Verdict**: **PASS**.

### 3. `GE-X-whitneyApproximation` (`GrassmannianYangyang.externalWhitneyApproximation`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-whitneyApproximation` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: Whitney, Annals 37 (1936), §8, Theorem 2(a),(d), p. 654 and §§5–6, pp. 651–652 (quoted in node Statement).
  - Domain and target manifolds: embedded real-analytic manifolds `i : M → ℝ^a` and `j : N → ℝ^b` (each topological embedding + analytic + immersion) of arbitrary finite dimensions `m, n`.
  - Admissible coordinate systems: locally finite covers `A` on `M` and `B` on `N` by maximal-atlas analytic charts whose targets contain `Metric.closedBall 0 (rA i)` / `Metric.closedBall 0 (rB i)` (extending analytically across the closed parameter balls) with open balls covering `M` / `N` and only finitely many meeting any compact set.
  - Regularity and tolerance: finite `r : ℕ`, `ContMDiff IE 𝓘(ℝ, Space n) r f`, positive continuous `η : C(M, ℝ)`.
  - Approximation including order zero: yields real-analytic `F : M → N` such that for every domain chart `A l` and `x ∈ Metric.ball 0 (rA l)` (with `p := (A l).symm x`), there is a target chart `B k` containing both `f p` and `F p` in its open parameter ball, and for all `d ≤ r` (including `d = 0`, where `iteratedFDeriv ℝ 0` evaluates the map itself) and all coordinate multi-indices `v : Fin d → Fin (finrank ℝ E)`, the Euclidean norm of the partial derivative difference is `< η p`.
- **Consumer check**: Matches `GE-S3-model` and `GE-S3-approx`.
- **Verdict**: **PASS**.

### 4. `GE-X-contrerasOliveira` (`GrassmannianYangyang.externalHomoclinics`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-contrerasOliveira` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: Contreras–Oliveira, arXiv `2205.14848v2`, Theorem A, p. 2 (quoted in node Statement; verified via web search that Theorem A is stated for any closed surface without requiring orientability).
  - Hypotheses: closed connected smooth surface (`[Fact (finrank ℝ B = 2)]`, `[CompactSpace M]`, `[ConnectedSpace M]`), smooth metric `g` with `KupkaSmale g` (which is at least as strong as Contreras–Oliveira's Kupka–Smale condition on p. 2), hyperbolic marked periodic orbit `γ : MarkedOrbit g` with `g.HyperbolicReturn γ.point γ.period`.
  - Weak manifolds `W atTop` and `W atBot`: defined using open neighborhoods of the diagonal in `S × S` (the unique uniformity on compact Hausdorff `UnitSphere g`) with `∃ s : ℝ`, matching $W^s(\Gamma) = \bigcup_{z \in \Gamma} W^s(z)$ and $W^u(\Gamma) = \bigcup_{z \in \Gamma} W^u(z)$.
  - Closure equality: `closure (W atTop) = closure (W atBot)` in ambient `UnitSphere g`.
  - Immersed branch topology: `branch l x y` asserts a path `c : [0, 1] → W l \ (Φ).orbit p` from `x` to `y` continuous in the uniform-on-$[0,\infty)$ (for `Filter.atTop`) or uniform-on-$(-\infty,0]$ (for `Filter.atBot`) trajectory topology, which matches the immersed manifold topology on $W^s(\Gamma) \setminus \Gamma$ and $W^u(\Gamma) \setminus \Gamma$. Quantifying `∀ x ∈ W l \ orbit p, ∃ y ∈ (W atTop ∩ W atBot) \ orbit p, ∀ t, branch l x (Φ t y)` gives a homoclinic orbit in every immersed connected component of $W^s(\Gamma) \setminus \Gamma$ and $W^u(\Gamma) \setminus \Gamma$.
- **Consumer check**: Matches `GE-T2.14`.
- **Verdict**: **PASS**.

### 5. `GE-X-abbondandoloMajer` (`GrassmannianYangyang.externalStableGraph`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-abbondandoloMajer` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: Abbondandolo–Majer, arXiv `math/0506292v2`, Theorem 3.1, pp. 9–10 (quoted in node Statement).
  - Setting: arbitrary real Banach spaces `A` ($E^s$) and `B` ($E^u$); `Prod A B` in Mathlib carries the adapted maximum norm `‖(x, y)‖ = max ‖x‖ ‖y‖`, so `Metric.closedBall (0 : A × B) r = closedBall 0 r ×ˢ closedBall 0 r`.
  - Regularity and hyperbolicity: `k : WithTop ℕ∞` with `1 ≤ k` (covering all $1 \le k \le \omega$), $C^k$ local diffeomorphism `f : OpenPartialHomeomorph (A × B) (A × B)` fixing `0 ∈ f.source`, block-diagonal derivative `fderiv ℝ f 0 p = (a p.1, b p.2)` with `‖a‖ < 1` and `‖b.symm‖ < 1`.
  - Conclusion: `∃ r₀ > 0` such that for all `r ∈ Ioc 0 r₀`, `Metric.closedBall 0 r ⊆ f.source` and there is `w : A → B` with `ContDiffOn ℝ k w (Metric.closedBall 0 r)`, `w 0 = 0`, `fderiv ℝ w 0 = 0`, whose graph over `closedBall 0 r` equals `{p | (∀ n, f^[n] p ∈ closedBall 0 r) ∧ Tendsto (fun n ↦ f^[n] p) atTop (𝓝 0)}` (which also implies `w (closedBall 0 r) ⊆ closedBall 0 r` via `n = 0`).
- **Consumer check**: Matches `GE-S3-stable`.
- **Verdict**: **PASS**.

### 6. `GE-T2.11` (`GrassmannianYangyang.externalGenericJets`) — **FAIL**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-T2.11` exited 0 (`[statement checked]`, 0 elisions).
- **Verified parts**:
  - Dimension `finrank ℝ E = n + 1` (`0 < n`) and metric regularity `4 ≤ r ≤ ∞` on compact smooth `M`.
  - Christoffel formula (`2 * G x (A x u v) w = D_u G(v,w) + D_v G(u,w) - D_w G(u,v)`) and unit-speed geodesic equation (`unitLine`).
  - Local transverse $C^3$ return section (`sectionReturn`) and complexified eigenvalues (`eigen`).
  - Symplectic pullback `centerForm`: `fderiv ℝ (α v) z u - fderiv ℝ (α u) z v = ∑ j, ((u j).im * (v j).re - (u j).re * (v j).im)` matches $d(g(v, dx)) = \sum_j dy_j \wedge dx_j$ with exact sign and normalization.
  - Immersed weak branches (`weak`, `tangentBranch`) and transversality (`transverse`, including `c = b`) in `ker d(g(v,v)-1)`.
  - $C^r$ topology (`metricOpen`) and Baire residuality (`⋂ i, U i`).
  - Simple eigenvalues (`2*n` distinct roots), 4-elementary condition (`∑ |ν i| ∈ Icc 1 4 → ∏ ρ i ^ (ν i) ≠ 1`), and `β.det ≠ 0` (vacuous for `q = 0`).
- **Blocking finding (stronger than cited source / fails at $r = 4$ for $n \ge 2$)**:
  - In `jetQ` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGenericJets.lean:73-76`), the statement requires simultaneously:
    1. `ContDiffAt ℝ 3 j 0`,
    2. `centerForm g (c 0) (vel (c 0) ∘ s ∘ j)` (exact neighborhood Darboux pullback `(s ∘ j)^* dα = ∑ dy_i ∧ dx_i` on `𝓝 0`), and
    3. `(∀ᶠ z in 𝓝 0, F (j z) = j (G z))` (exact neighborhood invariance of the center manifold `j(U)` under `F`).
  - Contreras, Annals of Mathematics 172 (2010), Theorem C(i), pp. 764 and 768–770, asserts membership of the **3-jet** of $F$ in $Q \subset J^3_s(2n)$, not the existence of an exact $C^3$ Darboux chart on an exact $C^3$ invariant center manifold.
  - At the boundary regularity `r = 4` in dimension $n + 1 \ge 3$ ($n \ge 2$) for a partially elliptic periodic orbit ($1 \le q < n$), a generic $C^4$ metric $g \in R^4(M)$ is not $C^{4,\alpha}$ or $C^5$; its Poincaré return $F$ is only $C^3$, so an exact invariant center manifold $W^c$ is in general only $C^3$ (not $C^{3,\alpha}$ or $C^4$). Pulling back $d\alpha|_\Sigma$ (which is $C^3$) to $W^c$ via a $C^3$ embedding loses one derivative and yields a $C^2$ symplectic 2-form $\omega_c$ on $W^c$. By the integer-regularity obstruction for Moser/Darboux pullbacks (Dacorogna–Moser 1990), a $C^2$ symplectic form on $\mathbb{R}^{2q}$ does not in general admit a $C^3$ Darboux chart $j$ (Moser's trick only yields $C^2$). Thus the combination of exact neighborhood invariance `∀ᶠ z in 𝓝 0, F (j z) = j (G z)` with `ContDiffAt ℝ 3 j 0` and exact `centerForm` is strictly stronger than Contreras Theorem C(i) and is not supported at $r = 4$, $n \ge 2$.
  - **Required fix**: Replace `(∀ᶠ z in 𝓝 0, F (j z) = j (G z))` with `GrassmannianEquidistribution.FlatJetThree (F ∘ j - j ∘ G)`. This still enforces `fderiv ℝ F 0 ∘ fderiv ℝ j 0 = fderiv ℝ j 0 ∘ fderiv ℝ G 0` (so `q` remains the exact number of elliptic eigenvalue pairs), matches the 3-jet definition of $Q$ on pp. 768–770, and holds for all $4 \le r \le \infty$ (via a $C^3$ Darboux chart on the $C^4$ transverse section $\Sigma$ composed with the polynomial 3-jet center/Birkhoff reduction).
- **Verdict**: **FAIL**.

### 7. `GE-X-greenLine` (`GrassmannianYangyang.externalGreenLimits`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-greenLine` exited 0 (`[statement checked]`, 0 elisions).
- **Source comparison**: Contreras–Mazzucchelli, arXiv `2407.02995v2`, Appendix A.1, pp. 15–16 before Theorem A.2 (quoted in node Statement).
  - Setting: closed smooth manifold `M` of dimension `finrank ℝ E = finrank ℝ B + 1 ≥ 2`, smooth metric `g` (ensuring uniform curvature bounds), unit-speed geodesic `c` (`unitLine g c`).
  - Parallel orthonormal normal frame `F` along `c`: orthogonality `G x (J t u) v = 0`, orthonormality `G x (J t u) (J t w) = ⟪u, w⟫`, parallel transport `HasDerivAt (fun s ↦ J s u) (-A x v (J t u)) t`, and curvature operator `J t (K t u) = fderiv ℝ A x (J t u) v v - fderiv ℝ A x v (J t u) v + A x (J t u) (A x v v) - A x v (A x (J t u) v)`. Independently verified against $R(u,v)v = (\nabla_u \nabla_v - \nabla_v \nabla_u)v$ and checked on the unit 2-sphere ($K = +1$): sign is exact.
  - Normal Jacobi transfer `T s t`: `T s s p = p` and `HasDerivAt (fun r ↦ T s r p) ((T s t p).2, -K t (T s t p).1) t`, matching $y'' + K(t) y = 0$.
  - Disconjugacy along `c`: `∀ s t, s ≠ t → ∀ p, p.1 = 0 → (T s t p).1 = 0 → p = 0`.
  - Conclusion: for `s ≠ t`, `A s t` is symmetric and `graphOf (A s t) = {p | (T s t p).1 = 0}` (pullback of vertical space at `t` back to `s`); limits `A s t → plus s` (`t → +∞`) and `A s t → minus s` (`t → -∞`) exist; both `plus` and `minus` are symmetric and flow-invariant `T s t '' graphOf (a s) = graphOf (a t)` for all `s, t ∈ ℝ`.
- **Consumer check**: Matches `GE-S5-prime`.
- **Verdict**: **PASS**.

### 8. `GE-X-primeReturnPerturbation` (`GrassmannianYangyang.externalPerturbSegments`) — **PASS**

- **Mechanical check**: `check_blueprint.py --root ../blueprint --review GE-X-primeReturnPerturbation` exited 0 (`[statement checked]`, 0 elisions; single division-by-zero notice from constant `(1 / 2 : ℝ)`).
- **Source comparison**: Contreras–Paternain, §4 Corollary 4.2, p. 16 and conventions pp. 14–15 (quoted in node Statement).
  - Hypotheses: closed smooth surface (`finrank ℝ E = 2`, `[CompactSpace M]`), `4 ≤ r ≤ ∞`, `largeInj g` (injectivity radius $> 1$: existence of $R > 1$ such that unit-speed geodesics from the same basepoint never meet at times $s, t \in (0, R]$ unless equal), and $C^2$ neighborhood `Ctwo g U` (orders $0, 1, 2$ on finitely many compact chart subsets).
  - Uniform perturbation radius: `∃ δ > 0` quantified before `c, m, τ, W, L, B` (depends only on `g` and `U`).
  - Prime closed orbit and segments: `0 < m`, `τ ∈ [1/2, 1]`, `unitLine g c`, periodic with least positive period `m * τ`, open neighborhood `W` containing `range c`.
  - Curvature and segment transfer: `curvatureAlong` has `G x (D_u A(v,v) - D_v A(u,v) + A(u, A(v,v)) - A(v, A(u,v))) u = K t * (G x u u * G x v v - G x u v ^ 2)` (sign independently verified on unit $S^2$), and `transfer` gives the fundamental matrix of $y'' + K(t) y = 0$ on $[i\tau, (i+1)\tau]$.
  - Target matrices and conclusion: `B i` with `(B i).toLinearMap.det = 1` (i.e. $\mathrm{Sp}(1) = \mathrm{SL}_2(\mathbb{R})$) and operator norm `‖B i - L i‖ < δ`; yields `h ∈ U` with `closure {x | h.inner x ≠ g.inner x} ⊆ W`, `unitLine h c` (same parametrized unit-speed geodesic), and `transfer h c (i*τ) ((i+1)*τ) (B i)` for all `i : Fin m`.
- **Consumer check**: Matches the documented C² scope of `GE-X-primeReturnPerturbation` (the separate smooth-neighborhood need of `GE-S5-prime` is tracked in `GE-S5-prime` Open issues as `GE-S5-smoothReturn`).
- **Verdict**: **PASS**.

## What Was Not Checked

- Original PDFs of the external papers (`whitney36.pdf`, `annals-v172-n2-p01-p.pdf`, `gpe_jdg.pdf`, and arXiv PDFs) are not present in the local checkout; verification was performed against the verbatim quotations and checked PDF SHA-256 records in the node files, the citing paper (`paper/sections/*.tex`), web verification for Contreras–Oliveira Theorem A and Contreras Theorem C, and direct mathematical derivation of every formula and regularity count.
- No proofs, `--lean` builds, or `--deep` axiom audits were run (out of scope for `statement` review of `external: true` stubs).
