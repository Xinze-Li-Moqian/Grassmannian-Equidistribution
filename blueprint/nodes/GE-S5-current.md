---
id: GE-S5-current
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:127-141"
package: selection
statement_inputs: [GE-D4-L, GE-D4-length, GE-D4-curve, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S4-density, GE-S4-pair, GE-S4-crofton, GE-S4-Bonahon, GE-S4-domain, GE-S5-exist, GE-S4-orbit, GE-S4-radon]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.fixedCurveCurrentSequence
lean_module: GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence
lean_fingerprint: n1:00000000a721c9cf
---

# GE-S5-current: Fixed single-curve approximation and length limit

## Statement

Choose positive weights wₙ and classes cₙ independently of h with wₙcₙ→C_g. Then Fₙ(h)=wₙℓ_h(cₙ)→ℓ_h(C_g) at every h in N.

For each g there exists one sequence w_n c_n→C_g such that F_n(h)→ℓ_h(C_g) for every h∈N.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D4-L](GE-D4-L.md), [GE-D4-length](GE-D4-length.md), [GE-D4-curve](GE-D4-curve.md).

## Proof

Outline. Fix the auxiliary hyperbolic disk model, boundary deck action, fundamental domain $D$, and Liouville current $C_g$. Split on whether the orientation double cover `TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M` is connected (nonorientable $M$) or disconnected (orientable $M$). In the nonorientable case, apply frozen [GE-S4-density](GE-S4-density.md) (`orientationCoverCurveDensity`) and frozen [GE-S4-pair](GE-S4-pair.md) (`orientationCoverIntersection`, with an upstairs fundamental domain from $D$ or [GE-S4-domain](GE-S4-domain.md)) directly to obtain $(w, \delta, c)$ and continuity/finiteness of the intersection pairing; in the orientable case, apply [GE-S4-Bonahon](GE-S4-Bonahon.md) (Propositions 4.4 and 4.5, transferred from transverse measures on $P(M)$ to `geodesicCurrents action` on $E$) directly. For any metric $h$ with no conjugate points and any Liouville current $C_h$, positive homogeneity of `currentIntersection` (`Measure.prod_smul_left`) identifies $w_n \cdot \operatorname{currentLength}(h, c_n, C_h)$ with $\operatorname{currentLength}(h, w_n c_n, C_h)$, and continuity of the finite intersection pairing passes $w_n c_n \to C_g$ to $w_n \ell_h(c_n) \to \ell_h(C_g)$. Source argument: `paper/sections/05-selection.tex:127-141`.

### Step 1: Choose one fixed positive-weighted single-curve approximation sequence $w_n c_n \to C_g$ (both orientable and nonorientable cases)

There exist $w : \mathbb{N} \to \mathbb{R}$, $\delta : \mathbb{N} \to \pi_1(M, o)$, and $c : \mathbb{N} \to (\mathrm{geodesicCurrents}\,\mathrm{action}).1$ such that $w_n > 0$, $\delta_n \neq 1$, `(closedCurveCurrent g o boundary).1 (δ n) (c n).val` for every $n \in \mathbb{N}$, and $\mathrm{ENNReal.ofReal}(w_n) \cdot (c_n).\mathrm{val} \to C_g.\mathrm{val}$ in the vague topology `(geodesicCurrents action).2`.

Justification: Split by `by_cases hConn : ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)`:
- **Nonorientable case (`ConnectedSpace (OrientationCover 𝓘(ℝ, B) M)`):** Because $M$ is second countable and `(orientationCover hAux).1` is a 2-sheeted covering map, `OrientationCover 𝓘(ℝ, B) M` is second countable (`SecondCountableTopology`). Choose $x$ in the fiber of $o$ under `projection := (orientationCover hAux).1`, set $j := \mathrm{FundamentalGroup.map}\,\mathrm{projection}\, x$, and pick a loop class $b \in \pi_1(M, o) \setminus \mathrm{range}\, j$ obtained by projecting a path in the connected 2-sheeted cover between the two distinct points over $o$; since the fiber has size $2$, every $a \in \pi_1(M, o)$ satisfies $a \in \mathrm{range}\, j \vee \exists \gamma,\, a = b \cdot j(\gamma)$. Apply frozen [GE-S4-density](GE-S4-density.md) (`GrassmannianYangyang.orientationCoverCurveDensity hAux x e hdist deck boundary action hdeckE hdeckB hact b ... Cg`) to obtain $w_{\mathrm{up}} : \mathbb{N} \to \mathbb{R}$ ($w_{\mathrm{up}, n} > 0$), $\gamma : \mathbb{N} \to \pi_1(\widehat{M}, x)$, and $\mathrm{up}, \mathrm{down} : \mathbb{N} \to \mathrm{Measure}\, E$ with `(closedCurveCurrent hAux o boundary).1 (j (γ n)) (down n)` and `ENNReal.ofReal (w_up n / 2) • down n → Cg.val`. Because the first component of `closedCurveCurrent` does not depend on the metric, `(closedCurveCurrent g o boundary).1 (j (γ n)) (down n)` holds. Unfolding `closedCurveCurrent` (`Frozen/Paper/ClosedCurveCurrent.lean:45`), `down n` has the form `(m : ℝ≥0∞) • Measure.count.restrict (range translate)` for a primitive $b_0 \neq 1$ and $m > 0$ with $b_0^m = j(\gamma_n)$ or $b_0^m = (j(\gamma_n))^{-1}$:
  - $j(\gamma_n) \neq 1$, because any deck transformation of finite order acting by Poincaré-disk isometries (`hdist`) would fix the circumcenter of a finite orbit in `disk`, whereas nonidentity deck transformations act freely on `UniversalCover o`;
  - `down n ∈ (geodesicCurrents action).1`, because `action a` permutes `range translate` (hence preserves `down n`) and proper discontinuity of the deck action makes `range translate` discrete in $E$ (hence `down n` is finite on compacts and Radon on second-countable locally compact $E$).
  Setting $w_n := w_{\mathrm{up}, n} / 2 > 0$, $\delta_n := j(\gamma_n) \neq 1$, and $c_n := \langle \mathrm{down}\, n, \cdot \rangle$ yields the required sequences.
- **Orientable case (`¬ ConnectedSpace (OrientationCover 𝓘(ℝ, B) M)`):** Here $M$ is a closed connected orientable surface with hyperbolic metric `hAux` (its universal cover is isometric to the Poincaré disk via `e` and `hdist`, so $\chi(M) < 0$ and $M$ has no cusps). Apply [GE-S4-Bonahon](GE-S4-Bonahon.md) (Bonahon Proposition 4.4): transfer $C_g \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$ via lifted transverse boxes and finite partitions of unity on compact supports to a transverse Radon measure on $P(M)$ (as documented in `GE-S4-Bonahon` Conventions), extract a sequence of positive multiples of single closed unoriented geodesics converging vaguely to $C_g$ (using a countable compact exhaustion of second-countable locally compact $E$ and countably many uniformly dense compactly supported test functions on each compact piece, matching the first $n$ tests within $1/n$ plus a cutoff $\equiv 1$ for local mass bounds), and transfer back to $E$ to obtain $w_n > 0$, nontrivial deck elements $\delta_n \neq 1$, and $c_n \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$ with `(closedCurveCurrent g o boundary).1 (δ n) (c n).val` and `ENNReal.ofReal (w n) • (c n).val → Cg.val`.

In both cases $(w, \delta, c)$ depends only on $C_g$ and the fixed hyperbolic model, independent of the varying test metric $h$.

### Step 2: Positive homogeneity of `currentLength` for scaled currents $w_n c_n$

For every $h : \mathrm{SmoothMetric}\, B\, M$ with `NoConjugatePoints h`, every Liouville current $C_h$ (`hCh : liouvilleCurrent h p hp Ch.val`), and every $n \in \mathbb{N}$, setting $\alpha_n := \langle \mathrm{ENNReal.ofReal}(w_n) \cdot (c_n).\mathrm{val}, \cdot \rangle \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$ gives
$$
 w_n \cdot \operatorname{currentLength}(h, p, hp, \mathrm{action}, D, c_n, C_h, hC_h)
  = \operatorname{currentLength}(h, p, hp, \mathrm{action}, D, \alpha_n, C_h, hC_h).
$$

Justification: Because `action` is a group of homeomorphisms and $w_n > 0$, scaling the $\Gamma$-invariant Radon measure $(c_n).\mathrm{val}$ by the finite constant $\mathrm{ENNReal.ofReal}(w_n)$ preserves $\Gamma$-invariance and Radon regularity, so $\alpha_n \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$. By definition of `currentIntersection` (`((α.val.prod β.val) D.val)`) and product-measure scaling (`Measure.prod_smul_left`, `Measure.smul_apply`),
$$
 (\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, \alpha_n\, C_h
  = \mathrm{ENNReal.ofReal}(w_n) \cdot (\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, c_n\, C_h.
$$
By [GE-S4-domain](GE-S4-domain.md) (`GrassmannianYangyang.intersectionFundamentalDomain`), the intersection mass `(currentIntersection action).2 D α β` is finite (`≠ ⊤`) for all $\alpha, \beta \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$. Taking `ENNReal.toReal` (using `ENNReal.toReal_mul` and `ENNReal.toReal_ofReal (le_of_lt (hw n))`) and multiplying by $\pi / 2$ yields
$$
 \operatorname{currentLength}(h, p, hp, \mathrm{action}, D, \alpha_n, C_h, hC_h)
  = \frac{\pi}{2} \cdot w_n \cdot \bigl((\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, c_n\, C_h\bigr).\mathrm{toReal}
  = w_n \cdot \operatorname{currentLength}(h, p, hp, \mathrm{action}, D, c_n, C_h, hC_h).
$$

### Step 3: Pass to the length limit for every $h \in \mathcal{N}$ by continuity of the intersection pairing

For every $h$ with `NoConjugatePoints h` and every Liouville current $C_h$ (`hCh`),
$$
 \operatorname{Tendsto}\bigl(\lambda n \mapsto w_n \cdot \operatorname{currentLength}(h, p, hp, \mathrm{action}, D, c_n, C_h, hC_h)\bigr)\;\mathrm{atTop}\;\bigl(\mathcal{N}\,(\operatorname{currentLength}(h, p, hp, \mathrm{action}, D, C_g, C_h, hC_h))\bigr).
$$

Justification: We first establish continuity of `fun α : (geodesicCurrents action).1 ↦ (currentIntersection action).2 D α Ch` (into `ℝ≥0∞`, finite everywhere by [GE-S4-domain](GE-S4-domain.md)) in both orientation cases:
- **Nonorientable case (`ConnectedSpace (OrientationCover 𝓘(ℝ, B) M)`):** With $x, j, b$ as in Step 1, form the measurable upstairs fundamental domain `Dhat := D.val ∪ ((action b × action b) '' D.val)` (disjoint union of the two coset translates of $D$ since $\pi_1(M, o) = \mathrm{range}\, j \sqcup b \cdot \mathrm{range}\, j$, so every linked pair has a unique translate under `action.comp j` in `Dhat`). Applying frozen [GE-S4-pair](GE-S4-pair.md) (`GrassmannianYangyang.orientationCoverIntersection hAux x ... D Dhat`) yields `Continuous (fun q : Downstairs × Downstairs ↦ (currentIntersection action).2 D q.1 q.2)`.
- **Orientable case (`¬ ConnectedSpace (OrientationCover 𝓘(ℝ, B) M)`):** Apply [GE-S4-Bonahon](GE-S4-Bonahon.md) (Bonahon Proposition 4.5): sending linked ordered pairs of hyperbolic lines to their unique crossing and ordered tangent lines gives a deck-equivariant homeomorphism between linked pairs in $E \times E$ and off-diagonal pairs in $P(M) \times_M P(M)$, so partitioning into countably many Borel pieces subordinate to lifted transverse boxes and using [GE-S4-domain](GE-S4-domain.md) identifies `((currentIntersection action).2 D α β).toReal` with Bonahon's jointly continuous pairing $i(\alpha, \beta)$ on `geodesicCurrents action`.

Since $\alpha_n.\mathrm{val} \to C_g.\mathrm{val}$ in `(geodesicCurrents action).2` by Step 1, $\alpha_n \to C_g$ in the subspace $(\mathrm{geodesicCurrents}\,\mathrm{action}).1$. By continuity of `ENNReal.toReal` away from `⊤` (and finiteness from [GE-S4-domain](GE-S4-domain.md)),
$$
 \bigl((\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, \alpha_n\, C_h\bigr).\mathrm{toReal}
  \longrightarrow \bigl((\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, C_g\, C_h\bigr).\mathrm{toReal}.
$$
Multiplying both sides by $\pi / 2$ and substituting Step 2 gives `w n * currentLength h p hp action D (c n) Ch hCh → currentLength h p hp action D Cg Ch hCh` (`paper/sections/05-selection.tex:134-137`).

## Lean correspondence

Frozen target `GrassmannianYangyang.fixedCurveCurrentSequence` in `GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence`, using the frozen auxiliary hyperbolic model signature matching `GE-S4-crofton`, `GE-D4-length`, `GE-D4-curve`, `GE-D4-L`, and `GE-D4-current`.

## Open issues

- [filled] Steps 1 and 3 split explicitly by `ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)`: the nonorientable case invokes frozen `GE-S4-density` (`orientationCoverCurveDensity`) and `GE-S4-pair` (`orientationCoverIntersection`), while the orientable case invokes `GE-S4-Bonahon` directly with the transverse-box / unique-crossing transfer from `GE-S4-Bonahon` Conventions.
- [note] `GE-S4-Bonahon` is currently `statement-specified` (external stub in `currents`); the orientable branch of Steps 1 and 3 must be checked against its frozen Lean signature once registered.



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v3.md
- 2026-12-13 | reviewer: ctx_7bce2a557c92 | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v5.md
