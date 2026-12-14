---
id: GE-S4-density
kind: step
status: accepted
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:31-52"
package: currents
statement_inputs: [GE-D4-curve, GE-D2-cover, GE-D1-metric, GE-D1-orbit, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-Bonahon, GE-S4-axes]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationCoverCurveDensity
lean_module: GrassmannianYangyang.Frozen.Paper.OrientationCoverCurveDensity
lean_fingerprint: n1:00000000c9dea17b
provider_target: GrassmannianYangyang.Provider.orientationCoverCurveDensity
provider_module: GrassmannianYangyang.Provider.Paper.OrientationCoverCurveDensity
layer: paper
---

# GE-S4-density: Single-curve density downstairs

## Statement

Approximate Jα by wₙĉₙ upstairs. Averaging its deck translate gives (wₙ/2)cₙ→α downstairs with positive weights and individual classes.

For each current α on nonorientable M, the projected individual curves satisfy (w_n/2)c_n→α with w_n>0.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-curve](GE-D4-curve.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Obtain a sequence of weighted single classes upstairs in the common vague topology. Average the deck translate and use the exact full-period projection law. This expands paper/sections/04-currents.tex:31–52.

### Step 1: Interpret the oriented-cover approximation on the shared endpoint carrier

Justification: Lift the universal disk projection through $x$ by lifting based paths to the connected orientation cover. This is onto by path connectedness, and its fibers are precisely the orbits through $j$ by the based path description. Homotopy lifting gives injectivity of $j$. The downstairs group injects into a discrete fiber in the second-countable disk by the free based deck action, hence both groups are countable. The cover is compact since finitely many compact neighborhoods inside evenly covered charts cover the base and each lifts to two compact copies. The pullback metric gives the same disk distances. Restrict $α$ to the subgroup without changing its measure.

Use [GE-S4-Bonahon](GE-S4-Bonahon.md) (`externalBonahon`, Propositions 4.4–4.5) with `Γ := FundamentalGroup Cover x` acting through $j$, so the disk maps are the restrictions of `deck (j γ)`. Write $S$ for the canonically oriented cover and $G$ for this group. Conjugate the indicated interior deck action by $Φ(z)=2z/(1+|z|²)$ to obtain the homomorphism $d_γ=Φ∘P_γ∘Φ^{-1}$ on the Klein disk, where $P_γ$ denotes that interior action. Its coordinate change has inverse $x↦x/(1+\sqrt{1-|x|²})$ and extends by the identity on the ideal circle. Deck maps preserve the lifted metric by preservation of projected path lengths in both directions. Substitution gives
$$
1-|Φ(z)|²=\frac{(1-|z|²)^2}{(1+|z|²)^2},\qquad
\mathrm{coshSq}(Φ(z),Φ(w))=
\left(1+\frac{2|z-w|²}{(1-|z|²)(1-|w|²)}\right)^2.
$$
This is the squared hyperbolic cosine of the supplied Poincaré distance by the double-angle formula, with positive denominators. Hence $d$ preserves `coshSq` and sends geodesic segments to segments. Indeed $Φ$ takes diameters to diameters and orthogonal circles $2u·z=1+|z|²$ to chords $u·x=1$. Each transformation preserves the lifted orientation of $S$ since its projection is unchanged. This holds for the usual disk orientation too, since the two choices differ by a constant sign on the connected disk. A positive-area triple bounds a positively traversed triangle. Its boundary goes edge by edge to the boundary of the image triangle, still positively traversed by orientation preservation, so the determinant of the image differences is positive as required.

The deck action is free by uniqueness of lifts and faithfulness of the based action. For properness, each pair of points of a compact set $F$ has product neighborhoods between which at most one deck element can send a point. For different projections choose disjoint base neighborhoods, and for equal projections take sheets over one connected evenly covered chart. A translate meeting the target sheet sends the whole source sheet there, uniquely by freeness. A finite subcover of $F×F$ gives the required finite set. Cover $S$ by finitely many opens whose closures lie in evenly covered charts, and take one lift of each closure. Their compact union $K$ meets every orbit by transitivity on fibers. Every point thus lies within $R=\max_{k∈K}d_{hyp}(0,k)$ of some translate of zero. For $x_n$ tending radially to any unit $ξ$ choose such translates $y_n$. The formula for `coshSq` gives $0≤1-x_n·y_n≤\cosh(R)\sqrt{1-|x_n|²}$, hence $|x_n-y_n|²≤2(1-x_n·y_n)→0$. Thus $Λ$ is the whole circle and its convex hull contains every disk point by diameters. The core is all of the disk, contains zero in its interior and admits the compact set $K$ above.

Conjugate `upstairs := action.comp j` by $Ψ:E→L$, $Ψ(s,p)=(s/2,-p)$, writing $A_γ$ for that endpoint map and $a_γ=Ψ∘A_γ∘Ψ^{-1}$ for its conjugate. For distinct unit ends $u,v$, the midpoint $x=(u+v)/2$ has norm below one and $q=-uv$ has norm one with $q\bar x=-x$. Conversely choose a unit square root $t$ of $q$. Then $x$ is perpendicular to $t$ and $x±\sqrt{1-|x|²}\,t$ are distinct unit ends with sum $2x$ and product $-q$. Thus the inverse is $(x,q)↦(2x,-q)$ and both maps are continuous. The equation $q\overline{(z-x)}=z-x$ says exactly that $z-x$ is a real multiple of $t$. Hence `onLine` is chord incidence. Since $Φ$ fixes ideal ends, the deck extension and the endpoint compatibility send this chord to the chord of the transformed ends. Applying the inverse gives the incidence equivalence.

Push an invariant regular endpoint measure $μ$ to $μ.map\,Ψ$. Homeomorphisms preserve regularity, conjugacy gives invariance, and the core condition is automatic, giving membership in $C$. The inverse pushforward recovers $μ$. For every compactly supported continuous real test $f$ on $L$, integration after transport equals integration of $f∘Ψ$ before transport, and conversely with $Ψ^{-1}$. Compact supports remain compact, so both maps on currents are continuous for the induced test topologies and commute with positive scaling.

### Step 2: Extract primitive single classes on the cover

Justification: For density, $E$ is the compact image of the circle square under the coefficient map minus the compact image of the diagonal (the roots are determined by the coefficients). Hence it is locally compact and second countable. Exhaust it by nested compact sets with interiors covering $E$. For each set enumerate a countable uniformly dense family of continuous tests supported there, using separability on the compact set, and include a nonnegative compactly supported cutoff equal to one there. At stage $n$ apply the first clause of `externalBonahon` to the pushforward of the restricted $α$ and the neighborhood given by matching the first $n$ tests transported by $Ψ^{-1}$ within $1/(n+1)$. Obtain $w:ℝ_{≥0}$ positive and a closed leaf $l$ with `leaf l ∈ C`. Take the real coercion of $w$ and pull the leaf measure back by $Ψ^{-1}$, so its scalar is exactly $\mathrm{ENNReal.ofReal}(w:ℝ)$. Cutoffs bound the masses of the weighted measures on each compact set uniformly (the finitely many initial terms are finite there by regularity). Sup-norm approximation now gives convergence on every test and hence the required vague convergence.

The stabilizer of $l$ contains a nonidentity element by `closedLeaf`. Its action on the complete line is faithful by freeness and consists of translations since a reversal has a fixed point. Properness applied to compact segments gives finitely many translation lengths in any bounded interval. The least positive translation therefore generates the stabilizer by division with remainder. Its element $γ$ fixes both ends separately. If $c^n=γ$ then $n>0$ and $c$ commutes with $γ$, so preserves its axis. Indeed the forward and backward iterates of an axis point converge to its two ideal ends, and the corresponding iterates of its $c$-image stay at bounded distance, hence have the same limits by the disk estimate above. Thus $c$ is an integral power of $γ$ and $n=1$. This proves `Primitive γ`. Equivariance identifies the countable set of distinct lifted lines bijectively with the range of endpoint translates. Evaluating on Borel sets, inverse pushforward of the restricted counting measure counts precisely that range, once per element. This gives `(closedCurveCurrent hhat x upstreamBoundary).1 γ (up n)` for the pulled-back measure `up n` with representative $γ$, multiplicity $m=1$ and the two fixed ends.

### Step 3: Symmetrize and project the full marked class

Justification: The second-coset action is a homeomorphism on the endpoint carrier, so it sends compactly supported continuous tests to tests of the same kind. Therefore the pushforward of the upstairs sequence converges to the same restricted current, since the limit is invariant under the full downstairs group. Addition of measures and positive scaling preserve coordinatewise convergence of these finite test integrals. Average the original sequence and its translate. By [GE-S4-axes](GE-S4-axes.md), each sum of the two class measures is exactly the class current of the projected parametrized curve under the induced based map. This includes the double multiplicity when the two translates agree. The averaged sequence is therefore the one projected class at each stage, with its original weight divided by two, and converges vaguely to the downstairs current.

## Lean correspondence

The candidate gives positive weights and an approximating sequence of individual closed classes on the connected orientation double cover. The same endpoint measures, acted on through the fundamental-group map of the frozen projection, give the projected closed classes. Each downstairs measure includes the second-sheet translate and its weight is halved. Vague convergence of both sequences uses the frozen current topology on the single endpoint space.

- Provider: `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrientationCoverCurveDensity.lean` (`GrassmannianYangyang.Provider.orientationCoverCurveDensity`).
- Shared Library support modules:
  - `formalization_Yangyang/GrassmannianYangyang/Library/Measures/KleinDisk.lean`
  - `formalization_Yangyang/GrassmannianYangyang/Library/Measures/KleinModel.lean`
  - `formalization_Yangyang/GrassmannianYangyang/Library/Measures/KleinIsometries.lean`
  - `formalization_Yangyang/GrassmannianYangyang/Library/Measures/KleinStabilizer.lean`
  - `formalization_Yangyang/GrassmannianYangyang/Library/Measures/KleinVagueExtract.lean`

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_cbc90a4da3ad | scope: statement | verdict: pass | campaign/reviews/currents-orientation-cover-statement-v1.md
- 2026-12-14 | reviewer: ctx_2a5b18e63140 | scope: expansion | verdict: pass | campaign/reviews/currents-orientation-cover-expansion-v1.md
- 2026-12-14 | reviewer: ctx_66ffc2230040 | scope: expansion | verdict: pass | campaign/reviews/currents-orientation-cover-expansion-v3.md
- 2026-12-14 | reviewer: ctx_cd737e37062c | scope: acceptance | verdict: pass | campaign/reviews/currents-density-acceptance-v1.md
