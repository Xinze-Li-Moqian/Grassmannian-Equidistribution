# Statement Review: currents (`GE-L4.1`, `GE-L4.2`, `GE-S4-orbit`) — v1

## Reviewer & Provenance

- **Role / Stage:** independent reviewer, `statement` (before freeze)
- **Package:** `currents`
- **Agent / Model / Effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Task ID:** `task_e3f18121b23f`
- **Dispatch ID:** `ctx_214295c735f2`
- **Orca Session ID:** `orca_session_id:ff72997c-1d45-4a22-a4e7-0b8551fc365d`
- **Terminal Handle:** `structworker_21168a9c-ad18-48f4-8bcc-1a8107a62717`
- **Lead Provenance:** `run:run_9f77944b8d22` (`task_746f5efa196d` / `ctx_ba9c3ab674ba`)
- **Independence:** authored nothing in the `currents` package; fresh review session.
- **Review Date:** `2026-12-13`

## Summary of Verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-L4.1` | `GrassmannianYangyang.endpointCurrentContinuity` | **PASS** |
| `GE-L4.2` | `GrassmannianYangyang.currentLengthBound` | **PASS** |
| `GE-S4-orbit` | `GrassmannianYangyang.orbitalCurrent` | **PASS** |

## Reviewed Candidate Commit & Receipts

- **Candidate commit:** `7e6aa0642e5bc1bbde3b89411ea0859352b06856`
- **Committed file hashes** (computed by `campaign_ops.py receipt-hashes --commit 7e6aa0642e5bc1bbde3b89411ea0859352b06856 blueprint/nodes/GE-L4.1.md blueprint/nodes/GE-L4.2.md blueprint/nodes/GE-S4-orbit.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentContinuity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentLengthBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitalCurrent.lean`):
  - `sha256 967a14f29e9abc626046f1e74cf2298a7f976bef084083e71ecd474e9166d9a5` — `blueprint/nodes/GE-L4.1.md`
  - `sha256 4dc9cd4e149cba9d369bb42f46865e43ebad3cbfcffa932e72d461566f9decfd` — `blueprint/nodes/GE-L4.2.md`
  - `sha256 05e2efe56228dff3fbd12a6e5a4fe3e2d968ed8676ba56decfcbf823332354a3` — `blueprint/nodes/GE-S4-orbit.md`
  - `sha256 c218000f46df30d3a5e1cb4748e658f45f4cb3bc9f73ac2f678d6b10980b46ee` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentContinuity.lean`
  - `sha256 214aaff89b69c03f80ecaa928f6eb8c31729631fbf1e0c9642f0bc29a65cdf2f` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentLengthBound.lean`
  - `sha256 14a93ef3153787727e33d0ea0bde414a7f4e132ff2df18204d686b1f206bd0c2` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitalCurrent.lean`
- **Saved print validation** (executed via `check_blueprint.py --check-print` without building):
  - `OK formalization_Yangyang/.lake/logs/currents-GE-L4.1-review.log: 6780 bytes uncompressed, sha256 4efc9fb0954c00e04d20cab73c7d056151f3f1bf3e52e9c65e35cb166d82fc72; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors`
  - `OK formalization_Yangyang/.lake/logs/currents-GE-L4.2-review.log: 14323 bytes uncompressed, sha256 caebd44c5071963742c49c33d3a003237820637b10e346285eff0906b2e37562; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors`
  - `OK formalization_Yangyang/.lake/logs/currents-GE-S4-orbit-review.log: 6032 bytes uncompressed, sha256 f079daa3b87c39f794b3a12aab5ee3e6f9a5b7eb015731334b175990997eb11d; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors`

---

## Finding-by-Finding Comparison

### 1. `GE-L4.1` — `GrassmannianYangyang.endpointCurrentContinuity` (PASS)

- **Source:** Lemma 4.1 (`lem:current-continuity`), `paper/sections/04-currents.tex:162-170` (proof `172-205`), `overleaf/sections/04-currents.tex:44-52`.
- **Surface & metric hypotheses:** Closed, connected, smooth, nonempty real 2-manifold (`CompactSpace`, `T2Space`, `SecondCountableTopology`, `BorelSpace`, `ConnectedSpace`, `Nonempty`, `finrank ℝ B = 2`). Metrics `g`, `gSeq j` lie in `NoConjugatePoints` ($\mathcal{N}$) with `Filter.Tendsto gSeq Filter.atTop (nhds g)` in the smooth metric topology (`GrassmannianEquidistribution.SmoothMetric`). Matches the paper.
- **Single auxiliary disk model:** One auxiliary metric `h : SmoothMetric B M`, basepoint `o : M`, homeomorphism `e : UniversalCover o ≃ₜ disk`, covering map `p : C(disk, M)` with `hp : IsCoveringMap p`, projection compatibility `p (e x) = UniversalCover.proj x`, and Poincaré disk distance equality on `h.universalCover o`. This forces `h` to be hyperbolic (curvature $-1$, hence $\chi(M) < 0$) and fixes a single disk and boundary-pair space `E` across all `gSeq j` and `g`.
- **Vague topology & `action`:** The `letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2` supplies the vague topology (`TopologicalSpace.induced (fun μ (f : E →C_c ℝ) ↦ ∫ x, f x ∂μ) inferInstance`), which does not depend on `action`. Quantifying over an arbitrary `{Γ} [Group Γ]` and `action : Γ →* (E ≃ₜ E)` is harmless and matches consumers using `(geodesicCurrents action).2`.
- **Measures & radial identification:** Finite measures `μ j : FiniteMeasure (UnitSphere (gSeq j))` and `ν : FiniteMeasure (UnitSphere g)`, with reversal and geodesic-flow invariance of each `μ j`, and weak convergence `(μ j).map (radial (gSeq j) g) → ν`. Because `radial` is a homeomorphism, weak convergence after radial identification to `UnitSphere g` is equivalent to weak convergence after radial identification to any fixed reference sphere `UnitSphere r`.
- **Limit invariance conclusion:** Concludes `ν.map (reversal g) = ν ∧ (∀ t : ℝ, ν.map (geodesicFlow g t) = ν)`. This matches the paper's proof (`paper/sections/04-currents.tex:173`: "The limit is invariant by \eqref{eq:invariance-limit} and reversal symmetry passes to the limit") and ensures `ν` satisfies the invariance preconditions of `endpointCurrent g p hp` without requiring the caller to assume them separately.
- **Graph formulation:** Because `endpointCurrent` (`GE-D4-push`) and `liouvilleCurrent` (`GE-D4-L`) are frozen as graph predicates (`Measure E → Prop`), the two convergence clauses quantify over any representatives `α j`, `β` of `(endpointCurrent (gSeq j) p hp).2.2 (μ j)` and `(endpointCurrent g p hp).2.2 ν`, and any representatives `C j`, `K` of `liouvilleCurrent (gSeq j) p hp` and `liouvilleCurrent g p hp`, concluding `Tendsto α atTop (nhds β)` and `Tendsto C atTop (nhds K)` in the vague topology. This faithfully represents $\mathcal{C}_{g_j}(\nu_j) \to \mathcal{C}_g(\nu)$ and $C_{g_j} \to C_g$ under the frozen graph API and directly serves `GE-S5-limit`.
- **Partial-operation checks (division by zero, `Real.sqrt`):** In the Poincaré distance formula, `z = (e x).val` and `w = (e y).val` lie in `Metric.ball 0 1`, so `1 - ‖z‖ ^ 2 > 0` and `1 - ‖w‖ ^ 2 > 0`; neither division by zero nor square root of a negative number occurs.
- **Verdict:** **PASS**.

### 2. `GE-L4.2` — `GrassmannianYangyang.currentLengthBound` (PASS)

- **Source:** Lemma 4.2 (`lem:length-bound`), `paper/sections/04-currents.tex:207-216` (proof `218-241`), `overleaf/sections/04-currents.tex:55-64`.
- **Surface & metric hypotheses:** Closed, connected, smooth real 2-manifold (`ConnectedSpace` supplies `Nonempty`). Source metric `g` and target metric `h` both satisfy `NoConjugatePoints`. Auxiliary metric `k` provides the Poincaré disk model.
- **Single auxiliary disk & induced actions:** Uses one auxiliary disk `e`, `p`, `hp` for `k.universalCover o`, together with `deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk)`, `boundary : FundamentalGroup M o →* (circle ≃ₜ circle)`, and `action : FundamentalGroup M o →* (E ≃ₜ E)` satisfying the exact extension and endpoint-pair compatibility equations used in frozen `GE-S4-crofton` (`GrassmannianYangyang.crofton`). Both `C` (`liouvilleCurrent g p hp C.val`) and `K` (`liouvilleCurrent h p hp K.val`) live in `(geodesicCurrents action).1` for the same disk, action, and Borel fundamental domain `D`.
- **First inequality & normalization (`eq:length-bound`):**
  - LHS: `currentLength h p hp action D C K hK`, which unfolds via `GE-D4-length` to `(Real.pi / 2) * ((currentIntersection action).2 D C K).toReal`, representing $\ell_h(C_g) = \frac{\pi}{2} i(C_g, C_h)$.
  - RHS: `∫ z : UnitSphere g, Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd) ∂(unnormalizedLiouville g : Measure (UnitSphere g))`, representing $\int_{S_g M} |v|_h \, dL_g(v)$.
  - Normalization check: `unnormalizedLiouville g` has mass `(area g).mass = A_g` (`GE-D4-mass`), and `currentLength` includes the $\pi/2$ factor matching `i(C_g, C_h) ≤ (2/π) ∫ |v|_h dL_g` (`paper/sections/04-currents.tex:237`). When `h = g`, both sides equal $A_g$.
- **Second inequality & conformal normalization (`eq:conformal-bound`):**
  - Quantifies over smooth `f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯` with `h = g.conformal f`.
  - Checked `GrassmannianEquidistribution.SmoothMetric.conformal` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:30`): `g.conformal f` rescales the inner product by `Real.exp (2 * f x)`, i.e. $h = e^{2f} g$, so $|v|_h = e^{f(x)}$ on $S_g M$.
  - RHS is `∫ x, Real.exp (f x) ∂(area g : Measure M)`, representing $\int_M e^f \, dA_g$. When $f = 0$, both sides equal $A_g$. Directly serves `GE-S5-penalty`.
- **Partial-operation checks (division by zero, `Real.sqrt`):** The Poincaré distance denominator is strictly positive on `Metric.ball 0 1`, and `h.inner x v v ≥ 0` by positive-definiteness of the Riemannian metric `h`.
- **Verdict:** **PASS**.

### 3. `GE-S4-orbit` — `GrassmannianYangyang.orbitalCurrent` (PASS)

- **Source:** Orbital current identification, `paper/sections/04-currents.tex:125-128`.
- **Surface & metric hypotheses:** Closed, connected, smooth real 2-manifold, `g` with `NoConjugatePoints g`, auxiliary hyperbolic metric `h` with single Poincaré disk model `e`, `p`, `hp`, `deck`, and `boundary` compatible with `e` and `deck`.
- **Graph formulation:** For `γ : MarkedOrbit g` and `α : Measure E`, assumes `(closedCurveCurrent g o boundary).2 γ α` (the class current $c$ of the marked orbit, counting distinct translates of the primitive axis with traversal multiplicity $m \ge 1$) and concludes `(endpointCurrent g p hp).2.2 (Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure) α`. Both graphs use the same auxiliary disk (`p`, `hp` tied to `boundary` via `e` and `deck`).
- **Normalization check:** `symmetrizedOrbit (reversal g) γ` is the equal mixture $\eta_\gamma = \frac{1}{2}(\eta_\gamma^+ + \eta_\gamma^-)$ of total mass $1$ (`GE-D1-sym`). Scaling by `Real.toNNReal γ.period` (exact since `γ.period > 0` for `Flow.PeriodicTrajectory`) gives total mass $T = \gamma.\text{period} = m T_0$, where $T_0$ is the primitive period and $m$ is the traversal multiplicity. Each orientation carries arclength density $m/2$ on every lifted axis; since no nonidentity deck transformation reverses a hyperbolic axis (including for one-sided curves on nonorientable surfaces), the two oriented lifts are distinct and push forward under the unordered endpoint map `ends` to mass $m/2 + m/2 = m$ on each distinct translate in the $\Gamma$-orbit, matching `closedCurveCurrent` (`GE-D4-curve`). Directly serves `GE-S4-crofton` and `GE-S5-diagonal`.
- **Partial-operation checks (division by zero, `Real.sqrt`):** Same Poincaré distance formula on `Metric.ball 0 1`; strictly positive radicand and denominator.
- **Verdict:** **PASS**.

---

## What Was Not Checked

- No `lake build`, compiler run, or proof/axiom audit was executed; per the brief, this review reused the three saved prints validated with `check_blueprint.py --check-print` (0 elisions, 0 printer failures/fallbacks, 0 Lean errors).
- Proofs of `GE-L4.1`, `GE-L4.2`, and `GE-S4-orbit` (currently `by sorry` at `statement-specified`) were not checked or attempted.
- External stubs (`GE-S6-GB`, `GE-X-liouville`, `GE-X-morseTracking`) and upstream frozen input definitions were inspected for statement correspondence only, not re-audited.
