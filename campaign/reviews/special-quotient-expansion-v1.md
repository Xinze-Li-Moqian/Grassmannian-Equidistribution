# Independent Expansion Review: `special-quotient-expansion-v1`

- **Date:** 2026-12-14
- **Package:** `special`
- **Target:** `GE-S6-quotient` (`GrassmannianYangyang.stripQuotient`, difficulty `research`, interface version 1)
- **Stage / Scope:** `expansion` (pre-sketch independent review)
- **Reviewer identity:** `ctx_79358268f7cd`
- **Provenance:** agent `antigravity`, model Gemini 4 Neon (Medium), effort `default`; Task `task_73c99682ac2e`; Dispatch `ctx_79358268f7cd`; Terminal `structworker_0127f7b3-205b-4955-a41d-709218c4dd87`; Orca session `orca_session_id:9f819e8d-593d-41a0-ab83-2787942d7780`
- **Independence:** Authored nothing in package `special` (statement and proof authored by `codex`).
- **Delivery targets:** Assigning lead via Task `task_73c99682ac2e` / Dispatch `ctx_79358268f7cd`, intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`), and orchestrator `dispatch:ctx_6fc49f0a48b6`.

## Verdict

| Node | Declaration | Scope | Verdict |
| --- | --- | --- | --- |
| `GE-S6-quotient` | `GrassmannianYangyang.stripQuotient` | `expansion` | **PASS** |

## Candidate Receipt and Verified File Hashes

Target candidate blob (verified identical to working tree before appending the Review log line):

```text
commit 30a6b233f903c2429362ccac3b68bf51c72a50d6
sha256 efd113285f8f108c5c3fa15f98e0ccc82cad22071858e253b167051a5b63286f  blueprint/nodes/GE-S6-quotient.md
(computed by: campaign_ops.py receipt-hashes --commit 30a6b233f903c2429362ccac3b68bf51c72a50d6 blueprint/nodes/GE-S6-quotient.md)
```

Direct Lean statements, proof-input nodes, and source files inspected (`shasum -a 256` in `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution` at HEAD `a32abf2b942f591eb5914064493999af8840b392`):

- `9050cb5ed8240416a3921940f7ab1aa440a0db36026b6f343e101642b09291c8`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StripQuotient.lean`
- `3bee094b39781129829ba6ff06d31dd167ddcaa1c96648edd7f8654de3d9c071`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRModel.lean`
- `54ee676095c0c8164770daa220a7e1015901992ce5a783adfca5e07acceebf13`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalGRStrip.lean`
- `99da1bf13e38c00e44c39611ce4bbccab8ec933755ac37d6b301976ea0720249`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AuxiliaryHyperbolicModel.lean`
- `283562136699d87e7a296d7fa85d2d8ecdbd1a2adaeecdcce7b264285fb71e86`  `blueprint/nodes/GE-X-GR-model.md`
- `a803d5c87300e301d481e216278d52f8bee40fd511a488fdddc242093dfe6e66`  `blueprint/nodes/GE-X-GR-strip.md`
- `2b551bbaae97ea6685640795fb204a6beb9addc5483998de3943182ed634ee0d`  `blueprint/nodes/GE-S4-hyp.md`
- `97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75`  `paper/sections/06-conclusion.tex`

## Mechanical Checks Executed

1. **Proof layout gate:**
   - Command: `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S6-quotient` (from repository root)
   - Result: exit 0, `ok GE-S6-quotient: Proof layout as the sketch gate requires`.
2. **Cited-evidence name check:**
   - Command: `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/owner-citation-check-v1.md ../campaign/reviews/special-leaves-statement-v1.md ../campaign/reviews/literature-quotientflow-statement-v1.md` (from `formalization_Yangyang/`)
   - Result: exit 0, `OK check-names: 3 file(s), 12 distinct name(s), 12 found in sources, 0 by Lean probe, 0 unresolved`.
3. **Statement inputs:** All 5 direct statement inputs (`GE-D4-chi`, `GE-D1-flow`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D1-base`) are `audited`, and their frozen definitions (`SurfaceEuler.lean`, `GeodesicFlow.lean`, `SmoothMetric.lean`, `UnitSphere.lean`, `BaseProjection.lean`) were read directly.

## Hypothesis and Interface Correspondence

- **GR hypotheses met:** `stripQuotient` assumes a closed (`CompactSpace M`, boundaryless `IsManifold 𝓘(ℝ, B) ∞ M`), connected (`ConnectedSpace M`), smooth 2-dimensional (`finrank ℝ B = 2`) oriented (`ho : Orientable IB M`) surface with `hχ : surfaceEuler B M < 0` (hence genus $g = 1 - \chi/2 > 1$) and the scalar normal Jacobi no-focal-points hypothesis `hf` ($j'' + (\mathrm{Scal}_g / 2) j = 0$, $j(0) = 0$, $j'(0) \ne 0 \implies \forall t > 0, j(t) j'(t) > 0$). These match the hypotheses of both `externalGRModel` (`GE-X-GR-model`) and `externalGRStrip` (`GE-X-GR-strip`) character-for-character, including the covering `(p, hp, hs)` on `𝔻 = Metric.ball (0 : ℂ) 1` and the exact `d` and `lifts` definitions.
- **`GE-S4-hyp` interface:** `auxiliaryHyperbolicModel` requires only `B`, `M` (same typeclasses), a base point `x₀ : M` (supplied by `p 0`, since `0 ∈ 𝔻`), and `hχ : surfaceEuler B M < 0`. It returns a hyperbolic metric `h` (`scalarCurvature = -2`), a homeomorphism `e : UniversalCover x₀ ≃ₜ openDisk` identifying `Manifold.riemannianEDist` with `ENNReal.ofReal (diskDistance (e x) (e y))`, and the conjugated free properly discontinuous cocompact deck action on `closedDisk`.
- **No defective p. 19 local-product predicate:** Neither `GE-X-GR-model` nor Step 4 asserts uniqueness of the small time shift $\tau$ from GR p. 19. The owner's citation note (GR Lemma 5.9 on the cover $\bar X$ transported via the locally isometric covering $\bar\Pi$ of Remark 4.9 below the covering scale) is explicitly recorded in `Open issues` and accurately reflected in Step 4.

## Step-by-Step Mathematical and Lean-Sketch Review

### Step 1: Set up the lifted metric and forward levels — **PASS**

- Pulling back the smooth structure and metric $g$ to `𝔻` via the topological covering charts of `hp` requires no smoothness of `p` in Euclidean `ℂ` coordinates, makes `p|_𝔻` a smooth local isometry from the simply connected universal cover `𝔻`, and identifies the Riemannian distance on `𝔻` with the displayed `d` (piecewise $C^1$ regularity and lengths are checked via `p ∘ c`, and `[0, 1]` paths extend constantly to `ℝ`).
- Lifts `lifts v c` are complete unit-speed geodesics, and completeness of `(𝔻, p^* g)` follows by lifting complete base geodesics on compact `M`.
- In polar coordinates $dr^2 + A(r, \theta)^2 d\theta^2$, `hf` applied to the normal Jacobi scalar $A$ with $(A(0), A'(0)) = (0, 1)$ gives $A(r) > 0$ and $A'(r) > 0$ for all $r > 0$. Completeness of the pullback metric on $T_x \mathbb{D}$ makes $\exp_x$ a covering map, hence a global diffeomorphism by simple connectivity. Every lifted geodesic minimizes globally, and $u \mapsto d(x, \gamma(u))$ is convex (smooth with Hessian $\frac{A'}{A}\|\gamma'^\perp\|^2 \ge 0$ off $x$, and equal to $|u - u_0|$ if $\gamma(u_0) = x$).
- $B_c(x) = \lim_{T \to \infty}(d(x, c(T)) - T)$ is a finite decreasing limit, 1-Lipschitz, with $B_c(c(u)) = -u$, matching `stable c b` in `ExternalGRModel.lean`.

### Step 2: Show that a stable lift stays forward bounded — **PASS**

- If `stable c b` holds ($B_c(b(u)) = -u$), the convex functions $f_T(u) = d(b(u), c(T)) - T$ (differentiable at $0$ for $T > d(b(0), c(0))$) satisfy $f_T(0) - f_T(-1) \le f_T'(0) \le f_T(1) - f_T(0)$, forcing $f_T'(0) \to -1$. By first variation, the unit initial direction $v_T$ from $b(0)$ toward $c(T)$ converges to $b'(0)$, so $\exp_{b(0)}(s v_T) \to b(s)$ for every fixed $s \ge 0$.
- The radial contraction $(r, \theta) \mapsto (\max(r - s, 0), \theta)$ centered at $c(T)$ is 1-Lipschitz because $A' > 0$ decreases the angular factor (and for large $T$ is even smooth on a neighborhood of the segment $[b(0), c(0)]$). Passing to the limit $T \to \infty$ gives $d(b(s), c(s)) \le d(b(0), c(0))$ for all $s \ge 0$.
- For any two forward bounded-distance rays, the Wronskian calculation for $J$ ($J(-1) = 0, J'(-1) = 1$, positive for $r \ge 0$ by `hf`) and $A$ ($A(0) = 0, A'(0) = 1$) gives $(J/A)' = -J(0)/A^2$ for $r > 0$, forcing $A(r, \theta) \to \infty$ as $r \to \infty$, uniformly in $\theta \in S^1$ by monotonicity and compactness. Joining $b(T)$ to $c(T)$ by a segment of uniformly bounded length has minimum radius from $x$ tending to $\infty$, so its angular variation around $x$ tends to $0$, hence $\|\nabla_x d(\cdot, b(T)) - \nabla_x d(\cdot, c(T))\| \to 0$. Integrating along any compact path with dominated convergence (bound $2\|\alpha'\|$) shows $B_b - B_c$ is constant; evaluating at $b(0)$ gives $B_b = B_c$ for stable $b$.

### Step 3: Exclude a second stable lift and identify the two relations — **PASS**

- If $b$ and $hb$ are both `stable` lifts of $w$ relative to $c$ for a deck transformation $h$, Step 2 yields $B_b = B_c = B_{hb} = B_b \circ h^{-1}$ and boundedness of $d(b(t), hb(t))$ for $t \ge 0$.
- Via `GE-S4-hyp` at a base point and the based covering equivalence between `UniversalCover x₀` and `𝔻`, compactness of $M$ makes $d$ and the lifted hyperbolic distance $d_{\mathrm{hyp}}$ uniformly comparable, and deck transformations are isometries for both.
- Orientation preservation (`ho`) transfers to the hyperbolic upper half-plane $\mathbb{H}$, where deck displacements have a uniform positive lower bound from a finite evenly covered open cover of compact $M$ with positive Lebesgue number. Classification of nonidentity $\mathrm{PSL}_2(\mathbb{R})$ maps excludes elliptic maps (by freeness in `GE-S4-hyp`) and parabolic translations (arbitrarily small displacement high in $\mathbb{H}$), leaving $z \mapsto \lambda z$ ($\lambda > 1$).
- The exact displacement identity $\cosh d_{\mathrm{hyp}}(z, \lambda z) = 1 + \frac{(\lambda - 1)^2 |z|^2}{2\lambda (\Im z)^2}$ bounds $|\Re z| / \Im z$ along $b([0, \infty))$. Scaling $\Im z$ into $[1, \lambda]$ by powers of $h$ sends $b([0, \infty))$ into a single compact set where continuous $B_b$ is bounded, contradicting $B_b(h^k(b(t))) = B_b(b(t)) = -t \to -\infty$. Hence $h = 1$.
- Equivalence of `ExternalGRModel.related` and `StripQuotient.related`: forward implication specializes `stable` at $u = 0$; reverse implication applies `GE-X-GR-strip` (`externalGRStrip`) at `(v, c)` (both `c` and `b` belong to `sectionLines`), obtains $d(b(u), c(T)) = \sqrt{a^2 + (T - u)^2}$ giving `stable c b`, and moves any other stable pair `(c', b')` by the deck transformation sending `c'` to `c`, forcing the second lift to equal `b` by the uniqueness just proved.

### Step 4: Remove the shift from the local product conclusion — **PASS**

- Applies `GE-X-GR-model` (`externalGRModel`) with identical hypotheses; preserves `X`, `MetricSpace X`, `CompactSpace X`, `ψ`, `q`, surjectivity, time-preservation, expansivity (with constant $e > 0$), and topological mixing; substitutes Step 3 into `q v = q w ↔ related v w`.
- For any $0 < \varepsilon < e / 2$, compactness of $X$ and continuity of $\psi$ provide an admissible shifted tolerance $0 < \eta < \varepsilon / 2$ such that $|s| \le \eta \implies d_X(\psi_s u, u) < \varepsilon / 2$ uniformly in $u \in X$. For $d_X(x, y) \le \delta(\eta)$, the shifted witness $z$ belongs to the unshifted set $W$ by the triangle inequality on $t \ge 0$ (using $\psi_t(\psi_\tau x) = \psi_\tau(\psi_t x)$) and $\eta < \varepsilon$ on $t \le 0$. Any $w \in W$ satisfies $d_X(\psi_t z, \psi_t w) \le 2\varepsilon < e$ for all $t \in \mathbb{R}$, so expansivity with $\rho = \mathrm{id}$ places $w \in \psi.\mathrm{orbit}\ z$.

### Step 5: Identify the whole projected interval — **PASS**

- For $y \in X$, choose $v \in q^{-1}\{y\}$ (surjectivity) and a lift $c$ of $v$; `GE-X-GR-strip` yields $0 \le L \le Q$ and `a : ℝ → ℝ → ℂ` parametrizing `sectionLines`. For $s \in [0, L]$, $v_s$ is uniquely determined as the projected initial velocity of $a(s, \cdot)$ (extended arbitrarily outside $[0, L]$).
- Fibre equality `v '' Icc 0 L = q ⁻¹' {y}` follows directly from Step 3 and deck-moving any lift of $v$ to $c$. When $L = 0$, `q ⁻¹' {y}` is a singleton (`.Subsingleton`), satisfying both final conjuncts.
- When $L > 0$, `v` and `a` immediately satisfy the final strip-parametrization conjunct. Continuity of $s \mapsto v_s$ follows from 1-Lipschitz continuity of $s \mapsto a(s, 0)$ and $s \mapsto a(s, 1)$ in the lifted metric topology composed with the global smooth inverse exponential $(x, y) \mapsto \exp_x^{-1}(y)$ (from Step 1) and the covering differential $dp$. Injectivity follows from Step 3's uniqueness of stable lifts together with $d(a(s, 0), a(r, 0)) = |s - r|$. Compact-to-Hausdorff continuous bijection gives `[0, L] ≃ₜ q ⁻¹' {y}`, and inverting + rescaling by $1/L$ yields `↥(q ⁻¹' {y}) ≃ₜ ↥(Icc (0 : ℝ) 1)`.

## Non-Blocking Notes for Sketching

1. **Freeze prerequisite:** `GE-X-GR-strip` is currently `status: statement-specified` (both `owner` and `ctx_57fa6171612a` statement reviews passed; awaiting coordinator `--record-lean` freeze). It must be frozen before `GE-S6-quotient` can enter `sketched`.
2. **Decomposition during sketching:** Steps 1–3 assemble substantial Riemannian geometry on `(𝔻, p^* g)` (pullback smooth structure/metric, polar Jacobi coordinates, Cartan–Hadamard diffeomorphism, Busemann convexity, and $\mathrm{PSL}_2(\mathbb{R})$ classification). The mathematical argument is complete and self-contained for a Lean sketch; the lead may split these into internal helper lemmas or reuse Tau Ceti's polar Jacobi / universal-cover APIs as in `GE-S4-hyp`.

## What Was Not Checked

- This is an **expansion review only**. No Lean proofs, sketches, `lake build` compilations, `--lean` proof checks, `--deep` axiom audits, or Git commits were performed.
- The external PDF of Gelfert–Ruggiero (`arXiv:1703.07455v2`) was not re-audited here; citation validity of `GE-X-GR-model` and `GE-X-GR-strip` was already cleared by the owner (`campaign/reviews/owner-citation-check-v1.md`) and independently reviewed (`campaign/reviews/literature-quotientflow-statement-v1.md`).
