---
id: GE-S5-displacement
kind: step
status: audited
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · paper/sections/05-selection.tex:18-24"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.displacement
lean_module: GrassmannianYangyang.Frozen.Paper.Displacement
lean_fingerprint: n1:000000004f50637d
provider_target: GrassmannianYangyang.Provider.displacement
provider_module: GrassmannianYangyang.Provider.Paper.Displacement
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-displacement: Asymptotic displacement lower bound

## Statement

The axis gives nT≤2d(x,y)+nB for each n>0 by concatenating translates. Let n tend to infinity to obtain T≤B with no orientability or primitivity restriction.

Here g∈N, x lies on the axis, y starts the lifted competitor of length B, and distance is for the lifted metric.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Let $d$ be the isometry of the frozen metric space and let $d^n$ denote its $n$-fold iterate. Bound the displacement of the competitor's starting point under $d^n$. The triangle inequality then gives the two-connector bound for the axis point. Use the Archimedean property of the real numbers to derive the asymptotic estimate.

### Step 1: The displacement at the competitor's starting point is at most $nL$

Justification: The frozen bound gives $\operatorname{dist}(y,d y)\le L$. For $n=0$, $d^0 y=y$ and the distance and $0L$ both vanish. For the successor use $d^{n+1}y=d^n(d y)$ and the triangle inequality with midpoint $d^n y$. Every iterate of $d$ is an isometry, by induction using that the identity and composites of isometries are isometries. Thus
\[
\operatorname{dist}(y,d^{n+1}y)\le
\operatorname{dist}(y,d^ny)+\operatorname{dist}(d^ny,d^n(d y))
=\operatorname{dist}(y,d^ny)+\operatorname{dist}(y,d y)\le(n+1)L.
\]
The two last bounds are the induction hypothesis and the original one-step hypothesis, respectively. In Lean, `Function.iterate_succ_apply` rewrites the successor in the stated order, and the addition uses the natural cast into $\mathbb R$.

### Step 2: The displacement at the axis point is at most $2\operatorname{dist}(x,y)+nL$

Justification: For any natural $n$ use `dist_triangle4` with the four points $x,y,d^ny,d^nx$ in that order. The frozen axis hypothesis identifies the distance on the left with $nT$. Step 1 bounds the middle summand by $nL$, and the last summand is $\operatorname{dist}(d^ny,d^nx)=\operatorname{dist}(y,x)=\operatorname{dist}(x,y)$. Adding the bounds and collecting the first and last summands yields $nT\le 2\operatorname{dist}(x,y)+nL$, including $n=0$. This is the three-part path estimate of paper/sections/05-selection.tex:18–22.

### Step 3: The finite inequalities force $T\le L$

Justification: If $L<T$, put $a=T-L>0$ and $D=2\operatorname{dist}(x,y)$. Apply `exists_nat_gt` to $D/a$ to get a natural $n$ with $D/a<n$. Multiplication by the positive $a$ gives $D<n a=nT-nL$. Step 2 instead gives $nT-nL\le D$, a contradiction. This is the Archimedean form of the limiting argument in paper/sections/05-selection.tex:23–24. The metric proof applies to any isometry. At the geometric instantiation in [GE-L5.1](GE-L5.1.md), the deck isometry and the distance law supplied by [GE-S5-axis](GE-S5-axis.md) furnish its inputs.

## Lean correspondence

Adapt the induction and the Archimedean contradiction in `GrassmannianEquidistribution.displacement_le_of_axis` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:30–46`) from a group action to the iterates of a given isometric equivalence. The frozen declaration takes a real length bound $L$ and returns the finite inequalities as a separate conjunct. In the original `GrassmannianEquidistribution.period_le_displacement` (same file, lines 93–114), the geometric argument constructing the axis supplies the distance hypothesis. In this project the geometric consumer GE-L5.1 supplies that hypothesis.

`GrassmannianYangyang.Provider.displacement` proves the finite estimate by repeating the one-step displacement bound and applying the triangle inequality. It derives the period bound using the same finite estimate at the Archimedean index.

## Open issues

- [filled] The iteration at zero and the positive-denominator step in the limiting argument are explicit in the proof.

## Review log

- 2026-12-13 | reviewer: ctx_a222261f9c01 | scope: statement | verdict: pass | campaign/reviews/geodesics-bridges-statement-v1.md
- 2026-12-14 | reviewer: ctx_50ef878602fe | scope: expansion | verdict: pass | campaign/reviews/geodesics-displacement-expansion-v1.md
- 2026-12-14 | reviewer: ctx_3db148c2cfd3 | scope: acceptance | verdict: pass | campaign/reviews/geodesics-displacement-acceptance-v1.md
