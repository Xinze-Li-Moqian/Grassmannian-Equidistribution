---
id: GE-S5-current
kind: step
status: accepted
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:127-141"
package: selection
statement_inputs: [GE-D4-L, GE-D4-length, GE-D4-curve, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S4-density, GE-S4-pair, GE-S4-Bonahon, GE-S4-domain, GE-S5-exist, GE-S4-orbit, GE-S4-radon, GE-D1-base, GE-D1-reverse, GE-D1-sym, GE-D2-cover, GE-D4-push, GE-D5-class]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.fixedCurveCurrentSequence
lean_module: GrassmannianYangyang.Frozen.Paper.FixedCurveCurrentSequence
provider_target: GrassmannianYangyang.Provider.fixedCurveCurrentSequence
provider_module: GrassmannianYangyang.Provider.Paper.FixedCurveCurrentSequence
layer: paper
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

For the second conclusion take the upstairs domain $\widehat D=D\cup(b\times b)D$ with the diagonal endpoint action. It is Borel and lies in the linked locus because the boundary homeomorphism permutes the two complementary arcs of the first pair of ends, preserving separation of the other two. If $z=bj(γ)q∈D$, then $bz=b²j(γ)q$ represents the $H$-orbit of $q$ since $b²∈H$. Each downstairs orbit splits into the two $H$-orbits through its representative and its $b$-translate. Indeed the stabilizer of a linked ordered pair is trivial because it fixes the unique disk crossing and the deck action on the disk is free. This proves existence and uniqueness for the upstairs domain. Apply [GE-S4-pair](GE-S4-pair.md) (`orientationCoverIntersection`) with $D,\widehat D$ and compose its joint continuity with `ENNReal.toReal` at finite values.

**Disconnected orientation cover.** Each component projects onto the base by path lifting, hence each has one sheet. A section supplies an orientation. The full based deck group is countable by its free action on a discrete fiber of the universal projection in the second-countable disk.

Use [GE-S4-Bonahon](GE-S4-Bonahon.md) (`externalBonahon`, Propositions 4.4–4.5) with `Γ := FundamentalGroup M o` and the full disk action from `deck` for `hAux`. Write $S$ for the oriented base $M$ and $G$ for this group. Conjugate the indicated interior deck action by $Φ(z)=2z/(1+|z|²)$ to obtain the homomorphism $d_γ=Φ∘P_γ∘Φ^{-1}$ on the Klein disk, where $P_γ$ denotes that interior action. Its coordinate change has inverse $x↦x/(1+\sqrt{1-|x|²})$ and extends by the identity on the ideal circle. Deck maps preserve the lifted metric by preservation of projected path lengths in both directions. Substitution gives
$$
1-|Φ(z)|²=\frac{(1-|z|²)^2}{(1+|z|²)^2},\qquad
\mathrm{coshSq}(Φ(z),Φ(w))=
\left(1+\frac{2|z-w|²}{(1-|z|²)(1-|w|²)}\right)^2.
$$
This is the squared hyperbolic cosine of the supplied Poincaré distance by the double-angle formula, with positive denominators. Hence $d$ preserves `coshSq` and sends geodesic segments to segments. Indeed $Φ$ takes diameters to diameters and orthogonal circles $2u·z=1+|z|²$ to chords $u·x=1$. Each transformation preserves the lifted orientation of $S$ since its projection is unchanged. This holds for the usual disk orientation too, since the two choices differ by a constant sign on the connected disk. A positive-area triple bounds a positively traversed triangle. Its boundary goes edge by edge to the boundary of the image triangle, still positively traversed by orientation preservation, so the determinant of the image differences is positive as required.

The deck action is free by uniqueness of lifts and faithfulness of the based action. For properness, each pair of points of a compact set $F$ has product neighborhoods between which at most one deck element can send a point. For different projections choose disjoint base neighborhoods, and for equal projections take sheets over one connected evenly covered chart. A translate meeting the target sheet sends the whole source sheet there, uniquely by freeness. A finite subcover of $F×F$ gives the required finite set. Cover $S$ by finitely many opens whose closures lie in evenly covered charts, and take one lift of each closure. Their compact union $K$ meets every orbit by transitivity on fibers. Every point thus lies within $R=\max_{k∈K}d_{hyp}(0,k)$ of some translate of zero. For $x_n$ tending radially to any unit $ξ$ choose such translates $y_n$. The formula for `coshSq` gives $0≤1-x_n·y_n≤\cosh(R)\sqrt{1-|x_n|²}$, hence $|x_n-y_n|²≤2(1-x_n·y_n)→0$. Thus $Λ$ is the whole circle and its convex hull contains every disk point by diameters. The core is all of the disk, contains zero in its interior and admits the compact set $K$ above.

Conjugate the full `action` by $Ψ:E→L$, $Ψ(s,p)=(s/2,-p)$, writing $A_γ$ for that endpoint map and $a_γ=Ψ∘A_γ∘Ψ^{-1}$ for its conjugate. For distinct unit ends $u,v$, the midpoint $x=(u+v)/2$ has norm below one and $q=-uv$ has norm one with $q\bar x=-x$. Conversely choose a unit square root $t$ of $q$. Then $x$ is perpendicular to $t$ and $x±\sqrt{1-|x|²}\,t$ are distinct unit ends with sum $2x$ and product $-q$. Thus the inverse is $(x,q)↦(2x,-q)$ and both maps are continuous. The equation $q\overline{(z-x)}=z-x$ says exactly that $z-x$ is a real multiple of $t$. Hence `onLine` is chord incidence. Since $Φ$ fixes ideal ends, the deck extension and the endpoint compatibility send this chord to the chord of the transformed ends. Applying the inverse gives the incidence equivalence.

Push an invariant regular endpoint measure $μ$ to $μ.map\,Ψ$. Homeomorphisms preserve regularity, conjugacy gives invariance, and the core condition is automatic, giving membership in $C$. The inverse pushforward recovers $μ$. For every compactly supported continuous real test $f$ on $L$, integration after transport equals integration of $f∘Ψ$ before transport, and conversely with $Ψ^{-1}$. Compact supports remain compact, so both maps on currents are continuous for the induced test topologies and commute with positive scaling.

For density, $E$ is the compact image of the circle square under the coefficient map minus the compact image of the diagonal (the roots are determined by the coefficients). Hence it is locally compact and second countable. Exhaust it by nested compact sets with interiors covering $E$. For each set enumerate a countable uniformly dense family of continuous tests supported there, using separability on the compact set, and include a nonnegative compactly supported cutoff equal to one there. At stage $n$ apply the first clause of `externalBonahon` to the pushforward of $C_g$ and the neighborhood given by matching the first $n$ tests transported by $Ψ^{-1}$ within $1/(n+1)$. Obtain $w:ℝ_{≥0}$ positive and a closed leaf $l$ with `leaf l ∈ C`. Take the real coercion of $w$ and pull the leaf measure back by $Ψ^{-1}$, so its scalar is exactly $\mathrm{ENNReal.ofReal}(w:ℝ)$. Cutoffs bound the masses of the weighted measures on each compact set uniformly (the finitely many initial terms are finite there by regularity). Sup-norm approximation now gives convergence on every test and hence the required vague convergence.

The stabilizer of $l$ contains a nonidentity element by `closedLeaf`. Its action on the complete line is faithful by freeness and consists of translations since a reversal has a fixed point. Properness applied to compact segments gives finitely many translation lengths in any bounded interval. The least positive translation therefore generates the stabilizer by division with remainder. Its element $γ$ fixes both ends separately. If $c^n=γ$ then $n>0$ and $c$ commutes with $γ$, so preserves its axis. Indeed the forward and backward iterates of an axis point converge to its two ideal ends, and the corresponding iterates of its $c$-image stay at bounded distance, hence have the same limits by the disk estimate above. Thus $c$ is an integral power of $γ$ and $n=1$. This proves `Primitive γ`. Equivariance identifies the countable set of distinct lifted lines bijectively with the range of endpoint translates. Evaluating on Borel sets, inverse pushforward of the restricted counting measure counts precisely that range, once per element. This gives `(closedCurveCurrent g o boundary).1 (δ n) (d n)` in conclusion 1 for $δ_n=γ$ and the pulled-back measure $d_n$ with representative $γ$, multiplicity $m=1$ and the two fixed ends.

Disjointize the finite open cover of $S$ used for $K$ by subtracting earlier opens. Lift each resulting Borel piece into its chosen sheet and take their union $W$ in the Klein disk. These local sections are homeomorphisms onto sheets before restriction, so $W$ is Borel. It contains exactly one point over each base point and thus one point per $G$-orbit. Apply the second clause of `externalBonahon` with this $W$. The set $X$ of ordered distinct lines meeting in $W$ is Borel. The determinant sign in `currentIntersection` is opposite at the two ends of the second chord exactly when its affine interpolation vanishes once in the interior, giving a unique crossing with the first chord inside the disk. Distinct intersecting chords are transverse, so the linked locus is open and the crossing varies continuously there by solving a nonsingular linear system locally in the two roots. Take the inverse image of $W$ on that locus. Therefore $D_W=(Ψ×Ψ)^{-1}(X)$ consists precisely of linked pairs with crossing in $W$. Equivariance supplies a representative for each orbit, and two such representatives have equal crossing by uniqueness in $W$, so freeness on the disk makes them equal.

For invariant regular $μ,ν$ the product of their pushforwards is the pushforward of their product by $Ψ×Ψ$ via `Measure.map_prod_map` since regular measures are finite on the compact exhaustion of $E$, hence σ-finite and `SFinite`. Consequently $i(μ.map\,Ψ,ν.map\,Ψ)=(μ.prod\,ν)(D_W)$. Apply `intersectionFundamentalDomain` of GE-S4-domain to the given full disk data, the two currents and domains $D_W,D$ to identify this mass with $I_D(μ,ν)$. Both constructions keep the two lines in order, with no factor of two. Compose the stub's `ContinuousOn` on $C×C$ with the continuous pair of pushforwards landing there. Finiteness from the same clause permits composition with `ENNReal.toReal` at every value. This gives conclusion 2.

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

The provider constructs a sequence of positive weights and individual class measures in the prescribed
endpoint model. The connected-cover branch uses the frozen density and pairing results. The orientable
branch applies Bonahon to the full deck group and uses the shared Klein stabilizer and vague-extraction
lemmas. The class minimizer and orbital endpoint theorems certify current membership. The final limit
uses joint intersection continuity and the fixed factor $\pi/2$ in the frozen current length.

## Open issues

- [filled] Step 1 proves both density and intersection continuity. For a connected orientation cover it uses GE-S4-density and GE-S4-pair. For a disconnected cover it applies the frozen GE-S4-Bonahon (`GrassmannianYangyang.externalBonahon`) to the full deck group using the disk map Φ, the line map Ψ and the Borel fundamental set W. The v7 expansion review checked this application against the frozen signature.

## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v3.md
- 2026-12-13 | reviewer: ctx_7bce2a557c92 | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v5.md
- 2026-12-14 | reviewer: ctx_d1835086c832 | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v6.md
- 2026-12-14 | reviewer: ctx_ff0800ee77b5 | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v7.md
- 2026-12-14 | reviewer: ctx_6765fd8341f9 | scope: acceptance | verdict: pass | campaign/reviews/selection-current-acceptance-v1.md
