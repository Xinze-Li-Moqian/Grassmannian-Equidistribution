# Measures Package: Statement Interface, Direct Edges, and External Stub Proposal

- **Lead:** Antigravity / Gemini 4 Neon (High) / `default` (`role: lead`, `package: measures`, `pool index 1 of 2`)
- **Source Task / Dispatch:** `task_4458ab425f65` / `ctx_842d321192f9` (paper coordinator Run `run_cef001381d97`)
- **Lead Child Run:** `run_31f10e353a83` ("Grassmannian equidistribution measures package workers and independent reviews")
- **Staffing & Preparation Receipts:**
  - `measures-orientation-cover-prepare` (`worker_hard`, Antigravity / Gemini 4 Neon (Medium), Task `task_a2b278241341`, Dispatch `ctx_dfccc5590430`, report `campaign/worker-reports/measures-orientation-cover-prepare.md`) — completed and released by coordinator per owner decision `msg_a4015be5d589`.
  - `measures-weak-disint-prepare` (`worker_routine`, Antigravity / Gemini 4 Neon (Low), Task `task_5aab18756269`, Dispatch `ctx_423f07c4fb06`, report `campaign/worker-reports/measures-weak-disint-prepare.md`) — completed and released by coordinator per owner decision `msg_a4015be5d589`.
  - Next worker launches: fresh bounded preparation/proof workers will be admitted in `run_31f10e353a83` as soon as the first statement-freeze / expansion-sketch obligations open.

---

## 1. Requested Direct `statement_inputs` Additions (for `check_blueprint.py --lean` / `--review`)

Every frozen Lean statement in `GrassmannianYangyang` that mentions `SmoothMetric` (`GE-D1-metric`), `UnitSphere` (`GE-D1-sphere`), `baseProjection` (`GE-D1-base`), `reversal` (`GE-D1-reverse`), `area` (`GE-D1-area`), or `areaProbability` (`GE-D1-normal`) directly in its elaborated type must declare those direct edges in `statement_inputs` (as done for `jacobi` in commit `2b2bf246d`). All added geometry inputs below are already `accepted` or `statement-frozen`.

| Node | Current `statement_inputs` | Requested `statement_inputs` | Reason |
| --- | --- | --- | --- |
| `GE-D2-cover` | `[GE-D1-metric, GE-D1-sphere]` | *(no change)* | Already complete; candidate `GrassmannianYangyang.orientationCover` in `Frozen/Paper/OrientationCover.lean` is compiling now. |
| `GE-S2-liouville` | `[GE-D1-admissible, GE-D1-liouville]` | `[GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]` | Type takes `(g : SmoothMetric B M)` and elaborates `liouville g ∈ admissible g` on `ProbabilityMeasure (UnitSphere g)`. |
| `GE-S2-cont` | `[GE-D1-normal, GE-D1-area, GE-D1-liouville, GE-D2-radial, GE-D1-flow]` | `[GE-D1-normal, GE-D1-area, GE-D1-liouville, GE-D2-radial, GE-D1-flow, GE-D1-metric, GE-D1-sphere]` | Type quantifies over `SmoothMetric B M` and `UnitSphere r`. |
| `GE-S2-weak` | `[GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D2-radial]` | `[GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D2-radial, GE-D1-metric, GE-D1-sphere]` | Type takes `r g : SmoothMetric B M` and `FiniteMeasure (UnitSphere r)`. |
| `GE-S2-graph` | `[GE-D1-admissible, GE-D2-radial]` | `[GE-D1-admissible, GE-D2-radial, GE-D1-metric, GE-D1-sphere]` | Type takes `SmoothMetric B M` and `ProbabilityMeasure (UnitSphere r)`. |
| `GE-S2-disint` | `[GE-D1-admissible, GE-D1-angle, GE-D1-normal]` | `[GE-D1-admissible, GE-D1-angle, GE-D1-normal, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-reverse, GE-D1-area]` | Statement (`overleaf/sections/02-preliminaries.tex:9-16`) explicitly states fibre concentration over `baseProjection` ($\pi$), reversal invariance `reversal` ($\iota_*\mu_x = \mu_x$), and `area`-a.e. ($dA_g$-almost every $y$) on `SmoothMetric`/`UnitSphere`. |
| `GE-S2-generator` | `[GE-D1-flow, GE-D2-radial]` | `[GE-D1-flow, GE-D2-radial, GE-D1-metric, GE-D1-sphere]` | Type takes `r g : SmoothMetric B M` and `FiniteMeasure (UnitSphere g)` / `UnitSphere r`. |
| `GE-L2.1` | `[GE-D1-admissible, GE-D1-liouville, GE-D2-radial, GE-D1-flow, GE-D1-base, GE-D1-reverse]` | `[GE-D1-admissible, GE-D1-liouville, GE-D2-radial, GE-D1-flow, GE-D1-base, GE-D1-reverse, GE-D1-metric, GE-D1-sphere]` | Type takes `SmoothMetric B M` and `UnitSphere r`. |
| `GE-S2-sheet` | `[GE-D2-cover, GE-D1-area, GE-D1-flow, GE-D1-reverse, GE-D1-admissible, GE-D1-liouville]` | `[GE-D2-cover, GE-D1-area, GE-D1-flow, GE-D1-reverse, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-normal]` | Type takes `SmoothMetric B M`, `UnitSphere`, and verifies base projection / `areaProbability` lift (`overleaf/sections/02-preliminaries.tex:48-56`). |
| `GE-L2.2` | `[GE-D2-cover, GE-D1-admissible, GE-D1-normal, GE-D1-liouville]` | `[GE-D2-cover, GE-D1-admissible, GE-D1-normal, GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-area]` | Statement (`overleaf/sections/02-preliminaries.tex:48-56`) explicitly states $\widehat\pi_*\widehat\mu = dA_{\widehat g}/(2A_g) = dA_{\widehat g}/A_{\widehat g}$, which names `baseProjection` and `area` on `SmoothMetric`/`UnitSphere`. |

---

## 2. Proposed Statement / Conventions Clarifications (after reviewing commit `59d0375b9`)

We reviewed commit `59d0375b9` ("Clarify measures source scope and proof obligations", modifying `GE-S2-generator.md`). Its limit clause in `GE-S2-generator.md` is clear and formalizable as stated (using `C^∞` functions on `TangentBundle 𝓘(ℝ, B) M` restricted to `UnitSphere`, which works without orientability and gives both directions of the equivalence plus the uniform-limit clause). We request two small clarifications on other nodes:

### 2.1 `GE-S2-cont` (`blueprint/nodes/GE-S2-cont.md`, lines 20–22)
- **Source locator:** `paper/sections/02-preliminaries.tex:6-9` (p. 3 of `paper/main.pdf`) and `overleaf/sections/02-preliminaries.tex:29-33`.
- **Current text:**
  > For g_j→g smoothly the pulled-back generators X_{g_j} converge smoothly to X_g, A_{g_j}→A_g and the area probabilities and radial Liouville probabilities converge weakly.
- **Proposed text:**
  > For g_j→g smoothly the geodesic spray and the radially pulled-back geodesic flows depend continuously on g (in the smooth metric topology), A_{g_j}→A_g, and the area probabilities and radial Liouville probabilities converge weakly.
- **Reason:** `paper/sections/02-preliminaries.tex:6-7` states "The geodesic vector field $X_g$ depends continuously on $g$ in the smooth topology and $m_g$ depends weakly continuously on $g$." Neither TauCeti nor `GrassmannianEquidistribution` defines a $C^\infty$ topology on vector fields over the submanifold $S_{g_*}M$; instead `GrassmannianEquidistribution` proves continuous dependence of `metricSpray` on `SmoothMetric B M × TangentBundle` (`MetricDependence.lean:91`) and joint continuity of the radially pulled-back geodesic flow `radialFlow` on `SmoothMetric B M × ℝ × UnitSphere r` (`RadialFlow.lean:53`), which is exact for all downstream consumers (`GE-S2-weak`, `GE-S2-graph`, `GE-L2.1`, `GE-L4.1`, `GE-S3-Gdelta`, `GE-S5-residual`, `GE-T1.4`).
- *(Minor typo in `GE-S2-cont.md:30`)*: `[GE-D2-radial, GE-D1-flow](GE-D2-radial.md)` can be split into two links `[GE-D2-radial](GE-D2-radial.md), [GE-D1-flow](GE-D1-flow.md)`.

### 2.2 `GE-L2.2` (`blueprint/nodes/GE-L2.2.md`, Conventions)
- **Source locator:** `overleaf/sections/02-preliminaries.tex:36-59` and `paper/sections/02-preliminaries.tex:26-38` (p. 3 of `paper/main.pdf`); consumed by `GE-S2-liouville` (`Invariance.lean:45`) and `GE-S3-cover` (`blueprint/nodes/GE-S3-cover.md:49`).
- **Proposed Conventions addition:**
  > In addition to lifting $\mu \in \mathcal P_g$ to $\widehat\mu \in \mathcal P_{\widehat g}$, pushing forward along the local isometry $\Pi$ sends every $\nu \in \mathcal P_{\widehat g}$ to $\Pi_*\nu \in \mathcal P_g$ (used to descend $\mathfrak m_{\widehat g} \in \mathcal P_{\widehat g}$ to $\mathfrak m_g \in \mathcal P_g$ in `GE-S2-liouville`).
- **Reason:** `Lemma_2_2/Proof.lean:66` (`OrientationLift.map_admissible`) proves $\nu \in \mathcal P_{\widehat g} \implies \Pi_*\nu \in \mathcal P_g$ and `GE-S2-liouville` (`Invariance.lean:45`) needs it from `GE-L2.2` to push upstairs Liouville admissibility downstairs. Recording this in `GE-L2.2` Conventions avoids a statement-review surprise when `GE-L2.2` includes `map_admissible` as a conjunct.

### 2.3 Minor note on `GE-S2-generator.md:51`
- Line 51 refers to `GE-S2-closed` ("The separate finite-time proof of GE-S2-closed does not require this equivalence"), whereas `GE-S2-closed` is the closedness of $\mathcal N$ in `jacobi`; the finite-time closed-graph node in `measures` is `GE-S2-graph` / `GE-L2.1`. (Informational only; non-blocking.)

---

## 3. Cross-Package Request: Freeze `GE-X-liouville` (`literature` package)

- `GE-S2-liouville` and `GE-L2.1` are conditional on the external stub `GE-X-liouville` (`blueprint/nodes/GE-X-liouville.md`, currently `statement-specified`, `package: literature`, `external: true`).
- **Critical universe-polymorphism requirement:** When `B : Type u` and `M : Type v`, `TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M` lives in **`Type (max u v)`**. Therefore, when `GE-X-liouville` is frozen (matching `GE-X-morseIndex` in `Frozen/Paper/MorseIndex.lean`), it MUST carry two independent universe parameters `universe u v` (`(B : Type u) ... (M : Type v) ... : GrassmannianEquidistribution.External.Liouville B M`) so `GE-S2-liouville` can instantiate it both at `(u, v)` on `M` and at `(u, max u v)` on `OrientationCover 𝓘(ℝ, B) M`.
- Freezing `GE-X-liouville` now will unblock sketching and proving `GE-S2-liouville` and `GE-L2.1` as soon as their statements freeze.
