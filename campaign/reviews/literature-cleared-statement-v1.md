# Independent Statement Review: `literature-cleared-statement-v1`

- Date: 2026-12-14
- Package: `literature`
- Stage: `statement` (pre-freeze independent review of external stubs)
- Reviewer identity: `ctx_a97267b33ce0`
- Provenance: agent `antigravity`, model Gemini 4 Neon (Medium), effort `default`; Task `task_a466cfa8bd63`; Dispatch `ctx_a97267b33ce0`; Terminal `structworker_d601e30a-868c-46ec-906a-23e6054822b5`; Orca session `orca_session_id:ef177b4d-0515-4912-b0dc-00ffd32c3f7f`
- Independence: authored nothing in package `literature` (recorded authors/contributors: `codex`). Reviewed independently of the owner citation check in `campaign/reviews/owner-citation-check-v1.md`.

## Candidate Receipt

```text
commit 1f9161b2d1ab8487e390079a6dddfbc07585518f
sha256 6bd30ee6026796d6960b837cdd40c40a1e4b351d2e615f8487b4e6fb4175fabc  blueprint/nodes/GE-X-BLP-genusZero.md
sha256 0497ed04504f88142ff58cedc9d7eb024ae08bbbed3ed9c42f3856d8edfdbe4e  blueprint/nodes/GE-X-RHW.md
sha256 4dc01bb08d334dd0af68e449bd0f1cf9534294654f4fd8cc74d86b486217d4f0  blueprint/nodes/GE-X-Han.md
sha256 ae62200700bec2eee06001e8c1ca92a233d962d4518cce46ff6b049f6529b58c  blueprint/nodes/GE-X-GR-countable.md
sha256 19f9f25df18bf0ded152f9021da183443af552af1a24f297e6c68e7c4b9a7cf7  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalBLPGenusZero.lean
sha256 198dcf2480976d02e7d589cf167ca1c50b85bee56c4539ce86b209c4e84afba4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalRHW.lean
sha256 b633b04050fbfd0c6a7368c0c44b1d901d744648cbfd3814db6344733fc89b62  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalHan.lean
sha256 d34f4daf6744c0d0de11c99d8ecd361635d9563ebf32e04e103204d30c358876  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRCountable.lean
(computed by: campaign_ops.py receipt-hashes --commit 1f9161b2d1ab8487e390079a6dddfbc07585518f blueprint/nodes/GE-X-BLP-genusZero.md blueprint/nodes/GE-X-RHW.md blueprint/nodes/GE-X-Han.md blueprint/nodes/GE-X-GR-countable.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalBLPGenusZero.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalRHW.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalHan.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRCountable.lean)
```

Working-tree check: `git diff 1f9161b2d1ab8487e390079a6dddfbc07585518f` on all 8 candidate files was empty before appending review log entries.

## Summary of Verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-X-BLP-genusZero` | `GrassmannianYangyang.externalBLPGenusZero` | **PASS** |
| `GE-X-RHW` | `GrassmannianYangyang.externalRHW` | **PASS** |
| `GE-X-Han` | `GrassmannianYangyang.externalHan` | **PASS** |
| `GE-X-GR-countable` | `GrassmannianYangyang.externalGRCountable` | **PASS** |

## Mechanical Checks Executed

1. `check_blueprint.py --root ../blueprint --review <ID> --no-build` run serially in `formalization_Yangyang` for all four nodes:
   - `GE-X-BLP-genusZero`: exit 0, complete explicit print (zero `⋯` elisions). Warnings: `divByZero` (divisor is `(2 : ℂ) ≠ 0`, benign), `Int.toNat` (maps negative integers to `0`, matching $a_+ = \max(a, 0)$).
   - `GE-X-RHW`: exit 0, complete explicit print (zero `⋯` elisions), zero warnings.
   - `GE-X-Han`: exit 0, complete explicit print (zero `⋯` elisions), zero warnings.
   - `GE-X-GR-countable`: exit 0, complete explicit print (zero `⋯` elisions). Warning: `divByZero` (divisor is `(2 : ℝ) ≠ 0`, benign).
2. `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/owner-citation-check-v1.md`:
   `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
3. Local source PDF SHA-256 verification:
   - `/tmp/2610.27697v2-6.pdf` (RHW): `3db6ce8c1aff0d1104b7b7420b2674c72f4b18dc8204fc92177cbf64d733f856` (matches `GE-X-RHW.md`).
   - `/tmp/2611.18817v1-6.pdf` (Han): `13aad5a6e960d2a257b4fd16cd417a5dd9b8b09797d38823d02a462ecba4a3a3` (matches `GE-X-Han.md`).
   - `/tmp/1703.07455v2-6.pdf` (GR): `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4` (matches `GE-X-GR-countable.md`).

## Node-by-Node Independent Review

### 1. `GE-X-BLP-genusZero` — **PASS**

- **Target**: `GrassmannianYangyang.externalBLPGenusZero` in `GrassmannianYangyang.Frozen.Paper.ExternalBLPGenusZero`.
- **Source**: Bohr–Lefeuvre–Paternain, Lemma 2.2(i), p. 9, arXiv:2301.07391v3 (quoted verbatim in `GE-X-BLP-genusZero.md`, PDF SHA-256 checked by owner in `campaign/reviews/owner-citation-check-v1.md`).
- **Conventions wording fix**: Verified that `GE-X-BLP-genusZero.md` Conventions now states `$\Omega_k = \ker(V-ik)$, isomorphic to $\kappa^{\otimes k}$ (fibre degree $k$)` rather than "degree $k$ bundle", avoiding confusion with the line-bundle degree $-2k$ on $S^2$.
- **Hypotheses & domain**: Closed (`CompactSpace M`, boundaryless `𝓘(ℝ, B)`), connected (`ConnectedSpace M`), smooth (`IsManifold 𝓘(ℝ, B) ∞ M`), 2-dimensional (`Fact (finrank ℝ B = 2)`), oriented (`o : TauCeti.Manifold.Orientation IB M (Fin 2)`), genus zero (`surfaceEuler B M = 2`, equivalent to $g = 0$ for a closed connected oriented surface), smooth metric `g : SmoothMetric B M`, arbitrary `k : ℤ`. All 5 statement inputs (`GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D2-mode`, `GE-D4-chi`) are audited/accepted and properly imported.
- **Vertical eigenvalue & both signs for `[V, X]`**: Verified directly from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean` and `CircleAction.lean`:
  - `rotate o t z` is positive counterclockwise rotation (`cos t • v + sin t • J v`), so `verticalDerivative o f z` is $V f = \partial_\theta f$.
  - `mode f` requires `SmoothTest o f` and `verticalDerivative o f z = Complex.I * (k : ℂ) * f z`, matching smooth sections of $\Omega_k = \ker(V - ik)$.
  - `horizontalDerivative o f z` is `verticalDerivative o (flowDerivative f) z - flowDerivative (verticalDerivative o f) z`, i.e., $H = [V, X]$.
  - With $H = [V, X]$ and $[V, H] = -X$, we have $[V, (X - i H)/2] = +i (X - i H)/2$ (raising, $\eta_+ : \Omega_k \to \Omega_{k+1}$) and $[V, (X + i H)/2] = -i (X + i H)/2$ (lowering, $\eta_- : \Omega_k \to \Omega_{k-1}$).
  - In isothermal coordinates on $S^2 \cong \mathbb{CP}^1$, $\eta_- = (X + i [V, X])/2$ acts as $\bar\partial$ on $\Omega_k \cong \kappa^{\otimes k} \cong \mathcal{O}(-2k)$, whose holomorphic section space has complex dimension $(-2k + 1)_+ = (1 - 2k)_+$ (matching `Kminus` with `flowDerivative + I * horizontalDerivative`), and by conjugation $\ker \eta_+|_{\Omega_k}$ has complex dimension $(2k + 1)_+$ (matching `Kplus` with `flowDerivative - I * horizontalDerivative`).
- **Complex dimensions & positive parts**: `Kplus` and `Kminus` are `Submodule ℂ (S → ℂ)` with `Nonempty (Module.Basis (Fin (2 * k + 1).toNat) ℂ Kplus)` and `Nonempty (Module.Basis (Fin (1 - 2 * k).toNat) ℂ Kminus)`. Since `Int.toNat` maps negative integers to `0` and `Fin 0` is empty, this expresses exact complex dimension $(2k+1)_+$ and $(1-2k)_+$ including the zero-dimensional case.
- **Consumer compatibility**: Matches `GE-S6-inject` (`LoweringInjective.lean`), which takes `surfaceEuler B M = 2`, `o`, and uses `(flowDerivative f z + Complex.I * horizontalDerivative o f z) / 2` for $\eta_-$. For $k \ge 1$, `(1 - 2 * k).toNat = 0`, yielding `Kminus = ⊥`.

### 2. `GE-X-RHW` — **PASS**

- **Target**: `GrassmannianYangyang.externalRHW` in `GrassmannianYangyang.Frozen.Paper.ExternalRHW`.
- **Source**: F. Rodriguez Hertz, J. Rodriguez Hertz, and W. Wu, Theorem 1.1, p. 1, arXiv:2610.27697v2 (verified directly against `/tmp/2610.27697v2-6.pdf` p. 1).
- **Hypotheses & smooth specialization**:
  - Closed, connected, smooth 2-dimensional manifold (`CompactSpace M`, `ConnectedSpace M`, `IsManifold 𝓘(ℝ, B) ∞ M`, `Fact (finrank ℝ B = 2)`), with `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`.
  - Smooth metric `g : SmoothMetric B M`: valid specialization of $C^{3+\mathrm{Lip}}$ on a compact surface (stronger regularity hypothesis, same conclusion), explicitly noted in `Lean correspondence`.
  - No orientability hypothesis: faithfully matches RHW Theorem 1.1.
  - Negative Euler characteristic: `h : surfaceEuler B M < 0`.
  - Nonpositive curvature: `hk : ∀ x : M, g.scalarCurvature x ≤ 0`. Verified in `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean` (lines 33–35) that `scalarCurvature = n(n - 1)κ = 2K` in dimension 2, so `g.scalarCurvature x ≤ 0 ↔ K(x) ≤ 0`.
- **Conclusion & consumer compatibility**:
  - `∀ A : Set S, MeasurableSet A → (∀ t : ℝ, (geodesicFlow g t) ⁻¹' A = A) → (liouville g : Measure S) A = 0 ∨ (liouville g : Measure S) A = 1`.
  - Matches RHW p. 1 verbatim ("every measurable invariant subset of $SM$ has measure zero or one" for $dm = d\bar a\,d\theta/(2\pi)$) with full-flow invariance.
  - Identical in form to `GE-X-Han`'s `herg` premise and directly supplies `GE-S1-nonpositive` (`NonpositiveImplication.lean`).
  - All 6 statement inputs are `audited`.

### 3. `GE-X-Han` — **PASS**

- **Target**: `GrassmannianYangyang.externalHan` in `GrassmannianYangyang.Frozen.Paper.ExternalHan`.
- **Source**: Xiaolong Han, Theorem 1.1 p. 3 and equation (1.1) p. 2, arXiv:2611.18817v1 (verified directly against `/tmp/2611.18817v1-6.pdf` pp. 1–3).
- **Hypotheses & closed oriented specialization**:
  - Closed, connected, oriented, smooth 2-dimensional Riemannian surface (`CompactSpace M`, `ConnectedSpace M`, `IsManifold 𝓘(ℝ, B) ∞ M`, `Fact (finrank ℝ B = 2)`, `o : TauCeti.Manifold.Orientation IB M (Fin 2)`, `g : SmoothMetric B M`). Every closed smooth Riemannian surface is complete and of finite area, so this is a valid specialization of Han Theorem 1.1, explicitly documented in `Lean correspondence`.
  - Full-flow ergodicity (`herg`): matches `GE-X-RHW`'s conclusion verbatim.
  - Probability measure `μ : ProbabilityMeasure S` satisfying full-flow invariance `∀ t : ℝ, μ.map (geodesicFlow g t) = μ` and normalized base marginal `μ.map (baseProjection g) = areaProbability g` (matching Han p. 1–2 where $d\mathrm{Vol}_M$ and $d\mathrm{Vol}_L$ are both normalized, and equation (1.1)). Both `geodesicFlow g t` and `baseProjection g` are continuous on Borel spaces, so `ProbabilityMeasure.map` is genuine pushforward without junk-value degeneracy.
  - No velocity-reversal symmetry is assumed, faithfully matching Han Theorem 1.1 and equation (1.1).
- **Conclusion & consumer compatibility**:
  - `μ = liouville g`, matching Han Theorem 1.1 and directly consumed by `GE-S1-nonpositive` (`NonpositiveImplication.lean`).
  - All 6 statement inputs are `audited`.

### 4. `GE-X-GR-countable` — **PASS**

- **Target**: `GrassmannianYangyang.externalGRCountable` in `GrassmannianYangyang.Frozen.Paper.ExternalGRCountable`.
- **Source**: Gelfert–Ruggiero, Lemma 3.7 and Corollary 3.8, p. 10 (with §3 standing hypotheses and Definition 3.1 / Theorem 3.2, p. 9), arXiv:1703.07455v2 (verified directly against `/tmp/1703.07455v2-6.pdf` pp. 8–10).
- **Hypotheses**:
  - Smooth, compact, connected, oriented 2D Riemannian surface of genus $> 1$: `CompactSpace M`, `ConnectedSpace M`, `IsManifold 𝓘(ℝ, B) ∞ M`, `Fact (finrank ℝ B = 2)`, `g : SmoothMetric B M`, `hχ : surfaceEuler B M < 0`, `ho : Orientable IB M` (for a closed connected oriented surface, $\chi(M) = 2 - 2g < 0 \iff g > 1$).
  - Universal disk covering: `p : ℂ → M` with `hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)` and `hs : SurjOn p 𝔻 univ`.
  - No focal points (`hf`): every $C^2$ scalar normal Jacobi solution $j$ along $\gamma_z(t) = \pi(\Phi_t z)$ solving $j'' + (R/2) j = 0$ with $j(0) = 0$ and $j'(0) \ne 0$ satisfies $j(t) j'(t) > 0$ for all $t > 0$ (using $K = R/2 = \text{scalarCurvature}/2$, verified in `TauCeti/.../Scalar/Basic.lean`).
- **Conclusion (countability only) & maximal bi-asymptotic families upstairs**:
  - `d x y` computes the lifted Riemannian path distance on `𝔻` via `g.loopLength (p ∘ c)` over piecewise $C^1$ lifted curves `p ∘ c` in `𝔻`; since `lifts` forces `range c ⊆ 𝔻` and `range b ⊆ 𝔻`, `d` is only evaluated on points of `𝔻` where the infimum is finite (e.g., via the straight segment in `𝔻`), so `.toReal` is exact.
  - `lifts v c` characterizes lifted unit-speed geodesics in `𝔻`.
  - `lines c` collects `{range b | ∃ w b, lifts w b ∧ (∃ C, ∀ t, d (c t) (b t) ≤ C)}`: the complete maximal family of unparametrized geodesic images bi-asymptotic to `c` upstairs. Fixed time shifts of `b` change `d (c t) (b t)` by at most a constant and preserve `range b`, so all parametrizations of a single line are identified.
  - `{F | ∃ v c, lifts v c ∧ F = lines c ∧ ¬ F.Subsingleton}.Countable` counts maximal nontrivial strips upstairs (those containing at least two distinct geodesic images) and asserts countability only (no Liouville nullity claim, no stronger assertion than Corollary 3.8).
- **Consumer compatibility**: Hypotheses (`p, hp, hs, hχ, ho, hf`) and local definitions (`d, lifts`) match `GE-S6-null` (`NullFibres.lean`) and `GE-S6-quotient` (`StripQuotient.lean`) verbatim. Any pair `v ≠ w` in a non-singleton fibre `q ⁻¹' {y}` satisfies `related v w` in `GE-S6-null`, giving distinct bi-asymptotic lifted geodesic images in a nontrivial `lines c` upstairs. All 5 statement inputs are `audited`.

## What Was Not Checked

- This is a statement-only review; no proofs, `--lean` proof checks, or `--deep` axiom audits were run.
- `check_blueprint.py --review` was run with `--no-build` against existing `.olean` files, as instructed.
- A local PDF of Bohr–Lefeuvre–Paternain (`arXiv:2301.07391v3`) was not present in `/tmp` or the workspace; the verbatim quote and PDF SHA-256 provenance for `GE-X-BLP-genusZero` rely on the owner citation check (`campaign/reviews/owner-citation-check-v1.md`), while the mathematical statement, conventions, operator signs, and consumer compatibility were verified independently from the Lean definitions and surface geometry.
