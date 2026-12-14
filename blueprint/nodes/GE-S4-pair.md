---
id: GE-S4-pair
kind: step
status: accepted
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:52-57"
package: currents
statement_inputs: [GE-D4-intersection, GE-D2-cover, GE-D1-metric, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-domain, GE-S4-Bonahon]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationCoverIntersection
lean_module: GrassmannianYangyang.Frozen.Paper.OrientationCoverIntersection
provider_target: GrassmannianYangyang.Provider.orientationCoverIntersection
provider_module: GrassmannianYangyang.Provider.Paper.OrientationCoverIntersection
layer: paper
lean_fingerprint: n1:0000000023c1fe14
---

# GE-S4-pair: Intersection descends

## Statement

The two translates of a domain give i_up(Jα,Jβ)=2i_down(α,β), so joint continuity, symmetry and bilinearity descend.

Thus i_M is jointly continuous, symmetric and bilinear for all downstairs currents, with J retaining the same measure on E.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Work in the given disk, compare upstairs transversals directly, then use the index-two decomposition of paper/sections/04-currents.tex:52–57. Write Γ for the downstairs based group, $H=\mathrm{range}\,j$, and $T_a$ for the diagonal action of $a$ on ordered pairs in $E×E$.

### Step 1: Obtain the closed oriented surface and its countable deck group

Justification: For the two-sheeted projection of [GE-D2-cover](GE-D2-cover.md), lifting loops at $o$ from $x$ identifies $H$ with the stabilizer of $x$. Homotopy lifting also makes $j$ injective, since a contraction of a projected loop lifts to a contraction of the loop. As $b∉H$, its lift joins the two points over $o$. Lifting a path from any point of the cover back to that fiber now gives path connectedness, hence `ConnectedSpace Cover`. Such base paths exist by connectedness and local path connectedness. The cover is Hausdorff by separating different projections downstairs and distinct lifts in disjoint sheets. Take finitely many evenly covered open sets covering the compact base. Countable bases on their two sheets together give `SecondCountableTopology Cover`. Shrink around each base point to an open neighborhood with compact closure inside one such set and take a finite subcover. Each closure lifts to two compact copies, giving `CompactSpace Cover`. Use the Borel measurable structure on this topology.

The simply connected disk projects to the cover by lifting the given universal projection through $x$ at the based lift. Equivalently, lift each based path to the two-sheeted cover and take its endpoint. Path lifting gives surjectivity and local sheets, and two lifts have the same endpoint exactly when related by $H$. The projection is locally isometric for the pullback metric. The fiber of the universal projection over $o$ is discrete in the second-countable disk and therefore countable. The based deck orbit injects Γ into this fiber by uniqueness of lifts fixing a point. Thus Γ, $H$ and by injectivity of $j$ the upstairs group are countable.

Use [GE-S4-Bonahon](GE-S4-Bonahon.md) (`externalBonahon`, Propositions 4.4–4.5) with `Γ := FundamentalGroup Cover x` acting through $j$, so the disk maps are the restrictions of `deck (j γ)`. Write $S$ for the canonically oriented cover and $G$ for this group. Conjugate the indicated interior deck action by $Φ(z)=2z/(1+|z|²)$ to obtain the homomorphism $d_γ=Φ∘P_γ∘Φ^{-1}$ on the Klein disk, where $P_γ$ denotes that interior action. Its coordinate change has inverse $x↦x/(1+\sqrt{1-|x|²})$ and extends by the identity on the ideal circle. Deck maps preserve the lifted metric by preservation of projected path lengths in both directions. Substitution gives
$$
1-|Φ(z)|²=\frac{(1-|z|²)^2}{(1+|z|²)^2},\qquad
\mathrm{coshSq}(Φ(z),Φ(w))=
\left(1+\frac{2|z-w|²}{(1-|z|²)(1-|w|²)}\right)^2.
$$
This is the squared hyperbolic cosine of the supplied Poincaré distance by the double-angle formula, with positive denominators. Hence $d$ preserves `coshSq` and sends geodesic segments to segments. Indeed $Φ$ takes diameters to diameters and orthogonal circles $2u·z=1+|z|²$ to chords $u·x=1$. Each transformation preserves the lifted orientation of $S$ since its projection is unchanged. This holds for the usual disk orientation too, since the two choices differ by a constant sign on the connected disk. A positive-area triple bounds a positively traversed triangle. Its boundary goes edge by edge to the boundary of the image triangle, still positively traversed by orientation preservation, so the determinant of the image differences is positive as required.

The deck action is free by uniqueness of lifts and faithfulness of the based action. For properness, each pair of points of a compact set $F$ has product neighborhoods between which at most one deck element can send a point. For different projections choose disjoint base neighborhoods, and for equal projections take sheets over one connected evenly covered chart. A translate meeting the target sheet sends the whole source sheet there, uniquely by freeness. A finite subcover of $F×F$ gives the required finite set. Cover $S$ by finitely many opens whose closures lie in evenly covered charts, and take one lift of each closure. Their compact union $K$ meets every orbit by transitivity on fibers. Every point thus lies within $R=\max_{k∈K}d_{hyp}(0,k)$ of some translate of zero. For $x_n$ tending radially to any unit $ξ$ choose such translates $y_n$. The formula for `coshSq` gives $0≤1-x_n·y_n≤\cosh(R)\sqrt{1-|x_n|²}$, hence $|x_n-y_n|²≤2(1-x_n·y_n)→0$. Thus $Λ$ is the whole circle and its convex hull contains every disk point by diameters. The core is all of the disk, contains zero in its interior and admits the compact set $K$ above.

### Step 2: Prove equivariance of the crossing and freeness on linked pairs

Justification: The coefficients in $E$ determine the unordered roots of the monic quadratic with that sum and product. In Klein coordinates $z↦2z/(1+|z|²)$ the ideal circle stays fixed and hyperbolic lines become open chords. Indeed diameters remain diameters, and a circle orthogonal to the boundary with center $u$ satisfies $2u·z=1+|z|²$, hence maps to the line $u·w=1$. The determinant in `currentIntersection` has opposite signs on the two open arcs cut out by the first chord's endpoints. The strict product inequality says exactly that the other two ends belong to different arcs. Equivalently the affine determinant along the second chord has a unique interior zero, lying inside the disk and thus inside the first chord too. The two lines are transverse there. Conversely distinct lines crossing inside have opposite endpoint signs. The crossing varies continuously by solving the nonsingular two-line system locally with ordered roots.

Every `boundary a` permutes the complementary arcs of the two deleted endpoints onto those for their images. By the endpoint compatibility this proves $T_a(\mathrm{linked})=\mathrm{linked}$ even for $a=b$ reversing orientation. The disk deck transformations preserve the lifted metric since the projection is locally isometric and deck transformations and their inverses preserve projected paths and lengths. The given distance formula transports them to hyperbolic isometries. By the closed-disk extension they send each complete line to the unique line with the transformed ends. Thus the crossing is equivariant. If $T_a$ fixes a linked pair, the disk action fixes its crossing, so by $e$ and deck compatibility $a$ fixes a universal lift. Uniqueness of lifts makes the deck transformation the identity, and the based action is free (concatenating a loop with a based path fixes its class only for the trivial loop). This also gives upstairs freeness by injectivity of $j$.

### Step 3: Compare arbitrary upstairs transversals and identify the pairing

Justification: The coefficient map from the compact circle square has compact image, and removing the closed image of the diagonal gives $E$. Hence $E$ is locally compact, second countable and σ-compact. Regular measures here are finite on compact sets, hence σ-finite and in particular `SFinite`. For any two upstairs currents the product $m$ is $T_a$-invariant for $a∈H$ by `Measure.map_prod_map` applied to the two measurable homeomorphisms and the two invariant factors. For Borel upstairs transversals $U,V$, partition $U$ by $U∩T_a^{-1}V$ for $a∈H$. Each point has exactly one matching translate by uniqueness in $V$ and freeness. The images partition $V$ by the reverse argument using $U$. Countable additivity and invariance give $m(U)=m(V)$ without any finiteness assumption on the total product.

Conjugate `upstairs := action.comp j` by $Ψ:E→L$, $Ψ(s,p)=(s/2,-p)$, writing $A_γ$ for that endpoint map and $a_γ=Ψ∘A_γ∘Ψ^{-1}$ for its conjugate. For distinct unit ends $u,v$, the midpoint $x=(u+v)/2$ has norm below one and $q=-uv$ has norm one with $q\bar x=-x$. Conversely choose a unit square root $t$ of $q$. Then $x$ is perpendicular to $t$ and $x±\sqrt{1-|x|²}\,t$ are distinct unit ends with sum $2x$ and product $-q$. Thus the inverse is $(x,q)↦(2x,-q)$ and both maps are continuous. The equation $q\overline{(z-x)}=z-x$ says exactly that $z-x$ is a real multiple of $t$. Hence `onLine` is chord incidence. Since $Φ$ fixes ideal ends, the deck extension and the endpoint compatibility send this chord to the chord of the transformed ends. Applying the inverse gives the incidence equivalence.

Push an invariant regular endpoint measure $μ$ to $μ.map\,Ψ$. Homeomorphisms preserve regularity, conjugacy gives invariance, and the core condition is automatic, giving membership in $C$. The inverse pushforward recovers $μ$. For every compactly supported continuous real test $f$ on $L$, integration after transport equals integration of $f∘Ψ$ before transport, and conversely with $Ψ^{-1}$. Compact supports remain compact, so both maps on currents are continuous for the induced test topologies and commute with positive scaling.

Disjointize the finite open cover of $S$ used for $K$ by subtracting earlier opens. Lift each resulting Borel piece into its chosen sheet and take their union $W$ in the Klein disk. These local sections are homeomorphisms onto sheets before restriction, so $W$ is Borel. It contains exactly one point over each base point and thus one point per $G$-orbit. Apply the second clause of `externalBonahon` with this $W$. The set $X$ of ordered distinct lines meeting in $W$ is Borel. On the open linked locus of Step 2 the crossing is continuous, and $X$ is its inverse image of $W$ in line coordinates. Therefore $D_W=(Ψ×Ψ)^{-1}(X)$ consists precisely of linked pairs with crossing in $W$. Equivariance supplies a representative for each orbit, and two such representatives have equal crossing by uniqueness in $W$, so freeness on the disk makes them equal.

For invariant regular $μ,ν$ the product of their pushforwards is the pushforward of their product by $Ψ×Ψ$ via `Measure.map_prod_map` using the `SFinite` instances above. Consequently $i(μ.map\,Ψ,ν.map\,Ψ)=(μ.prod\,ν)(D_W)$. The partition argument above identifies this mass with that on `Dhat`. Both constructions keep the two lines in order, with no factor of two. Compose the stub's `ContinuousOn` on $C×C$ with the continuous pair of pushforwards landing there. This proves joint continuity into the extended nonnegative reals, with finiteness and symmetry from the same clause.

### Step 4: Double the mass by the index-two partition

Justification: The coset hypotheses give $Γ=H⊔bH$. Both the left and right nontrivial coset are the complement of $H$ (use inversion), hence $H$ is normal and $b²∈H$. The Borel sets $D,T_bD$ lie in the linked locus by Step 2. For any linked $q$ choose its unique downstairs representative $z=T_a q∈D$. If $a∈H$ take $z$, otherwise $a=bj(γ)$ and $T_b z=T_{b²j(γ)}q$ belongs to the upstairs orbit of $q$. The only candidates in the union from the full orbit are $z,T_b z$ by uniqueness in $D$. They cannot be $H$-equivalent since $T_h z=T_b z$ forces $h=b$ by freeness. This proves both disjointness and the upstairs transversal property.

For downstairs $α,β$ the same σ-finiteness and `Measure.map_prod_map` argument now applies to $b$ by full invariance. Since $J$ leaves both measures unchanged, Step 3 gives
$$
 I_{\widehat D}(Jα,Jβ)=m(D⊔T_bD)=2m(D)=2\,\mathrm{pairing}(α,β).
$$
Apply [GE-S4-domain](GE-S4-domain.md) (`intersectionFundamentalDomain`) only downstairs, with the given disk data, $α,β$ and $D,D$, to obtain $\mathrm{pairing}(α,β)≠⊤$.

### Step 5: Descend the pairing laws and topology

Justification: Both induced topologies use the same compactly supported real tests on $E$, so $J$ is continuous. Multiplication by the finite positive constant $1/2$ in the extended nonnegative reals is continuous and cancels the factor two. Composing it with Step 3 and $J×J$ gives joint continuity and symmetry downstairs.

For $r:ℝ_{≥0}$, sums and scaling by its finite extended value preserve invariance by linearity of pushforward. They remain finite on compact sets, hence locally finite and regular on this locally compact second-countable metric space. This proves closure of `Downstairs`, including $r=0$. The inclusions $J$ preserve these operations on underlying measures. Explicitly, with the `SFinite` instances of Step 3, distribute the product over addition in either variable and pull the scalar out of either factor (first on measurable rectangles by the product formula, then by uniqueness of σ-finite products on a countable compact exhaustion). Evaluating these four measure identities on $D$ gives exactly the two additive and two scalar equations of the frozen conclusion.

## Lean correspondence

- Frozen statement: `GrassmannianYangyang.orientationCoverIntersection` in `GrassmannianYangyang.Frozen.Paper.OrientationCoverIntersection`.
- Native provider: `GrassmannianYangyang.Provider.orientationCoverIntersection` in `GrassmannianYangyang.Provider.Paper.OrientationCoverIntersection`, using shared library lemmas in `GrassmannianYangyang.Library.Measures.KleinCover` and `GrassmannianYangyang.Library.Measures.KleinCoverDisk`.
- Step 1 (closed oriented cover, countable deck group, Klein conjugacy, orientation preservation, properness, and limit-set core): `connectedSpace_cover`, `secondCountable_cover`, `fundamentalGroup_map_injective`, `countable_fundamentalGroup_cover`, `coverProj`, `halfSpaceDeck_preserves_orientation`, `toKleinEquiv`, `coshSq_toKlein`, `disk_isometry_holomorphic`, `klein_preserves_area_of_holomorphic`, `limitSet_eq_circle`, and `disk_subset_convexHull_circle`.
- Step 2 (chord crossing, equivariance, and freeness on linked pairs): `linked_iff_chords_cross`, `meetsChord_unique`, `ideal_chord_transport`, `meetsChord_transport`, and `linked_equivariant_and_free`.
- Step 3 (transversal invariance, line equivalence, Borel domain, and `externalBonahon` application): `transversal_measure_eq`, `lineEquiv`, `onLine_lineEquiv_iff`, `continuous_map_lineEquiv`, `bonahon_crossingSet_measurable`, `upstairs_bonahon_hypotheses`, `upstairs_transversal_eq_bonahon`, and `upstairs_pairing_properties`.
- Step 4 (index-two doubling `D ⊔ T_b D` and downstairs finiteness via `intersectionFundamentalDomain`): `indexTwo_double_transversal`, `indexTwo_pairing_double`, and `GrassmannianYangyang.intersectionFundamentalDomain`.
- Step 5 (descended symmetry, joint continuity, and bilinearity): `pairing_bilinearity` and the concluding assembly in `GrassmannianYangyang.Provider.orientationCoverIntersection`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_cbc90a4da3ad | scope: statement | verdict: pass | campaign/reviews/currents-orientation-cover-statement-v1.md
- 2026-12-14 | reviewer: ctx_2a5b18e63140 | scope: expansion | verdict: fail | campaign/reviews/currents-orientation-cover-expansion-v1.md
- 2026-12-14 | reviewer: ctx_44e13a679953 | scope: expansion | verdict: pass | campaign/reviews/currents-orientation-cover-expansion-v2.md
- 2026-12-14 | reviewer: ctx_66ffc2230040 | scope: expansion | verdict: pass | campaign/reviews/currents-orientation-cover-expansion-v3.md
- 2026-12-14 | reviewer: ctx_5c7976616d56 | scope: acceptance | verdict: pass | campaign/reviews/currents-pair-acceptance-v1.md
