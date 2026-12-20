from layout15 import *
z=once(d,r'''Since $\overline D$ remains disjoint from $\Gamma_h$, the point
$q_h$ is homoclinic to $\Gamma_h$.''',r'''It is homoclinic since $\overline D$ remains disjoint from $\Gamma_h$.''')
z=once(z,r'''is hyperbolic, by Lemma~\ref{lem:cover-ks} in the covering case. The normal Jacobi equation is unchanged by the local
isometry, so $\widehat\Gamma\subset\mathcal K_{p^*g_0}$.''',r'''is hyperbolic, by Lemma~\ref{lem:cover-ks} in the covering case.
The local isometry $p$ preserves the normal Jacobi equation,
so $\widehat\Gamma\subset\mathcal K_{p^*g_0}$.''')
z=once(z,r'''We use the hitting times
of $D$ near $-t_s$ and $-t_u$, respectively.''',r'''For each arc we take the
hitting time of $D$ near $-t_s$ or $-t_u$, respectively.''')
z=once(z,r'''The forward and backward tails of the orbit of $q$ meet the interiors
of the local stable and unstable curves at $z$, respectively.
In particular, we can fix times $t_s>0$ and $t_u<0$ with''',r'''The two tails of the orbit of $q$ return to $\Sigma$ arbitrarily
close to $z$. Choose $t_s>0$ and $t_u<0$ so that''')
z=once(z,r'''To reach $D$ from these two points we flow for times $-t_s$''',r'''with both points in the interiors of the respective arcs.
To reach $D$ from them we flow for times $-t_s$''')
z=once(z,r'''In these coordinates the intersection equation is''',r'''The intersection equation on $D$ is''')
z=once(z,r'''$C^1$ convergence
(Figure''',r'''$C^1$ convergence (Figure''')
y=once(z,r'''The local isometry $p$ preserves the normal Jacobi equation,
so $\widehat\Gamma\subset\mathcal K_{p^*g_0}$.
The theorem of Contreras and Oliveira now gives a homoclinic
point of $\widehat\Gamma$, transverse by the Kupka--Smale condition.''',r'''As $p$ is a local isometry, the normal Jacobi equation along
the lifted geodesic agrees with that downstairs. Thus
$\widehat\Gamma\subset\mathcal K_{p^*g_0}$. Applying the theorem
of Contreras and Oliveira to $p^*g_0$ gives a homoclinic point
of $\widehat\Gamma$. This intersection is transverse by
Definition~\ref{def:kupka-smale}(ii).''')
x=once(y,r'''For each arc we take the
hitting time of $D$ near $-t_s$ or $-t_u$, respectively.
Transversality to $D$ gives the same $C^1$ continuity for
these hitting maps.''',r'''Use the hitting times of $D$
near $-t_s$ for the stable arc and near $-t_u$ for the unstable arc.
Transversality to $D$ gives the same $C^1$ continuity for
the resulting maps to $D$.''')
x=once(x,r'''It is homoclinic since $\overline D$ remains disjoint from $\Gamma_h$.''',r'''Since $\overline D$ stays disjoint from $\Gamma_h$, we have $q_h\notin\Gamma_h$.''')
if __name__=='__main__': trial(15,1,{'revA':(15,z),'revB':(15,y),'revC':(15,x)},[29,30,31,32,33])
