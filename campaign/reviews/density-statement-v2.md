# Independent Statement Review: `density-statement-v2`

## Provenance and Scope

- **Package**: `density`
- **Stage / Scope**: `statement` (pre-freeze independent review)
- **Reviewer**: `ctx_139ee486ebd4` (`antigravity`, Gemini 4 Neon (Medium), effort `default`; Task `task_ebe99c011e73`, Dispatch `ctx_139ee486ebd4`, Orca session `orca_session_id:9879c884-3732-45ac-a3b5-b519b2f9c5a3`, terminal handle `structworker_9b918ae8-bbf9-400b-9442-7c819f8f2210`)
- **Independence**: Confirmed. Package contributors are `codex` (`codex/gpt-6.3-astra`); this reviewer authored nothing in `density`.
- **Candidate commit**: `7774237f5f59d1ed1b115e8581d04d20fa960f1b` (*Prepare density statement candidates for review* on `formalize-thm11`)
- **Additional commit inspected**: `e2ae504c319dfe9434e9e464de13af57558bd4d8` (*Restrict stable graph continuity to a planar hyperbolic saddle*)
- **Lake directory**: `formalization_Yangyang`
- **Checker**: `python3 .../check_blueprint.py --root ../blueprint --review <ID>` executed sequentially (one Lean process at a time) for all 8 targets; all 8 prints completed with exit code 0, zero elisions (`⋯`), and no printer fallback markers.
- **Primary source**: `paper/sections/03-conjugate-points.tex:208-304`, `overleaf/sections/02-preliminaries.tex:299-305`, `paper/main.pdf` (sha256 `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`).

## Candidate File Hashes

Computed by `campaign_ops.py receipt-hashes --commit 7774237f5f59d1ed1b115e8581d04d20fa960f1b`:

| File | SHA256 |
| --- | --- |
| `blueprint/nodes/GE-S3-cross.md` | `8f12ce58a9363014f8db43e3ca64e3ee389e93147ca79dd41097bb9e612c2896` |
| `blueprint/nodes/GE-S3-mark.md` | `d24a27b31722ed7091f3f9f8e625baa7b8a1b69b321a0ce1e5ed89901fe16b07` |
| `blueprint/nodes/GE-S3-open.md` | `d1a23a081c4b6dbf9891078fbfaff9175cf7c9b7689b2417adc76b9cf8123143` |
| `blueprint/nodes/GE-S3-hyper.md` | `d5972f3b590baa6910aa3b2cde39500d0646e51d6eb6c3a99708bd20713e990a` |
| `blueprint/nodes/GE-S3-disk.md` | `c60a89f156be2899576adabe3710f8bf9ed3cb2815df475aa08188d62cde37ed` |
| `blueprint/nodes/GE-S3-sequences.md` | `5f09ebf4e41e67483b3ab1c3cb640b211c4347a858afebe795fc4e09cde1232c` |
| `blueprint/nodes/GE-S3-C2.md` | `279b9f82d0b8412e845f8f20989e5d50710fd5540aa42342e665d04fc65f913c` |
| `blueprint/nodes/GE-S3-select.md` | `92ecf520dec197798a9ff87d19ab73e9980b41d6f85524040e10d3c6062fe76c` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PersistentCrossing.lean` | `bf9258f6faed33aa487d42425abf309475535f3618b9827b519cd748e976a3be` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientedMark.lean` | `85d6821ffaf33a769a19f4d6d45d07fb8d65c3f325fca2d99376dfecdb1b8459` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OpenMarked.lean` | `7e3690a907f0d7d52709bb0fed4a141625b615d16eb16edb47592d4821521f7d` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NearbyHyperbolic.lean` | `07f16765c25ddc23ce04e27e5fc14f106150099b8dcc5190a5e0a2381b0e2ed0` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DiskCycle.lean` | `4630ba992c18add68d1e874e842ff648017068004667776a98fcd2f4433fe365` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/StableGraphs.lean` | `12c15d9911b60ab4ffb1d24e78fec4298600a5bfceb9bf0d41c16cd3efe636f3` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Persistence.lean` | `b84c04672aa565d07fb5adfc791c2c444105262a9304f877af72d1b1da2297e7` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelectPrimeMark.lean` | `e776e6782290291a13798867cdef5f01c0c3fc88f4f68233b4a4d355fa41e26b` |

## Verdict Summary

| Node | Lean Declaration | Verdict | Key Finding |
| --- | --- | --- | --- |
| `GE-S3-cross` | `GrassmannianYangyang.persistentCrossing` | **FAIL** | Statement/source mismatch: pure 2D planar `C^1` arc-crossing lemma omits finite-time flow transport, local stable/unstable arcs, off-orbit section disjointness from the continued periodic orbit, and `GE-D2-KS` (`KupkaSmale` imported unused). |
| `GE-S3-mark` | `GrassmannianYangyang.orientedMark` | **PASS** | Faithful to source (`paper/sections/03-conjugate-points.tex:245-265`), splits on `Orientable IB M`, preserves exact test `b` and phase (or lifted phase on `orientationCover`), delivers off-orbit `HasTransverseHomoclinic`. |
| `GE-S3-open` | `GrassmannianYangyang.openMarked` | **PASS** | Faithful `variant: project` statement; smooth (`C^∞`) openness downstairs for the three marked properties on the designated oriented surface, matching `GE-S3-mark`, `GE-S3-C2`, and `GE-P3.5`. |
| `GE-S3-hyper` | `GrassmannianYangyang.nearbyHyperbolic` | **PASS** | Faithful to source (`paper/sections/03-conjugate-points.tex:229-243`); given `GenericJets g`, `a : MarkedOrbit g`, negative test `b`, and `U ∈ 𝓝 a.point`, produces a hyperbolic `MarkedOrbit` in `U` retaining `normalIndex < 0` for the same `b`. |
| `GE-S3-disk` | `GrassmannianYangyang.diskCycle` | **PASS** | Faithful to source (`paper/sections/03-conjugate-points.tex:229-240`); positive total hitting time `T`, closed orbit, `NondegenerateReturn`, exact Floquet multiplier equivalence, and sound real trace hyperbolicity criterion `2 < |LinearMap.trace ℝ ℂ ...| → HyperbolicReturn`. |
| `GE-S3-sequences` | `GrassmannianYangyang.stableGraphs` | **PASS** | Faithful to `e2ae504` planar saddle restriction and source (`paper/sections/03-conjugate-points.tex:276-298`); `DiagonalSaddle F` with non-diagonal nearby `G n`, max-norm squares, uniform `C^1` graph convergence characterizing `trappedStable`, symmetric for flipped inverses. |
| `GE-S3-C2` | `GrassmannianYangyang.persistence` | **PASS** | Faithful to source (`paper/sections/03-conjugate-points.tex:267-304`); `chartCkTopology 2` downstairs persistence on both `M` (orientable) and `orientationCover` (nonorientable), preserving the same test `b` and `(radial h g c.point, c.period) ∈ V`. |
| `GE-S3-select` | `GrassmannianYangyang.selectPrimeMark` | **PASS** | Faithful to source (`paper/sections/03-conjugate-points.tex:208-227`); selects `h ∈ U` with `¬ NoConjugatePoints h`, `GenericJets h`, `TransverseIntersections`, prime `MarkedOrbit`, fixed smooth compactly supported negative test `b`, and `chartCkTopology 2 × 𝓝 a.point` stability. |

---

## Node-by-Node Review

### 1. `GE-S3-cross` (`GrassmannianYangyang.persistentCrossing`) — **FAIL**

- **Source**: `paper/sections/03-conjugate-points.tex:300-304`:
  > In a section through the homoclinic point disjoint from the orbit, the two crossing arcs are obtained by following pieces of these local manifolds for finite forward and backward times and projecting along the flow. Their transverse crossing persists away from the continued orbit.
- **Node Statement & Metadata**: `variant: source`, `statement_inputs: [GE-D2-KS]`, `proof_inputs: [GE-S3-family, GE-S3-sequences]`, consumer `GE-S3-C2`. Statement: *"Finite time transport of the local arcs and an implicit transverse crossing give an intersection that remains off the continued orbit. For C¹-close local returns and transported arcs, the continued intersection remains transverse in a section disjoint from the periodic orbit."*
- **Elaborated Lean Statement**: Takes two sequences of `C^1` planar curves `a, b : ℕ → ℝ → ℝ × ℝ` converging uniformly in `C^1` on `Ioo (-r) r` to `f, h` with `f 0 = h 0` and `(fderiv ℝ (fun p ↦ f p.1 - h p.2) 0).det ≠ 0`, and any `U ∈ 𝓝 (f 0)`, and concludes `∀ᶠ n in atTop, ∃ x y ∈ Ioo (-r) r, a n x = b n y ∧ a n x ∈ U ∧ (fderiv ℝ (fun p ↦ a n p.1 - b n p.2) (x, y)).det ≠ 0`.
- **Findings**:
  1. **Blocking statement/source mismatch (off-orbit section restriction)**: While the abstract 2D planar `C^1`-crossing lemma itself is mathematically true, it omits the entire dynamical and geometric content of `GE-S3-cross` and `paper/sections/03-conjugate-points.tex:300-304`. There is no geodesic flow, no periodic orbit, no local stable/unstable arcs, no finite-time forward/backward flow transport onto a transverse section, no exclusion of the continued moving periodic orbit (a non-trivial compactness argument over `[0, T_n]`, not merely staying in an arbitrary `U ∈ 𝓝 (f 0)` in `ℝ × ℝ`), and no transverse homoclinic conclusion (`HasTransverseHomoclinic` / `TransverseBranches`).
  2. **Unused statement and proof inputs**: `PersistentCrossing.lean` imports `GrassmannianYangyang.Frozen.Paper.KupkaSmale` (`GE-D2-KS`) without referencing any symbol from it, and the abstract planar crossing lemma does not use `GE-S3-family` or `GE-S3-sequences`. All of `GE-S3-cross`'s actual dynamical content is pushed unstated onto `GE-S3-C2`.
- **Required fix**: Either formulate `GE-S3-cross` at the flow/section/branch level matching `GE-S3-cross.md`, `GE-D2-KS`, `GE-S3-family`, and `GE-S3-sequences` (producing a persistent off-orbit transverse homoclinic intersection on the continued orbit), or split the planar `C^1` crossing helper into an explicit internal helper node and state `GE-S3-cross` for the transported branches and off-orbit exclusion.

### 2. `GE-S3-mark` (`GrassmannianYangyang.orientedMark`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:245-265`.
- **Check**: Complete `--review` print with zero elisions. Assumes a closed connected smooth surface `M` (`finrank ℝ B = 2`), `KupkaSmale g`, `a : MarkedOrbit g`, `g.HyperbolicReturn a.point a.period`, and a smooth compactly supported `b : ℝ → ℝ` with `normalIndex g a.point b < 0`. Concludes either `Orientable IB M` with the same `a`, `b`, and `g.HasTransverseHomoclinic a.point`, or `¬ Orientable IB M` with a lifted `c : MarkedOrbit (orientationCover g).2.2.1` projecting to `a.point` (`sphereProjection g c.point = a.point`), hyperbolic return, `normalIndex < 0` for the exact same `b`, and off-orbit `HasTransverseHomoclinic c.point`.
- **Consumer compatibility**: Feeds directly into `GE-S3-open` and `GE-P3.5`. Mathematically true and faithful to the source.

### 3. `GE-S3-open` (`GrassmannianYangyang.openMarked`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:267-304` (`variant: project`).
- **Check**: Complete `--review` print with zero elisions; unused `variable (g)` is omitted from the elaborated type. States `IsOpen` in the scoped `C^∞` topology (`TauCeti.MetricCInfty`) on `SmoothMetric B M` of the set of metrics admitting a smooth compactly supported test `b` and a hyperbolic periodic mark with `normalIndex < 0` and `HasTransverseHomoclinic` on `M` (when `Orientable IB M`) or on `(orientationCover h).2.2.1` (when `¬ Orientable IB M`).
- **Consumer compatibility**: Directly matches `GE-S3-mark`, follows immediately from `GE-S3-C2` plus continuity of `C^∞ → C^2`, and supplies the smooth-open neighborhood needed by `GE-P3.5`.

### 4. `GE-S3-hyper` (`GrassmannianYangyang.nearbyHyperbolic`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:229-243`.
- **Check**: Complete `--review` print with zero elisions. Assumes `GenericJets g`, `a : MarkedOrbit g`, smooth compactly supported `b` with `normalIndex g a.point b < 0`, and `U ∈ 𝓝 a.point`. Concludes `∃ c : MarkedOrbit g, c.point ∈ U ∧ g.HyperbolicReturn c.point c.period ∧ normalIndex g c.point b < 0`.
- **Notes**: Not requiring `a.period = minimalPeriod` is strictly cleaner and still provable from `GE-S3-disk` (any `MarkedOrbit g` can be replaced by its minimal-period orbit at the same `a.point`, keeping `U` and `normalIndex g a.point b < 0` unchanged; and `GenericJets g` already quantifies over all `MarkedOrbit g`). Feeds directly into `GE-S3-mark`.

### 5. `GE-S3-disk` (`GrassmannianYangyang.diskCycle`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:229-240`, `overleaf/sections/02-preliminaries.tex:299-305`.
- **Check**: Complete `--review` print with zero elisions. Assumes `GenericJets g`, a prime `MarkedOrbit g` `a` (`a.period = (geodesicFlow g).minimalPeriod a.point`), and `g.SymplecticDiskReturn a e F τ`. Concludes `∃ D ∈ 𝓝 (0 : ℂ)` such that for every `n > 0` and `x : ℂ` with `F^[n] x = x` and `∀ j < n, F^[j] x ∈ D`, setting `z := e.slice (Complex.equivRealProdCLM x)` and `T := ∑ j ∈ Finset.range n, τ (F^[j] x)`:
  1. `0 < T` and `geodesicFlow g T z = z`;
  2. `g.NondegenerateReturn z T`;
  3. `∀ w : ℂ, HasMultiplier g z T w ↔ Module.End.HasEigenvalue ((fderiv ℝ (F^[n]) x).toLinearMap.baseChange ℂ) w`;
  4. `2 < |LinearMap.trace ℝ ℂ (fderiv ℝ (F^[n]) x).toLinearMap| → g.HyperbolicReturn z T`.
- **Real trace criterion check**: Confirmed sound. `LinearMap.trace ℝ ℂ` is the real trace of the `ℝ`-linear endomorphism `ℂ →ₗ[ℝ] ℂ` (2-dimensional over `ℝ`). Since `SymplecticDiskReturn` implies `F` is area-preserving (`det = 1`) on `D`, `det((fderiv ℝ (F^[n]) x).toLinearMap) = 1`. For a `2 × 2` real matrix with `det = 1`, `|tr| > 2` is equivalent to having no unit-modulus complex eigenvalue (the eigenvalues are distinct real numbers with product `1` and `|λ| ≠ 1`), hence implies `g.HyperbolicReturn z T`. The criterion covers both `tr > 2` and `tr < -2`, and the full multiplier equivalence (3) is also exposed.

### 6. `GE-S3-sequences` (`GrassmannianYangyang.stableGraphs`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:276-298`, planar saddle restriction at `e2ae504`.
- **Check**: Complete `--review` print with zero elisions.
- **Planar saddle restriction check (`e2ae504`)**: Confirmed faithful and appropriate. For a 2D surface `M`, transverse Poincaré sections in `S_g M` are 2-dimensional (`Plane = ℝ × ℝ`) and area-preserving (`det = 1`), so every hyperbolic fixed point is a planar saddle (`DiagonalSaddle F`: `DF(0) = diag(a, b)` with `0 < |a| < 1 < |b|` in a fixed eigenbasis). Nearby maps `G n` fix `0` and converge uniformly in `C^1` on `U ∈ 𝓝 0` to `F` without requiring diagonal nearby derivatives. The norm on `ℝ × ℝ` is the product max norm (`‖(x, y)‖ = max |x| |y|`), matching Conventions. On `0 < r < R`, `a n, b : ℝ → ℝ` are `C^1` on `Ioo (-r) r`, converge uniformly in `C^1` on `Ioo (-r) r`, and characterize `trappedStable F R` and (eventually in `n`) `trappedStable (G n) R` on `‖p‖ < r`. (Requiring `∀ n, ContDiffOn ℝ 1 (a n) (Ioo (-r) r)` is harmlessly satisfiable by setting `a n := b` for finitely many initial `n` since the graph characterization is `∀ᶠ n in atTop`.) Applying the same theorem to flipped inverse germs yields the unstable graphs.

### 7. `GE-S3-C2` (`GrassmannianYangyang.persistence`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:267-304`.
- **Check**: Complete `--review` print with zero elisions. Takes fixed smooth compactly supported `b : ℝ → ℝ`, and handles both `Orientable IB M` and `¬ Orientable IB M` (via `(orientationCover g).2.2.1` and `(orientationCover h).2.2.1`). Given a hyperbolic `MarkedOrbit` `a` with `normalIndex < 0` and `HasTransverseHomoclinic` and any `V ∈ 𝓝 (a.point, a.period)`, concludes that for all `h` eventually in `@nhds G (chartCkTopology 2) g` (downstairs `C^2` topology), there exists a continued `MarkedOrbit` `c` with `HyperbolicReturn`, `normalIndex < 0` for the same `b`, `HasTransverseHomoclinic`, and `(radial ... c.point, c.period) ∈ V`. Directly implies `GE-S3-open`.

### 8. `GE-S3-select` (`GrassmannianYangyang.selectPrimeMark`) — **PASS**

- **Source**: `paper/sections/03-conjugate-points.tex:208-227`.
- **Check**: Complete `--review` print with zero elisions; unused `variable (g)` is omitted from the elaborated type. Given smooth-open `U ⊆ SmoothMetric B M` meeting `{h | ¬ NoConjugatePoints h}` (which also ensures `Nonempty M`), produces `h ∈ U` with `¬ NoConjugatePoints h`, `GenericJets h`, `h.TransverseIntersections`, a prime `MarkedOrbit h` `a` (`a.period = (geodesicFlow h).minimalPeriod a.point`), a smooth compactly supported test `b` with `normalIndex h a.point b < 0`, and `V ∈ 𝓝 a.point` such that `∀ᶠ k in @nhds G (chartCkTopology 2) h, ∀ z ∈ V, normalIndex k (radial h k z) b < 0`. Directly feeds `GE-S3-hyper` and `GE-S3-mark`.

---

## What Was Not Checked

- No proof terms, proof bodies, or axiom closures were checked (scope is `statement` only).
- No full Lake builds, parallel builds, or edits to `formalization/` were performed.
- No git commits were made in the shared checkout (integration and commits belong to the coordinator).

## Delivery / Routing Notes

- Incremental verdicts for all 8 nodes were delivered to intake `dispatch:ctx_6b3063b291d6` (`msg_151e2d5afc1a`, `msg_8a1fe5ccdee7`, `msg_2b1c7dbdae8d`, `msg_b33613e6f06f`, `msg_f090e987244c`, `msg_3a1ab5b4bb16`, `msg_a36fca783f03`, `msg_fce6357a3f0d`).
- Direct cross-Run `status` copy to `run:run_cef001381d97` during active Dispatch `ctx_139ee486ebd4` was refused by Orca with `error: dispatch_run_mismatch: Dispatch ctx_139ee486ebd4 belongs to Run run_539726ab26c3, not run_cef001381d97`; final delivery will retry after settling `worker_done`.
