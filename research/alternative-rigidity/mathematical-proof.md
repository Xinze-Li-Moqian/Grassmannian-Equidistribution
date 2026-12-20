# A smooth proof of generic measure rigidity

This note gives the full argument for the candidate [Section 4](section4-alternative.tex). It includes the parts of Sections 2 and 3 on which that section depends. The only specialized theorem taken as an input on the main route is the smooth-test statement of [Li–Staffa, Theorem 1.1](https://arxiv.org/pdf/2205.13694v3#page=1). The last two sections give other ways to supply, or avoid, that input. The distinction between the mathematical proof and its formalization is recorded in [the verification table](formalization-status.md).

## 1. Statement and quantifiers

Let \(M\) be a connected closed smooth surface, possibly nonorientable. Use the \(C^\infty\) topology on the space \(\mathcal G\) of smooth Riemannian metrics. Write \(S=S^gM\), \(\pi:S\to M\), \(\varphi_t=\varphi_t^g\), \(X=\partial_t\varphi_t|_{t=0}\), and \(R(x,v)=(x,-v)\). Write \(m=d\mathrm A_g/\mathrm A_g\) for area probability, and \(\ell=\bar\mu_g\) for Liouville probability. In a local orthonormal frame \(d\ell=dm\,d\theta/(2\pi)\). It is invariant under \(\varphi_t\) and \(R\). Define
\[
 \mathcal P_g=\{\mu\in\operatorname{Prob}(S):
 (\varphi_t)_\#\mu=\mu\ \text{for all }t,\quad
 R_\#\mu=\mu,\quad \pi_\#\mu=m\}.
\]
Thus \(\ell\in\mathcal P_g\). Let \(\mathcal K_g\) consist of vectors whose complete geodesic has a conjugate pair, and let \(\mathcal C=\{g:\mathcal K_g\ne\varnothing\}\). Membership does not require the footpoint to belong to a conjugate pair. Both \(\mathcal K_g\) and \(\mathcal C\) are open by the strict Jacobi sign test in §3. The former is flow and reversal invariant.

A marked orbit is a pair \((p,T)\) with \(T>0\), \(\varphi_Tp=p\). Include repeated traversals. For a sequence \((p_j,T_j)\) denote the corresponding unit-speed base curves by \(\gamma_j\). Put
\[
 \lambda_j=\frac{1}{2T_j}\int_0^{T_j}
    (\delta_{\varphi_t p_j}+\delta_{R\varphi_t p_j})\,dt,\qquad
 \mu_N=\frac{\sum_{j=1}^N T_j\lambda_j}{\sum_{j=1}^N T_j}.
\]
Then \(\pi_\#\mu_N\) is the cumulative arclength probability. We prove that on a single residual subset of \(\mathcal C\)
\[
 \mathcal P_g=\{\ell\},\qquad
 \forall ((p_j,T_j))_j,\quad
       \pi_\#\mu_N\rightharpoonup m\ \Longrightarrow\
       \mu_N\rightharpoonup\ell .
\]
The second conclusion does not assert the existence of a sequence. The proof below uses existence as an independent input for the first conclusion.

## 2. The roles of three measures

Fix \(g\) with one sequence whose projections converge to \(m\). The compact metrizable space \(S\) has a compact metrizable space of probabilities, so some subsequence converges weakly to \(\rho\). Flow invariance follows from periodic integration and \(R\varphi_t=\varphi_{-t}R\), and reversal invariance follows from symmetrization. Testing against continuous functions after composition with each fixed flow map, with \(R\), and with \(\pi\) proves \(\rho\in\mathcal P_g\).

Let \(P_g=\operatorname{Per}(g)\) be the periodic vectors. Both lifts of every curve lie in \(P_g\), so \(\mu_N(\overline{P_g})=1\). Portmanteau for this closed set implies \(\rho(\overline{P_g})=1\). By the support inclusion proved in §5 below,
\[
             \mathcal K_g\subseteq\operatorname{supp}\rho
                         \subseteq\overline{P_g}.
\]
This also proves density in the relative open set \(\mathcal K_g\). One cannot project this argument backwards from full support on the base. Nor is convergence of the masses of arbitrary open sets required. A countable union of projected smooth curves lies in an open set of arbitrarily small area, although every prefix gives that open set mass one.

From now on \(\mu\) denotes **any** admissible probability. We will not assume it is an orbit limit. At the end we return to a completely arbitrary sequence and all its cluster probabilities. This distinction is essential for uniqueness.

## 3. Three times along a conjugate orbit

Write \(K_g\) for Gaussian curvature. In a parallel normal frame along \(\gamma_z\) the scalar equation is
\[
       j''(t)+K_g(\gamma_z(t))j(t)=0.
\]
For time \(s\) take the fundamental solutions \(A,B\) with initial data \((1,0),(0,1)\), respectively. The normal variation of the initial direction gives \(B\). A conjugate pair occurs exactly when some \(B\) is negative at a later time, since its zeros are simple and it is initially positive to the right. Continuous dependence on \(z\) and \(g\) in \(C^2\) proves the asserted openness.

At the first zero \(t>s\) of \(B\), \(B'(t)<0\), and \(AB'-A'B=1\) gives \(A(t)<0\). Choose \(t_-<t<t_+\) close enough, with \(s<t_-\), so that \(A_\pm<0\), \(B_->0>B_+\). Elimination of \(j'(s)\) gives
\[
       (A_- B_+- B_-A_+)j(s)-B_+ j(t_-)+B_-j(t_+)=0.
\]
All three coefficients are positive. Thus every nonzero real solution takes both signs on \(E=\{s,t_-,t_+\}\). Indeed, vanishing at \(s,t_-\) already forces both initial data to vanish.

On an oriented surface let \(V\) generate positive fiber rotations and \(H=[V,X]\). The frame equations \([X,V]=-H,\ [X,H]=(K_g\circ\pi)V\) give, for
\[
 z_t=\varphi_tz,\qquad Y_t(z)=(D_z\varphi_t)^{-1}V(z_t),
 \qquad \xi_t=((D_z\varphi_t)^{-1})^*\xi,
\]
that \(j(t)=\xi(Y_t)=\xi_t(V(z_t))\) solves the scalar equation and \(j'(t)=-\xi_t(H(z_t))\). If \(\xi\ne0\) annihilates \(X(z)\), this solution is nonzero, since \(\xi_t\) annihilates \(X(z_t)\) at all times. The same positive dependence holds for the three vectors \(Y_t\). No choice of periodic normal frame is needed.

## 4. A smooth first integral on the conjugate region

### Modes and the weak equation

First suppose \(M\) oriented. Identify a smooth function with its distribution relative to \(\ell\). Complex pairing is bilinear. If \(P_k\) projects to the mode \(e^{ik\theta}\), then \(\mu_k(\psi)=\mu(P_{-k}\psi)\). Smooth tests and all their derivatives have rapidly decreasing modes by repeated integration by parts in the rotation variable. Thus the following sums define distributions. Disintegrating \(\mu\) over \(m\), the local expression of \(\mu_k\) is \(a_k(y)e^{ik\theta}\) relative to \(\ell\), with
\[
 a_k(y)=\int e^{-ik\vartheta}\,d\mu_y(\vartheta),\qquad |a_k|\le1
 \quad\text{for almost every }y.
\]
Projection gives \(\mu_0=1\) and reversal kills odd modes. Put
\[
         u=\sum_{k\ge1}\mu_k,\qquad F=1+2u.
\]
Then \(u_0=u_1=0\) and \(\mu=1+u+\bar u\), where \(\bar u(\psi)=\overline{u(\bar\psi)}\). In particular \(2\operatorname{Re}u\) denotes the real part of a distribution multiplied by two. It need not evaluate to \(2\operatorname{Re}(u(\psi))\) on a complex test.

The vector field \(X\) takes mode \(k\) into modes \(k-1,k+1\), by its expression in an oriented orthonormal frame (the horizontal velocity and connection term are linear in \(v\)). This extends to distributions by transposition using Liouville invariance. Thus \(Xu\) has only strictly positive modes, since \(\mu_1=0\). The conjugate has only strictly negative modes. As \(X1=0\) and \(X\mu=0\), the sum is zero and hence \(Xu=XF=0\). For any smooth test \(\psi\) and real \(T\), the smooth test \(\int_0^T\psi\circ\varphi_t\,dt\) has derivative under \(X\) equal to \(\psi\circ\varphi_T-\psi\). This proves distributional invariance for every \(T\) without differentiating a distribution pointwise.

### Smoothness

[Bohr–Lefeuvre–Paternain, Corollary 4.2, p. 19](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19) applies to complex transport distributions on a closed oriented surface. Here the right hand side \(Xu\) is zero, the negative modes vanish, and the two low modes are smooth. The conclusion is smoothness off the set of directions whose complete geodesics have no conjugate points. One may equally apply their nonnegative projection to \(\mu\) and subtract its smooth zeroth mode. We prove the needed special case directly.

Use flow coordinates \((r,x)\) near \(z\in\mathcal K_g\), with \(X=\partial_r\), \(x\in\mathbb R^2\). Liouville probability has density \(b(x)>0\) there. A compactly supported test with zero \(r\)-integral for every \(x\) is the \(r\)-derivative of a compactly supported test. It follows, by using a fixed compactly supported \(\alpha\) of integral one in \(r\), that \(u(\psi)=h(b\int\psi(r,\cdot)\,dr)\) for a distribution \(h\) on the transverse disk.

Take \(E\) from §3. Near \(z_t\) let \(x_t=x\circ\varphi_{-t}\) and \(r_t=r\circ\varphi_{-t}\). For a unit covector \(\omega\in(\mathbb R^2)^*\), the nonzero covector \((dx_z)^*\omega\) kills \(X\). Thus
\[
       \min_{t\in E}\langle\omega,\partial_\theta x_t(z_t)\rangle<0
\]
in positively oriented angular charts at the three points. By compactness the minimum is at most \(-2c\) uniformly for some \(c>0\). Shrink the original box so the relevant derivatives in each image vary by less than \(c\). Take a transverse cutoff \(\chi=1\) near \(x(z)\) and a time cutoff \(\alpha\) as above supported inside the box.

For \(|\xi|\ge1\), take a minimizing time at \(\omega=\xi/|\xi|\) and transport the test \(\alpha\chi e^{-i\langle\xi,x\rangle}\). Then
\[
 \widehat{\chi b h}(\xi)=
 \sum_{k\ge1}\int a_k(y)\alpha(r_t)\chi(x_t)
              e^{i(k\theta-\langle \xi,x_t\rangle)}\,d\ell(y,\theta).
\]
The derivative of the phase in \(\theta\) is at least \(k+c|\xi|\). Dividing the phase by \(k+|\xi|\) bounds all its positive order angular derivatives uniformly and bounds the first one away from zero. Integrate by parts in \(\theta\) only. The factor \(a_k(y)\) is bounded independently of \(k\) and is never differentiated. The remaining amplitude is smooth with uniform bounds, since there are just three times. For any integer \(N\ge2\),
\[
       |\widehat{\chi b h}(\xi)|\le C_N\sum_{k\ge1}(k+|\xi|)^{-N}
              \le C'_N(1+|\xi|)^{1-N}.
\]
Fourier inversion gives smoothness, since \(b>0\). The local representatives agree on overlaps by equality of distributions. On the invariant open set \(\mathcal K_g\), \(Xu=0\) now holds pointwise and integration along trajectories gives \(u(\varphi_tz)=u(z)\) for all \(t\). The formal proof uses the equivalent smooth wave front argument, with all the cone estimates proved internally. It does not use an analytic wave front theorem.

## 5. Support inclusion without an additional regularity theorem

For \(z\in\mathcal K_g\setminus\operatorname{supp}\mu\), the entire orbit is in that open gap by invariance. In an oriented angular rectangle contained in the gap, the conditional measures \(\mu_y\) give the indicated angular interval mass zero for almost every \(y\). Abel summation in the angle gives the completion
\[
 F_r(y,\theta)=\int\frac{1+r e^{i(\theta-\vartheta)}}{1-r e^{i(\theta-\vartheta)}}\,d\mu_y(\vartheta),
 \qquad 0<r<1 .
\]
Mode decay on tests gives \(F_r\to F\) distributionally. On a smaller angular interval the denominator stays uniformly away from zero for conditional almost every angle as \(r\uparrow1\). The imaginary part of the integrand tends to \(\cot((\theta-\vartheta)/2)\), with angular derivatives converging uniformly away from the diagonal. Consequently
\[
 -V\operatorname{Im}F=\int \tfrac12\csc^2((\theta-\vartheta)/2)\,d\mu_y(\vartheta)
 \ \ge\ \tfrac12
\]
as distributions on that smaller rectangle. In \(\mathcal K_g\) the left side is smooth by §4, hence the inequality is pointwise by full support of \(\ell\). The paper's sharper bound \(1\) follows by pairing opposite angles. The weaker bound suffices here.

For \(h=\operatorname{Im}F\), invariance gives \(dh_z(Y_t)=Vh(z_t)\). At the three times of §3 every term is strictly negative, contradicting the positive dependence. This proves \(\mathcal K_g\subseteq\operatorname{supp}\mu\) in the oriented case. The cover argument of §8 proves it without orientation. The proof of regularity does not require density of periodic vectors or support inclusion.

## 6. A first-order obstruction at a marked return

For a mark \((p,T)\) choose a small transverse disk \(\Sigma\) at \(p\). In flow coordinates \((r,x)\) centered at \(p\) the disk is \(r=0\). For \(z\) in a small open subset of \(\Sigma\) about \(p\), the time
\[
        \tau(z)=T-r(\varphi_Tz)
\]
is positive and smoothly selects the unique intersection near time \(T\). Thus \(\Phi(z)=\varphi_{\tau(z)}z\) maps to \(\Sigma\) and fixes \(p\). It need not be a first return. In tangent coordinates,
\[
 D_p\Phi(\zeta)=D_p\varphi_T(\zeta)+X(p)\,d\tau_p(\zeta).
\]
The transverse derivative identifies with the induced linear map on \(T_pS/\mathbb RX(p)\). Write \(\mathcal D_g\) for points admitting at least one mark for which \(D_p\Phi-I\) is invertible. The definition is independent of disk, and translating \(p\) along its trajectory conjugates the induced maps. If the primitive derivative has eigenvalue \(1\), so does every positive power. The converse fails for a specified iterate when a multiplier is a root of unity.

Let \(W\) be open in \(S\), \(W\subseteq\overline{\mathcal D_g}\), and \(h:W\to\mathbb C\) be \(C^1\) and constant along each orbit at all pairs of endpoints in \(W\). At \(p\in\mathcal D_g\cap W\) choose the above mark, shrink so both section endpoints lie in \(W\), and restrict \(h\) to \(f=h|_{\Sigma\cap W}\). Then \(f\circ\Phi=f\) near \(p\). Differentiating over \(\mathbb R\) gives
\[
          df_p\circ (D_p\Phi-I)=0,\qquad df_p=0.
\]
Also \(dh_p(X(p))=0\) by short-time invariance. The flow direction and the tangent disk span \(T_pS\), so \(dh_p=0\). Now \(\mathcal D_g\cap W\) is dense in \(W\) and \(dh\) is continuous. Thus \(dh=0\) throughout \(W\) and \(h\) is constant on every sufficiently small coordinate ball there.

Equivalently, one may work on a fixed transverse disk in a box contained in \(W\). Project nearby nondegenerate marks to the disk along the flow. Their projected points are dense, and each has its own return time and map. Neither a common return time nor a dense set of fixed points of one map is implied. For a noninvariant open \(W\), merely knowing \(Xh=0\) on \(W\) need not give endpoint invariance when the orbit leaves \(W\) in between. We have it on \(\mathcal K_g\) and prove it separately for the cover branches.

## 7. From one constant germ to a zero distribution

Let \(w\) be any invariant distribution on the oriented \(S\) with no negative modes and with a nonempty open zero set. Write \(W=S\setminus\operatorname{supp}w\), which is flow invariant. For a smooth test \(\psi\) compactly supported there and fiber rotation \(R^V_t\), the function
\[
       h(t)=w(\psi\circ R^V_{-t})
           =\sum_{k\ge0} w(\psi_{-k}) e^{ikt}
\]
has absolutely summable coefficients. Indeed, the mode projections decay in each smooth seminorm, and \(w\) is a continuous distribution. The rotated support stays in \(W\) on a small arc about zero, so \(h\) vanishes there. Finitely many translates of that arc cover the circle. The product of the corresponding translates \(h(t+t_j)\), \(1\le j\le N\), vanishes identically. If \(n\ge0\) is the first nonzero frequency with coefficient \(a_n\), the product coefficient at \(Nn\) is
\[
                     a_n^N e^{in\sum_j t_j}\ne0
\]
by absolute convergence and minimality. This contradiction includes \(n=0\). Thus \(h=0\) for each test. For fixed \(t\), the rotated tests exhaust the smooth tests supported in \(R_t^VW\), so \(W\) is rotation invariant.

By connectedness and completeness, any two base points can be joined by a geodesic. A fiber rotation, the flow along this segment, and another rotation connect any two unit vectors. Thus \(W=S\). Apply this to \(w=u-c\) for a constant germ \(c\) of \(u\). Subtraction changes only the zeroth mode. We get \(u=c\) globally, then \(c=0\) by \(u_0=0\), and \(\mu=\ell\) by §4. This step uses smooth tests only. A smooth two-sided Fourier series can vanish on an arc without vanishing globally. No connectedness of \(\mathcal K_g\) and no analytic identity theorem is used.

## 8. Orientation cover and the fixed metric criterion

When \(M\) is nonorientable let \(q:\widehat M\to M\) be its connected orientation double cover, \(\widehat g=q^*g\), and \(\Pi:S^{\widehat g}\widehat M\to S^gM\) the induced map. Lift \(\mu\) by the formula
\[
       \int\psi\,d\widehat\mu
          =\int_S \frac12\sum_{\Pi(\hat z)=z}\psi(\hat z)\,d\mu(z).
\]
The flow and reversal biject the two-point fibers over corresponding endpoints. Averaging on base fibers gives normalized area upstairs, since the total area doubles. Thus \(\widehat\mu\) is admissible, \(\Pi_\#\widehat\mu=\mu\), and the lift of \(\ell\) is the normalized Liouville probability upstairs. Local isometry identifies the Jacobi equations, giving \(\mathcal K_{\widehat g}=\Pi^{-1}\mathcal K_g\). A support gap pulls back to a support gap, which proves the remaining assertion of §5.

A mark at \(T\) either lifts at \(T\) or its double lifts at \(2T\). In the second case the lifted transverse derivative is conjugate to the square. For example, in a flat Möbius collar a central geodesic has transverse matrix \(-\left(\begin{smallmatrix}1&T\\0&1\end{smallmatrix}\right)\), whose square has eigenvalue \(1\). All-iterate nondegeneracy would suffice for direct lifting. We avoid it.

**Fixed metric criterion.** If a nonempty open \(W\subseteq\mathcal K_g\) is contained in \(\overline{\mathcal D_g}\), then \(\mathcal P_g=\{\ell\}\).

In the oriented case use §§4, 6 and 7. Otherwise take a small evenly covered coordinate ball \(B\subset W\) and the two smooth complex branches \(h_1,h_2\) of \(\widehat u\) there. If they are identical throughout the ball, keep it. If they differ at a point, shrink about that point until the two images are disjoint. For any \(z,\varphi_tz\in B\), invariance upstairs implies
\[
           h_1(z)\in\{h_1(\varphi_tz),h_2(\varphi_tz)\}.
\]
In either case \(h_1(z)=h_1(\varphi_tz)\). Section 6 downstairs gives a constant germ of \(\widehat u\) upstairs. Section 7 gives \(\widehat\mu=\bar\mu_{\widehat g}\). Push down to conclude. We use no generic theorem on the space of all metrics on the cover.

## 9. Generic approximation of periodic vectors

### Keeping a given mark

Given \((p,T)\), choose \(a\in C^\infty(M,\mathbb R)\) vanishing along the entire trace with \(da\ne0\) at some point of the trace. To see this, cover the compact immersed trace by finitely many embedded compact arcs. They are closed in the trace and at least one has nonempty relative interior there. The trace has no isolated points, so we can avoid the arc endpoints. Near a point in this relative interior the entire trace lies on a coordinate line. Multiply a transverse defining function for the line by a cutoff equal to one near the point and supported in the chart. Multiple traversal causes no problem.

For \(g_s=e^{2sa^2}g\) the metric and first derivatives along the trace are unchanged. Both the parametrization and the parallel transport along the geodesic persist. With \(\Delta=\operatorname{div}\nabla\), the conformal curvature law gives along the trace
\[
          K_{g_s}=K_g-sb,\qquad b(t)=2|da_{\gamma_p(t)}|_g^2.
\]
Here \(b\ge0\) and is positive on an interval. A fixed vector of the derivative modulo the flow direction yields nonzero periodic normal Jacobi data. Indeed the tangential component of a Jacobi variation through unit-speed geodesics is constant, and the flow direction accounts for it. If the parallel unit normal has sign \(\sigma=\pm1\) at the return, the scalar data are multiplied by \(\sigma\) at \(T\), and hence return exactly at \(2T\). For each exceptional parameter choose a nonzero solution
\[
      j_s''+(K_g\circ\gamma_p-sb)j_s=0,\qquad
      (j_s,j_s')(2T)=(j_s,j_s')(0).
\]
Only this implication from degeneracy is used. For \(s\ne r\), the Wronskian gives
\[
  (s-r)\int_0^{2T} b j_s j_r\,dt=[j_s'j_r-j_sj_r']_0^{2T}=0.
\]
Uniqueness of the differential equation implies \(\sqrt b\,j_s\ne0\) in \(L^2([0,2T])\). This is a pairwise orthogonal family in a separable space, so the exceptional set is countable. Parameters arbitrarily near zero retain the same mark and make it nondegenerate. The formal proof can equivalently detect degeneracy by a fixed transverse covector and use the scalar equation of §3.

### Returning to the original metric

Identify \(S^{g_*}M\) with \(S^gM\) by \(\rho_g(x,v)=(x,v/|v|_g)\). For a countable basis \(B\) upstairs in this fixed reference space set
\[
        U_B=\{g:\rho_g^{-1}(\mathcal D_g)\cap B\ne\varnothing\}.
\]
These sets are open. In a fixed flow box a nearby return near \(T\) depends continuously in \(C^1\) on the field in \(C^1\), hence on the metric in \(C^2\). Transverse hitting and the invertible derivative of the fixed-point equation give a persistent mark, with positive time and nondegenerate derivative. This continuity can be proved along smooth metric paths by the implicit function theorem and then by smooth interpolation of a rapidly converging subsequence of metrics, as in the Lean proof.

The space of smooth metrics is an open cone in a Fréchet space, hence Baire. Each boundary \(\partial U_B\) is closed nowhere dense. Outside their countable union, if \(p\in P_g\) and \(\rho_g^{-1}(p)\in B\), the perturbations just constructed give \(g\in\overline{U_B}\). The same reference point works since \(g_s=g\) on the trace. Therefore \(g\in U_B\). This proves simultaneously for all periodic vectors
\[
                 P_g\subseteq\overline{\mathcal D_g}.
\]
The argument even works with a countable basis in the product with positive marked time. It asserts approximation by marks, without asserting that every return of the original metric is nondegenerate.

## 10. Completion of both claims

Use the smooth-test conclusion for closed surfaces in [Li–Staffa, Theorem 1.1](https://doi.org/10.1090/tran/9028). It supplies on a residual set of metrics a sequence with cumulative arclength integrals converging to area probability on every smooth base test. Uniform approximation extends the assertion to continuous tests with extra error at most \(2\|f-f_\varepsilon\|_\infty\). Intersect with the residual set in §9 and restrict to the open set \(\mathcal C\). Then
\[
       \varnothing\ne\mathcal K_g\subseteq\overline{P_g}
                        \subseteq\overline{\mathcal D_g}.
\]
Sections 2 and 8 give uniqueness. For any sequence satisfying the base hypothesis the argument at the start of §2 puts every cluster probability in \(\mathcal P_g\). If the sequence fails to converge to \(\ell\), a subsequence outside a neighborhood of \(\ell\) has a further convergent subsequence with a different limit. This contradicts uniqueness. Both claims hold on the same residual set.

## 11. Alternative inputs and a separate route

The only use of the witness sequence is to obtain an admissible probability supported on the closure of periodic vectors. For instance, it is enough that for every smooth real base test \(f\) and every \(\varepsilon>0\) some marked geodesic has average greater than \(m(f)-\varepsilon\). Otherwise stated, \(m\) belongs to the weakly closed convex hull of the projected orbital probabilities, by real Hahn–Banach separation and uniform approximation. Lifting the finite convex combinations symmetrically and taking a weak limit gives the required probability. The full proof of a sufficient generic one-test condition using the surface volume spectrum is in [the width argument](sources/single-test-from-widths.md). These premises and their Lean status are separated in [the obligations register](external-obligations.md).

There is also a [different dynamical argument](no-width-rigidity.md) using simultaneous observations of two orbits. It bypasses the existence of the witness sequence for this particular theorem. It does not supply that sequence for use elsewhere in the paper. Its mathematical and formal status must be assessed independently.


The [two-sided low-mode argument](distribution-rigidity.md) treats complex invariant distributions with smooth modes zero and one. It also explains the stronger projection result in §6 of the [separate note](local-first-integrals.pdf). Only the one-sided homogeneous case is used above.

