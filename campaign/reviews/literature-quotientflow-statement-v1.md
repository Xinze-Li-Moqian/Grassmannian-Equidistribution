# Independent Statement Review: `literature-quotientflow-statement-v1`

- Date: 2026-12-14
- Package: `literature`
- Stage: `statement` (pre-freeze independent review of external stubs)
- Reviewer identity: `ctx_57fa6171612a`
- Provenance: agent `antigravity`, model Gemini 4 Neon (Medium), effort `default`; Task `task_49332186e9c9`; Dispatch `ctx_57fa6171612a`; Terminal `structworker_4fc8f8a7-c1f2-4d71-ad70-1710bbcaa38f`; Orca session `orca_session_id:d8e650d7-1823-4e70-8e9e-f744762eb358`
- Independence: authored nothing in package `literature` (recorded authors/contributors: `codex`). Reviewed independently of the owner citation check in `campaign/reviews/owner-citation-check-v1.md`.

## Candidate Receipt

```text
commit e024027f6e9f9d7ad4cc2f391e0f04ff81a7c1aa
sha256 8d1c28828397ae2ad5fa6eacf64ee889aa3c0095fa3e99f63da77351227002f6  blueprint/nodes/GE-X-GR-model.md
sha256 2c1ff7336ebf5551f0f7e2cd475e68d5abdbbe1ba85581c4f504ff733ff50b57  blueprint/nodes/GE-X-GR-strip.md
sha256 0bebf81ce056f40ac8a57f9b0f551e5afb21cc1108dc42f362383235cff3eea5  blueprint/nodes/GE-X-GR-spec.md
sha256 3bee094b39781129829ba6ff06d31dd167ddcaa1c96648edd7f8654de3d9c071  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRModel.lean
sha256 54ee676095c0c8164770daa220a7e1015901992ce5a783adfca5e07acceebf13  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRStrip.lean
sha256 d5baca4571aa149a76968dc89a776968a0fc6ff37c4507b1cdc6ad9818a11b4a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRSpec.lean
(computed by: campaign_ops.py receipt-hashes --commit e024027f6e9f9d7ad4cc2f391e0f04ff81a7c1aa blueprint/nodes/GE-X-GR-model.md blueprint/nodes/GE-X-GR-strip.md blueprint/nodes/GE-X-GR-spec.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRModel.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRStrip.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRSpec.lean)
```

Working-tree check: `git diff e024027f6e9f9d7ad4cc2f391e0f04ff81a7c1aa` on all 6 candidate files was empty before appending the Review log entries.

## Summary of Verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-X-GR-model` | `GrassmannianYangyang.externalGRModel` | **PASS** |
| `GE-X-GR-strip` | `GrassmannianYangyang.externalGRStrip` | **PASS** |
| `GE-X-GR-spec` | `GrassmannianYangyang.externalGRSpec` | **PASS** |

## Mechanical Checks Executed

1. `check_blueprint.py --root ../blueprint --review <ID> --no-build` run serially in `formalization_Yangyang/` for all three nodes:
   - `GE-X-GR-model` (`GrassmannianYangyang.externalGRModel`): exit 0, `[statement checked]`, complete explicit print (zero `⋯` elisions). Warning: division-by-zero caveat (divisor is `(2 : ℝ) ≠ 0` in `scalarCurvature / 2`, benign).
   - `GE-X-GR-strip` (`GrassmannianYangyang.externalGRStrip`): exit 0, `[statement checked]`, complete explicit print (zero `⋯` elisions). Warnings: division-by-zero caveat (divisor is `(2 : ℝ) ≠ 0`, benign) and `Real.sqrt` (argument is `(s - r)^2 + (t - u)^2 ≥ 0`, benign).
   - `GE-X-GR-spec` (`GrassmannianYangyang.externalGRSpec`): exit 0, `[statement checked]`, complete explicit print (zero `⋯` elisions). Warning: division-by-zero caveat (divisor is `(2 : ℝ) ≠ 0`, benign).
2. `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/owner-citation-check-v1.md`:
   `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
3. Local source PDF SHA-256 verification:
   - `/tmp/1703.07455v2-6.pdf` (Gelfert–Ruggiero, `arXiv:1703.07455v2`): `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4` (matches all three node files).
4. Statement inputs: all 5 direct statement inputs (`GE-D1-metric`, `GE-D1-sphere`, `GE-D1-flow`, `GE-D1-base`, `GE-D4-chi`) are `audited` and properly imported in all three Lean files.

## Shared Hypotheses, Lifted Metric, and Calibrated Stable Geodesics

Checked across all three Lean files against `GE-X-GR-countable` (`ExternalGRCountable.lean`), `GE-S6-quotient` (`StripQuotient.lean`), `GE-S6-spec` (`QuotientSpecification.lean`), and `/tmp/1703.07455v2-6.pdf`:

- **Surface & no-focal hypotheses**: `{B : Type u_1}` of `finrank ℝ B = 2`, `{M : Type u_2}` smooth boundaryless (`IsManifold 𝓘(ℝ, B) ⊤ M`), compact, Hausdorff, second-countable, connected, Borel-measurable, with `g : SmoothMetric B M`, `hχ : surfaceEuler B M < 0`, `ho : Orientable IB M` (closed connected oriented surface of genus $g > 1$), and `hf` expressing the scalar normal Jacobi no-focal-points condition $j'' + (\mathrm{Scal}_g / 2) j = 0$, $j(0) = 0$, $j'(0) \ne 0 \implies \forall t > 0, j(t) j'(t) > 0$. Identical across all three targets, `GE-X-GR-countable`, `GE-S6-quotient`, and `GE-S6-spec`.
- **Disk covering & lifted Riemannian metric**: `(p : ℂ → M)` with `hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)` and `hs : SurjOn p 𝔻 univ` on `𝔻 = Metric.ball (0 : ℂ) 1`. Both `d x y` (`.toReal` of the `ENNReal` infimum of `g.loopLength (p ∘ c)` over continuous piecewise-$C^1$ paths in `𝔻` connecting `x` to `y`) and `lifts v c` (continuous lifts in `𝔻` of `t ↦ baseProjection g (Φ t v)`) match `GE-X-GR-countable`, `GE-S6-quotient`, and `GE-S6-spec` character-for-character. Since `d` is only evaluated on points of `𝔻`, the infimum is finite and `.toReal` is exact.
- **Calibrated stable geodesics (`stable`, GR §2.1, p. 6)**: In `GE-X-GR-model` and `GE-X-GR-spec`, `stable c b` is `∀ u : ℝ, Tendsto (fun t ↦ d (b u) (c t) - t) atTop (𝓝 (-u))`, i.e., $b_{\bar\theta}^+(b(u)) = -u$ for all $u \in \mathbb{R}$. By GR Lemma 2.1(i)–(iii) (p. 6), $b_{\bar\theta}^+$ is $C^1$ with unit-length gradient, and integral curves of $-\nabla b_{\bar\theta}^+$ are unit-speed geodesics perpendicular to the horospheres. A unit-speed geodesic $b$ satisfies $b_{\bar\theta}^+(b(u)) = -u$ for all $u \in \mathbb{R}$ if and only if $b(0) \in H^+(\bar\theta)$ and $b'(u) = -\nabla_{b(u)} b_{\bar\theta}^+$, i.e., $\bar\eta = (b(0), b'(0)) \in \widetilde{\mathcal{F}}^s(\bar\theta)$.
- **Definition 4.1 (`related`, GR p. 10)**: In `GE-X-GR-model` and `GE-X-GR-spec`, `related v w` is `(∃ c b, lifts v c ∧ lifts w b ∧ stable c b) ∧ ∀ c b, lifts v c → lifts w b → stable c b → ∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C`. This matches both clauses of GR Definition 4.1 verbatim: (1) $\eta \in \mathcal{F}^s(\theta)$, and (2) for any lifts $\bar\theta, \bar\eta$ with $\bar\eta \in \widetilde{\mathcal{F}}^s(\bar\theta)$, the geodesics $\gamma_{\bar\theta}$ and $\gamma_{\bar\eta}$ are bi-asymptotic (GR p. 6).

## Node-by-Node Independent Review

### 1. `GE-X-GR-model` (`GrassmannianYangyang.externalGRModel`) — **PASS**

- **Source**: Gelfert–Ruggiero, Theorem A pp. 3–4, Definition 4.1 and Proposition 4.2 p. 10, Theorem 4.3 p. 11, Theorem 5.1(i), (iv), (vii) pp. 19–20, Definition 1.1 p. 2, Remark 4.9 pp. 18–19, Lemma 5.9 p. 25, `arXiv:1703.07455v2` (verified directly against `/tmp/1703.07455v2-6.pdf`).
- **Quotient & semiconjugacy**: Produces `X : Type` (valid since a compact topological 3-manifold is separable), `MetricSpace X`, `CompactSpace X`, `ψ : Flow ℝ X`, `q : C(S, X)` with `Function.Surjective q`, `∀ t z, q (Φ t z) = ψ t (q z)`, and `∀ v w, q v = q w ↔ related v w`. Matches Theorem A, Definition 4.1, Proposition 4.2, Theorem 4.3, and Remark 4.9.
- **Expansivity**: Matches GR Definition 1.1 (p. 2) and Theorem 5.1(i) (p. 19) verbatim: `∃ ε > 0, ∀ x y ρ, Continuous ρ → Function.Surjective ρ → ρ 0 = 0 → (∀ t, dist (ψ t x) (ψ (ρ t) y) ≤ ε) → ∃ s, |s| < ε ∧ ψ s x = y`.
- **Restricted local product structure (shifted centre, orbit containment, no shift uniqueness)**:
  `∀ᶠ ε in 𝓝[>] 0, ∃ δ > 0, ∀ x y : X, dist x y ≤ δ → ∃ τ : ℝ, |τ| ≤ ε ∧ let W := {z | (∀ t ≥ 0, dist (ψ t z) (ψ t (ψ τ x)) ≤ ε) ∧ (∀ t ≤ 0, dist (ψ t z) (ψ t y) ≤ ε)}; ∃ z, z ∈ W ∧ W ⊆ ψ.orbit z`.
  - Faithfully drops the defective uniqueness of $\tau$ printed on p. 19 (which fails at $x = y$).
  - Keeps the shifted centre $\psi_\tau(x)$ with $|\tau| \le \varepsilon$ and nonemptiness of $W = W^{cs}_\varepsilon(\psi_\tau x) \cap W^{cu}_\varepsilon(y)$ (Theorems A and 5.1(iv)).
  - Orbit containment `W ⊆ ψ.orbit z` is justified for $\varepsilon$ below the covering scale via Lemma 5.9 (p. 25) on $\bar X$ transported through the locally isometric covering map $\bar\Pi : (\bar X, \bar d) \to (X, d)$ of Remark 4.9 (pp. 18–19).
- **Topological mixing**: `∀ U V, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → ∀ᶠ t in atTop, (ψ t '' U ∩ V).Nonempty`, matching Theorem 5.1(vii) (p. 20).
- **Consumer interface (`GE-S6-quotient`)**: `GE-S6-quotient` (`StripQuotient.lean`) still passes internally from this restricted shifted local product to its own unshifted formulation (absorbing $|\tau| \le \varepsilon'$ by uniform continuity of $\psi$ on compact `X`), and translates Definition 4.1's `stable` condition to the single-level Busemann condition for bi-asymptotic lifts internally, as explicitly documented in Conventions and Lean correspondence.

### 2. `GE-X-GR-strip` (`GrassmannianYangyang.externalGRStrip`) — **PASS**

- **Source**: Gelfert–Ruggiero, §3 standing hypotheses, Proposition 2.6, Definition 3.1, Theorem 3.2, Definition 3.3, and Lemmas 3.4–3.5, p. 9, `arXiv:1703.07455v2` (verified directly against `/tmp/1703.07455v2-6.pdf` p. 9).
- **Uniform width bound & zero width**: Asserts `∃ Q > 0` independent of `(v, c)` (Proposition 2.6 and Lemma 3.4), and for every lifted geodesic `lifts v c`, `∃ L : ℝ, 0 ≤ L ∧ L ≤ Q`, explicitly permitting width zero ($L = 0$, trivial strip / singleton fibre).
- **Complete transverse section of bi-asymptotic lifted lines**: `sectionLines := {b | (∃ w, lifts w b) ∧ (∃ C, ∀ t, d (c t) (b t) ≤ C) ∧ Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)}` captures all lifted unit-speed geodesics bi-asymptotic to `c` whose time origin lies on $H^+(\bar\theta)$. (Bi-asymptoticity rules out opposite orientation, and $H^+(\bar\theta)$ fixes the time origin uniquely.)
- **Euclidean strip parametrization & backward horosphere**: `a '' Icc 0 L = sectionLines` with `d (a s t) (a r u) = √((s - r)^2 + (t - u)^2)` for `s, r ∈ [0, L]` and `t, u ∈ ℝ` (Theorem 3.2 and Definition 3.3), and `∀ b ∈ sectionLines, Tendsto (fun t ↦ d (b 0) (c (-t)) - t) atTop (𝓝 0)` ($b(0) \in H^-(\bar\theta)$, Lemma 3.5(i)).
- **No downstairs injectivity claim**: Stated entirely upstairs in `𝔻`; identifying the projection to `UnitSphere g` as a singleton or embedded interval remains internal to `GE-S6-quotient`, matching Conventions and Lean correspondence.

### 3. `GE-X-GR-spec` (`GrassmannianYangyang.externalGRSpec`) — **PASS**

- **Source**: Gelfert–Ruggiero, Theorem A pp. 3–4, Theorem 5.1(i), (iv), (vii) pp. 19–20, §6.1 pp. 26–27, and Corollary 6.4 p. 28, `arXiv:1703.07455v2` (verified directly against `/tmp/1703.07455v2-6.pdf` pp. 26–28).
- **Restricted to the Section 4 quotient**: Universally quantifies over `{X : Type u_3} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X) (q : C(S, X))` satisfying `Function.Surjective q`, `∀ t z, q (Φ t z) = ψ t (q z)`, and `∀ v w, q v = q w ↔ related v w` (exact Definition 4.1 quotient). Does not import the defective p. 19 unique-shift local product predicate or an abstract flow hypothesis. Since periodic orbit specification is invariant under change of compatible metric on a compact space, quantifying over any compact metric space realizing the Section 4 quotient is mathematically faithful and universe-polymorphic.
- **Items 2–3, all prefixes, common shifts, item 1 omitted**:
  - `∀ ε > 0, ∃ T > 0` (transition time depends only on tolerance).
  - `∀ n : ℕ, 2 ≤ n → ∀ (x : ℕ → X) (t : ℕ → ℝ), (∀ k ≤ n, T ≤ t (k+1) - t k)` (automatically implies $t_0 < t_1 < \dots < t_{n+1}$ since $T > 0$).
  - `∃ r : ℕ → ℝ, r 0 = 0 ∧ ∀ k ≤ n, |r (k+1) - r k| < ε ∧ ∃ (y : X) (τ : ℝ), 0 < τ ∧ ψ τ y = y ∧ |τ - (t (k+1) - t 0)| ≤ ((k : ℝ) + 1) * ε ∧ ∀ j ≤ k, ∀ u ∈ Icc (t j) (t (j+1) - T), dist (ψ (u + r j) y) (ψ (u - t j) (x j)) < ε`.
  - Common shift sequence `r` shared across all prefixes `k = 0, ..., n` (including the final prefix `k = n`); tracing point `y` and period `τ > 0` may depend on `k`; only `x 0 .. x n`, `t 0 .. t (n+1)`, and `r 0 .. r (n+1)` are accessed, cleanly omitting item 1 and its p. 27 typo referencing $x_{n+1}$.
- **Consumer interface (`GE-S6-spec`)**: Directly supplies the final prefix `k = n` with `n = blocks - 1 ≥ 2` needed by `GE-S6-spec` (`QuotientSpecification.lean`), with `T > max(T_0, δ)` and test averaging handled internally. The Open issue regarding Thomas [44]'s local product hypothesis is transparently documented and was cleared by the owner in `msg_30dbb9666cb9`.

## What Was Not Checked

- This is a statement-only review; no proofs, `--lean` proof checks, `--deep` axiom audits, or full Lake builds were run.
- `check_blueprint.py --review` was run with `--no-build` against existing `.olean` files, as instructed.
- Publication, freezing, and canonical Git commits were left to intake/coordinator.
