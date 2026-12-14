---
id: GE-S5-current
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:127-141"
package: selection
statement_inputs: [GE-D4-L, GE-D4-length, GE-D4-curve, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S4-density, GE-S4-pair, GE-S4-crofton, GE-S4-Bonahon, GE-S4-domain]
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

Outline. Fix the auxiliary hyperbolic disk model, boundary deck action, fundamental domain $D$, and Liouville current $C_g$. Apply [GE-S4-density](GE-S4-density.md) to $C_g$ to choose one metric-independent sequence of positive weights $w_n > 0$ and single closed-curve currents $c_n$ representing nontrivial deck elements $\delta_n \neq 1$ with $w_n c_n \to C_g$ vaguely. For any metric $h$ with no conjugate points and any Liouville current $C_h$, positive homogeneity of `currentIntersection` identifies $w_n \cdot \operatorname{currentLength}(h, c_n, C_h)$ with $\operatorname{currentLength}(h, w_n c_n, C_h)$, and continuity of the intersection pairing [GE-S4-pair](GE-S4-pair.md) (with finiteness via [GE-S4-crofton](GE-S4-crofton.md) / [GE-S4-pair](GE-S4-pair.md)) passes $w_n c_n \to C_g$ to $w_n \ell_h(c_n) \to \ell_h(C_g)$. Source argument: `paper/sections/05-selection.tex:127-141`.

### Step 1: Choose one fixed positive-weighted single-curve approximation sequence $w_n c_n \to C_g$

There exist $w : \mathbb{N} \to \mathbb{R}$, $\delta : \mathbb{N} \to \pi_1(M, o)$, and $c : \mathbb{N} \to (\mathrm{geodesicCurrents}\,\mathrm{action}).1$ such that $w_n > 0$, $\delta_n \neq 1$, `(closedCurveCurrent g o boundary).1 (δ n) (c n).val` for every $n \in \mathbb{N}$, and $\mathrm{ENNReal.ofReal}(w_n) \cdot (c_n).\mathrm{val} \to C_g.\mathrm{val}$ in the vague topology `(geodesicCurrents action).2`.

Justification: Because $g \in \mathcal{O}$ has no conjugate points (`interior_subset hg`) and `Cg` is a geodesic current on the fixed auxiliary hyperbolic disk model, [GE-S4-density](GE-S4-density.md) (`paper/sections/04-currents.tex:31-52`, handling both orientable surfaces via Bonahon's density theorem and nonorientable surfaces by passing through the orientation cover) yields a sequence of positive real weights $w_n > 0$ and single closed-curve currents $c_n$ (each associated to a nontrivial deck element $\delta_n \neq 1$ via `(closedCurveCurrent g o boundary).1`) with $\mathrm{ENNReal.ofReal}(w_n) \cdot (c_n).\mathrm{val} \to C_g.\mathrm{val}$ vaguely. Because `GE-S4-density` depends only on the fixed current $C_g$ and the fixed hyperbolic model, the sequences $(w, \delta, c)$ are independent of the varying test metric $h$.

### Step 2: Positive homogeneity of `currentLength` for scaled currents $w_n c_n$

For every $h : \mathrm{SmoothMetric}\, B\, M$ with `NoConjugatePoints h`, every Liouville current $C_h$ (`hCh : liouvilleCurrent h p hp Ch.val`), and every $n \in \mathbb{N}$, setting $\alpha_n := \langle \mathrm{ENNReal.ofReal}(w_n) \cdot (c_n).\mathrm{val}, \cdot \rangle \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$ gives
$$
 w_n \cdot \operatorname{currentLength}(h, p, hp, \mathrm{action}, D, c_n, C_h, hC_h)
  = \operatorname{currentLength}(h, p, hp, \mathrm{action}, D, \alpha_n, C_h, hC_h).
$$

Justification: Because `action` is a group of homeomorphisms and $w_n > 0$, scaling the $\Gamma$-invariant Radon measure $(c_n).\mathrm{val}$ by the finite constant $\mathrm{ENNReal.ofReal}(w_n)$ preserves $\Gamma$-invariance and Radon regularity, so $\alpha_n \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$. By definition of `currentIntersection` (`((α.val.prod β.val) D.val)`) and product-measure scaling (`Measure.smul_prod`, `Measure.smul_apply`),
$$
 (\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, \alpha_n\, C_h
  = \mathrm{ENNReal.ofReal}(w_n) \cdot (\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, c_n\, C_h.
$$
By [GE-S4-pair](GE-S4-pair.md) (and [GE-S4-crofton](GE-S4-crofton.md) for closed curves), the intersection mass is finite (`≠ ⊤`). Taking `ENNReal.toReal` (using `ENNReal.toReal_mul` and `ENNReal.toReal_ofReal (le_of_lt (hw n))`) and multiplying by $\pi / 2$ yields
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

Justification: By [GE-S4-pair](GE-S4-pair.md), the real-valued intersection pairing $(\alpha, \beta) \mapsto ((\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, \alpha\, \beta).\mathrm{toReal}$ is jointly continuous (in particular continuous in its first argument) on $(\mathrm{geodesicCurrents}\,\mathrm{action}).1$ endowed with the vague subspace topology induced by `(geodesicCurrents action).2`. Since $\alpha_n.\mathrm{val} \to C_g.\mathrm{val}$ in `(geodesicCurrents action).2` by Step 1, $\alpha_n \to C_g$ in $(\mathrm{geodesicCurrents}\,\mathrm{action}).1$, hence
$$
 \bigl((\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, \alpha_n\, C_h\bigr).\mathrm{toReal}
  \longrightarrow \bigl((\mathrm{currentIntersection}\,\mathrm{action}).2\, D\, C_g\, C_h\bigr).\mathrm{toReal}.
$$
Multiplying both sides by $\pi / 2$ and substituting Step 2 gives `w n * currentLength h p hp action D (c n) Ch hCh → currentLength h p hp action D Cg Ch hCh` (`paper/sections/05-selection.tex:134-137`).

## Lean correspondence

Statement candidate `GrassmannianYangyang.fixedCurveCurrentSequence` in `GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence`, using the frozen auxiliary hyperbolic model signature matching `GE-S4-crofton`, `GE-D4-length`, `GE-D4-curve`, `GE-D4-L`, and `GE-D4-current`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v3.md
