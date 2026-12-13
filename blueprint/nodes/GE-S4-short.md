---
id: GE-S4-short
kind: step
status: statement-specified
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:274-286"
package: angular
statement_inputs: [GE-D4-intersection, GE-D4-push, GE-D1-area]
proof_inputs: [GE-S4-bigon, GE-S4-actual, GE-S4-lift]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S4-short: Short-crossing mass

## Statement

For ν as in Proposition 4.3 the ordered interior crossing mass P_s is s²i(C_g(ν),C_g(ν)). Each time window has length s, the four orientation weights sum to one and endpoints are null.

With P_s the ν⊗ν mass of ordered initial pairs giving an interior transverse crossing, P_s=s²i(𝒞_g(ν),𝒞_g(ν)).

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D4-push](GE-D4-push.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:274–286).

~~~tex
Let $P_s$ be the $\nu\otimes\nu$ mass of ordered pairs of vectors
whose forward length-$s$ segments cross transversely in their
interiors. Disintegrate the lifted measures along lines. For each
ordered pair of crossing unoriented lines modulo the deck group,
and either orientation of each, the starting times placing the
crossing in the two segments range over intervals of length $s$.
Reversal symmetry gives weight $1/4$ to each of the four orientation
choices. Endpoint times have zero mass by arclength disintegration.
Since every pair of representatives of linked endpoints crosses
once and the lifted crossing is unique, we obtain
\begin{equation}\label{eq:short-crossing}
 P_s=s^2 i(\mathcal C_g(\nu),\mathcal C_g(\nu)).
\end{equation}
~~~

Use [GE-S4-bigon](GE-S4-bigon.md), [GE-S4-actual](GE-S4-actual.md), [GE-S4-lift](GE-S4-lift.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:274-286.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
