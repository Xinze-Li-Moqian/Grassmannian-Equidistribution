---
id: GE-S3-family
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-274"
package: density
statement_inputs: [GE-D2-return, GE-D2-radial, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.smoothReturnFamily
lean_module: GrassmannianYangyang.Frozen.Paper.SmoothReturnFamily
provider_target: GrassmannianYangyang.Provider.smoothReturnFamily
provider_module: GrassmannianYangyang.Provider.Paper.SmoothReturnFamily
layer: paper
lean_fingerprint: n1:000000004a49a8d9
---

# GE-S3-family: Continuation in a fixed section

## Statement

Along a smooth one-parameter family on the oriented surface continue the marked saddle, corrected period and return derivative in a common radial section. Retain hyperbolicity.

The continued hyperbolic mark and return time vary smoothly in a smooth family, and the return maps converge in C¹ on a common smaller disk.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-return](GE-D2-return.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Place the family on the reference sphere by radial normalization, solve for return coordinates on one fixed disk, and continue its nondegenerate fixed point. Use joint regularity of the return germ to obtain the two uniform limits and preserve hyperbolicity.

### Step 1: The moving flows are jointly smooth near the marked orbit in a fixed ambient phase space

Justification: Transport the sphere data along $h(0)=g$ and use the inclusion of $S_gM$ in $TM$. For parameter $s$, normalize an ambient vector $z$ for $h(s)$, apply its metric-spray flow for time $t$, then normalize the result for $g$. On reference unit vectors this is exactly the conjugated flow $\Phi_s(t)=R_{h(s),g}\circ\phi_{h(s)}^t\circ R_{g,h(s)}$. The metric-family hypothesis supplies joint smoothness of the fibrewise quadratic form and of the metric-spray flow. A unit initial vector is nonzero, and the flowed vector remains unit for $h(s)$, so the positive squared norms at both normalizations have smooth reciprocal square roots on neighborhoods of these points. Composition proves joint ambient smoothness near the reference vectors for time both zero and the marked period.

### Step 2: The fixed disk admits jointly smooth local time and disk coordinates

Justification: At the marked vector $p$, choose the angular sphere chart from an orientation of the surface. Its centered read and decode extend smoothly in the ambient tangent bundle. The geodesic flow has nonzero coordinate velocity $v$ at $p$ because its base velocity is the marked unit vector. Complete $v$ to a real linear equivalence $L:\mathbb R\times\mathbb R^2\to B\times\mathbb R$ with $L(1,0)=v$. In chart coordinates $A$ define the disk $S(y)=A^{-1}(A(p)+L(0,y))$ for $y$ near zero. The map $(s,t,y)\mapsto (s,A(\Phi_s(t)S(y)))$ is smooth near the origin by Step 1. Its derivative in $(t,y)$ at zero is $L$, by its time-axis velocity and its disk-axis restriction. The full derivative is therefore invertible. The smooth inverse function theorem yields the read $(s,q)\mapsto (u,y')$ on a product germ about $(0,p)$, with $q=\Phi_s(u)S(y')$ and the converse encoding identity. Restrict at $s=0$ to get a regular flow box $e$ of the original flow with $e.\mathrm{slice}=S$; the germ is realized by an open partial homeomorphism. Both inverse identities identify the section for nearby parameters as the same disk.

### Step 3: The original disk carries a smooth joint hit map and time

Justification: Let $T=a.\mathrm{period}$. For $(s,y)$ near $(0,0)$ take the read $(u,z)$ of $q=\Phi_s(T)S(y)$. At $(0,0)$ one has $q=p$ by marked periodicity and the read is $(0,0)$. Set $F(s,y)=z$ and $\tau(s,y)=T-u$. The decode identity gives $\Phi_s(u)S(F(s,y))=\Phi_s(T)S(y)$, so the flow law gives $S(F(s,y))=\Phi_s(\tau(s,y))S(y)$. Radial transport gives the precise hit identity in the frozen statement. Composition with the smooth read proves joint smoothness of $F$ and $\tau$. At parameter zero, $F(0,\cdot)$ is the projected return of $e$ at $T$ as a germ, so $e$ satisfies the required regular differentiable return-chart condition.

### Step 4: The continued fixed point is smooth and hyperbolic

Justification: The derivative $D_yF(0,0)$ has no eigenvalue $1$, since its complex multipliers are among those of the marked hyperbolic return in the chart $e$. A real kernel of $I-D_yF(0,0)$ would also give a complex eigenvector at $1$. The smooth implicit function theorem for the fixed point equation gives $x(0)=0$ and $F(s,x(s))=x(s)$ near zero. Evaluating the hit identity on this graph yields closure at $T_s=\tau(s,x(s))$, which stays positive by its continuity and $T_0=T>0$. Recenter the nearby flow boxes at $x(s)$ by translating their disk coordinates. In the recentered chart the return germ at the corrected period is $y\mapsto F(s,x(s)+y)-x(s)$. Indeed changing the fixed flight time from $T$ to $T_s$ changes only the time component of the read, by the flow-box identity, and recentering subtracts $x(s)$ from the disk component. Its derivative $D_yF(s,x(s))$ varies continuously and is hyperbolic near zero by openness of the spectral condition. Chart-transition conjugacy identifies these multipliers with those in every regular return chart. Radial conjugacy then gives hyperbolicity of the actual marked return for $h(s)$ at $T_s$.

### Step 5: Both uniform limits hold on one smaller disk

Justification: Joint smoothness gives an open product neighborhood of $(0,0)$ on which both $F$ and the joint derivative are continuous. On this neighborhood the chain rule identifies the partial derivative with the joint derivative composed with the continuous linear injection of the disk factor. Choose a small closed disk $U$ about zero inside the disk part, hence compact and a neighborhood of zero. For either jointly continuous map $G(s,y)$, namely $F$ or $D_yF$, the difference $G(s,y)-G(0,y)$ is continuous on the product germ and vanishes at $(0,y)$ for every $y\in U$. For a given tolerance, compactness reduces the resulting neighborhoods in $U$ to a finite cover, and intersecting their parameter neighborhoods gives the tolerance simultaneously on $U$. This proves the asserted uniform limits on the same disk.

## Lean correspondence

Port the radial normalization and angular chart construction from the original `RadialFamily.lean:48–59` and `TransverseDisk.lean:38–57`. Port the parameter inversion from `Dynamics/StableManifold/Existence.lean:37–86` at smooth order, preserving both inverse germs and its constant disk. Adapt `Dynamics/StableManifold/Periodic.lean:53–99` to the original disk and general nondegeneracy. Port the derivative and spectral continuity argument from `Dynamics/StableManifold/Variation.lean:32–59` and apply it on a compact smaller disk as well as at the moving fixed point.

## Open issues
- [filled] Jointly smooth coordinates retain the original slice and the full return-time germ, and compactness supplies the two uniform limits. The proof uses absence of the multiplier $1$ directly. The symplectic-return input is unused in this route.

## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
- 2026-12-13 | reviewer: ctx_df98eff1c1fb | scope: expansion | verdict: pass | campaign/reviews/density-expansion-ports-v1.md
- 2026-12-13 | reviewer: ctx_5b05d362db7f | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v1.md
