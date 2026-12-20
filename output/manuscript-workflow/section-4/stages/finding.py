from paper import *
s=orig(14)
s=swap(s,'Suppose $g',r'\begin{definition}',r'''For $g\in\mathcal C$, equidistribution of a sequence of closed
geodesics on $M$ gives a periodic orbit in $\mathcal K_g$ by
Corollary~\ref{cor:negative}. We have no control yet over its
multipliers. Proposition~\ref{prop:analytic} requires a
\emph{hyperbolic} orbit in the same set. Since $\mathcal K_g$
is open and flow invariant, it suffices to find a hyperbolic
periodic orbit passing arbitrarily close to one point of the
given orbit.

\subsubsection{Generic dynamical properties}\label{sec:generic-dynamics}

We are free to choose the smooth metric in any nonempty open
subset of $\mathcal C$. The equidistribution result recalled in
Remark~\ref{rem:equidistribution} holds on a residual set of
metrics. We shall intersect this set with a second residual set
on which the returns at \emph{all} periodic orbits satisfy the
conditions needed below. This allows us to use whichever orbit
Corollary~\ref{cor:negative} supplies.

''')
s=swap(s,'The first condition leaves',r'\begin{theorem}',r'''Condition (ii) will give transversality once we have a
homoclinic point. It says nothing about the existence of such
a point. Here we use (i), first for the given periodic orbit and
later for the cycles we find near it.

Let $\lambda_1,\lambda_2$ be the multipliers of the given orbit.
By Section~\ref{sec:return-maps},
\[
                      \lambda_1\lambda_2=\Det D_p\Phi=1.
\]
Since $D_p\Phi$ is real, the multipliers are either both real or
a nonreal conjugate pair.
\begin{enumerate}[label=\textup{\Roman*.},leftmargin=*,itemsep=3pt,parsep=2pt]
\item If the multipliers are real, the only possibilities on
the unit circle are $1$ and $-1$. The former makes the return
degenerate and the latter makes its square degenerate. This
excludes the parabolic cases as well. The remaining real pairs,
after relabelling, satisfy
\[
              \lambda_2=\lambda_1^{-1},\qquad
              |\lambda_1|<1<|\lambda_2|.
\]
The orbit is hyperbolic and we keep it.

\item If the multipliers are nonreal, their product is
$|\lambda_1|^2=1$, so the orbit is elliptic. Write the multipliers
as $e^{\pm i\beta}$.
\begin{enumerate}[label=\textup{(\alph*)},leftmargin=*,itemsep=2pt,parsep=0pt]
\item If $\beta/(2\pi)=p/q$ is rational, then
$e^{iq\beta}=1$. The $q$th iterate is degenerate, so (i) excludes
this case.
\item If $\beta/(2\pi)$ is irrational, the linearized return
is conjugate to an irrational rotation. No positive power of
this rotation fixes any vector other than the origin.
\end{enumerate}
\end{enumerate}
Thus only the irrationally elliptic case requires further work.
To find other periodic points we must use the nonlinear terms of
the return. We shall use the first Birkhoff coefficient, which
measures the variation of the rotation angle to lowest order in
the action (Section~\ref{sec:twist}). Its nonvanishing is an
additional generic property, independent of the exclusion of
roots of unity in Definition~\ref{def:kupka-smale}.

''')
s=swap(s,'Near an irrationally',r'\begin{figure}',r'''Fix the metric and consider its return map $\Phi$ at an
irrationally elliptic point. Irrationality excludes the resonances
in \cite[(3)]{Contreras}. We may therefore choose coordinates
$z=x+iy$ centered at the fixed point in which
$\omega_\Sigma=\dd x\wedge\dd y$, the linearization is the
rotation $z\mapsto e^{i\beta}z$, and $\Phi$ has the cubic
Birkhoff normal form \cite[(4)]{Contreras}
\begin{equation}\label{eq:birkhoff}
 \Phi(z)=e^{i(\beta+b|z|^2/2)}z+E(z),\qquad
 E(z)=O(|z|^4),\qquad \dd E_z=O(|z|^3).
\end{equation}
Here $\beta$ is measured in radians. With the normalization of
the action below, $b\in\R$ is the first Birkhoff coefficient.
In particular,
\[
 \Phi(z)=e^{i\beta}z+\frac{ib}{2}e^{i\beta}|z|^2z+O(|z|^4).
\]
The twist comes from this cubic term of the given map.
Theorem~\ref{thm:generic-dynamics} supplies $b\ne0$ at the
same metric at which we find the elliptic orbit.

To see how twist can produce periodic points, first omit $E$.
Write $z=re^{i\theta}$ and $I=r^2/2$. The truncated map fixes $I$
and the angular advance in one step satisfies
\[
      \Delta\theta=\beta+bI,\qquad
      \partial_I(\Delta\theta)=b .
\]
Thus different circles rotate through different angles when
$b\ne0$ (Figure~\ref{fig:twist}(a,b)). For $r>0$ the condition
for return after $q$ steps, with $p\in\mathbb Z$ turns, is
\[
 q(\beta+br^2/2)=2\pi p,\qquad
 r^2=\frac{2}{b}\left(\frac{2\pi p}{q}-\beta\right).
\]
By density of the rationals, we can take $p/q$ tending to
$\beta/(2\pi)$ from above if $b>0$ and from below if $b<0$.
This gives resonant circles of positive radii tending to zero.

Each such circle is fixed pointwise by the $q$th iterate of the
truncated map. Its tangent line therefore gives an eigenvalue
$1$ at every point of the circle. These periodic points are
degenerate. For the full map the circles need no longer be
invariant, and we must both find a periodic point and determine
its type.

To control the effect of $E$, we choose resonances for which
the twist contributes an angle of order one over $q$ steps.
This leads to $r\asymp q^{-1/2}$. In terms of $s=qI$ we have
\begin{equation}\label{eq:twist-scale}
 z=\sqrt{2s/q}\,e^{i\theta},\qquad
 \Delta_q\theta=q\beta+bs\quad\text{in the truncated model}.
\end{equation}
Here $\Delta_q\theta$ is the total angular advance. The dilation
$w=\sqrt q\,z$ takes a fixed interval of positive $s$ to a fixed
annulus in the $w$-plane (Figure~\ref{fig:twist}(c)).

''')
s=once(s,'The dilation\n$w=\\sqrt q\\,z$ takes a fixed interval of positive $s$ to a fixed\nannulus in the $w$-plane',r'''For $s$ in a
fixed compact interval in $(0,\infty)$, the dilation $w=\sqrt q\,z$
takes the shrinking annulus to a fixed one''')
s=once(s,'an\nadditional generic property, independent of the exclusion of\nroots of unity in Definition~\\ref{def:kupka-smale}.',r'''an
additional generic property. It does not follow from the
Kupka--Smale condition.''')
(N/'stages/first14.tex').write_text(s)

s=once(s,r'''Let $\lambda_1,\lambda_2$ be the multipliers of the given orbit.
By Section~\ref{sec:return-maps},''',r'''Let $\Phi$ be the return at a point $z_0$ of the given orbit
and $\lambda_1,\lambda_2$ its multipliers.
By Section~\ref{sec:return-maps},''')
s=once(s,r'\lambda_1\lambda_2=\Det D_p\Phi=1',r'\lambda_1\lambda_2=\Det D_{z_0}\Phi=1')
s=once(s,'Since $D_p\\Phi$ is real','Since $D_{z_0}\\Phi$ is real')
s=once(s,r'''Theorem~\ref{thm:generic-dynamics} supplies $b\ne0$ at the
same metric at which we find the elliptic orbit.''',r'''For metrics in the residual set of
Theorem~\ref{thm:generic-dynamics} we have $b\ne0$ without
any further perturbation of the metric.''')
s=once(s,r'''The twist lets us solve the angular equation for the radius.
Area preservation then forces the remaining displacement to vanish
somewhere on the resulting curve. We give the argument on the
section, following the rescaling in \cite[pp.~769--770]{Contreras}.''',r'''We return to the full map. The twist lets us close the angle
by varying the radius. Area preservation then forces the radial
displacement to vanish somewhere on the resulting curve.
To distinguish a hyperbolic return among these zeros we shall
also need control of the derivative. We follow the rescaling
in \cite[pp.~769--770]{Contreras}.''')
s=once(s,r'''Use \eqref{eq:birkhoff} with $b\ne0$ and let $\Phi_q$ denote the
lift of the map in the coordinates \eqref{eq:twist-scale} whose
angular component is close to $\theta+\beta$. On each fixed compact
interval of positive $s$ we have''',r'''Use \eqref{eq:birkhoff} with $b\ne0$. We seek a fixed point of
$\Phi^q$ for large $q$. On the scale \eqref{eq:twist-scale} the
angular shear of the truncated $q$th iterate is $b$, independent
of $q$. We first show that the error in this shear tends to zero.

In the scaled coordinates $(\theta,s)$, let $\Phi_q$ denote the
lift of a \emph{single} application of $\Phi$ to real angles for
which the new angle is close to $\theta+\beta$. On every strip
$\R\times J'$ with $J'$ a compact interval in $(0,\infty)$,
''')
s=once(s,"in $(0,\\infty)$,\n\n\\[","in $(0,\\infty)$,\n\\[")
s=once(s,r'''We need uniform control through the $q$th iterate. Start with
$s\in J=[\pi/|b|,5\pi/|b|]$ and apply the estimate on a slightly
larger compact interval in $(0,\infty)$. Each step changes $s$ by''',r'''To apply this estimate $q$ times we must keep every intermediate
point in the strip. Start with
$s\in J=[\pi/|b|,5\pi/|b|]$ and choose $J'$ with $J\subset\Int J'$.
Each step changes $s$ by''')
s=once(s,r'''the total change would be at most $Cq^{-1/2}$, less than the
margin around $J$ for large $q$. Thus all $q$ steps are defined
in the larger strip.''',r'''the total change would be at most $Cq^{-1/2}$, less than the
distance from $J$ to the boundary of $J'$ for large $q$. Thus all
$q$ steps are defined in the larger strip.''')
p=N/'stages/finding.py'
s=once(s,r'''The affine map $L_q$ has constant derivative''',r'''The shear per step is small enough that the errors accumulate
at most linearly in $q$. Indeed, $L_q$ has constant derivative''')
s=once(s,r'''For the
derivatives, telescope the product of the $q$ derivatives against
$A^q$, replacing one factor at a time. In each case the error is
a sum of $q$ terms of order $q^{-3/2}$. Hence on $\R\times J$,''',r'''For the derivatives put $A_j=D_{\Phi_q^j(\theta,s)}\Phi_q$.
Telescoping gives
\[
 A_{q-1}\cdots A_0-A^q
 =\sum_{j=0}^{q-1} A_{q-1}\cdots A_{j+1}(A_j-A)A^j ,
\]
where an empty product is the identity. In each estimate we
therefore sum $q$ terms of order $q^{-3/2}$. Hence on $\R\times J$,''')
s=once(s,r'''We close the angle first because $\Theta_s=b+O(q^{-1/2})$ is
bounded away from zero. Choose $p\in\mathbb Z$ so that''',r'''We first impose $\Theta=\theta+2\pi p$. To leave room for
the error in \eqref{eq:twist-iterate}, choose $p\in\mathbb Z$
so that''')
s=once(s,r'''by \eqref{eq:twist-iterate}. Strict monotonicity gives a unique
solution $s=h(\theta)$ for each $\theta$. The implicit function
theorem gives smoothness, and uniqueness gives $2\pi$-periodicity
since the angular displacement is periodic in $\theta$.''',r'''for large $q$. Moreover, $\Theta_s=b+O(q^{-1/2})$ is bounded
away from zero. Strict monotonicity and the implicit function
theorem thus give a unique smooth solution $s=h(\theta)$.
It is $2\pi$-periodic by uniqueness, since $\Theta-\theta$ is
periodic in $\theta$.''')
s=swap(s,r'''Thus $\delta(\theta)=0$''',r'''\begin{figure}''',r'''A zero of $\delta$ gives a fixed point of $\Phi^q$. Since the
image is a graph over the same angle, $\int_0^{2\pi}\delta(\theta)\,\dd\theta$
is the signed area between the two graphs
(Figure~\ref{fig:angular-closure}(a)). We claim that this integral
vanishes.

Area preservation on an annulus alone would only give a closed
one-form. We obtain exactness by returning to the disk. Indeed,
\[
 \lambda_q=s\,\dd\theta=\tfrac q2(x\,\dd y-y\,\dd x)
\]
extends across the origin and satisfies
$\dd\lambda_q=q\,\dd x\wedge\dd y$. On a small disk about the
origin mapped into the chart, $\Phi^*\lambda_q-\lambda_q$ is
closed by area preservation and hence exact. For large $q$ the
annulus over $J$ and all its first $q$ images lie in this disk
by the bound on $s$. Thus
\[
 (\Phi^q)^*\lambda_q-\lambda_q
 =\sum_{j=0}^{q-1}(\Phi^j)^*(\Phi^*\lambda_q-\lambda_q)
\]
is exact on the annulus. Along the graph the angle advances by
the constant $2\pi p$, so the restriction of this form is
$\delta(\theta)\,\dd\theta$. Consequently
\[
                  \int_0^{2\pi}\delta(\theta)\,\dd\theta=0 .
\]

''')
s=swap(s,r'It remains to select a zero',r'All points of this cycle',r'''A fixed point need not be hyperbolic. To determine its type we
relate the slope of $\delta$ at a zero to the linearized return.
Differentiating along the graph gives
\[
 \Theta_\theta-1=-\Theta_s h',\qquad
 \delta'=S_\theta+(S_s-1)h'.
\]
At a zero, $D\Phi_q^q$ is conjugate to the derivative of $\Phi^q$
at the corresponding fixed point, since the angular coordinates
differ by a translation by $2\pi p$. Preservation of
$\dd s\wedge\dd\theta=q\,\dd x\wedge\dd y$ gives determinant one.
Hence
\[
 \begin{aligned}
 2-\Tr(D\Phi_q^q)
   &=\Det(D\Phi_q^q-I)\\
   &=(\Theta_\theta-1)(S_s-1)-\Theta_s S_\theta
     =-\Theta_s\,\delta'(\theta).
 \end{aligned}
\]
By the nondegeneracy hypothesis this determinant is nonzero.
Thus every zero of $\delta$ is simple. In particular $\delta$
cannot vanish identically, so its zero mean forces both signs.

By periodicity there are crossings in both directions. Choose
a zero $\theta_*$ at which $\delta'$ has the sign of $\Theta_s$
(Figure~\ref{fig:angular-closure}(b)). Then
\[
             \Tr(D\Phi_q^q)=2+\Theta_s\,\delta'(\theta_*)>2 ,
\]
so the multipliers are real, reciprocal and off the unit circle.
The least period divides $q$, and the derivative of the $q$th
iterate is a power of the derivative of the least-period return.
Thus the latter is hyperbolic as well.

''')
s=once(s,r'''All points of this cycle have $s$ in the larger compact interval
in $(0,\infty)$.''',r'''All points of this cycle have $s\in J'\subset(0,\infty)$.''')
s=once(s,r'''For the derivatives put $A_j=D_{\Phi_q^j(\theta,s)}\Phi_q$.''',r'''For the derivatives put $A_j=D_{\Phi_q^j(\theta,s)}\Phi_q$.''')
s+=r'''
\subsubsection{Choosing the metric and the hyperbolic orbit}\label{sec:choosing-orbit}

Let $\mathcal U$ be a nonempty relatively open subset of $\mathcal C$.
It is open in $\Met^\infty(M)$ by Lemma~\ref{lem:conjugate-open}.
The two residual sets given by Remark~\ref{rem:equidistribution}
and Theorem~\ref{thm:generic-dynamics} have residual intersection.
Since $\Met^\infty(M)$ is a Baire space, this intersection meets
$\mathcal U$. Choose $g_0$ there. Corollary~\ref{cor:negative}
applied to a sequence equidistributed on $M$ gives a periodic
vector $z\in\mathcal K_{g_0}$.

If its orbit is hyperbolic, we take this orbit for $\Gamma$.
Otherwise the classification in Section~\ref{sec:generic-dynamics}
gives an irrationally elliptic return $\Phi$ at $z$, and
Theorem~\ref{thm:generic-dynamics} gives nonzero twist. Choose
the section $\Sigma$ inside the open set $\mathcal K_{g_0}$.

We must check the nondegeneracy in Lemma~\ref{lem:hyperbolic-cycles}
for every cycle in the chart, even if its period for the flow
is shorter than the sum of the return times. If $\Phi^q(w)=w$,
let $\tau_q(y)$ be the sum of the first $q$ return times for
$y$ near $w$ and put $T=\tau_q(w)$. Differentiating
$\Phi^q(y)=\geoflow{g_0}{\tau_q(y)}y$ at $w$ gives, for
$\xi\in T_w\Sigma$,
\[
 D_w\Phi^q(\xi)
 =D_w\geoflow{g_0}{T}(\xi)+(\dd\tau_q)_w(\xi)\,X(w).
\]
Projection identifies $T_w\Sigma$ with
$T_w(S^{g_0}M)/\R X(w)$ and kills the second term. On this
quotient the time-$T$ derivative is a power of the linearized
return over the least period, since $T$ is a positive integer
multiple of that period. Thus the eigenvalues of $D_w\Phi^q$
are the corresponding powers of the flow multipliers. Neither
equals $1$ by Definition~\ref{def:kupka-smale}(i).

Lemma~\ref{lem:hyperbolic-cycles} now gives a hyperbolic cycle
in $\Sigma$. The same relation between multipliers shows that
its flow orbit $\Gamma$ is hyperbolic. In either case $\Gamma$
meets $\mathcal K_{g_0}$ and hence lies entirely in it by flow
invariance. We have obtained a smooth Kupka--Smale metric
$g_0\in\mathcal U$ and a hyperbolic periodic orbit
$\Gamma\subset\mathcal K_{g_0}$.
'''
w(14).write_text(s)

