---
id: GE-S3-C2
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-304"
package: density
statement_inputs: [GE-D1-metric, GE-D2-KS, GE-D2-index, GE-D2-cover, GE-D2-return, GE-D1-orbit, GE-D2-radial, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-S3-cross, GE-S2-persist, GE-S3-sequences, GE-X-symplecticReturn, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.persistence
lean_module: GrassmannianYangyang.Frozen.Paper.Persistence
provider_target: GrassmannianYangyang.Provider.persistence
provider_module: GrassmannianYangyang.Provider.Paper.Persistence
layer: paper
lean_fingerprint: n1:0000000055d94e97
---

# GE-S3-C2: Persistence in the C² topology

## Statement

At a smooth metric with a hyperbolic periodic orbit carrying a strict negative index test and an off-orbit transverse homoclinic on the designated oriented surface, these three properties persist for all smooth metrics sufficiently close in C² downstairs, using the fixed pullback if needed.

In particular the continued mark may be tested with the same compact interval and function for all sufficiently close metrics.

## Conventions

C² closeness is imposed on smooth metrics in finitely many relatively compact charts. Use radial identification on the fixed bundle, also after pullback.

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md), [GE-D2-KS](GE-D2-KS.md), [GE-D2-index](GE-D2-index.md), [GE-D2-cover](GE-D2-cover.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Obtain continuation in the chart $C^2$ topology by applying a $C^1$ family continuation argument to any sufficiently fast convergent sequence. Use the same compact variation after the point and period have continued, and pull down the neighborhood on the prescribed orientation cover.

### Step 1: Reduce failure of persistence to a fast sequence of smooth metrics

Justification: On a compact base the chart $C^2$ topology on smooth metrics has a countable neighborhood basis given by uniform coordinate estimates through order two on a finite compact chart cover whose interiors cover the base. The existence of such a cover follows by shrinking finitely many charts. In any other chart on a compact set, finitely many transition charts with derivatives bounded on smaller compact regions transfer these estimates by the chain rule, two derivatives of the coefficient field and derivatives of the fixed coordinate transitions. This proves agreement with the chart topology. If the required eventual marked conclusion fails at $g$ for a prescribed neighborhood $V$ of the marked point-period pair, choose smooth failing metrics $g_j$ with distance to $g$ in these estimates at most $2^{-3j}$. To prove the base-oriented case it therefore suffices to find the required witnesses along every such sequence.

### Step 2: Realize the fast sequence in a jointly $C^1$ geodesic-spray family

Justification: Set $s_j=2^{-j}$ and choose smooth parameter bumps supported in disjoint intervals centered at $s_j$ with width a fixed fraction of $s_j$, equal to one at $s_j$, and taking values in $[0,1]$. Their first derivative bounds are at most a constant times $s_j^{-1}$. Include $g$ outside the intervals and inside the $j$th interval use $g+\chi_j(s)(g_j-g)$. Convexity preserves positive definiteness and every member is smooth in the base. At the parameter accumulation point the coordinate derivatives in space through order two converge to those of $g$ by the $2^{-3j}$ bounds. The parameter derivative of each coordinate field through first spatial order tends to zero by the bump derivative bound. Difference quotients give those parameter derivatives also at zero, since the amplitudes are $o(s_j)$. The geodesic spray is built from the inverse metric and first spatial derivatives, so it is jointly $C^1$ in parameter and phase. A compact base makes every member's spray complete. Apply TauCeti's `contMDiffAt_flowOf_param` at order one to the vertical family of these spray fields. At each parameter, identify the field flow with the metric-spray flow by uniqueness of integral curves. Radial normalization is jointly $C^1$ near unit vectors by positivity of both squared norms. Combining these maps gives the ambient $C^1$ radial flow family on the reference sphere.

### Step 3: Continue the marked return, crossing and strict inequality

Justification: Fix a transverse disk at the original marked point and use the $C^1$ inverse function theorem for the parameterized flow box. The resulting hit coordinates and time are jointly $C^1$ on a common smaller disk. The derivative of the original return has no eigenvalue one by hyperbolicity. Solve the fixed point equation by the $C^1$ implicit function theorem, then take the corrected positive return time, which tends to the original marked time. Hyperbolicity of the nearby derivatives follows from spectral openness. At the marked orbit the contact form's differential has kernel the flow direction and restricts nondegenerately to the transverse disk. The geodesic flow preserves it, and the derivative of the variable return time contributes only a vector in its kernel. Thus the plane return derivative preserves a nonzero area form and has determinant one. Hyperbolicity and determinant one give real distinct stable and unstable eigenlines with nonzero reciprocal eigenvalues. Recenter the section and use the original eigenbasis in all nearby returns. The recentered section and corrected periods satisfy the antecedents of [GE-S3-cross](GE-S3-cross.md). Apply that result to the originally chosen off-orbit point and its transverse branches to continue the crossing. The continued marked point and positive period lie in $V$ eventually. [GE-S2-persist](GE-S2-persist.md) preserves the strict index of the same $b$ under the convergent chart $C^2$ metrics and their nearby radially identified marked points. This produces the witnesses at all sufficiently large $j$, contradicting the selected failing sequence.

### Step 4: Use the fixed pullback for the nonorientable alternative

Justification: The connected orientation cover is fixed. Pullback of the metric is continuous for the chart $C^2$ topology because in lifted charts the projection is the local chart identity, so every compact chart derivative test upstairs is controlled by the corresponding downstairs tests on finitely many lifted chart neighborhoods. Apply Steps 1–3 on the oriented cover to its displayed hyperbolic mark, with its point-period neighborhood, and preimage the resulting chart $C^2$ neighborhood by the downstairs pullback map. This gives the eventual result in the downstairs topology and keeps the actual prescribed pullback at every metric.

## Lean correspondence

Adapt `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:32–82` through a $C^1$ radial flow family induced by a rapidly convergent chart C² sequence. Apply the diagonal interpolation argument at order two in the complete topology of symmetric sections, then read one derivative of the metric to form the jointly $C^1$ spray. The fixed-section argument uses the symplectic flow-box adapter at the base metric and applies the frozen project crossing and index results to the continued mark.

## Open issues

- [filled] Fast interpolation provides a jointly C¹ vertical spray family to the pinned parameter-flow theorem, and the original contact area gives the stable and unstable eigenlines in the recentered section.

## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_aad9ef20ea61 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-selection-and-c2.md
- 2026-12-13 | reviewer: ctx_19723b8cbc1c | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v2.md
