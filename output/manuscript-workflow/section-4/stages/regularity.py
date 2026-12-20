from paper import *
s=orig(11)
s=swap(s,'By Proposition',r'\begin{lemma}',r'''Proposition~\ref{prop:support} gives
$\mathcal K_g\subseteq\supp\mu$ for every $\mu\in\mathcal P_g$.
This inclusion tells us which open sets must have positive mass,
but gives no value for that mass. To recover $\mu$ we return to
the Fourier decomposition of Section~\ref{sec:fourier}.

Suppose $M$ is oriented. For $\mu\in\mathcal P_g$ take $F$ as in
\eqref{eq:positive-modes} with $f=\mu$ and set
\[
 u=\frac{F-1}{2}=\sum_{k\ge1}\mu_k,\qquad \mu_k=P_k\mu.
\]
By Lemma~\ref{lem:positive-modes},
\[
             Xu=0,\qquad u_0=0,\qquad \mu=1+2\Real u.
\]
Thus it suffices to prove that $u$ is constant on $S^gM$.
A constant agrees with its zeroth mode, so it would be zero,
and $1$ represents $\LiouvilleProb{g}$ in our pairing.

At this stage $u$ is only a distribution. In particular, we
cannot yet compare its values on two asymptotic orbits. We do
know that the angular coefficients of $\mu$ have modulus at most
one almost everywhere, by the disintegration in
\eqref{eq:disintegration}. For an analytic metric this bound
and the sign of the frequencies give the following regularity
precisely where the three-time argument applies.

''')
s=swap(s,'The key is',r'Fix $z\in',r'''Flow invariance reduces the problem to two transverse variables.
We shall estimate the Fourier transform in those variables by
integrating in the fiber angle.

''')
s=once(s,r'''To estimate the Fourier transform of a localization of $bf$ at
$0\ne\xi\in(\R^2)^*$, we would like to integrate by parts in $\theta$, since
the coefficients $a_k(y)$ need only be measurable. Transporting
the test by $\geoflow{g}{t}$ gives the phase $k\theta-\langle\xi,x_t\rangle$,
where $x_t$ is the second component of
$R_t=(r,x)\circ\geoflow{g}{-t}$. It therefore suffices
to choose $t$ with $\langle\xi,\partial_\theta x_t\rangle<0$ to avoid
stationary points for all $k\ge1$ at once.''',r'''Consider a transverse frequency $0\ne\xi\in(\R^2)^*$.
In an angular chart $(y,\theta)$ the coefficients $a_k(y)$ need
only be measurable, so we can integrate by parts only in $\theta$.
Flow invariance allows us to transport the test to a chart about
$\geoflow{g}{t}z$. Writing $R_t=(r,x)\circ\geoflow{g}{-t}$ and
denoting its transverse component by $x_t$, we obtain the phase
\[
 k\theta-\langle\xi,x_t\rangle,\qquad
 \partial_\theta(k\theta-\langle\xi,x_t\rangle)
       = k-\langle\xi,\partial_\theta x_t\rangle .
\]
A negative pairing therefore makes the phase nonstationary for
every $k\ge1$ with the same choice of $t$.''')
s=once(s,'The minimum over $E$',r'''We need this sign uniformly in the direction of $\xi$.
The minimum over $E$''')
s=once(s,r'For $L\ge4$ take',r'''To obtain analytic bounds we localize separately for each
number $L$ of integrations by parts. For $L\ge4$ take''')
s=once(s,r'We can therefore use $p$ itself as the angular coordinate.',r'''Using $p$ as the angular coordinate separates the frequency
$\lambda$ from the amplitude.''')
s=once(s,r'''Since $a_k(y)$ and the density of $\LiouvilleProb{g}$ are independent of $\theta$,
the amplitude in $p$ is $G_L(p)=B_L(Q(p))\Theta'(p)$. To compute
$G_L^{(L)}(p_0)$ we need only the derivatives of $B_L$ through
order $L$ at $Q(p_0)$. We may therefore replace the smooth
cutoff by its Taylor polynomial there of degree $L$.''',r'''The factors $a_k(y)$ and the density of $\LiouvilleProb{g}$ are
independent of $\theta$. It remains to differentiate
$G_L(p)=B_L(Q(p))\Theta'(p)$. The cutoff is only smooth, but
$G_L^{(L)}(p_0)$ depends only on its derivatives through order
$L$ at $Q(p_0)$. For this calculation we may therefore replace
$B_L$ by its Taylor polynomial of degree $L$ there.''')
s=once(s,r'''For $n=|\beta|$ take $L=n+4$. Fourier inversion on $\R^2$''',r'''Summation over $k$ has cost one power of decay. For a derivative
of order $n=|\beta|$ take $L=n+4$. Fourier inversion on $\R^2$''')
s=once(s,r'and so is $f$.',r'and so is $f$ since $b$ is positive and analytic.')
w(11).write_text(s)

