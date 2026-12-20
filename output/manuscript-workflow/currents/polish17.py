from paper import *
s=w(17).read_text()
s=once(s,'write $\\Len{g}(c)$ for its \\emph{marked length}, the minimum length of a representative, counting multiplicity.',r'''write $\Len{g}(c)$ for its \emph{marked length}, the minimum
length of a representative, counting multiplicity.''')
s=once(s,'For local finiteness, the lines in a compact\nsubset of $\\mathcal G$ all meet a common compact ball. By proper\ndiscontinuity only finitely many translates of a compact period\nsegment of $\\ell$ meet that ball.',r'''To see local finiteness, take a compact subset
of $\mathcal G$. Its lines all meet a common compact ball.
Each translate of $\ell$ meeting the ball has a translate of a
fixed compact period segment meeting it. There are only finitely
many such translates by proper discontinuity.''')
s=swap(s,'For an arbitrary nontrivial class','Since the linked pairs are ordered',r'''For any nontrivial class $c$, choose a lift $\ell$ of its
hyperbolic geodesic and let $\delta\in\Gamma$ advance the lift by
one full period. Changing the lift conjugates $\delta$, and
reversing the parametrization replaces it by $\delta^{-1}$.
If the traversal multiplicity is $m$, then $\delta$ is the
$m$th power of a generator of $\operatorname{Stab}_\Gamma(\ell)$.
The subgroup $\langle\delta\rangle$ thus has index $m$ in the
stabilizer. Equivalently, we can include the multiplicity in
the choice of cosets and write
\[
 \CountingCurrent{c}
    =\sum_{[a]\in\Gamma/\langle\delta\rangle}\delta_{a\ell}.
\]
''')
s=once(s,'of a primitive geodesic contributes twice. Each of the two\nlines is counted $m$ times on iteration, so',r'''of a primitive geodesic contributes twice. More generally, taking
$m$ traversals multiplies the weight of each line by $m$, so''')
s=once(s,'For an $m$-fold\ntraversal we set','For an $m$-fold\ntraversal, $m\\ge1$, we set')
s=once(s,'We identify an unoriented hyperbolic line with its unordered\npair of ideal endpoints. Write $\\mathcal G$ for the space of\nsuch pairs of distinct points of $\\partial_\\infty\\widetilde M$,\nwith the quotient topology.',r'''Let $\mathcal G$ be the space of unordered pairs of distinct points
of $\partial_\infty\widetilde M$, with the quotient topology.
We identify each unoriented hyperbolic line with its pair of
ideal endpoints.''')
s=once(s,'Let $\\Gamma$ be the deck group of $\\widetilde M\\to M$.\nLet $\\mathcal G$', 'Write $\\Gamma$ for the deck group of $\\widetilde M\\to M$.\nLet $\\mathcal G$')
s=once(s,'A \\emph{geodesic current} on $M$ is a $\\Gamma$-invariant Radon\nmeasure','A \\emph{geodesic current} on $M$ is a $\\Gamma$-invariant positive\nRadon measure')
w(17).write_text(s)
