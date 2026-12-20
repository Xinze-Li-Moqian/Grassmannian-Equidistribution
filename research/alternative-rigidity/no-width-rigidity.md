# A second argument using two simultaneous trajectories

This is a separate research argument. It addresses exactly the two assertions of Theorem 1.3. It supplies neither a sequence of equidistributed closed geodesics nor density of periodic vectors on the whole conjugate set. For its current level of machine verification see [formalization status](formalization-status.md). The candidate [Section 4](section4-alternative.tex) uses the shorter sequence argument.

Throughout, \(M,g,S,X,\ell,\mathcal P_g,\mathcal K_g,P_g,\mathcal D_g\) have the meanings in [the smooth proof](mathematical-proof.md). The argument uses its §§3–9, **excluding** the witness and support argument. In particular, it uses smoothness on \(\mathcal K_g\), propagation from a constant germ, and \(P_g\subseteq\overline{\mathcal D_g}\) for generic \(g\). We give details of the additional dynamical steps. No spectral or min-max theorem enters these steps.

## 1. What a failure of rigidity would imply

On the fixed reference sphere bundle \(S_*\), use the radial identifications to view each geodesic flow as \(\Phi_t^g\). Consider the simultaneous trajectory relation
\[
 {\cal R}(g)=\{(x,y,\Phi_t^g x,\Phi_t^g y): x,y\in S_*,\ t\in\mathbb R\}.
\]
For an open \(B\subset S_*^4\) the set \(U_B=\{g:{\cal R}(g)\cap B\ne\varnothing\}\) is open by finite-time continuous dependence. Avoid the boundaries of all \(U_B\) for a countable basis. The resulting residual set has the following property at every one of its metrics \(g\)
\[
  g_j\longrightarrow g,\quad a_j\in{\cal R}(g_j),\quad a_j\to a
  \quad\Longrightarrow\quad a\in\overline{{\cal R}(g)}.                 \tag{1}
\]
Indeed every basis neighborhood of \(a\) is hit for all large \(j\), so \(g\in\overline{U_B}\) and hence \(g\in U_B\). The two trajectories must be observed at a common time. There is no bound on those times. One can equivalently use the reference bundle \(S^gM\) at the chosen metric by conjugating with a fixed radial identification.

Take \(g\) also in the residual set of marked approximation from §9 of the smooth proof, and suppose \(\mathcal K_g\ne\varnothing\) and \(\mathcal P_g\ne\{\ell\}\). The fixed metric criterion there implies that \(\mathcal K_g\) contains a nonempty open subset \(W\) disjoint from \(\overline{\mathcal D_g}\), hence with no periodic vectors. On an oriented surface take the positive part of a non-Liouville admissible probability. It is smooth on \(\mathcal K_g\), and has no constant germ there. On a nonorientable surface lift the probability and take an invariant local branch on a smaller ball in \(W\), as in §8 of that proof. The branch has no constant germ, since otherwise the lift and its pushforward would be Liouville.

The differential of this complex function is nonzero somewhere in the ball. Take a real or imaginary part with nonzero differential and shrink the ball to a nonempty open \(W_0\) of regular points. Its real function \(h\) is equal at all orbit endpoints in \(W_0\). If desired, extend to the saturation by \(H(\varphi_t z)=h(z)\). This is well-defined by endpoint invariance, smooth on each translate, and has no critical points there. The saturation is contained in \(\mathcal K_g\) and contains no periodic vectors. A recurrent \(z\in W_0\) exists since Liouville probability is invariant, finite and positive on open sets. Apply Poincaré recurrence for the time-one map to a countable basis. This selection requires only the unperturbed metric.

## 2. From two returns to an open band of tori

The geodesic flow preserves its contact form \(\alpha\), with \(\alpha(X)=1\) and \(\iota_Xd\alpha=0\). Choose an initial transverse disk with coordinates \((u,c)\) such that \(c=H-H(z)\), centered at \(z\). Its flow box has contact form
\[
             dt+A(u,c)\,du+B(u,c)\,dc .
\]
The time independence follows from invariance. The Jacobian \(\partial_uB-\partial_cA\ne0\) since \(d\alpha\) is an area form on the section. Write
\[
   K(u,c)=\int_0^u A(v,c)\,dv+cB(0,0),\qquad
   t'=t+K(u,c),\quad s=B(u,c)-\partial_cK(u,c).
\]
Then \(\partial_us\ne0\), \(s(0,0)=0\), and \(\alpha=dt'+s\,dc\). Dropping the prime, extend the time coordinate by the complete flow. We have a local diffeomorphism at every point of the strip
\[
 F_0:\mathbb R\times(-a,a)\times(-b,b)\to S,\quad
 F_0(t,s,c)=\varphi_t F_0(0,s,c),\quad F_0^*\alpha=dt+s\,dc ,
 \qquad H\circ F_0=H(z)+c .
\]
All the starting points can be taken in \(W_0\). The map need not be injective for long times.

Take \(T_j\to\infty\) with \(\varphi_{T_j}z\to z\) and use the original local inverse at \(z\) to write \(\varphi_{T_j}z=F_0(t_j,s_j,0)\), \((t_j,s_j)\to0\). Set \(P_j=T_j-t_j,\ q_j=-s_j\). Then \(q_j\ne0\) eventually by absence of periodic points, \(q_j/P_j\to0\), and two indices can be chosen with \(|q_i|<a/10\) and \(P_1q_2-P_2q_1\ne0\). Keep these two actual return times fixed and use the inverse chart on \(\varphi_{T_i}F_0(0,0,c)\) to obtain smooth \(P_i(c),q_i(c)\) for \(|c|\) small. The last coordinate is \(c\) by invariance. Both strict inequalities persist.

For each \(i\), on the overlap of the strips,
\[
 F_0(t+P_i(c),s+q_i(c),c)=F_0(t,s,c),\qquad P_i'(c)=-q_i(c).        \tag{2}
\]
To verify this, define \(Y\) by \(\alpha(Y)=0\), \(\iota_Yd\alpha=dH\). The solution is unique on the contact planes and exists since \(XH=0\). The coordinate \(s\) parametrizes \(Y\). At \(s=-q_i(c)\) equality follows from the return. Both sides solve the same differential equation on the connected overlap in \(s\), hence agree there. Comparing the \(dc\) components gives the derivative identity. Equivalently a local coordinate transition that preserves \(c\), the flow and \(dt+s\,dc\) has the form \((t,s,c)\mapsto(t+P(c),s-P'(c),c)\). Uniqueness of this transition on the overlap gives the same identity without a globally defined transverse flow.

With \(P=(P_1,P_2)\), \(q=(q_1,q_2)\) as row vectors, set
\[
       F_1(\theta,c)=F_0(P(c)\theta,q(c)\theta,c)
\]
initially on a slightly enlarged unit square in \(\mathbb R^2\). The small bounds on \(q_i\) keep the square in the strip. Equation (2) identifies the edges with neighborhoods, giving a smooth local diffeomorphism from \(\mathbb T^2\times(-b',b')\), \(\mathbb T^2=\mathbb R^2/\mathbb Z^2\). On this three-dimensional band the transverse term cancels. Indeed
\[
  F_1^*\alpha=d(P(c)\theta)+(q(c)\theta)\,dc
   =P(c)d\theta+\big((P'(c)+q(c))\theta\big)\,dc=P(c)d\theta .
\]
Thus the pullback identity also holds on vectors with a nonzero \(dc\) component. The flow is given by
\[
     
     \varphi_t F_1(\theta,c)=F_1(\theta+t\omega(c),c),
     \quad P(c)\omega(c)=1,\quad q(c)\omega(c)=0 .
\]
The last two scalar equations determine a smooth vector \(\omega(c)\). Its slope is irrational on every layer, since the point at \(\theta=0\) is aperiodic. The slope is constant by the intermediate value theorem. As \(P'=-q\), differentiating \(P\omega=1\) gives \(P\omega'=0\), so \(\omega'=0\) since \(\omega'\) is parallel to \(\omega\). The contact condition fixes the speed as well as the direction.

Since \(P(c)\omega=1\), the row \(P(c)\) lies on an affine line with nonzero tangent \(P'(0)\). Reparametrize by \(I\) with \(I(0)=0\), \(P=P(0)+IP'(0)\). We obtain a local diffeomorphism \(F:\mathbb T^2\times(-r,r)\to S\) satisfying
\[
       \varphi_t F(\theta,I)=F(\theta+t\omega,I),\qquad
       F^*\alpha=\beta(I)d\theta,\qquad \beta(I)=P(0)+IP'(0) .           \tag{3}
\]
Every point of the image belongs to \(\mathcal K_g\). A property of the possible multiple parametrization will be useful. Equality \(F(x,I)=F(y,I)\) implies \(F(x+a,I)=F(y+a,I)\) for **every** \(a\in\mathbb T^2\). This follows by density of the continuous irrational flow, or by uniqueness along straight parameter lines since their images solve the same fixed linear combination of \(X\) and \(Y\) on a layer. No density assertion about the time-one rotation is needed.

## 3. What simultaneous observations force

Fix two points \((x,i),(y,j)\) of the band. For the unperturbed metric, any element of \(\overline{{\cal R}(g)}\) with these initial images has endpoints
\[
                     F(x+c,i),\quad F(y+c,j)                         \tag{4}
\]
for one common \(c\in\mathbb T^2\). Indeed the initial vectors in approximating observations lift near the chosen initial points by the local inverse. On the whole band all unperturbed orbits stay in their layers and have the same frequency. Extract a convergent subsequence of the common translations in the compact torus. This works even if the band covers some of its image several times.

For \(d=(d^\theta,d^I)\in\mathbb R^2\times\mathbb R\), denote by \((x,i)+d\) the point \((x+d^\theta\bmod\mathbb Z^2,i+d^I)\). There is an \(\varepsilon>0\), allowed to depend on these two chosen points, with the following property. If \(\|d\|,\|e\|\le\varepsilon\) and
\[
 F((x+b,i)+d)=F(x+c,i),\qquad
 F((y+b,j)+e)=F(y+c,j)                                             \tag{5}
\]
for common \(b,c\in\mathbb T^2\), then \(d=e\) and \(d^I=e^I=0\). Otherwise take a violating sequence with \(d,e\to0\) and \(b\to b_0,c\to c_0\) after extraction. At the limit the shifts \(b_0,c_0\) give equal images at both points. The translation property after (3) replaces \(c\) in (5) by \(b_0+(c-c_0)\). Both sides now lie in the same chosen inverse chart at each limiting point. Local injectivity makes both vertical displacements zero and both angle displacements agree modulo the lattice. Their small real lifts must agree, a contradiction. This avoids a choice of primitive lattice or a uniform bound on its index.

## 4. One time step and its first variation

For a smooth real function \(f\) on \(M\), let \(g_s=e^{2sf}g\). Use the radial identification from \(S^gM\) to \(S^{g_s}M\) and write \(P_s=\Phi_1^{g_s}\) back on \(S^gM\). For \(v=(\omega,0)\), every compact subband admits a uniformly small lifted step
\[
               P_s F(a)=F(a+v+s Z_s(a)),\qquad
               Z_s\longrightarrow Z\quad\text{uniformly}.           \tag{6}
\]
Here \(a=(\theta,I)\). To justify the lift use the inverse of \(F\) near \(a+v\), take the real difference from \(a+v\) in a small angular chart, and divide by \(s\). The undivided difference is smooth and vanishes at \(s=0\). The integral of its \(s\)-derivative from \(0\) to \(s\) divided by \(s\) gives the continuous extension at zero. The local choices agree wherever the displacements are sufficiently small, since \(F\) is locally injective with a uniform injectivity radius on compact subbands. A finite subcover also suffices to choose the small branches point by point with the same uniform estimate. A global inverse of \(F\) is unnecessary.

The identity needed from the variation is scalar. The base segment starts at a fixed point, is \(g_s\)-unit speed and has \(g_s\)-length one. Writing \(\gamma_s\) for this segment and \(E_g(\gamma_s)=\tfrac12\int_0^1|\dot\gamma_s|_g^2\,dt\), differentiation at \(s=0\) gives \(-\int_0^1 f(\pi F(\theta+t\omega,I))\,dt\) since the speed squared in \(g\) equals \(e^{-2sf}\) along the varying segment. First variation at the \(g\)-geodesic gives also the endpoint pairing with the final unit velocity, with the initial term zero. Radial identification does not change the base endpoint. By (3),
\[
    \beta(I)Z^\theta(\theta,I)
                  =-\int_0^1 f(\pi F(\theta+t\omega,I))\,dt .         \tag{7}
\]
In particular no differentiation of a long-time limit, no twist hypothesis and no estimate for a small divisor is required.

## 5. The discrete estimate

Fix \(L>0\) sufficiently small. For all sufficiently large \(n\), put \(s=L/n\) so that (6) holds on the chosen compact subband. For \(a=(x,i)\) let \(w_0=0\) and
\[
             w_{k+1}=w_k+s Z_s(a+kv+w_k).
\]
If \(K\) bounds \(\|Z_s\|\) on a slightly larger compact subband, induction gives \(\|w_k\|\le ksK\le LK\) for \(0\le k\le n\). Choose \(LK\) less than the subband margin. Thus for the actual perturbed flow
\[
      \Phi_n^{g_s}F(a)=F(a+nv+w_n(a)).
\]
Write \(A_n(a)=n^{-1}\sum_{k<n}Z(a+kv)\). If \(m_Z\) is a uniform modulus of continuity there, telescoping gives
\[
       \|w_n(a)/L-A_n(a)\|\le m_Z(LK)+\sup\|Z_s-Z\| .                \tag{8}
\]
There is no accumulated factor \(n\) after division by \(L\).

For fixed \(a=(x,i)\), \(a'=(y,j)\), make \(L\) small enough that \(LK<\varepsilon\) from (5). For this fixed \(L\),
\[
                         w_n(a)-w_n(a')\longrightarrow0 .           \tag{9}
\]
Indeed on any subsequence choose a further one where \(n\omega\bmod\mathbb Z^2\) and both bounded displacements converge, say to \(b,d,e\). Property (1) at \(g_{L/n}\to g\) puts the limit observation in the closed relation for \(g\). Hence (4) supplies one \(c\), and (5) gives \(d=e\). This proves (9). By (8) the limsup of \(\|A_n(a)-A_n(a')\|\) is at most \(2m_Z(LK)\). The averages are independent of \(L\), so letting \(L\downarrow0\) proves their difference tends to zero.

Take \(y=x\) and integrate in \(x\) against probability Haar measure \(d\theta\). Dominated convergence applies by boundedness of \(Z\). Translation invariance identifies the integral of \(A_n(\cdot,i)\) with that of \(Z(\cdot,i)\) for every \(n\). Thus the vector average \(\int Z(\theta,I)d\theta\) is independent of \(I\). Integrating (7) first in \(\theta\) gives
\[
             m_f(I):=\int f(\pi F(\theta,I))\,d\theta
                    =-\beta(I)\int Z^\theta(\theta,0)\,d\theta .
\]
This is affine in \(I\) for every smooth base test. The band is fixed before \(f\) is chosen. All smallness thresholds for perturbing the metric may depend on \(f\) and on the two fixed initial points.

## 6. Why affine projection averages are impossible

For any \(0<r_0<r\), affineness implies
\[
       m_f(0)=\frac1{2r_0}\int_{-r_0}^{r_0}m_f(I)\,dI .
\]
The pushforward by \(F\) of product volume on this compact subband has bounded density relative to Liouville probability. Cover by finitely many local inverse charts, with Jacobian bounded away from zero after shrinking. The sum of the corresponding bounds works even with multiple sheets. Projecting to \(M\) preserves the inequality against a constant times area probability. Uniform approximation by smooth tests shows that the central torus projection \(\Pi_0(\theta)=\pi F(\theta,0)\) therefore satisfies
\[
                         (\Pi_0)_\#d\theta\le C\,m .                 \tag{10}
\]

Yet \(d\Pi_0\) is singular somewhere. Along a central orbit the angular direction \(\omega\) projects to its unit velocity. An independent angle direction gives a variation by geodesics whose normal component in a parallel frame is a scalar Jacobi solution. A nonzero such solution must change sign by the three-time argument of §3 of the smooth proof, because this orbit belongs to \(\mathcal K_g\). At a zero, or identically if the normal component vanishes, both projected derivatives lie along the velocity. This proves the rank claim, also for a nonorientable surface.

In smooth coordinates about a singular point, a disk of radius \(\rho\) has Haar mass comparable to \(\rho^2\), but its image lies in a strip of length \(O(\rho)\) and width \(o(\rho)\) by differentiability and rank at most one. Its area is \(o(\rho^2)\). Use the compact image of the closed disk in (10) to get a contradiction. This proves uniqueness on the stated residual set. The same cluster argument as in §10 of the smooth proof gives the second conclusion.

## 7. Checks on the scope

* A fixed metric need not have dense periodic vectors on its conjugate region. On a spherical equatorial collar take \(dr^2+a^2\cos^2r\,d\vartheta^2\) with \(a>0\) irrational and period \(2\pi\) in \(\vartheta\). Extend the positive profile smoothly to regular caps outside the collar. Small nonzero inclinations give complete trajectories confined to that collar. In the coordinate \(a\vartheta\) they are ordinary tilted great circles. A full latitude oscillation advances the lifted longitude by \(2\pi\), hence the original angle by \(2\pi/a\). These trajectories are aperiodic and have curvature one along them. The exactly equatorial trajectory is excluded. This example tests the need for (1), without asserting nonuniqueness of admissible probabilities for that metric.
* Recurrence alone gives the strip periods. The contact identity is what forces the **speed** to agree on all tori. An irrational slope alone would only identify the direction.
* Taking the closure of a one-orbit relation would allow a different time shift at each point. It would lose (5). The proof uses a pair and the entire unperturbed band for all times, even if the observation of the perturbed orbit is made only at its endpoints.
* Integer translates need not be dense, even for a continuous irrational flow. Haar integration in §5 is exact at each \(n\). The order of limits is fixed \(L\), then \(n\to\infty\), then \(L\downarrow0\).
* Independent calculations are recorded in [the contact strip notes](sources/torus-band.md) and [a continuous averaging argument](sources/averaging.md). They include a quotient by a finite period group and an averaging approach that are optional in this argument.


The extension to all reversible invariant probabilities is recorded in [the low-mode supplement](distribution-rigidity.md) and §6 of the [English note](local-first-integrals.pdf). It asserts uniqueness for a prescribed marginal whenever a lift exists.

