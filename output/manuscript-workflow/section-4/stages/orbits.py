from paper import *
s=orig(12)
s=swap(s,'In a flow box',r'\begingroup',r'''On $\mathcal K_g$ we can now restrict the invariant function $u$
of Section~\ref{sec:analytic-regularity} to a transverse disk.
Near a periodic orbit each return preserves this restriction.
Even contraction in one direction and expansion in the other
allow nonconstant analytic invariants. For instance, the map
$(x,y)\mapsto(x/2,2y)$ preserves $xy$, which vanishes on both
axes. The additional constraint we shall use comes from an orbit
that leaves a neighborhood of the periodic orbit and returns
along its stable manifold.

''')
s=once(s,r'''To study the flow near a periodic orbit $\Gamma$ of least period
$T$, fix $p\in\Gamma$ and take a small disk $\Sigma$ through $p$''',r'''Let $g$ be a smooth metric and $\Gamma\subset S^gM$ a periodic
orbit of least period $T$. Fix $p\in\Gamma$ and take a small disk
$\Sigma$ through $p$''')
s=once(s,r'''To see why the return preserves area, fix $z=(x,v)\in S^gM$
and let''',r'''We shall use area preservation twice. At $p$ it restricts the
spectrum of the linearized return. On a disk about an elliptic
fixed point it will give an integral constraint on the displacement
after many returns (Section~\ref{sec:elliptic-cycles}).
The relevant area form comes from the contact structure of $S^gM$.

For $z=(x,v)\in S^gM$ let''')
s=once(s,r'The chain rule in $S^gM$ gives',r'''The return time varies with $z$, so the chain rule in $S^gM$ gives''')
s=once(s,r'''The \emph{multipliers} of $\Gamma$ are the eigenvalues of $A$.''',r'''
The \emph{multipliers} of $\Gamma$ are the eigenvalues of $A$.''')
s=once(s,r'''Figure~\ref{fig:linear-return-models} compares the hyperbolic and elliptic cases.''',r'''In the hyperbolic case write $E^s$ and $E^u$ for the contracting
and expanding eigenlines, respectively. Figure~\ref{fig:linear-return-models}
compares the two linear models.''')
s=once(s,r'''Open and filled dots mark $v$ and $Av$, respectively.''',r'''Open and filled dots mark $v\in T_p\Sigma$ and $Av$.''')
s=once(s,r'''to the rigid rotation model.''',r'''to the rigid rotation model. A nonlinear elliptic return need
not preserve such a family of tori in the suspension.''')
s=once(s,r'''On $\Sigma$ we study convergence to $p$ under iteration of $\Phi$
(Figure~\ref{fig:return}(a)).
For the flow we measure convergence to the orbit as a whole.''',r'''Convergence to $p$ under iteration on $\Sigma$ corresponds to
approach to $\Gamma$ under the flow (Figure~\ref{fig:return}(a)).
An invariant continuous function takes its value on $\Gamma$
along every orbit approaching $\Gamma$ in either time direction.
We shall need the two surfaces swept out by these orbits and,
in particular, their intersections away from $\Gamma$.''')
s=once(s,r'''Write $W^s(p)$ and $W^u(p)$ for the traces of the weak manifolds
on $\Sigma$. In Figure~\ref{fig:return}(c),''',r'''Write $W^s(p)$ and $W^u(p)$ for the traces of the weak manifolds
on $\Sigma$. Their local branches through $p$, denoted by
$W^s_{\mathrm{loc}}(p)$ and $W^u_{\mathrm{loc}}(p)$, are tangent
to $E^s$ and $E^u$ as shown below. In Figure~\ref{fig:return}(c),''')
s=once(s,r'''We need analyticity to straighten the stable curve in
Proposition~\ref{prop:analytic} and continuous dependence to
preserve a transverse crossing in Section~\ref{sec:density}.''',r'''The local curves enter the proof in two different regularity
classes. For an analytic return we will straighten them in
analytic coordinates in Proposition~\ref{prop:analytic}. To follow
a transverse crossing as the metric varies in Section~\ref{sec:density},
we need their continuous dependence in $C^1$.''')
s=once(s,r'''For the
unstable curve apply the argument to the inverse return.''',r'''The inverse return has contracting space $E^u$ and depends
continuously in $C^1$ on the original return on a smaller disk.
Applying the same argument to it gives the unstable curve.''')
s=once(s,r'''Flowing the local curves gives the weak manifolds.''',r'''The flow saturations of the local curves give the two weak
manifolds in Definition~\ref{def:weak-manifolds}.''')
w(12).write_text(s)

s=once(s,r'''On $\mathcal K_g$ we can now restrict the invariant function $u$
of Section~\ref{sec:analytic-regularity} to a transverse disk.
Near a periodic orbit each return preserves this restriction.''',r'''For an analytic metric on an oriented surface,
Lemma~\ref{lem:analytic} allows us to restrict $u$ to a transverse
disk in $\mathcal K_g$. Each return preserves this restriction.''')
s=once(s,r'''axes. The additional constraint we shall use comes from an orbit
that leaves a neighborhood of the periodic orbit and returns
along its stable manifold.''',r'''axes. We shall exploit a further constraint on the invariant
function when an orbit approaches the same periodic orbit in
both time directions.''')
s=once(s,r'''to the rigid rotation model. A nonlinear elliptic return need
not preserve such a family of tori in the suspension.''',r'''to the rigid rotation model. Ellipticity alone does not imply
a foliation by invariant tori.''')
s=once(s,r'''$\Sigma$ through $p$
transverse to the flow, so that''',r'''$\Sigma$ through $p$ transverse to the flow, so that''')
w(12).write_text(s)
