from paper import *
s=orig(15)
s=swap(s,'We still need',r'\begin{lemma}',r'''In every nonempty open subset $\mathcal U$ of $\mathcal C$ we
now have a smooth Kupka--Smale metric $g_0$ and a hyperbolic
periodic orbit $\Gamma\subset\mathcal K_{g_0}$.
To apply Proposition~\ref{prop:analytic} we still need a transverse
homoclinic intersection and a real-analytic metric. We first find
the intersection for $g_0$, working on the orientation cover if
necessary. We then vary the metric while retaining this particular
orbit and intersection.

\subsubsection{Homoclinic intersections and the orientation cover}
\label{sec:cover-dynamics}

Contreras and Oliveira \cite[Theorem~A]{CO} proved that for a
Kupka--Smale metric on a closed surface every hyperbolic periodic
orbit has a homoclinic point. Once such a point exists,
Definition~\ref{def:kupka-smale}(ii) gives transversality.

If $M$ is nonorientable, the positive modes in
Proposition~\ref{prop:analytic} require us to work on the
orientation double cover. Lifting a homoclinic orbit of $\Gamma$
need not give a homoclinic orbit there. Its two ends could
approach different lifts of $\Gamma$. We therefore verify the
Kupka--Smale condition upstairs so that we can apply the theorem
directly to a chosen lift.

''')
s=once(s,r'''\subsubsection{Persistence under metric perturbations}\label{sec:persistence}
''',r'''Let $p\colon\widehat M\to M$ denote the orientation double cover
if $M$ is nonorientable and the identity otherwise.
By Lemma~\ref{lem:cover-ks} in the covering case, $p^*g_0$ is
Kupka--Smale and a lift $\widehat\Gamma$ of $\Gamma$ is
hyperbolic. The normal Jacobi equation is unchanged by the local
isometry, so $\widehat\Gamma\subset\mathcal K_{p^*g_0}$.
The theorem of Contreras and Oliveira now gives a homoclinic
point of $\widehat\Gamma$, transverse by the Kupka--Smale condition.

\subsubsection{Persistence under metric perturbations}\label{sec:persistence}

Two local equations govern persistence. One locates the periodic
orbit on a section through it. The other locates the intersection
of the continued weak manifolds on a disk away from the orbit.
To relate the two disks we use only finite segments of the
homoclinic orbit.
''')
s=swap(s,r'Use the radial identification',r'\subsubsection{Real-analytic approximation}',part((N/'stages/lemma-draft.tex').read_text(),r'Use the radial identification',r'\subsubsection{Real-analytic approximation}'))
s=once(s,r'''At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$,
invertible by hyperbolicity. The implicit function theorem gives
a fixed point $z_h\to z$, still hyperbolic''',r'''At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$.
Hyperbolicity gives $\Det(D_z\Phi_g-I)\ne0$, so the implicit
function theorem with continuous parameter $h$ gives a fixed
point $z_h\to z$. It remains hyperbolic by $C^1$ convergence''')
s=once(s,r'''If $z\in\mathcal K_g$,
choose''',r'''If $z\in\mathcal K_g$, choose''')
s=once(s,r'''This strict inequality persists at $z_h$ for the same times.''',r'''By continuous dependence of the Jacobi equation, the same
strict inequality holds for $h$ at $z_h$ with $s,T$ fixed.''')
s=once(s,r'''and forward on the unstable side (Figure~\ref{fig:persistent-crossing}(b)).
\begin{figure}''',r'''and forward on the unstable side (Figure~\ref{fig:persistent-crossing}(b)).

\begin{figure}''')
s=once(s,r'''We now approximate on $M$ itself. By Lemma~\ref{lem:persistence}
only the chosen orbit, its conjugate points and its transverse
homoclinic intersection need persist. The approximating metrics
need not be Kupka--Smale.''',r'''The residual sets used in Section~\ref{sec:choosing-orbit} are
taken in the space of smooth metrics. Their density alone gives
no analytic metric in their intersection. By
Lemma~\ref{lem:persistence} we can instead approximate $g_0$
after choosing the orbit and the crossing. Only hyperbolicity
of this orbit, the presence of conjugate points along it and
the transverse intersection need persist. The approximating
metrics need not be Kupka--Smale.''')
s=swap(s,'Let $\\mathcal U$ be a nonempty',r'\begin{proof}[Proof of Theorem',r'''Given a nonempty open subset $\mathcal U$ of $\mathcal C$, take
$g_0\in\mathcal U$ as in Section~\ref{sec:choosing-orbit}.
With $p\colon\widehat M\to M$ as in Section~\ref{sec:cover-dynamics},
the flow of $p^*g_0$ has a hyperbolic orbit
$\widehat\Gamma\subset\mathcal K_{p^*g_0}$ with a transverse
homoclinic point.

Choose real-analytic metrics $g_j\to g_0$ smoothly on $M$ by
Lemma~\ref{lem:analytic-approx}. Approximating downstairs ensures
that the metrics upstairs are pullbacks. In the lifted atlas
$p^*g_j$ is analytic and $p^*g_j\to p^*g_0$ smoothly.
By Lemma~\ref{lem:persistence}, for large $j$ the continued
orbit is hyperbolic, lies in $\mathcal K_{p^*g_j}$ and has a
transverse homoclinic point. Thus Proposition~\ref{prop:analytic}
applies on the closed connected oriented surface $\widehat M$.

In the double cover case uniqueness descends by
Lemma~\ref{lem:orientation-lift}, as indicated below.
\[
 \input{figures/04-rigidity/50-density/20-density}
\]
For $p$ the identity the conclusion is immediate. In both cases
$\mathcal P_{g_j}=\{\LiouvilleProb{g_j}\}$ and $g_j\in\mathcal U$
for all sufficiently large $j$.
\end{proof}

\subsubsection{From density to genericity}\label{sec:rigid-genericity}

''')
s=swap(s,'To pass from density',r'\[',r'''Proposition~\ref{prop:density} gives density. To prove genericity
we show that the uniqueness set is a $G_\delta$. A sequence
of measures distinct from the Liouville probabilities could
converge to the Liouville probability of the limiting metric.
We therefore detect failure of uniqueness at a fixed positive
distance.

Use the radial identification and the weak metric $d_w$ on
$\Prob(S^{g_*}M)$ from Section~\ref{sec:preliminaries}. For $n\ge1$
put
''')
s=s[:s.index('If $g_j\\in B_n$')]+r'''Suppose $g_j\in B_n$ and $g_j\to g\in\mathcal C$. Choose
$\mu_j\in\mathcal P_{g_j}$ witnessing the inequality. Compactness
of $\Prob(S^{g_*}M)$ gives a subsequence converging weakly to
some $\mu$. By the closed graph property in
Lemma~\ref{lem:closed-graph}, $\mu\in\mathcal P_g$.
Weak continuity of the Liouville probabilities in the same lemma
gives $d_w(\mu,\LiouvilleProb{g})\ge1/n$. Thus $B_n$ is relatively
closed in $\mathcal C$.

Since $\LiouvilleProb{g}\in\mathcal P_g$ for every $g$, we have
\[
 \{g\in\mathcal C:\mathcal P_g=\{\LiouvilleProb{g}\}\}
       =\bigcap_{n\ge1}(\mathcal C\setminus B_n).
\]
Each open set on the right contains the dense set of
Proposition~\ref{prop:density}. This proves generic uniqueness.
For any such $g$ and any sequence equidistributed on $M$, every
subsequential limit of \eqref{eq:averages} belongs to $\mathcal P_g$
by Section~\ref{sec:preliminaries}. Hence
$\mu_N\rightharpoonup\LiouvilleProb{g}$ by compactness, proving
the equidistribution assertion of Theorem~\ref{thm:rigidity}.
\end{proof}
'''
w(15).write_text(s)
shutil.copy2(N/'supplied/10-crossing.tex',work/model)

