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

Outline. Sending linked hyperbolic lines to their unique crossing and ordered tangent lines gives a deck-equivariant homeomorphism, with inverse given by the complete geodesics through these directions. In lifted transverse boxes the product measure on endpoint pairs is the transverse product of Prop. 4.5, p. 8. Partition into countably many disjoint Borel pieces subordinate to these boxes and use GE-S4-domain to descend. Thus the two pairings agree, including both orders of a self-crossing.

Reference argument (paper/sections/04-currents.tex:31–57).

~~~tex
For clarity, these two facts pass to a nonorientable $M$ as follows.
Regard a downstairs current $\alpha$ as an upstairs current
$J\alpha$ on the same boundary-pair space for the index-two subgroup
of the orientation cover $\widehat M$. If $w_n\widehat c_n\to
J\alpha$ is a single-curve approximation upstairs and $\tau$ is
the deck involution, then
\[
 \frac{w_n}{2}\bigl(\widehat c_n+\tau_*\widehat c_n\bigr)
   \longrightarrow J\alpha .
\]
Here the action on currents is independent of the choice of lift of
$\tau$ to $\widetilde M$. For the projected parametrized curve $c_n$,
$Jc_n=\widehat c_n+\tau_*\widehat c_n$. Indeed, the stabilizer of
an axis acts faithfully on it by translations, since fixing a point
is impossible for a nonidentity deck transformation. This subgroup
of translations is discrete by proper discontinuity and hence cyclic.
For a two-sided primitive curve the stabilizer lies in the index-two
subgroup, so the axes split into two orbits of that subgroup.
For a one-sided primitive curve they form a single orbit, and a
closed lift traverses the primitive curve downstairs an even number
of times. The two terms then agree and supply the factor of two.
Thus $(w_n/2)c_n\to\alpha$. Also
\begin{equation}\label{eq:double-intersection}
 i_{\widehat M}(J\alpha,J\beta)=2i_M(\alpha,\beta)
\end{equation}
by taking two translates of a fundamental domain. This gives the
assertions about the pairing downstairs.
~~~

Use [GE-S4-domain](GE-S4-domain.md), [GE-S4-Bonahon](GE-S4-Bonahon.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:52-57.

## Lean correspondence

The candidate uses the fundamental-group map of the frozen orientation-cover projection to restrict the common disk action. The restriction of a current keeps its measure on the same endpoint space. The formula holds for any Borel fundamental domains upstairs and downstairs. Joint continuity uses the frozen vague topology on the current subspace. The two additivity and scalar identities are evaluated on the underlying product measures, with their finiteness stated in the extended nonnegative range.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_cbc90a4da3ad | scope: statement | verdict: pass | campaign/reviews/currents-orientation-cover-statement-v1.md
