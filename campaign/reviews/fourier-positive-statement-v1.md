# Statement Review: `fourier-positive-statement-v1` (`GE-L2.6`, `GE-S2-Szego`, `GE-S2-abel`, `GE-S2-low`)

## Provenance & Candidate

- **Reviewer identity:** `ctx_5dd555bf6c72` (Antigravity / Gemini 4 Neon (Medium), effort `default`, role `reviewer`, stage `statement`)
- **Task / Dispatch / Session:** `task_e4fe66482e60` / `ctx_5dd555bf6c72` / `orca_session_id:92d394aa-c629-42bf-bb8a-bfcdf3cca075` (terminal handle `structworker_502aef09-efc7-49f4-a1f4-361e67b60624`)
- **Date:** 2026-12-13
- **Independence:** Authored no part of `fourier` (recorded authors/contributors: `codex`).
- **Candidate commit:** `44ce31d51b1a782be6aaa90f75d48917009ec1d4` (`Prepare fourier statement candidates for review`)
- **Candidate file hashes** (computed by `campaign_ops.py receipt-hashes --commit 44ce31d51b1a782be6aaa90f75d48917009ec1d4 blueprint/nodes/GE-L2.6.md blueprint/nodes/GE-S2-Szego.md blueprint/nodes/GE-S2-abel.md blueprint/nodes/GE-S2-low.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveModes.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Szego.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Abel.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LowModes.lean`):
  - `a6f25674d84515e3f94701fac7d57ecea2673c4570665308f1094b5880c7897e` `blueprint/nodes/GE-L2.6.md`
  - `4844a3f7af31b5f90eb7d62e9e2d644392bad7c8b48f1df048fa38aa846a8833` `blueprint/nodes/GE-S2-Szego.md`
  - `e9676df61bd66243e08ff60290e17139416982f91f42c70758edc14dad8ccc6f` `blueprint/nodes/GE-S2-abel.md`
  - `ded66aeb259fecdfb64115defcac2cf134caf054fffd3a134805a2166b7e5f73` `blueprint/nodes/GE-S2-low.md`
  - `e80b71f9ee9b507c600965aa715405bca670a5aabd267631a5d4ea8d1cc1eb89` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveModes.lean`
  - `6dc859c5e5d6e9a20d38fa2f7befa12eee8a5de469052bb9e04eb013202f1c67` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Szego.lean`
  - `f79b24778e6a6dbdd30b3234a046a00b5c8047c6e1d0dca6b19f44f2af8c7abb` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Abel.lean`
  - `5c6e78e559f430dd19d0a64a521f81453b50bb1fc99bfecd8b8ee3cdf5f91e66` `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LowModes.lean`
- **Working-tree verification:** `git diff 44ce31d51b1a782be6aaa90f75d48917009ec1d4 -- <all 8 files>` returned empty output prior to appending review log entries.

## Verdicts Summary

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-L2.6` | `GrassmannianYangyang.positiveModes` | **PASS** |
| `GE-S2-Szego` | `GrassmannianYangyang.szego` | **PASS** |
| `GE-S2-abel` | `GrassmannianYangyang.abel` | **PASS** |
| `GE-S2-low` | `GrassmannianYangyang.lowModes` | **PASS** |

---

## Shared Convention Checks Across All Four Nodes

1. **Surface, metric, and orientation hypotheses:** All four declarations take `{B : Type u_1}` with `[NormedAddCommGroup B]`, `[InnerProductSpace ℝ B]`, `[FiniteDimensional ℝ B]`, `[Fact (Module.finrank ℝ B = 2)]`; `{M : Type u_2}` with `[TopologicalSpace M]`, `[ChartedSpace B M]`, `[IsManifold (modelWithCornersSelf ℝ B) ∞ M]`, `[CompactSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[MeasurableSpace M]`, `[BorelSpace M]`, `[ConnectedSpace M]` (implying `Nonempty M`); `(g : SmoothMetric B M)` and `(o : TauCeti.Manifold.Orientation (modelWithCornersSelf ℝ B) M (Fin 2))`. This matches closed, connected, smooth oriented surfaces $(M, g)$ of real dimension $2$ and the audited `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-liouville`, `GE-D1-admissible` interfaces.
2. **Sign on the bilinear test:** In `Projection.lean:41-52`, `dualMode o k f z = ∫ θ, AddCircle.fourier k θ * f (turn o θ z) ∂AddCircle.haarAddCircle` satisfies `dualMode o k f (turn o s z) = AddCircle.fourier (-k) s * dualMode o k f z`, i.e., `dualMode o k f = f_{-k} ∈ Ω_{-k}`. Under bilinear pairing relative to `liouville g`, `HasMode o u k v` (`∀ f, SmoothTest o f → u (dualMode o k f) = v f`) and `(verticalModes g o u).2.1 k f = u (dualMode o k f)` implement $\langle u_k, f \rangle = \langle u, f_{-k} \rangle$ with the exact opposite test character $e^{+ik\theta}$.
3. **Simultaneous modes of one probability kernel:** `g.modeDensity o μ k z = ∫ w, angleCharacter o k (w, z) ∂fiberKernel g.base μ (g.base z)` (`ModeDensity.lean:35-37`, `RelativeAngle.lean:38-42`) uses a single canonical Markov kernel `fiberKernel g.base μ` simultaneously for all $k \in \mathbb{Z}$. For $z = \operatorname{turn}_o(\theta - \phi) w$, `angleCharacter o k (w, z) = e^{ik(\theta - \phi)} = e^{ik\theta} e^{-ik\phi}`, so `modeDensity` equals $a_k(x) e^{ik\theta}$ with $a_k(x) = \int e^{-ik\phi}\, d\mu_x(\phi)$, has rotation weight $+k$ (`modeDensity_turn`), and pairs consistently with `dualMode o k f` against `liouville g`.
4. **Normalization of the positive series:** `Series u F` requires `IsDistribution o F` and pointwise convergence on every `SmoothTest o f` of `pairing (liouville g) f + 2 * ∑ k ∈ Finset.range n, (verticalModes g o u).2.1 ((k : ℤ) + 1) f` to `F f`. As `k` ranges over `Finset.range n`, `k + 1` ranges over $1, \dots, n$, matching $F = 1 + 2 \sum_{k \ge 1} u_k$ (Overleaf `eq:positive-modes`) relative to `liouville g`.

---

## Node 1: `GE-L2.6` (`GrassmannianYangyang.positiveModes`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-L2.6` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D2-mode statement-frozen`, `GE-D1-admissible audited`, `GE-D1-metric audited`, `GE-D1-sphere audited`, `GE-D1-liouville audited`.
- Conditional on external stubs `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`.
- Checker notice `divByZero: x / 0 = 0` arises solely from `/ (2 : ℂ)` in the real-part identity; denominator is the nonzero constant `2 : ℂ` (benign).

### Finding-by-finding comparison

1. **Hypotheses (`Low u`):** `(verticalModes g o u).1` (`IsDistribution o u`), `IsRealDistribution o u` ($\langle u, \bar f \rangle = \overline{\langle u, f \rangle}$), `WeakFirstIntegral o u` ($X u = 0$), `HasMode o u 0 (pairing (liouville g))` ($u_0 = 1$ relative to $m_g$), and `HasMode o u 1 (fun _ ↦ 0)` ($u_1 = 0$). Matches `overleaf/sections/02-preliminaries.tex:167-168` and Statement.
2. **Conclusion 1 (`∀ u : D, Low u → Positive u`):** Produces `∃ F : D` satisfying `Series u F`, the distributional real-part identity `(F f + conj (F (fun z ↦ conj (f z)))) / 2 = u f` on all `SmoothTest o f` (matching $\Re F = \frac{1}{2}(F + \bar F) = u$ under bilinear pairing), `WeakFirstIntegral o F` ($XF = 0$), `HasMode o F 0 (pairing (liouville g))` ($F_0 = 1$), and `HasMode o F 1 (fun _ ↦ 0)` ($F_1 = 0$). Matches `overleaf/sections/02-preliminaries.tex:169-173`.
3. **Conclusion 2 (`∀ μ : ProbabilityMeasure S, μ ∈ admissible g → Low (pairing μ.toMeasure)`):** Matches "In particular, the hypotheses hold for $u = \mu$ whenever $\mu \in \mathcal{P}_g$" (`overleaf/sections/02-preliminaries.tex:174-175`).
4. **Consumers (`GE-S3-realize`, `GE-S3-regular`):** Both consumers require `F` for $\mu \in \mathcal{P}_g$ with `Series`, `WeakFirstIntegral`, $F_0 = 1$, $F_1 = 0$ (and `GE-S3-realize` forms $u = (F - 1)/2$); all required properties are exposed directly.
5. **Findings:** None.

---

## Node 2: `GE-S2-Szego` (`GrassmannianYangyang.szego`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S2-Szego` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker.
- Statement inputs (recorded status): `GE-D2-mode statement-frozen`, `GE-D1-liouville audited`, `GE-D1-metric audited`, `GE-D1-sphere audited`.
- Conditional on external stubs `GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`.
- Checker notice `divByZero: x / 0 = 0` arises solely from `/ (2 : ℂ)` in the real-part identity (benign).

### Finding-by-finding comparison

1. **Statement correspondence:** Takes `(u : D)` and concludes `Low u → Positive u` with the exact same `Low`, `Series`, and `Positive` definitions as `GE-L2.6`. Matches `overleaf/sections/02-preliminaries.tex:205-220`, `paper/sections/02-preliminaries.tex:118-134`, and the Statement ("For any real invariant distribution $w$ with $w_0 = 1, w_1 = 0$, the distribution $F = 1 + 2\sum_{k\ge 1} w_k$ satisfies $XF = 0$, $\Re F = w$, $F_0 = 1$ and $F_1 = 0$").
2. **Consumer (`GE-L2.6`):** Plugs directly into the first conjunct of `GrassmannianYangyang.positiveModes`.
3. **Findings:** None.

---

## Node 3: `GE-S2-abel` (`GrassmannianYangyang.abel`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S2-abel` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker, zero checker warnings.
- Statement inputs (recorded status): `GE-D2-mode statement-frozen`, `GE-D1-admissible audited`, `GE-D1-metric audited`, `GE-D1-sphere audited`, `GE-D1-liouville audited`.

### Finding-by-finding comparison

1. **Hypotheses:** `(μ : ProbabilityMeasure S) (h : μ ∈ admissible g) (F : D)` and `Series (pairing μ.toMeasure) F`. Matches `overleaf/sections/02-preliminaries.tex:222-223`.
2. **First conjunct (fiberwise Herglotz formula):** For every probability measure `ν : Measure Θ`, every `r : ℝ` with `0 < r` and `r < 1`, and every `θ : Θ`,
   `(∫ φ, radialHerglotz r (θ - φ) ∂ν) = 1 + 2 * ∑' k : ℕ, ((r : ℂ) * angularVector θ) ^ (k + 1) * angularMoment ν (k + 1)`.
   Verified from `Herglotz.lean:30-32` and `Moments.lean:24-25`: `radialHerglotz r (θ - φ) = (1 + r e^{i(θ-φ)}) / (1 - r e^{i(θ-φ)})`, `angularMoment ν (k + 1) = ∫ e^{-i(k+1)φ} dν(φ)`, and `((r : ℂ) * angularVector θ) ^ (k + 1) = r^{k+1} e^{i(k+1)θ}`. Quantifying over all probability measures on $\Theta$ covers every conditional probability $\mu_x$ in any local oriented orthonormal frame. Matches `overleaf/sections/02-preliminaries.tex:226-231` and `paper/sections/03-conjugate-points.tex:26-30`.
3. **Second conjunct (radial Abel convergence as $r \uparrow 1$):** For every `f : S → ℂ` with `SmoothTest o f`,
   `Tendsto (fun r : ℝ ↦ functionPairing (liouville g) (fun z ↦ 1 + 2 * ∑' k : ℕ, (r : ℂ) ^ (k + 1) * g.modeDensity o μ (k + 1) z) f) (𝓝[<] 1) (𝓝 (F f))`.
   Uses the left-limit filter `𝓝[<] 1` ($r \uparrow 1$), the single canonical kernel inside `g.modeDensity o μ (k + 1) z`, and `functionPairing (liouville g)` matching $F_r \to F$ in $\mathcal{D}'(S_g M)$. Matches `overleaf/sections/02-preliminaries.tex:232` and `paper/sections/03-conjugate-points.tex:31-32`.
4. **Consumer (`GE-L2.7`):** Matches the `Series` and `Abel` clauses in `AbelMeans.lean` verbatim.
5. **Findings:** None.

---

## Node 4: `GE-S2-low` (`GrassmannianYangyang.lowModes`) — **PASS**

### Mechanical check receipt

Ran `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S2-low` (exit code `0`):

- `[statement checked]`, zero elisions (`⋯`), no printer failure or fallback marker, zero checker warnings.
- Statement inputs (recorded status): `GE-D1-admissible audited`, `GE-D2-mode statement-frozen`, `GE-D1-metric audited`, `GE-D1-sphere audited`, `GE-D1-liouville audited`.
- Conditional on external stub `GE-X-blpSmoothProjection`.

### Finding-by-finding comparison

1. **Hypotheses:** `(μ : ProbabilityMeasure S) (h : μ ∈ admissible g)`. Matches `overleaf/sections/02-preliminaries.tex:179` and Statement.
2. **First conjunct (`Low (pairing μ.toMeasure)`):** Gives `IsDistribution`, `IsRealDistribution`, `WeakFirstIntegral` ($X\mu = 0$), `HasMode o (pairing μ.toMeasure) 0 (pairing (liouville g))` ($\mu_0 = 1$), and `HasMode o (pairing μ.toMeasure) 1 (fun _ ↦ 0)` ($\mu_1 = 0$).
3. **Second conjunct (`∀ k : ℤ`):**
   - `HasMode o (pairing μ.toMeasure) k (functionPairing (liouville g) (g.modeDensity o μ k))`: identifies every distributional mode $\mu_k$ simultaneously with the single-kernel density `g.modeDensity o μ k` ($= a_k(x) e^{ik\theta}$ in local frames).
   - `∀ z : S, ‖g.modeDensity o μ k z‖ ≤ 1`: pointwise bound $|a_k(x)| \le 1$ (stronger than a.e., valid everywhere because `fiberKernel g.base μ` is a Markov kernel everywhere).
   - `Odd k → HasMode o (pairing μ.toMeasure) k (fun _ ↦ 0)`: all odd modes vanish by reversal invariance.
   Matches `overleaf/sections/02-preliminaries.tex:178-208`, `paper/sections/02-preliminaries.tex:106-123`, and Statement.
4. **Consumers (`GE-L2.6`, `GE-S6-sphere`):** Directly supplies `Low (pairing μ.toMeasure)` to `GE-L2.6` and the low-mode / flow-invariance facts needed by `GE-S6-sphere`.
5. **Findings:** None.

---

## Scope & What Was Not Checked

- This is a `statement`-stage review only; no proof bodies, axiom closures (`--deep`), or full Lake builds were run or audited.
- External stubs (`GE-X-blpExpansion`, `GE-X-blpSmoothProjection`, `GE-X-liouville`) and downstream consumers (`GE-L2.7`, `GE-S3-realize`, `GE-S3-regular`, `GE-S6-sphere`) were not independently reviewed here beyond interface compatibility.
