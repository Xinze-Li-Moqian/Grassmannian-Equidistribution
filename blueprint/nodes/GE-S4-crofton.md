---
id: GE-S4-crofton
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:143-160"
package: currents
statement_inputs: [GE-D4-length, GE-D4-curve, GE-D4-L, GE-D1-area, GE-D1-flow, GE-D1-metric, GE-D1-orbit, GE-D1-region, GE-D1-sphere, GE-D4-current, GE-D4-intersection]
proof_inputs: [GE-S4-densityAngle, GE-S4-actual, GE-S5-exist, GE-L5.1, GE-S4-orbit]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.crofton
lean_module: GrassmannianYangyang.Frozen.Paper.Crofton
lean_fingerprint: n1:00000000f2d97084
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

### Step 1: Integrate the angle at fixed arclength

Justification: [GE-S4-densityAngle](GE-S4-densityAngle.md) gives the unoriented transverse Liouville measure of crossings of a unit-speed arc in angle and arclength coordinates. Its angular mass is $\int_0^\pi \sin(\theta)\,d\theta/\pi = 2/\pi$, since $-\cos(\pi)+\cos(0)=2$. Thus the pushforward of the crossing measure to the arclength parameter is $2/\pi$ times Lebesgue measure on the parameter interval. The same equality holds after restricting the parameter to a Borel subset. Use countably many short arcs on any complete first line and disjoint arclength restrictions to count each parameter once. The density gives zero mass to the endpoints of the subdivisions. It already adds the contributions of the two orientations of the second line.

### Step 2: Express the ordered pairing by the first measure's mass

Justification: Fix a Borel fundamental domain on the universal cover for the crossing point. [GE-S4-actual](GE-S4-actual.md) identifies the pairing with the transverse product mass of actual crossings of two lifted lines in that domain. For the second current take $C_g$. For a fixed first line $c$, Step 1 gives the inner mass $(2/\pi)\int_{\mathbb R}\mathbf{1}_{W}(c(s))\,ds$ for the domain $W$. Tonelli applies to the nonnegative crossing measure. Integrate this expression in the first transverse law. By the product-lift identity in the endpoint graph, the integral of $\mathbf{1}_{W}(c(s))$ against arclength times the first transverse law is the mass of its invariant lift over $W$. Partition $W$ measurably inside countably many covering sheets, using local lift restrictions on those sheets. Their projected pieces form a measurable partition downstairs because $W$ contains exactly one point in every deck orbit. Summing those restrictions gives the total mass of the first measure downstairs. This computation evaluates the extended intersection mass before conversion to a real number. The domain is applied to a crossing of an ordered pair with the second factor held fixed as $C_g$.

### Step 3: Evaluate the two source masses

Justification: For the self-intersection the first measure is $L_g$, whose total mass is $A_g$ by the normalization in [GE-D4-mass](GE-D4-mass.md). For a marked geodesic $\gamma$ of period $T$, [GE-S4-orbit](GE-S4-orbit.md) identifies the class current with the endpoint push of $T$ times the symmetrized orbital probability. Its total mass is $T$. The two orientations each have mass $T/2$, and the marked period includes every traversal, so the same mass formula applies to a power of a primitive orbit. Step 2 yields the finite extended masses corresponding to $2A_g/\pi$ and $2T/\pi$.

### Step 4: Evaluate length and identify the marked minimum

Justification: Convert the finite extended masses to real values and multiply by $\pi/2$ in [GE-D4-length](GE-D4-length.md). Positivity of $\pi$ gives $\ell_g(C_g)=A_g$ and $\ell_g(c)=T$. [GE-S5-exist](GE-S5-exist.md) supplies a closed geodesic in each nontrivial free class. Orient its full traversal and those of its competitors so they represent the same deck transformation. [GE-L5.1](GE-L5.1.md) then identifies $T$ with the minimum in that class. This proves the source's marked interpretation of the two identities.

## Lean correspondence

Candidate `GrassmannianYangyang.crofton` uses the same auxiliary disk homeomorphism, covering map, deck action, and induced circle and endpoint-pair actions for both factors. Its first two conclusions give the Liouville self-intersection and length. Its marked-curve conclusions give the ordered pairing and the length for the full marked period. GE-S5-exist realizes each nontrivial class and GE-L5.1 identifies the represented period with the minimum in the class.

## Open issues

- [filled] The self-intersection calculation uses the local lift on a crossing-point transversal to recover exactly the downstairs mass. The angular marginal counts each crossing with its arclength parameter.
- [filled] The marked branch uses the orbital identification from GE-S4-orbit, which is now a direct proof input.
- [note] The interfaces of GE-S4-actual and GE-S4-densityAngle need to expose the measurable restricted crossing masses used in Step 2.

## Review log
- 2026-12-13 | reviewer: ctx_d7a69267d556 | scope: statement | verdict: pass | campaign/reviews/currents-crofton-statement-v1.md
- 2026-12-13 | reviewer: ctx_3413e124d64d | scope: expansion | verdict: fail | campaign/reviews/currents-crofton-expansion-v1.md
