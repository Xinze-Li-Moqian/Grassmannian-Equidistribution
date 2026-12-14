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

Outline. Fix the entire disk model and $C_g$ before varying the metric, as in `paper/sections/05-selection.tex:127–141`. First obtain weighted **measures** attached to individual classes. Certify their membership in the current space by the orbital and Radon theorems. Then apply homogeneity and continuity in that space. Write $A=(\mathrm{geodesicCurrents}\,\mathrm{action}).1$ with the subtype of the vague topology in its second component, and $I_D$ for the frozen intersection mass.

### Step 1: Obtain the same two endpoint statements in both orientation cases

Justification: Use the following two intermediate conclusions for the supplied $D$ and $C_g$.

1. There are $w : ℕ → ℝ$, $δ : ℕ → \pi_1(M,o)$ and $d : ℕ → \mathrm{Measure}\,E$ with $w_n>0$, `(closedCurveCurrent g o boundary).1 (δ n) (d n)` for each $n$, and `Tendsto (fun n ↦ ENNReal.ofReal (w n) • d n) atTop (𝓝 Cg.val)`.
2. For $α,β:A$ the mass $I_D(α,β)$ is finite and `Continuous (fun q : A × A ↦ (I_D q.1 q.2).toReal)`. Finiteness follows in either case from [GE-S4-domain](GE-S4-domain.md) applied to the fixed disk data and domains $D,D$.

**Connected orientation cover.** Its two local sheets over a countable basis of evenly covered sets give second countability. Choose a lift $x$ of $o$ under `projection := (orientationCover hAux).1` and substitute `hx : projection x = o` before forming the based data. For $j=\pi_1(\mathrm{projection},x)$, its image $H$ is the stabilizer of $x$ in the two-sheet monodromy action by path lifting. Project a path between the two lifts to obtain $b$ interchanging them. Thus $H$ is normal of index two and the other coset is $bH$. Apply [GE-S4-density](GE-S4-density.md) (`orientationCoverCurveDensity`) with these data to $C_g$. Take $w_n=w_{\rm up,n}/2$, $δ_n=j(γ_n)$ and $d_n=\mathrm{down}\,n$. Its last convergence clause already includes this factor of one half. The class predicate is independent of the metric, so the conclusion for `hAux` is the one for $g$.

For the second conclusion take the upstairs domain $\widehat D=D\cup(b\times b)D$ with the diagonal endpoint action. It is Borel and lies in the linked locus. Each downstairs orbit splits into the two $H$-orbits through its representative and its $b$-translate. Indeed the stabilizer of a linked ordered pair is trivial because it fixes the unique disk crossing and the deck action on the disk is free. This proves existence and uniqueness for the upstairs domain. Apply [GE-S4-pair](GE-S4-pair.md) (`orientationCoverIntersection`) with $D,\widehat D$ and compose its joint continuity with `ENNReal.toReal` at finite values.

**Disconnected orientation cover.** Each component projects onto the base by path lifting, hence each has one sheet. A section supplies an orientation. The auxiliary disk isometry gives a closed hyperbolic quotient, with negative Euler characteristic and full convex core. Use the following local claim, which can be shared with Steps 1–2 of GE-S4-density and Step 1 of GE-S4-pair, for the full deck group on this disk. Given the disk, boundary, action and domain hypotheses of `fixedCurveCurrentSequence` on a closed connected oriented surface with hyperbolic auxiliary metric, conclusions 1 and 2 hold for every $C_g:A$. The proof uses neither the Liouville hypothesis nor a connected orientation cover. Only the transverse statements of [GE-S4-Bonahon](GE-S4-Bonahon.md), Propositions 4.4–4.5, enter as external inputs.

- Lift a small transversal of the unoriented geodesic foliation in $P(M)$ to the disk. Taking the ends gives a homeomorphism onto an open subset of $E$ after shrinking, with inverse given by following the unique line to the transversal. These charts cover $E$. Holonomy on a common lift preserves the ends, and changing lift applies the deck action. Thus restrictions of an invariant endpoint measure define compatible transverse measures. Conversely transport the transverse measures to these opens and glue on a countable subcover by disjointizing it. Agreement on overlaps gives the original restrictions and deck invariance. Local Radon bounds give finiteness on compact sets by a finite subcover, and regularity follows on this locally compact second-countable metric space. Both operations preserve positive scaling and are inverse. A partition of unity on each compact test support reduces its integral to finitely many such chart integrals in either direction, giving continuity both ways.
- A single closed leaf counts its lifts on those transversals. Its lifted line has a cyclic translation stabilizer generated by the primitive traversal: the translation lengths form a discrete subgroup by properness on the disk, and reversal of the line would fix a point on it. A proper root of the generator would commute with it, preserve its axis and give a shorter translation. The two ends are fixed by the generator. Distinct lifted lines therefore give precisely the count restricted to the range of endpoint translates. A traversal of multiplicity $m$ multiplies this count by $m$ and gives the class of the generator to power $m$ up to inversion. This is the first predicate of `closedCurveCurrent`.
- Exhaust $E$ by nested compact sets with interiors covering $E$. For each choose a compactly supported cutoff equal to one there and nonnegative everywhere, and a countable uniformly dense family of continuous tests supported there (a subspace of the separable continuous functions on that compact set). Enumerate all tests and cutoffs together. Use Proposition 4.4 at the transferred $C_g$ to match the first $n$ integrals within $1/(n+1)$ by a positive multiple of one closed leaf. The cutoffs bound the masses on each compact set uniformly, including the finitely many initial terms. Approximation in sup norm on that set then proves convergence for every compactly supported continuous test. This supplies conclusion 1 with no sheet factor.
- For Proposition 4.5 first work **upstairs**. Sending ordered linked pairs to their crossing and two ordered unoriented tangent lines identifies them equivariantly with the off-diagonal fiber product on the disk. Only after quotienting by the diagonal deck action does this give the fiber product over $M$. In small lifted crossing boxes the two line coordinates give the product of the transverse laws. Partition the quotient into countably many disjoint Borel pieces subordinate to such boxes and choose one lift of each. Their union is a Borel fundamental domain and the product mass on it is exactly Bonahon’s pairing. GE-S4-domain transfers this mass to $D$. Thus the real-valued pairing in conclusion 2 is jointly continuous in the transferred vague topology. There is no interchange of the two factors or extra factor of two.

### Step 2: Certify each class measure in the frozen current space

Justification: In either branch fix $n$. The class witness gives a primitive $b_0$ and $m>0$ with $b_0^m=δ_n$ or $δ_n^{-1}$. If $δ_n=1$ then $b_0^{m+1}=b_0$, contradicting the primitive clause forcing $m+1=1$. Hence $δ_n≠1$. Set `hgN := interior_subset hg`. Apply [GE-S5-exist](GE-S5-exist.md) (`classMinimizer g (δ n)` with this nonidentity proof). Retain its marked orbit $γ'$ and the representation of $δ_n$. Together with conclusion 1 this gives `(closedCurveCurrent g o boundary).2 γ' (d n)` using that very class.

Apply [GE-S4-orbit](GE-S4-orbit.md) (`orbitalCurrent g hAux hgN o`) with the given $e,p,hp$, projection identity, disk distance and deck compatibilities. For `ν := Real.toNNReal γ'.period • (symmetrizedOrbit (reversal g) γ').toFiniteMeasure` this yields `H : (endpointCurrent g p hp).2.2 ν (d n)`. Unfolding $H$, its second and third conjuncts give the reversal and all-time flow map equalities for the underlying measure of $ν$. Specialize [GE-S4-radon](GE-S4-radon.md) (`endpointCurrentRadon g hAux hgN o`) to the same data, including `action` and its endpoint compatibility. Apply its second clause to $ν$ and these two equalities, then take the universal conjunct of the result at `d n` with $H$. This proves `d n ∈ (geodesicCurrents action).1` for the **given** measure, including regularity and invariance. Set $c_n=⟨d_n,\cdot⟩$. The convergence in Step 1 is unchanged. No properness assertion on $E$ is needed.

### Step 3: Positive homogeneity of `currentLength` for scaled currents $w_n c_n$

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

### Step 4: Pass to the length limit for every $h \in \mathcal{N}$ by continuity of the intersection pairing

For every $h$ with `NoConjugatePoints h` and every Liouville current $C_h$ (`hCh`),
$$
 \operatorname{Tendsto}\bigl(\lambda n \mapsto w_n \cdot \operatorname{currentLength}(h, p, hp, \mathrm{action}, D, c_n, C_h, hC_h)\bigr)\;\mathrm{atTop}\;\bigl(\mathcal{N}\,(\operatorname{currentLength}(h, p, hp, \mathrm{action}, D, C_g, C_h, hC_h))\bigr).
$$

Justification: For any such $h,C_h$, apply [GE-S5-exist](GE-S5-exist.md) at $h$ to the same nontrivial class $δ_n$. The first class predicate is metric-independent, so this marked representative and $c_n$ satisfy the second predicate at $h$. The last clause of [GE-S4-crofton](GE-S4-crofton.md) identifies its period with `currentLength h p hp action D (c n) Ch hCh`, giving the closed-curve interpretation of the left side. Only the representatives may vary with $h$.

The measures underlying $α_n$ tend to $C_g.\mathrm{val}$ by Step 1, hence $α_n\to C_g$ in the induced subtype topology. Apply conclusion 2 of Step 1 to the convergent pairs $(α_n,C_h)\to(C_g,C_h)$ to obtain $I_D(α_n,C_h).\mathrm{toReal}\to I_D(C_g,C_h).\mathrm{toReal}$.
Multiplying both sides by $\pi / 2$ and substituting Step 3 gives `w n * currentLength h p hp action D (c n) Ch hCh → currentLength h p hp action D Cg Ch hCh` (`paper/sections/05-selection.tex:134-137`).

## Lean correspondence

Frozen target `GrassmannianYangyang.fixedCurveCurrentSequence` in `GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence`, using the frozen auxiliary hyperbolic model signature matching `GE-S4-crofton`, `GE-D4-length`, `GE-D4-curve`, `GE-D4-L`, and `GE-D4-current`.

## Open issues

- [filled] Steps 1 and 3 split explicitly by `ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)`: the nonorientable case invokes frozen `GE-S4-density` (`orientationCoverCurveDensity`) and `GE-S4-pair` (`orientationCoverIntersection`), while the orientable case invokes `GE-S4-Bonahon` directly with the transverse-box / unique-crossing transfer from `GE-S4-Bonahon` Conventions.
- [note] `GE-S4-Bonahon` is currently `statement-specified` (external stub in `currents`); the orientable branch of Steps 1 and 3 must be checked against its frozen Lean signature once registered.



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v3.md
- 2026-12-13 | reviewer: ctx_7bce2a557c92 | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v5.md
