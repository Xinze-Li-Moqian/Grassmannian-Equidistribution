---
id: GE-S4-crofton
kind: step
status: formalized
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:143-160"
package: currents
statement_inputs: [GE-D4-length, GE-D4-curve, GE-D4-L, GE-D1-area, GE-D1-flow, GE-D1-metric, GE-D1-orbit, GE-D1-region, GE-D1-sphere, GE-D4-current, GE-D4-intersection]
proof_inputs: [GE-S4-densityAngle, GE-S4-actual, GE-S5-exist, GE-L5.1, GE-S4-orbit, GE-D1-base, GE-D1-liouville, GE-D4-mass, GE-D1-reverse, GE-D1-sym, GE-D4-push]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crofton
lean_module: GrassmannianYangyang.Frozen.Paper.Crofton
lean_fingerprint: n1:00000000f2d97084
provider_target: GrassmannianYangyang.Provider.crofton
provider_module: GrassmannianYangyang.Provider.Paper.Crofton
layer: paper
---

# GE-S4-crofton: Marked length and self-intersection

## Statement

Integrating the transverse density gives i(c,C_g)=2ℓ_g(c)/π for a minimizing representative and i(C_g,C_g)=2A_g/π. Thus ℓ_g(C_g)=A_g.

Equivalently ℓ_g(c) is the minimum length for every nontrivial class c and ℓ_g(C_g)=A_g.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-length](GE-D4-length.md), [GE-D4-curve](GE-D4-curve.md), [GE-D4-L](GE-D4-L.md).

## Proof

Outline. Use the angular density to integrate out the second line in the actual crossing domain. The remaining integral is the downstairs mass of the measure defining the first current. Apply this to the Liouville measure and to an entire marked traversal (paper/sections/04-currents.tex:119–160).

### Step 1: Integrate the oriented Liouville transverse law on a Borel arclength restriction

Justification: For the same metric, distinct actual lifted geodesics meet at most once by global minimization, and their crossing is transverse and has linked endpoints. A lifted unit-speed first line is injective. Use these facts in the restricted marginal of GE-S4-densityAngle. A partition into half-open short arclength intervals partitions the crossing lines, and each interval meets the prescribed Borel parameter set in a Borel set. The short-arc formula gives zero mass to each subdivision endpoint. On the two oriented branches, integrate the original density |sin θ|/(2π) over θ in (0,π) and (π,2π). Each integral is 1/π. Thus the oriented transverse law on continuous lifted paths has mass ENNReal.ofReal(2/π) times Lebesgue measure of that Borel arclength set. Forgetting orientation adds the two contributions. The child exports this identity for the same actual linked crossing predicate as GE-S4-actual.

### Step 2: Express the ordered pairing by the first measure's mass

Justification: Cover the compact surface by finitely many evenly covered open sets U_k and choose one open injective sheet V_k above each U_k. Set A_k = U_k ∖ ⋃_{j<k} U_j and W_k = V_k ∩ p⁻¹(A_k). The A_k partition the surface, and W = ⋃_k W_k is Borel with exactly one point over each base point. GE-S4-actual replaces the ordered endpoint-pair mass by the transverse product measure on the Borel set of actual linked pairs crossing over W for the two transverse representatives. Both transverse laws are sigma-finite by their frozen transverse predicates. Tonelli and Step 1 give the inner mass ENNReal.ofReal(2/π) times the volume of c⁻¹(W) for almost every first path c. This preimage is Borel by continuity of c. The signed arclength coordinate is already part of that path's unit-speed parametrization.

Apply Tonelli again to the first transverse law and arclength measure. The evaluation map (c,s) ↦ c(s) is continuous for the compact-open topology on real paths. The initial vector is measurable by the transverse predicate, and the geodesic flow is jointly continuous. Thus the product-lift map into the lifted unit sphere is measurable. Its pushforward is the local lift μ of the first finite measure ν, so the remaining integral of volume(c⁻¹(W)) is μ(W × univ).

For each k, evaluate the open-sheet pushforward from the local-lift predicate on the measurable base-footpoint preimage of A_k in the downstairs unit sphere. The base incidence equality holds μ-almost everywhere. Therefore on V_k × univ that measurable condition agrees almost everywhere with the disk coordinate belonging to W_k. The open-sheet identity gives μ(W_k × univ) = ν(baseProjection g ⁻¹' A_k). Summing the disjoint pieces gives μ(W × univ) = ν(univ). The intersection was evaluated in the extended nonnegative range and is finite since ν is finite. The second factor throughout is C_g, and the ordering of the factors is the frozen intersection convention.

### Step 3: Evaluate the two source masses

Justification: For the self-intersection the first measure is $L_g$, whose total mass is $A_g$ by the normalization in [GE-D4-mass](GE-D4-mass.md). For a marked geodesic $\gamma$ of period $T$, [GE-S4-orbit](GE-S4-orbit.md) identifies the class current with the endpoint push of $T$ times the symmetrized orbital probability. Its total mass is $T$. The two orientations each have mass $T/2$, and the marked period includes every traversal, so the same mass formula applies to a power of a primitive orbit. Step 2 yields the finite extended masses corresponding to $2A_g/\pi$ and $2T/\pi$.

### Step 4: Evaluate length and identify the marked minimum

Justification: Convert the finite extended masses to real values and multiply by $\pi/2$ in [GE-D4-length](GE-D4-length.md). Positivity of $\pi$ gives $\ell_g(C_g)=A_g$ and $\ell_g(c)=T$. [GE-S5-exist](GE-S5-exist.md) supplies a closed geodesic in each nontrivial free class. Orient its full traversal and those of its competitors so they represent the same deck transformation. [GE-L5.1](GE-L5.1.md) then identifies $T$ with the minimum in that class. This proves the source's marked interpretation of the two identities.

## Lean correspondence

The provider uses the restricted GE-S4-densityAngle marginal directly for
the arclength preimage of the chosen Borel section. The GE-S4-actual
crossing set uses the same cover and actions. The transverse predicates
identify the initial unit vectors and give the lifted measures. Almost
every first path satisfies the lift and endpoint conditions, and the two
formulations of its crossing section agree almost everywhere for the
second transverse measure. The generic Tonelli lemma integrates that
section and the covering-section lemma recovers the total source mass
from the open-sheet identities.

The two source measures are the area-scaled Liouville probability and
the marked-period-scaled symmetrized orbital probability from
GE-S4-orbit. The pairing formula is evaluated in the extended
nonnegative reals, then converted to the real pairing and multiplied by
π/2 for the current length. GE-S5-exist and GE-L5.1 give the paper's
marked-minimum interpretation. The frozen conclusion already quantifies
over a marked geodesic.

## Open issues

- [filled] The self-intersection calculation uses the local lift on a crossing-point transversal to recover exactly the downstairs mass. The angular marginal counts each crossing with its arclength parameter.
- [filled] The marked branch uses the orbital identification from GE-S4-orbit, which is now a direct proof input.
- [filled] The frozen GE-S4-actual and GE-S4-densityAngle contracts supply the measurable actual crossing set and the Borel arclength marginal used in Steps 1–2. The piecewise lift calculation evaluates the open-sheet pushforward on Borel footpoint restrictions.

## Review log
- 2026-12-13 | reviewer: ctx_d7a69267d556 | scope: statement | verdict: pass | campaign/reviews/currents-crofton-statement-v1.md
- 2026-12-13 | reviewer: ctx_3413e124d64d | scope: expansion | verdict: fail | campaign/reviews/currents-crofton-expansion-v1.md
- 2026-12-13 | reviewer: ctx_df5ab130845d | scope: expansion | verdict: pass | campaign/reviews/currents-measure-and-crofton-expansion.md
- 2026-12-14 | reviewer: ctx_f3ffd1ef903c | scope: acceptance | verdict: pass | campaign/reviews/currents-crofton-acceptance-v1.md
- 2026-12-14 | reviewer: ctx_9eeb7a71dafe | scope: acceptance (helpers CoverSection, CrossingMass) | verdict: pass | campaign/reviews/currents-crofton-helpers-acceptance-v1.md
