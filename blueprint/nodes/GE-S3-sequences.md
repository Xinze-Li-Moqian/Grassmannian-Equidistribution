---
id: GE-S3-sequences
kind: step
status: audited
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
provider_target: GrassmannianYangyang.Provider.stableGraphs
provider_module: GrassmannianYangyang.Provider.Paper.StableGraphs
layer: paper
lean_fingerprint: n1:00000000b80a836d
audited_by: milestone-20261214T2149Z-9883c9e6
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

Outline. Solve the forward orbit equation on the Banach space of null sequences with one bounded inverse for the limiting saddle. Perturb the nonlinear equation in the uniform derivative norm and retain a common trapping square.

### Step 1: Invert the linear saddle recurrence on null sequences

Justification: Work in the fixed eigenbasis of the limiting map and the maximum norm. Write $A=\mathrm{diag}(\alpha,\beta)$ with $0<|\alpha|<1<|\beta|$. Let $c_0$ consist of plane-valued null sequences with the supremum norm. The linear operator
$Lx=(x_0^s,(x_{j+1}-Ax_j)_{j\ge0})$
from $c_0$ to $\mathbb R\times c_0$ is invertible. For data $(u,f)$ solve
$x_j^s=\alpha^j u+\sum_{k<j}\alpha^{j-1-k} f_k^s$
and
$x_j^u=-\sum_{k\ge j}\beta^{j-1-k}f_k^u$.
These formulas satisfy the prescribed stable initial coordinate and the recurrence, by canceling successive sums. They are null sequences. For the forward sum, a fixed finite prefix tends to zero geometrically and the remaining terms are bounded by the tail supremum of $f$ times $(1-|\alpha|)^{-1}$. For the backward sum, the whole expression is bounded by the tail supremum times $(|\beta|-1)^{-1}$. The geometric bounds give a finite inverse norm $C$. Uniqueness follows from the homogeneous stable recurrence with zero first coordinate and the homogeneous unstable recurrence, whose nonzero solutions grow.

### Step 2: Use a common contraction at the limiting and nearby maps

Justification: Choose a closed plane square of radius $R>0$ in the interior neighborhood on which the maps are $C^1$. Shrink it so the limiting derivative differs from $A$ by at most $\varepsilon/2$, where $C\varepsilon<1/2$. For all sufficiently large indices the nearby derivatives differ from $A$ by at most $\varepsilon$ throughout this square, by the assumed uniform derivative convergence. For any such map $G$ including the limiting map, set $N_G(y)=G(y)-Ay$. It fixes zero, is $\varepsilon$-Lipschitz on the square by the derivative bound and sends null sequences in the square to null sequences term by term. With prescribed stable coordinate $u$, the iteration on $c_0$ is
$K_{G,u}(x)=L^{-1}(u,(N_G(x_j))_{j\ge0})$.
Its Lipschitz constant in $x$ is at most $q=C\varepsilon<1$. Choose $0<r<R$ small enough that $Cr<(1-q)R$. Then, for $|u|<r$, the iteration maps the closed radius-$R$ ball into itself and its fixed point has norm strictly below $R$, by comparison with zero. Banach's theorem gives a unique fixed point $X_G(u)$ in this closed ball for each such $u$.

### Step 3: Identify the graph by the stated trapped-iterate condition

Justification: By the fixed point equation the first stable coordinate of $X_G(u)_0$ is $u$, and its successive coordinates are the iterates of $G$ on this starting point. Put $w_G(u)=X_G(u)_0^u$. The iterate sequence stays in the closed square and tends to zero by membership in $c_0$. Conversely, for a point in the radius-$r$ square with the stated trapped convergence, its iterate sequence is in the closed ball of $c_0$ and solves exactly the same equation at its first stable coordinate. Uniqueness from Step 2 identifies its unstable coordinate with $w_G$. This gives both directions at the prescribed $R$ and $r$.

### Step 4: Differentiate the fixed point and compare graph derivatives uniformly

Justification: On the open sequence ball let the termwise derivative of $x\mapsto (N_G(x_j))_j$ send $v$ to $(DN_G(x_j)v_j)_j$. The uniform derivative bound makes this a bounded operator on $c_0$. The uniform continuity of $DN_G$ on the compact plane square and the segment integral remainder estimate imply Fréchet differentiability and continuity of this derivative in the supremum norm. Thus the implicit function theorem applies at each fixed point since $I-D_xK_{G,u}$ is invertible with inverse norm at most $(1-q)^{-1}$, by the Neumann series. It gives $X'_G(u)=(I-D_xK_{G,u})^{-1}L^{-1}(1,0)$, and consequently $w_G$ is $C^1$ on $(-r,r)$.

For the limiting map $F$ and nearby map $G_i$, the contraction bound yields
$\sup_{|u|<r}\|X_{G_i}(u)-X_F(u)\|_\infty
 \le C(1-q)^{-1}\sup_{\|y\|\le R}\|G_i(y)-F(y)\|$.
Uniform convergence of derivatives and uniform continuity of $DF$ on the closed square therefore give uniform convergence of the operators $D_xK_{G_i,u}$ at the respective solutions on the entire interval. The identity $A_i^{-1}-A^{-1}=A_i^{-1}(A-A_i)A^{-1}$ with the uniform inverse bound then yields uniform convergence of $X'_{G_i}$ to $X'_F$. Bounded coordinate evaluation gives the two uniform graph limits. At the finitely many early indices where the contraction estimates were unavailable, set the graph equal to the limiting graph. This supplies the requested $C^1$ regularity at every index and preserves the eventual characterization and both limits.

## Lean correspondence

The provider `GrassmannianYangyang.Provider.stableGraphs` adapts the orbit equation, continuation, convergent sequences and graph arguments in `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/{OrbitEquation,Continuation,StableSequences,Graph}.lean` to a Banach parameter. In Steps 1–2 the preconditioned update shifts the stable component forward and corrects the unstable component by the reverse shift divided by the expanding eigenvalue. Its partial derivative agrees with the constant-family derivative in `Saddle.operator_partial_norm`. The implicit function theorem gives a unique small convergent orbit. Local uniqueness of the continued fixed point forces its limit to be zero. Step 3 uses the same uniqueness neighborhood for every parameter and compares the recurrence only inside the chosen disk.

For Step 4, `jets` is the closed subspace of continuous value and derivative pairs on the disk satisfying the derivative identity in the interior. The mean value bound makes evaluation Lipschitz in the base point in operator norm. Joint C¹ evaluation follows from the two continuous partial derivatives. Apply the orbit construction to the limiting map plus the perturbation with its value at zero subtracted. The two given uniform limits give convergence of perturbations to zero in this space. The tube lemma on a smaller closed interval gives uniform convergence of the graph and of its partial derivative in the stable coordinate. Parameters outside the chosen neighborhood are replaced by zero at the finitely many exceptional indices.

## Open issues

- [filled] The perturbation proof uses uniform estimates for each germ and the derivative of the fixed point with respect to its stable coordinate. No differentiability in the sequence index is needed.



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_fbd791b21a55 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-density-and-approx.md
- 2026-12-13 | reviewer: ctx_19723b8cbc1c | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v2.md
