---
id: GE-S3-sequences
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:276-298"
package: density
statement_inputs: [GE-D2-return]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.stableGraphs
lean_module: GrassmannianYangyang.Frozen.Paper.StableGraphs
lean_fingerprint: n1:00000000b80a836d
---

# GE-S3-sequences: Stable and unstable graphs with parameters

## Statement

In the space of null sequences solve the stable recurrence forward and unstable recurrence backward. Invert the derivative at the saddle and apply the implicit function theorem, also to the inverse return.

For a hyperbolic saddle fixed point of a planar local C^1 diffeomorphism, the local stable and unstable arcs of nearby recentered germs vary continuously in C¹ on a common smaller domain.

## Conventions

Recenter each germ at its continued fixed point. In one fixed eigenbasis of the original derivative write DF(0) = diag(a,b) with 0 < |a| < 1 < |b|. Use the max norm. On a common disk require uniform convergence of the maps and first derivatives. Nearby derivatives need not be diagonal. In a smaller square take the graph over the original stable axis of points whose forward iterates stay in the larger closed square and tend to zero. Apply the same statement to inverse germs with the axes exchanged for the unstable graph. Shrink both domains to the smaller common radius (paper/sections/03-conjugate-points.tex:274–298).

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:276–298).

~~~tex
For continuity of the stable arcs in the $C^1$ topology, we use
the sequence construction of \cite[Sections~2--3]{AbbondandoloMajer}.
Recenter each return $\Phi$ at the continued fixed point. Write
$c_0$ for the space of null sequences $x=(x_j)_{j\ge0}$ in the
section coordinates, with the supremum norm.

On a neighborhood of zero in $c_0$ consider the map
\[
 x\longmapsto\bigl(\operatorname{pr}^s x_0,\,
                   (x_{j+1}-\Phi(x_j))_{j\ge0}\bigr)
\]
where $\operatorname{pr}^s$ projects onto the original
stable space $E^s$ along the unstable space. The map into
$E^s\times c_0$ is $C^1$ jointly in $x$ and the $C^1$ map $\Phi$
fixing zero, by uniform continuity of $D\Phi$ on a closed disk.
At the original return and the zero sequence the derivative in $x$
is invertible. One solves the stable recurrence forward from the
prescribed stable component and the unstable recurrence backward
from infinity, with geometrically summable bounds in both directions.
Setting the sequence component of the image to zero, the implicit
function theorem gives the local stable arc of initial points, varying
continuously in $C^1$. Apply the same argument to inverse returns
for the unstable arc.
~~~

The source argument is located at paper/sections/03-conjugate-points.tex:276-298.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Saddle.stable_sequences` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/StableSequences.lean:25` at `836d63c`.
- Import `GrassmannianEquidistribution.Saddle.stable_graph` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Graph.lean:54` at `836d63c`.
- Import `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.Periodic.flipped_saddle` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Reverse.lean:83` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
