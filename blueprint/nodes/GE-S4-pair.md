---
id: GE-S4-pair
kind: step
status: statement-frozen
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

The simply connected disk projects to the cover by lifting the given universal projection through $x$ at the based lift. Equivalently, lift each based path to the two-sheeted cover and take its endpoint. Path lifting gives surjectivity and local sheets, and two lifts have the same endpoint exactly when related by $H$. The projection is locally isometric for the pullback metric. Thus the canonically oriented cover is a compact hyperbolic quotient with no boundary or cusps. Its Euler characteristic is negative by summing the positive angle defects of a fine geodesic triangulation (total defect $πF-2πV=-2πχ$ since $3F=2E_{edges}$). Its convex core is full since cocompactness puts orbit points within bounded distance along every ray, hence every ideal point is a limit point. The fiber of the universal projection over $o$ is discrete in the second-countable disk and therefore countable. The based deck orbit injects Γ into this fiber by uniqueness of lifts fixing a point. Thus Γ, $H$ and by injectivity of $j$ the upstairs group are countable.

### Step 2: Prove equivariance of the crossing and freeness on linked pairs

Justification: The coefficients in $E$ determine the unordered roots of the monic quadratic with that sum and product. In Klein coordinates $z↦2z/(1+|z|²)$ the ideal circle stays fixed and hyperbolic lines become open chords. Indeed diameters remain diameters, and a circle orthogonal to the boundary with center $u$ satisfies $2u·z=1+|z|²$, hence maps to the line $u·w=1$. The determinant in `currentIntersection` has opposite signs on the two open arcs cut out by the first chord's endpoints. The strict product inequality says exactly that the other two ends belong to different arcs. Equivalently the affine determinant along the second chord has a unique interior zero, lying inside the disk and thus inside the first chord too. The two lines are transverse there. Conversely distinct lines crossing inside have opposite endpoint signs. The crossing varies continuously by solving the nonsingular two-line system locally with ordered roots.

Every `boundary a` permutes the complementary arcs of the two deleted endpoints onto those for their images. By the endpoint compatibility this proves $T_a(\mathrm{linked})=\mathrm{linked}$ even for $a=b$ reversing orientation. The disk deck transformations preserve the lifted metric since the projection is locally isometric and deck transformations and their inverses preserve projected paths and lengths. The given distance formula transports them to hyperbolic isometries. By the closed-disk extension they send each complete line to the unique line with the transformed ends. Thus the crossing is equivariant. If $T_a$ fixes a linked pair, the disk action fixes its crossing, so by $e$ and deck compatibility $a$ fixes a universal lift. Uniqueness of lifts makes the deck transformation the identity, and the based action is free (concatenating a loop with a based path fixes its class only for the trivial loop). This also gives upstairs freeness by injectivity of $j$.

### Step 3: Compare arbitrary upstairs transversals and identify the pairing

Justification: The coefficient map from the compact circle square has compact image, and removing the closed image of the diagonal gives $E$. Hence $E$ is locally compact, second countable and σ-compact. Regular measures here are finite on compact sets, hence σ-finite and in particular `SFinite`. For any two upstairs currents the product $m$ is $T_a$-invariant for $a∈H$ by `Measure.map_prod_map` applied to the two measurable homeomorphisms and the two invariant factors. For Borel upstairs transversals $U,V$, partition $U$ by $U∩T_a^{-1}V$ for $a∈H$. Each point has exactly one matching translate by uniqueness in $V$ and freeness. The images partition $V$ by the reverse argument using $U$. Countable additivity and invariance give $m(U)=m(V)$ without any finiteness assumption on the total product.

Lift a small transversal of the unoriented geodesic foliation in the projectivized tangent bundle of the cover to the disk. Taking ends gives a chart onto an open subset of $E$, with inverse obtained by intersecting the nearby lines with the transversal in the flow box. Restrict each upstairs endpoint measure to such charts. Holonomy preserves lifted ends and changing lifts acts by $H$, giving compatible transverse Radon measures. This operation is continuous since each compactly supported transverse test splits by a finite partition of unity into chart tests extending by zero on $E$.

On the disk the crossing and the two ordered unoriented tangent lines identify linked pairs equivariantly with the off-diagonal fiber product of projective directions. The inverse follows each geodesic to its ends, continuously in Klein coordinates. Passing to the $H$ quotient gives the corresponding fiber product on the cover. Around each crossing choose an evenly covered base box and two small transversal charts so every nearby pair crosses in the chosen lift. In these coordinates the transverse product of [GE-S4-Bonahon](GE-S4-Bonahon.md), Proposition 4.5 (translation pp. 7–8), is precisely the restriction of $m$. Cover the quotient by countably many such charts, subtract earlier charts and lift each Borel piece in its chosen box. Their union is a Borel upstairs transversal, so its mass equals that of the supplied `Dhat` by the partition argument. There is no exchange of the two lines. Thus the finite, continuous symmetric Bonahon pairing, included from nonnegative reals into extended nonnegative reals, gives the upstairs mass with exactly this normalization.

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

The candidate uses the fundamental-group map of the frozen orientation-cover projection to restrict the common disk action. The restriction of a current keeps its measure on the same endpoint space. The formula holds for any Borel fundamental domains upstairs and downstairs. Joint continuity uses the frozen vague topology on the current subspace. The two additivity and scalar identities are evaluated on the underlying product measures, with their finiteness stated in the extended nonnegative range.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_cbc90a4da3ad | scope: statement | verdict: pass | campaign/reviews/currents-orientation-cover-statement-v1.md
- 2026-12-14 | reviewer: ctx_2a5b18e63140 | scope: expansion | verdict: fail | campaign/reviews/currents-orientation-cover-expansion-v1.md
