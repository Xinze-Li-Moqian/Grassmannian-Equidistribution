from trial import *
s=(N/'units/U014/v1/source'/un(14)).read_text()
s=once(s,r'''Condition (ii) will give transversality once we have a
homoclinic point. It says nothing about the existence of such
a point. Here we use (i), first for the given periodic orbit and
later for the cycles we find near it.''',r'''Suppose now that $g$ is Kupka--Smale. Condition (ii) makes any
homoclinic intersection transverse, but does not ensure that one
exists. Condition (i) applies both to the orbit supplied by
Corollary~\ref{cor:negative} and to any nearby periodic orbit,
even one of much longer period.''')
s=once(s,r'''\item If the multipliers are real, the only possibilities on
the unit circle are $1$ and $-1$. The former makes the return
degenerate and the latter makes its square degenerate. This
excludes the parabolic cases as well. The remaining real pairs,
after relabelling, satisfy''',r'''\item If the multipliers are real, a repeated multiplier must
equal $1$ or $-1$. The former makes the return degenerate and the
latter makes its square degenerate, regardless of the Jordan form.
Thus (i) excludes both possibilities, including parabolic returns.
The remaining real pairs satisfy, after relabelling,''')
s=once(s,r'''as $e^{\pm i\beta}$.''',r'''as $e^{\pm i\beta}$. There are two possibilities for the rotation
number.''')
s=once(s,r'''If $\beta/(2\pi)=p/q$ is rational, then
$e^{iq\beta}=1$.''',r'''If $\beta/(2\pi)=p/q$ with $p\in\mathbb Z$ and $q\ge1$, then
$e^{iq\beta}=1$.''')
s=once(s,r'''This gives resonant circles of positive radii tending to zero.''',r'''The corresponding resonant circles shrink to the origin.''')
s=once(s,r'''We first impose $\Theta=\theta+2\pi p$. To leave room for
the error in \eqref{eq:twist-iterate}, choose $p\in\mathbb Z$
so that''',r'''To close the angle with room for the error in
\eqref{eq:twist-iterate}, choose $p\in\mathbb Z$ so that''')
s=once(s,r'''Such a choice is possible since the interval has length $2\pi$.''',r'''The interval has length $2\pi$, and we do not require $p$ and
$q$ to be coprime.''')
s=once(s,r'''away from zero. Strict monotonicity and the implicit function
theorem thus give a unique smooth solution $s=h(\theta)$.
It is $2\pi$-periodic by uniqueness, since $\Theta-\theta$ is
periodic in $\theta$.''',r'''away from zero. Strict monotonicity and the implicit function
theorem give a unique smooth function $h\colon\R\to J$ with
\[
               \Theta(\theta,h(\theta))=\theta+2\pi p.
\]
Since $\Theta-\theta$ is periodic in $\theta$, uniqueness makes
$h$ $2\pi$-periodic.''')
s=once(s,r'''$h$ $2\pi$-periodic.''',r'''$h$ periodic with the same period $2\pi$.''')
s=once(s,r'''A zero of $\delta$ gives a fixed point of $\Phi^q$. Since the
image is a graph over the same angle, $\int_0^{2\pi}\delta(\theta)\,\dd\theta$
is the signed area between the two graphs
(Figure~\ref{fig:angular-closure}(a)). We claim that this integral
vanishes.''',r'''Thus a point on the graph is fixed by $\Phi^q$ exactly when
$\delta(\theta)=0$. The image is a graph over the same angle.
We shall show that the signed area between the graphs vanishes
(Figure~\ref{fig:angular-closure}(a)), or equivalently that
$\delta$ has mean zero.''')
s=once(s,r'''at the corresponding fixed point, since the angular coordinates
differ by a translation by $2\pi p$.''',r'''at the corresponding fixed point, since the two lifts of the angle
differ by $2\pi p$.''')
s=once(s,r'''For the derivatives put $A_j=D_{\Phi_q^j(\theta,s)}\Phi_q$.''',r'''For the
derivatives put $A_j=D_{\Phi_q^j(\theta,s)}\Phi_q$.''')
s=once(s,r'''Each step changes $s$ by
at most''',r'''Each step changes $s$ by at most''')
s=once(s,r'''Projection identifies $T_w\Sigma$ with
$T_w(S^{g_0}M)/\R X(w)$ and kills the second term.''',r'''Projection identifies $T_w\Sigma$ with
$T_w(S^{g_0}M)/\R X(w)$ and annihilates the second term.''')
s=once(s,r'''The same relation between multipliers shows that
its flow orbit $\Gamma$ is hyperbolic.''',r'''The same relation between multipliers shows that
the corresponding flow orbit $\Gamma$ is hyperbolic.''')
a=once(s,r'''as $e^{\pm i\beta}$. There are two possibilities for the rotation
number.''',r'''as $e^{\pm i\beta}$.''')
a=once(a,'The remaining real pairs satisfy, after relabelling,','After relabelling, the remaining real pairs satisfy')
a=once(a,r'''$\delta(\theta)=0$. The image is a graph over the same angle.
We shall show that the signed area between the graphs vanishes
(Figure~\ref{fig:angular-closure}(a)), or equivalently that
$\delta$ has mean zero.''',r'''$\delta(\theta)=0$. To find such a point, we show that the signed
area between the graphs vanishes (Figure~\ref{fig:angular-closure}(a)).''')
b=once(a,'Theorem~\\ref{thm:generic-dynamics} we have $b\\ne0$ without\nany further perturbation of the metric.','Theorem~\\ref{thm:generic-dynamics} this coefficient is nonzero.')
b=once(b,r'''The non''',r'''The non''') if False else b
b=once(b,r'''We shall use the first Birkhoff coefficient, which
measures the variation of the rotation angle to lowest order in
the action (Section~\ref{sec:twist}). Its nonvanishing is an
additional generic property. It does not follow from the
Kupka--Smale condition.''',r'''The first Birkhoff coefficient measures the cubic
twist in the normal form of Section~\ref{sec:twist}. Its
nonvanishing is a separate generic condition.''')
trial(14,1,{'cases':(14,s),'join':(14,a),'tight':(14,b)},[24,25,26,27,28,29])

