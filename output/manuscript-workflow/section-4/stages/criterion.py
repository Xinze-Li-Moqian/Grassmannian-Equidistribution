from paper import *
s=orig(13)
s=once(s,r'\begin{proposition}',r'''We can now state the rigidity criterion. A single transverse
homoclinic orbit gives infinitely many crossings on a section
near the periodic orbit. These crossings will determine the
germ of an analytic invariant function on the section.

\begin{proposition}''')
s=swap(s,r'Let $\mu\in',r'On $\mathcal K_g$ we have',r'''For $\mu\in\mathcal P_g$ let $u=\sum_{k\ge1}\mu_k$ as in
Section~\ref{sec:analytic-regularity}. It suffices to show that
$u$ is constant. Since the coefficients of its angular modes
have modulus at most one almost everywhere, $u$ is real analytic
on $\mathcal K_g$ by Lemma~\ref{lem:analytic}.

''')
s=once(s,r'''To extend this identity to a neighborhood of $\Gamma$, choose''',r'''As the example $xy$ in Section~\ref{sec:hyperbolic} shows,
constancy on the two local branches alone would not suffice.
To use the returning branches of the unstable manifold, choose''')
s=once(s,r'''By transversality the unstable curve is then a graph''',r'''Since $E^s$ and $E^u$ are distinct, the local unstable curve
is then a graph''')
a=part(s,r'Suppose $u|_\Sigma',r'\begin{figure}')
fig=part(s,r'\begin{figure}',r'We first locate')
s=swap(s,r'Suppose $u|_\Sigma',r'We next show',r'''Choose a point $z$ on the transverse homoclinic orbit.
Its forward tail approaches $\Gamma$ and hence meets $\Sigma$
arbitrarily late. Indeed, by compactness a sequence
$\geoflow{g}{t_j}z$, $t_j\to+\infty$, converges to a point of
$\Gamma$. Adding a fixed time we may take the limit to be $p$.
In the flow box we then have
\[
 \geoflow{g}{t_j}z=\geoflow{g}{s_j}w_j,\qquad
 w_j\in\Sigma,\quad w_j\to p,\quad s_j\to0.
\]
The intersections at times $t_j-s_j$ thus approach $p$.
In fact all sufficiently late intersections lie in any given
neighborhood of $p$ since $\overline\Sigma\cap\Gamma=\{p\}$.
Take the neighborhood in Lemma~\ref{lem:local-curves} inside
our chart and the domain of $\Phi$. From some intersection $q$
onward the returns stay in this neighborhood, so they lie on
the local stable curve and satisfy
\[
 q_n=\Phi^n(q)=(x_n,0)\longrightarrow p=(0,0).
\]
These points are distinct. A repetition would make the
homoclinic orbit periodic, whereas it approaches $\Gamma$
without lying on it.

''')
s=once(s,r'''We next show how transversality along the orbit gives a crossing
in $\Sigma$ at each $q_n$ (Figure~\ref{fig:homoclinic}).
The flow map''',r'''At each $q_n$ an unstable arc crosses $y=0$ transversely
(Figure~\ref{fig:homoclinic}). Indeed, the flow map''')
s=once(s,r'''Thus the arc of
$W^u(\Gamma)\cap\Sigma$ through $q_n$ crosses the local stable
curve $y=0$ transversely.''',r'''One is tangent to the local stable curve, the other to the
returning arc of $W^u(\Gamma)\cap\Sigma$.''')
a=once(a,r'''Suppose $u|_\Sigma-c$ has a nonzero germ at $p$. In its expansion''',r'''Real analyticity now lets us factor out the order of vanishing
along the stable curve. Suppose $u|_\Sigma-c$ has a nonzero
germ at $p$. In its expansion''')
s=once(s,r'Setting $y=0$',a+fig+r'Setting $y=0$')
s=once(s,r'''To propagate constancy globally, we show that the nonempty
flow-invariant open set $W=S^gM\setminus\supp(u-c)$ is also
invariant under fiber rotations. For $\psi\in C_c^\infty(W)$,''',r'''Outside $\mathcal K_g$ we have no analyticity to appeal to.
Instead we use the absence of negative modes to show that the
nonempty flow-invariant open set
$W=S^gM\setminus\supp(u-c)$ is invariant under fiber rotations.
For $\psi\in C_c^\infty(W)$, set''')
s=once(s,r'''The rotated tests exhaust''',r'''The rotated tests exhaust''')
s=once(s,r'''as distributions. As observed above, $u_0=0$ now forces $c=0$,
and $\mu=\LiouvilleProb{g}$.''',r'''as distributions. Since $u_0=0$, we have $c=0$ and
$\mu=\LiouvilleProb{g}$.''')
s+=r'''
Thus on a closed connected oriented surface it suffices to find
a real-analytic metric $g$ with a hyperbolic periodic orbit in
$\mathcal K_g$ admitting a transverse homoclinic intersection.
We next seek this configuration in an arbitrary nonempty open
subset of $\mathcal C$, passing to the orientation cover when
necessary.
'''
w(13).write_text(s)

