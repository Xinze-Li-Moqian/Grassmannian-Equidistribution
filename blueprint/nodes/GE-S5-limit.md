---
id: GE-S5-limit
kind: step
status: accepted
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:195-200"
package: selection
statement_inputs: [GE-D4-L, GE-D4-push, GE-D4-mass, GE-D2-radial, GE-D4-current, GE-D1-metric, GE-D1-region, GE-D1-sphere, GE-D1-base, GE-D1-area, GE-D1-flow, GE-D1-reverse]
proof_inputs: [GE-S5-diagonal, GE-L2.1, GE-L4.1, GE-P4.3, GE-S6-empty, GE-S4-diskBoundary, GE-S4-domain, GE-S4-radon, GE-D1-admissible, GE-D1-liouville, GE-D4-chi, GE-D4-intersection]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.diagonalMeasureLimit
lean_module: GrassmannianYangyang.Frozen.Paper.DiagonalMeasureLimit
lean_fingerprint: n1:00000000022134dd
provider_target: GrassmannianYangyang.Provider.diagonalMeasureLimit
provider_module: GrassmannianYangyang.Provider.Paper.DiagonalMeasureLimit
layer: paper
---

# GE-S5-limit: Every cluster equals unnormalized Liouville

## Statement

Bounded finite mass on the compact reference bundle gives weak subsequential compactness. Each limit inherits invariances, base area and C_g, forcing L_g by angular rigidity. Hence the full sequence converges.

Under the two simultaneous limits of the diagonal step, ν_m ⇀ L_g on the radially identified bundle.

## Conventions

Fix one reference metric r = g_* of paper/sections/02-preliminaries.tex:4 throughout. Push ν_m to S_rM by (x,v)↦(x,v/|v|_r), with no time change or Jacobian factor in this pushforward. Read the limit L_g on S_rM by the same rule. For current continuity use the actual h_m-laws before transport and test invariance by conjugating the flows on S_rM. Only after identifying the finite limit divide by the masses tending to A_g>0 to obtain the symmetrized probabilities (paper/sections/02-preliminaries.tex:4–24 and paper/sections/05-selection.tex:185–202).

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D4-L](GE-D4-L.md), [GE-D4-push](GE-D4-push.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. Let $\mu_n := (\nu_n)_*(\operatorname{radial}(h_n, r)) \in \mathrm{FiniteMeasure}(S_r M)$. Because $(\nu_n)_*(\pi_{h_n}) \to \operatorname{area}(g)$ in $\mathrm{FiniteMeasure}(M)$, the total masses $\mu_n(S_r M) = \nu_n(S_{h_n} M) \to A_g$ are uniformly bounded, so $\{\mu_n\}$ lies in a compact metrizable set of finite measures on the compact sphere $S_r M$. For any convergent subsequence $\mu_{n_j} \to \mu_*$, let $\nu_* := (\mu_*)_*(\operatorname{radial}(r, g)) \in \mathrm{FiniteMeasure}(S_g M)$. By [GE-L2.1](GE-L2.1.md), $\nu_*$ is flow-invariant, reversal-symmetric, and projects to $\operatorname{area}(g)$. Recover $\chi(M) < 0$ from $g \in \mathcal{O}$ via [GE-S6-empty](GE-S6-empty.md), recover the deck/boundary/endpoint actions for the given disk coordinate $e$ via [GE-S4-diskBoundary](GE-S4-diskBoundary.md), and pick a fundamental domain $D$ via [GE-S4-domain](GE-S4-domain.md). By [GE-S4-radon](GE-S4-radon.md), both the endpoint current $\beta$ of $\nu_*$ and the Liouville endpoint current $C$ exist and are Radon measures (`Measure.Regular`). By [GE-L4.1](GE-L4.1.md), $\alpha_{n_j} \to \beta$ and $\alpha_{n_j} \to C$ in the vague topology induced by compactly supported continuous functions `E →C_c ℝ`, so every compactly supported test has equal integral against $\beta$ and $C$ (by `tendsto_nhds_unique` in $\mathbb{R}$), forcing $\beta = C$ by `MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported`. Angular rigidity [GE-P4.3](GE-P4.3.md) then forces $\nu_* = \operatorname{unnormalizedLiouville}(g)$, hence $\mu_* = (\operatorname{unnormalizedLiouville}(g))_*(\operatorname{radial}(g, r))$. Since every cluster point of $\{\mu_n\}$ in the compact Hausdorff ball coincides with this single measure, the full sequence converges. Source argument: `paper/sections/05-selection.tex:195-200`.

### Step 1: Uniform mass bound and precompactness on the compact reference sphere $S_r M$

Define $\mu_n := (\nu_n)_*(\operatorname{radial}(h_n, r)) \in \mathrm{FiniteMeasure}(S_r M)$. The masses $\mu_n.\mathrm{mass}$ converge to $(\operatorname{area}\, g).\mathrm{mass}$ and are therefore bounded above by some $M_0 : \mathbb{R}_{\ge 0}$, so every subsequence of $\mu_n$ lies in the compact set $K_{M_0} := \{\mu \in \mathrm{FiniteMeasure}(S_r M) \mid \mu.\mathrm{mass} \le M_0\}$.

Justification: Radial transport and base projection preserve total mass, so $\mu_n.\mathrm{mass} = (\nu_n).\mathrm{mass} = ((\nu_n).\mathrm{map}\,(\mathrm{baseProjection}\,(h_n))).\mathrm{mass}$. Since $((\nu_n).\mathrm{map}\,(\mathrm{baseProjection}\,(h_n))) \to \operatorname{area}(g)$ in $\mathrm{FiniteMeasure}(M)$ and `FiniteMeasure.mass` is continuous, $\mu_n.\mathrm{mass} \to (\operatorname{area}\, g).\mathrm{mass}$. A convergent sequence in $\mathbb{R}_{\ge 0}$ is bounded above by some $M_0$. Because $M$ is compact, T2, and second countable, the unit sphere bundle $S_r M$ is compact, T2, and second countable (hence Polish/metrizable), so $K_{M_0} = \{\mu \in \mathrm{FiniteMeasure}(S_r M) \mid \mu.\mathrm{mass} \le M_0\}$ is compact and sequentially compact (by tightness/Prokhorov on compact spaces, `isCompact_iff_isSeqCompact`).

### Step 2: Every weak cluster point pulls back to a flow- and reversal-invariant measure on $S_g M$ projecting to $\operatorname{area}(g)$

Let $\mu_* \in \mathrm{FiniteMeasure}(S_r M)$ be the limit of any convergent subsequence $\mu_{n_j} \to \mu_*$, and set $\nu_* := \mu_*.\mathrm{map}\,(\operatorname{radial}\, r\, g) \in \mathrm{FiniteMeasure}(S_g M)$. Then:
1. $(\nu_{n_j}).\mathrm{map}\,(\operatorname{radial}\,(h_{n_j})\, g) \to \nu_*$ in $\mathrm{FiniteMeasure}(S_g M)$;
2. $\nu_*.\mathrm{map}\,(\mathrm{baseProjection}\, g) = \operatorname{area}(g)$;
3. $\nu_*.\mathrm{map}\,(\mathrm{reversal}\, g) = \nu_*$ and $\nu_*.\mathrm{map}\,(\mathrm{geodesicFlow}\, g\, t) = \nu_*$ for all $t \in \mathbb{R}$.

Justification: From the hypothesis `(endpointCurrent (h n) p hp).2.2 (ν n) (α n)` and the definition of `endpointCurrent`, each $\nu_n$ is `reversal (h n)`-invariant and `geodesicFlow (h n)`-invariant. Because $\operatorname{radial}(h_n, r)$ intertwines `reversal (h n)` with `reversal r`, `geodesicFlow (h n)` with the conjugated flow `(radial (h n) r).conjFlow (geodesicFlow (h n))`, and `baseProjection (h n)` with `baseProjection r`, each $\mu_n$ satisfies the hypotheses of [GE-L2.1](GE-L2.1.md) (`lemma21WeakLimitsClosedGraph r`, part 1) along $a_j := h_{n_j} \to g$. Applying [GE-L2.1](GE-L2.1.md) to $\mu_{n_j} \to \mu_*$ yields:
- $\mu_{n_j}.\mathrm{map}\,(\mathrm{baseProjection}\, r) \to \mu_*.\mathrm{map}\,(\mathrm{baseProjection}\, r)$; since $\mu_{n_j}.\mathrm{map}\,(\mathrm{baseProjection}\, r) = (\nu_{n_j}).\mathrm{map}\,(\mathrm{baseProjection}\,(h_{n_j})) \to \operatorname{area}(g)$ and $\mathrm{FiniteMeasure}(M)$ is T2, $\mu_*.\mathrm{map}\,(\mathrm{baseProjection}\, r) = \operatorname{area}(g)$;
- $\mu_*$ is invariant under `reversal r` and `(radial g r).conjFlow (geodesicFlow g) t` for every $t \in \mathbb{R}$.

Pushing forward by the continuous homeomorphism $\operatorname{radial}(r, g)$ (using the cocycle $\operatorname{radial}(r, g) \circ \operatorname{radial}(h_{n_j}, r) = \operatorname{radial}(h_{n_j}, g)$, $\operatorname{baseProjection}\, g \circ \operatorname{radial}(r, g) = \operatorname{baseProjection}\, r$, and equivariance with `reversal` and `geodesicFlow`) gives claims (1), (2), and (3).

### Step 3: Recover deck/boundary data for $e$, identify $\mathcal{C}_g(\nu_*) = C$ via [GE-S4-radon](GE-S4-radon.md) and [GE-L4.1](GE-L4.1.md), and apply [GE-P4.3](GE-P4.3.md)

For every subsequential limit $\mu_*$ and its pullback $\nu_* := \mu_*.\mathrm{map}\,(\operatorname{radial}\, r\, g)$, we have `(endpointCurrent g p hp).2.2 ν_* C`, hence $\nu_* = \operatorname{unnormalizedLiouville}(g)$ and $\mu_* = (\operatorname{unnormalizedLiouville}(g)).\mathrm{map}\,(\operatorname{radial}\, g\, r)$.

Justification:
1. **Recover $\chi(M) < 0$, boundary deck data, and fundamental domain $D$ for the given `e`.**
   - Because `hg : g ∈ interior {k | NoConjugatePoints k}` shows that the interior is nonempty, the contrapositive of [GE-S6-empty](GE-S6-empty.md) (`GrassmannianYangyang.emptyInteriorOfNonnegativeEuler`) gives `hχ : surfaceEuler B M < 0`.
   - Every deck transformation $\delta \in \pi_1(M, o)$ acts on `UniversalCover o` by an isometry of the pulled-back universal-cover metric `hAux.universalCover o`, preserving `Manifold.riemannianEDist 𝓘(ℝ, B)`. By the distance hypothesis `hdist` on the given homeomorphism `e : UniversalCover o ≃ₜ disk`, the conjugated permutation `F δ := e.toEquiv.trans ((MulAction.toPerm δ).trans e.toEquiv.symm)` (i.e. $z \mapsto e(\delta \cdot e^{-1}(z))$) gives a group homomorphism $\pi_1(M, o) \to^* \mathrm{Equiv.Perm}\,\mathrm{disk}$ preserving the Poincaré disk distance `d`. Applying [GE-S4-diskBoundary](GE-S4-diskBoundary.md) (`GrassmannianYangyang.poincareDiskBoundary`, second clause) produces `deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk)` and `boundary : FundamentalGroup M o →* (circle ≃ₜ circle)` satisfying the exact deck-extension and boundary-restriction identities for `e`.
   - Induce `action₀ : FundamentalGroup M o →* (E ≃ₜ E)` from `boundary` via the unordered pair map $(u + w, u w) \mapsto (\mathrm{boundary}\,\delta\, u + \mathrm{boundary}\,\delta\, w,\, \mathrm{boundary}\,\delta\, u \cdot \mathrm{boundary}\,\delta\, w)$ (well-defined because $\{u, w\}$ are the unique roots of $X^2 - s X + p = 0$, and continuous by sequential compactness of `circle × circle`, identical to `inducedEndpointAction` in `Provider/Paper/Proposition53.lean`).
   - Applying [GE-S4-domain](GE-S4-domain.md) (`GrassmannianYangyang.intersectionFundamentalDomain hAux o e hdist deck boundary action₀ ...`) provides a Borel fundamental domain `D` for `action₀`.
2. **Existence and Radon regularity of $\beta$ and $C$ via [GE-S4-radon](GE-S4-radon.md).** Since $g \in \mathcal{O}$ satisfies `NoConjugatePoints g` (`interior_subset hg`) and $\nu_*$ is reversal- and flow-invariant (Step 2), applying the second clause of [GE-S4-radon](GE-S4-radon.md) (`GrassmannianYangyang.endpointCurrentRadon g hAux (interior_subset hg) o e p hp hpe hdist deck boundary action₀ ...`) to $\nu_*$ produces a measure $\beta : \mathrm{Measure}\, E$ with `(endpointCurrent g p hp).2.2 ν_* β` and $\beta \in (\mathrm{geodesicCurrents}\,\mathrm{action}_0).1$ — in particular `β.Regular`. Likewise, unpacking `hC : liouvilleCurrent g p hp C` (`(endpointCurrent g p hp).2.2 (unnormalizedLiouville g) C`) immediately supplies reversal- and flow-invariance of `unnormalizedLiouville g`, so applying the same second clause of [GE-S4-radon](GE-S4-radon.md) to `unnormalizedLiouville g` and `C` yields `C ∈ (geodesicCurrents action₀).1` — in particular `C.Regular`.
3. **Uniqueness $\beta = C$ via [GE-L4.1](GE-L4.1.md) and Radon measure determination.** Applying [GE-L4.1](GE-L4.1.md) (`GrassmannianYangyang.endpointCurrentContinuity`) along $h_{n_j} \to g$ and $\nu_{n_j}$ (whose radial transports to $S_g M$ converge to $\nu_*$ by Step 2(1)) yields `Tendsto (α ∘ n) atTop (𝓝 β)` in `(geodesicCurrents action).2`. By hypothesis, `Tendsto (α ∘ n) atTop (𝓝 C)` in the same topology `(geodesicCurrents action).2`. By the frozen definition of `geodesicCurrents` (`Frozen/Paper/GeodesicCurrent.lean:28`), `(geodesicCurrents action).2 = TopologicalSpace.induced (fun μ (f : E →C_c ℝ) ↦ ∫ x, f x ∂μ) inferInstance` is independent of `action`. Therefore, for every compactly supported continuous function $f : E \to_{C_c} \mathbb{R}$, the real sequence $j \mapsto \int_E f\, d(\alpha_{n_j})$ converges in the Hausdorff space $\mathbb{R}$ to both $\int_E f\, d\beta$ and $\int_E f\, dC$, so `tendsto_nhds_unique` gives $\int_E f\, d\beta = \int_E f\, dC$ for all $f : E \to_{C_c} \mathbb{R}$. Because $E$ is a locally compact, second-countable Hausdorff space (an open subset of the compact quotient of $S^1 \times S^1$, embedded as a locally closed subset of $\mathbb{C} \times \mathbb{C}$) and both $\beta$ and $C$ are Radon (`β.Regular`, `C.Regular`), `MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported` forces $\beta = C$.
4. **Angular rigidity via [GE-P4.3](GE-P4.3.md).** Now `β = C` gives `(endpointCurrent g p hp).2.2 ν_* C` with `⟨C, hC_mem⟩ : (geodesicCurrents action₀).1` and `liouvilleCurrent g p hp C`. Applying the equality/rigidity clause of [GE-P4.3](GE-P4.3.md) (`GrassmannianYangyang.angularRigidity g hAux hχ (interior_subset hg) o e p hp hpe hdist deck boundary action₀ ... D ν_* ... ⟨C, hC_mem⟩ ...`) forces $\nu_* = \operatorname{unnormalizedLiouville}(g)$. Pushing forward by $\operatorname{radial}(g, r)$ (inverse to $\operatorname{radial}(r, g)$) yields $\mu_* = (\operatorname{unnormalizedLiouville}(g)).\mathrm{map}\,(\operatorname{radial}\, g\, r)$.

### Step 4: Convergence of the full sequence $\mu_n$

In $\mathrm{FiniteMeasure}(S_r M)$,
$$
 \operatorname{Tendsto}\bigl(\lambda n \mapsto (\nu_n).\mathrm{map}\,(\operatorname{radial}\,(h_n)\, r)\bigr)\;\mathrm{atTop}\;\bigl(\mathcal{N}\,((\operatorname{unnormalizedLiouville}\, g).\mathrm{map}\,(\operatorname{radial}\, g\, r))\bigr).
$$

Justification: The sequence $\mu_n$ takes values in the compact sequentially compact Hausdorff space $K_{M_0}$ (Step 1), and by Steps 2–3 every convergent subsequence of $\mu_n$ has the same limit $\mu_0 := (\operatorname{unnormalizedLiouville}\, g).\mathrm{map}\,(\operatorname{radial}\, g\, r)$. Suppose for contradiction that $\mu_n$ does not converge to $\mu_0$; then there exist an open neighborhood $W$ of $\mu_0$ and a strictly increasing sequence $n_j$ with $\mu_{n_j} \notin W$ for all $j$. By sequential compactness of $K_{M_0}$, a further subsequence converges to some $\mu_* \in K_{M_0} \setminus W$, contradicting $\mu_* = \mu_0 \in W$. Hence $\mu_n \to \mu_0$.

## Lean correspondence

Frozen target `GrassmannianYangyang.diagonalMeasureLimit` in `GrassmannianYangyang.Frozen.Paper.DiagonalMeasureLimit`, proved sorry-free by `GrassmannianYangyang.Provider.diagonalMeasureLimit` in `GrassmannianYangyang.Provider.Paper.DiagonalMeasureLimit` (conditional on the frozen upstream theorem inputs `GE-L2.1`, `GE-L4.1`, `GE-P4.3`, `GE-S6-empty`, `GE-S4-diskBoundary`, `GE-S4-domain`, and `GE-S4-radon`). Uses `IsQuotientCoveringMap.deckIsometry` (`TauCeti.Geometry.Manifold.Riemannian.Covering.Deck`) with `poincareDiskBoundary` to recover the deck/boundary actions for the given `e`, and `ProbabilityMeasure` compactness (`Prokhorov`) + Lévy–Prokhorov metrizability (`LevyProkhorovMetric`) with `FiniteMeasure.normalize` for sequential compactness of the bounded-mass sequence on `UnitSphere r`.

## Open issues

- [filled] Step 3 supplies the reduction recovering $\chi(M) < 0$ (via `GE-S6-empty`), `deck`/`boundary`/`action₀` for the given disk homeomorphism `e` (via `GE-S4-diskBoundary`), and a fundamental domain `D` (via `GE-S4-domain`) so that `GE-S4-radon` and `GE-P4.3` apply inside the generic-`Γ` frozen signature of `diagonalMeasureLimit`.
- [filled] Step 3 proves $\beta = C$ without asserting `T2Space (Measure E)` on `(geodesicCurrents action).2`: both $\beta$ and $C$ are shown Radon via `GE-S4-radon`, compactly supported integrals agree by `tendsto_nhds_unique` in $\mathbb{R}$, and `MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported` concludes $\beta = C$.
- [note] `GE-S4-diskBoundary` (shared across packages) needs its frozen statement review recorded before `GE-S5-limit` is sketched; `GE-P4.3` is currently under statement review (`angular-statement-v4`).



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v3.md
- 2026-12-13 | reviewer: ctx_7bce2a557c92 | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v5.md
- 2026-12-14 | reviewer: ctx_74049d18838d | scope: acceptance | verdict: pass | campaign/reviews/lead1-limit-acceptance-v1.md
