---
id: GE-S3-cross
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:300-304"
package: density
statement_inputs: [GE-D2-KS]
proof_inputs: [GE-S3-family, GE-S3-sequences]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.persistentCrossing
lean_module: GrassmannianYangyang.Frozen.Paper.PersistentCrossing
provider_target: GrassmannianYangyang.Provider.persistentCrossing
provider_module: GrassmannianYangyang.Provider.Paper.PersistentCrossing
layer: paper
lean_fingerprint: n1:00000000e0af5256
---

# GE-S3-cross: Persistence on the chosen branches

## Statement

Finite time transport of the local arcs and an implicit transverse crossing give an intersection that remains off the continued orbit.

For C¹-close local returns and transported arcs, the continued intersection remains transverse in a section disjoint from the periodic orbit.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use the given recentered periodic section family to describe each specified branch by a varying local graph, then solve the crossing equation and exclude the full continued orbit.

### Step 1: Establish branch coordinates at the specified homoclinic point

Justification: The assumed periodic section data give jointly $C^1$ returns on the recentered sections. They fix zero for nearby parameters, and the derivative of the return at parameter zero is a diagonal saddle. Solve the forward graph equation by the stable sequence construction for a jointly $C^1$ family on one small disk. Finite hits from a neighborhood of $q$ to that disk exist by the forward approach assumption, and their hit maps stay jointly $C^1$ by the section coordinates and the finite-time flow. The resulting stable branch near $q$ is the zero set of a $C^1$ scalar normal function, obtained by subtracting the stable graph coordinate from the transported unstable coordinate. The identification is of the selected weak immersed branch: the trapped orbit tails imply uniform forward approach, and conversely the weak branch curves have tails inside the trapping neighborhood. For the unstable branch apply the same construction to the reversed flow and swapped saddle axes. The reversed return derivative exchanges the stable and unstable eigenspaces of the inverse; both branch constructions therefore apply at the given $q$.

### Step 2: Continue a simple zero and recover the designated transverse witnesses

Justification: The initial transversality witness gives a tangent to the unstable branch with nonzero derivative under the stable normal. Use the unstable regular chart to represent that direction by a straight arc in its branch sheet: differentiate the given curve in the chart, and take its first two coordinates with normal component zero, since the curve lies on the unstable sheet. The derivative of the stable normal on the resulting arc is the original nonzero derivative. The arc and stable normal are jointly $C^1$ in parameter and arc coordinate and their composition vanishes at $(0,0)$. The scalar implicit function theorem gives a $C^1$ root coordinate $r(s)$ near zero with $r(0)=0$ and derivative in the arc coordinate still nonzero. Evaluate the unstable arc at $r(s)$ to get $z(s)$, with $z(0)=q$ and continuity at zero. For nearby parameters the point is on both prescribed weak branches, since the stable normal vanishes and the unstable arc stays in its sheet. The stable normal annihilates the stable branch tangents and the shifted unstable arc has nonzero derivative under that normal, giving the required nearby transversality.

### Step 3: Exclude the full continued periodic orbit

Justification: The moving period $T(s)$ is positive and eventually smaller than $T(0)+1$. For every time $t\in[0,T(0)+1]$, the original orbit point is distinct from $q$. Joint continuity of the moving orbit at $(0,t)$ and continuity of $z$ give a product neighborhood on which the points are distinct, since the diagonal in the Hausdorff phase space is closed. Compactness of the interval gives eventual separation simultaneously for all its times. Any time on the continued periodic orbit is equivalent to one in $[0,T(s))$, so $z(s)$ is off the entire orbit. Together with Step 2 this gives the exact eventual conclusion.

## Lean correspondence

Adapt the two branch constructions and transversality calculation in `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/BranchGraph.lean`, `Tangent.lean`, `Crossing.lean` and the period compactness argument in `Homoclinic.lean:41–65`. The provider must exhibit the continuous crossing graph.

## Open issues

- [filled] Exclude the entire continued orbit using a compact time window, including when the chosen period is nonprime.
- [note] The v1 generic crossing statement already assumes a recentered periodic section family. Its proof uses a jointly C¹ graph construction; the separately stated smooth-metric family and sequence-specialized graph do not supply this input.



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: fail | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_83eb2eb00707 | scope: statement | verdict: pass | campaign/reviews/density-crossing-statement-v3.md
- 2026-12-13 | reviewer: ctx_a8e9ef54f790 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-dynamics-ports-v1.md
- 2026-12-13 | reviewer: ctx_19723b8cbc1c | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v2.md
