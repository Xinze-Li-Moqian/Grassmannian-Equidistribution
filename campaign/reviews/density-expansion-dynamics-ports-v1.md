# Independent Expansion Review: `density-expansion-dynamics-ports-v1`

## Provenance & Independence

- **Reviewer identity (Review log):** `ctx_a8e9ef54f790`
- **Agent / model / effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Task / Dispatch / Session / Terminal:** `task_fca04a35ceac` / `ctx_a8e9ef54f790` / `orca_session_id:2ecf1dab-f77e-454d-b05d-15de9702b42f` / `structworker_2fe390ca-c135-4752-bd62-cdeac7546dc7`
- **Date:** `2026-12-13`
- **Package / Stage:** `density` / `expansion` (interface version 1)
- **Source lead Task / Dispatch / Run:** `task_80c9e7134526` / `ctx_f4d29d705b5e` / `run:run_6736d41a99ff`
- **Independence:** Fresh session; authored nothing in `density` (package contributors recorded as `codex`: `codex/gpt-6.2-sol`, `codex/gpt-6.3-astra`).
- **Candidate commit:** `50a2de2e52bcea33500e97e158672dab5b0f5013` (`Expand density return, orbit transfer and openness ports`; verified zero diff between `50a2de2e52bc` and working tree on all 5 target node files prior to appending Review log verdicts).

## Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit 50a2de2e52bcea33500e97e158672dab5b0f5013`:

Target node files:
- `e3de5fcd70175ac0f3d844a11f57f1ec4953c9893b65439a7ddfd0ded96dece0`  `blueprint/nodes/GE-S3-cross.md`
- `af464097ec61a5067cd9705332c46d027ad91a5cdf0ed513ab636fb3792bd7d4`  `blueprint/nodes/GE-S3-disk.md`
- `d832b183efa1beb18cc4e9787080f9d7ee72113b1152967a2880427f4febcd62`  `blueprint/nodes/GE-S3-hyper.md`
- `fd3a2ceb8f18cc94a654a86e3051362651e0c7fe6cea6c4d91fba262d359063e`  `blueprint/nodes/GE-S3-mark.md`
- `fb91ba0abd03c3c729fbc426350f76728e16d6487cc0e4d405d3abd37d841437`  `blueprint/nodes/GE-S3-open.md`

Corresponding v1 frozen Lean target files at `50a2de2e52bcea33500e97e158672dab5b0f5013`:
- `9e233e07857616e45ff53f8e16207d5a67d1adc2bf9d795a7ed23d2cb1f36d20`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PersistentCrossing.lean`
- `4630ba992c18add68d1e874e842ff648017068004667776a98fcd2f4433fe365`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskCycle.lean`
- `07f16765c25ddc23ce04e27e5fc14f106150099b8dcc5190a5e0a2381b0e2ed0`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NearbyHyperbolic.lean`
- `85d6821ffaf33a769a19f4d6d45d07fb8d65c3f325fca2d99376dfecdb1b8459`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedMark.lean`
- `7e3690a907f0d7d52709bb0fed4a141625b615d16eb16edb47592d4821521f7d`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OpenMarked.lean`

## Mechanical Checks

1. `check_blueprint.py --proof-layout GE-S3-cross GE-S3-disk GE-S3-hyper GE-S3-mark GE-S3-open`:
   Exited 0 — `ok <ID>: Proof layout as the sketch gate requires` for all 5 nodes.
2. `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S3-cross.md ... ../blueprint/nodes/GE-S3-open.md`:
   Exited 0 — `OK check-names: 5 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
3. `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --review <ID>` for all 5 targets:
   Exited 0 — `[statement checked]` for all 5 targets.

## Summary of Verdicts

| Node | Frozen Target | `--proof-layout` | `--check-names` | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S3-cross` | `GrassmannianYangyang.persistentCrossing` | PASS | OK (0/0) | **PASS** |
| `GE-S3-disk` | `GrassmannianYangyang.diskCycle` | PASS | OK (0/0) | **PASS** |
| `GE-S3-hyper` | `GrassmannianYangyang.nearbyHyperbolic` | PASS | OK (0/0) | **PASS** |
| `GE-S3-mark` | `GrassmannianYangyang.orientedMark` | PASS | OK (0/0) | **PASS** |
| `GE-S3-open` | `GrassmannianYangyang.openMarked` | PASS | OK (0/0) | **PASS** |

## Finding-by-Finding Node Review

### 1. `GE-S3-cross` — `GrassmannianYangyang.persistentCrossing` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:300-304`.
- **Frozen target & library sources checked:** `PersistentCrossing.lean`, `SmoothReturnFamily.lean` (`GE-S3-family`), `StableGraphs.lean` (`GE-S3-sequences`), `formalization/.../Dynamics/StableManifold/{BranchGraph,BranchExistence,Tangent,Crossing,Reverse,Homoclinic}.lean`.
- **Assessment (chosen branch geometry & off-orbit argument):**
  - Step 1 accurately constructs the jointly $C^1$ local stable graph on the recentered section family `D.Periodic T` with `DiagonalSaddle (D.returns T 0)` via the $c_0$ sequence construction, transports the resulting graph coordinates along finite forward hits from a neighborhood of $q$ to obtain the $C^1$ scalar normal defining the selected weak immersed stable branch, and applies the same construction to the time-reversed flow with swapped axes (where `flipped_saddle` exchanges stable/unstable eigenspaces of the inverse return derivative).
  - Step 2 accurately handles the initial `TransverseBranches` witness: detects nonzero derivative under the stable normal (`D.detects`), straightens the unstable branch curve into a straight arc in the unstable regular chart with zero normal component (`U.tangent_arc`), applies the scalar implicit function theorem (`regular_crossing`) to get $r(s)$ with $r(0)=0$ and nonzero arc derivative, sets $z(s) = U.\mathrm{arc}\,v\,s\,(r(s))$ giving $z(0)=q$ and `Tendsto z (𝓝 0) (𝓝 q)`, and recovers membership on both weak branches and nearby `TransverseBranches` witnesses.
  - Step 3 excludes the full continued periodic orbit using the compact time interval $[0, T(0)+1]$, closedness of the diagonal in the Hausdorff space `N`, joint continuity of the moving orbit, and reduction modulo $T(s) \in (0, T(0)+1)$ (valid even for nonprime periods), matching `Periodic.off_orbit`.
  - `## Lean correspondence` specifies adapting the branch, tangent, crossing, and off-orbit proof bodies (and explicitly exhibiting the continuous crossing graph $z : \mathbb{R} \to N$, matching `PersistentCrossing.lean`'s stronger signature compared to `Homoclinic.lean:68–91`). `## Open issues` accurately documents both `[filled]` (compact-window exclusion for possibly nonprime periods) and `[note]` (why the generic `SectionFamily` statement uses the jointly $C^1$ graph directly rather than `GE-S3-family`/`GE-S3-sequences`).

### 2. `GE-S3-disk` — `GrassmannianYangyang.diskCycle` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:229-240`.
- **Frozen target & inputs checked:** `DiskCycle.lean`, `GenericJets.lean` (`GE-D2-jet`), `HasMultiplier.lean` (`GE-D2-return`), `Lemma212.lean` (`GE-L2.12`), `formalization/.../Dynamics/Flow/HittingCycle.lean`, `formalization/.../Paper/Section03/Proposition_3_5/Cycles.lean:46-71`, `formalization/.../Paper/Section02/Lemma_2_12/Proof.lean:38-48`.
- **Assessment (summed hit times & nondegeneracy from symplectic germ):**
  - Step 1 shrinks around $0 \in \mathbb{C}$ inside the germ of `g.SymplecticDiskReturn a e F τ` so that $\tau > 0$ is continuous, $F$ is differentiable with determinant $1$ (evaluating the preserved planar area form on the coordinate basis), the hit identity holds locally at every point, and `e` recenters by translation (`e.recenter h.1`).
  - Step 2 concatenates the hit identities for any closing cycle $F^n(x)=x$ ($n>0$) staying in $D$, retaining the exact sum $T = \sum_{j<n}\tau(F^j x) > 0$ with `geodesicFlow g T z = z` for $z = e.\mathrm{slice}(Lx)$, and identifies the projected Poincaré derivative at constant time $T$ in the recentered box with the $L$-conjugate of $D(F^n)(x)$, yielding the full complexified eigenvalue equivalence `HasMultiplier g z T w ↔ Module.End.HasEigenvalue ((fderiv ℝ (F^[n]) x).toLinearMap.baseChange ℂ) w`.
  - Step 3 computes $\det D(F^n)(x) = 1$ by the chain rule, applies `hj.1` (`g.SimpleReturns`) to the induced marked orbit $(z, T)$ (valid for any positive period, prime or multiple) to get two distinct multipliers, and rules out eigenvalue $1$ via the characteristic polynomial $X^2 - sX + 1$ without requiring `TransverseIntersections` or external symplectic-return stubs.
  - Step 4 derives `g.HyperbolicReturn z T` from $|s| > 2$ (positive discriminant $s^2 - 4 > 0$, real roots $\ne \pm 1$, hence modulus $\ne 1$).
  - `## Lean correspondence` specifies porting the disk-shrink/centered-cycle and root arguments while retaining the explicit sum of hit times and full multiplier equivalence. `## Open issues` accurately records why `GE-L2.12` is not wrapped directly.

### 3. `GE-S3-hyper` — `GrassmannianYangyang.nearbyHyperbolic` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:229-243`.
- **Frozen target & inputs checked:** `NearbyHyperbolic.lean`, `NormalIndexPersistence.lean` (`GE-S2-persist`), `SimpleSpectrum.lean` (`GE-S2-spectrum`), `DiskCycle.lean` (`GE-S3-disk`), `LocalHyperbolicCycle.lean` (`GE-L3-local`), `GenericJets.lean` (`GE-D2-jet`), `FlatJet.lean`, `formalization/.../Paper/Section03/Proposition_3_5/Hyperbolic.lean:33-84`.
- **Assessment (simple-return dichotomy & exact local-cycle hypotheses):**
  - Step 1 restricts `normalIndexPersistence` (`GE-S2-persist`) to the constant metric $z \mapsto (g, z)$ using `radial g g z = z`, and intersects with $U \in \mathcal{N}(a.\mathrm{point})$ to obtain a phase neighborhood $V \subseteq U$ preserving `normalIndex g · b < 0`.
  - Step 2 replaces `a` by its primitive marked orbit at the same initial point `a.point` (preserving membership in $U$ and `normalIndex g a.point b < 0`, and supplying `hp : period = minimalPeriod` for `GE-S3-disk`), applies `simpleReturns_spectrum` (`GE-S2-spectrum`) to `g` and `hj.1` (`g.SimpleReturns`) to get the hyperbolic vs. irrationally elliptic dichotomy and root-of-unity exclusion, keeps the prime mark if hyperbolic, and otherwise unpacks `hj.2` at the prime orbit to obtain `SymplecticDiskReturn`, `β.det ≠ 0` (i.e. `β 0 0 ≠ 0`), and `FlatJetThree`.
  - Step 3 matches every hypothesis of `localHyperbolicCycle` (`GE-L3-local`):
    - open disk $D \ni 0$ inside the `GE-S3-disk` neighborhood and the smooth area-preserving germ (`ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1`);
    - twist parameters $a_{\mathrm{local}} = 2\pi a_{\mathrm{jet}}$ and $b_{\mathrm{local}} = 4\pi \beta_{0,0} \ne 0$, matching $a_{\mathrm{local}} + b_{\mathrm{local}}\|z\|^2/2 = 2\pi(a_{\mathrm{jet}} + \beta_{0,0}\|z\|^2)$, with `FlatJetThree` equivalent to `∀ j ≤ 3, iteratedFDeriv ℝ j ... 0 = 0`;
    - irrationality `∀ n > 0, exp(I * (n * 2πa)) ≠ 1` from `GE-S3-disk` at $(n=1, x=0)$ identifying $\exp(i 2\pi a)$ as a Floquet multiplier of the prime orbit together with Step 2's root-of-unity exclusion;
    - nondegeneracy `((fderiv ℝ (F^[n]) x) - 1).det ≠ 0` for every closing cycle in $D$ from `GE-S3-disk`'s `NondegenerateReturn` and multiplier-eigenvalue equivalence;
    - target neighborhood `(e.slice ∘ L) ⁻¹' V ∈ 𝓝 0`, producing a cycle $(q, x)$ with $x \in (e.\mathrm{slice} \circ L)^{-1}(V)$ and trace $> 2$, which `GE-S3-disk` converts to a hyperbolic `MarkedOrbit g` in $V \subseteq U$ preserving `normalIndex g c.point b < 0`.
  - `## Lean correspondence` specifies porting `Hyperbolic.lean:33-84` using the frozen `GE-S3-disk` and `GE-L3-local` results.

### 4. `GE-S3-mark` — `GrassmannianYangyang.orientedMark` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:245-265`.
- **Frozen target & inputs checked:** `OrientedMark.lean`, `HomoclinicTransversality.lean` (`GE-S2-cross`), `LiftingPeriodicOrbits.lean` (`GE-L2.13`), `OrientationCover.lean` (`GE-D2-cover`), `NormalIndex.lean` (`GE-D2-index`), `formalization/.../Paper/Section03/Proposition_3_5/Homoclinic.lean:53-65`, `formalization/.../Paper/Section02/Lemma_2_2/Index.lean:26-39`.
- **Assessment (phase-preserving cover transfer with fixed test):**
  - Step 1 (orientable case): extracts `TauCeti.Manifold.Orientation IB M (Fin 2)` from `Orientable IB M` and applies `homoclinicTransversality` (`GE-S2-cross`) directly to `(o, g, hk, a, hh)` to get `g.HasTransverseHomoclinic a.point`, matching the left disjunct of `orientedMark`.
  - Step 2 (nonorientable case): uses connectedness and canonical `Fin 2`-orientation of `OrientationCover IB M`, chooses a preimage $p$ of `a.point` under the surjective sphere covering `(orientationCover g).2.2.2.1`, applies the 1st and 3rd conjuncts of `liftingPeriodicOrbits g` (`GE-L2.13`) to obtain `KupkaSmale (orientationCover g).2.2.1` and a hyperbolic `MarkedOrbit` $c$ through $p$ of period $2 \cdot a.\mathrm{period}$ (preserving the phase `(orientationCover g).2.2.2.1 c.point = a.point`), and verifies `normalIndex ((orientationCover g).2.2.1) c.point b = normalIndex g a.point b < 0` for the exact same fixed test function $b$ by pointwise agreement of the integrand under the local isometry and flow-intertwining sphere projection.
  - Step 3 applies `homoclinicTransversality` (`GE-S2-cross`) on the connected canonically oriented cover to obtain `((orientationCover g).2.2.1).HasTransverseHomoclinic c.point`, matching the right disjunct of `orientedMark`.
  - `## Lean correspondence` specifies porting `Homoclinic.lean:53-65` and the fixed-test normal-index local-isometry identity.

### 5. `GE-S3-open` — `GrassmannianYangyang.openMarked` (`PASS`)
- **Source:** `paper/sections/03-conjugate-points.tex:267-304`.
- **Frozen target & inputs checked:** `OpenMarked.lean`, `Persistence.lean` (`GE-S3-C2`), `SmoothMetric.lean` (`GE-D1-metric`), `TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean:112-348`, `formalization/.../Paper/Section03/Proposition_3_5/Openness.lean:70-88`.
- **Assessment (chart $C^2$ vs. smooth topology comparison):**
  - Step 1 unpacks a metric $g$ in the locus with its smooth compactly supported test $b$ and orientable/nonorientable witness `a`, and applies the corresponding conjunct of `persistence` (`GE-S3-C2`) with $V = \mathrm{Set.univ} \in \mathcal{N}(a.\mathrm{point}, a.\mathrm{period})$ to obtain membership in the locus eventually in `@nhds G (chartCkTopology 2) g` with the same $b$ (and pullback continuity is already encapsulated in the second conjunct of `GE-S3-C2`).
  - Step 2 uses `antitone_chartCkTopology le_top` (`chartCkTopology ⊤ ≤ chartCkTopology 2`, where `chartCkTopology ⊤` is the `TauCeti.MetricCInfty` smooth topology on `SmoothMetric B M`) so that `id : (G, MetricCInfty) → (G, chartCkTopology 2)` is continuous, transferring the eventual chart-$C^2$ neighborhood to the smooth neighborhood filter `@nhds G (chartCkTopology ⊤) g` and concluding `IsOpen`.
  - `## Lean correspondence` specifies adapting `Openness.lean:70-88` to use the frozen `GE-S3-C2` contract directly.

## What Was Not Checked

- No Lean builds, provider edits, or proof implementations were executed (shared checkout; scope is `expansion` review only).
- Proof bodies of upstream frozen dependencies (`GE-S3-C2`, `GE-S2-spectrum`, `GE-S2-cross`, `GE-L3-local`, etc.) were not audited; only their frozen signatures and definitions were verified against their usage in the five target expansions.
