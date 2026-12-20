from paper import *
s=(N/'units/U017/v1/source'/un(17)).read_text()
s=swap(s,'Each translate of $\\ell$','For any nontrivial class',r'''The translates of a compact period segment under the stabilizer
cover $\ell$, and only finitely many $\Gamma$-translates of that
segment meet the ball by proper discontinuity.

''')
s=once(s,'Primitivity makes the shift through one period a generator. This also holds for a one-sided\ngeodesic, whose generator reverses the transverse direction.',r'''Primitivity makes the shift through one period a generator.
For a one-sided geodesic this generator reverses the transverse
direction but still acts by translation along $\ell$.''')
s=once(s,'one full period. Changing the lift conjugates $\\delta$, and\nreversing the parametrization replaces it by $\\delta^{-1}$.','one full period. This realizes $c$ as the conjugacy class of\n$\\delta$ up to inversion. Changing the lift conjugates $\\delta$,\nwhile reversing the parametrization replaces it by $\\delta^{-1}$.')
s=once(s,'stabilizer. Equivalently, we can include the multiplicity in\nthe choice of cosets and write','stabilizer. Each line therefore occurs with the correct multiplicity\nin the sum')
s=once(s,'Let $\\widehat c$ be a class on $\\widehat M$ and $c$ the class of\nits projection, with all traversals retained. We claim that','Let $c$ be the projection of a nontrivial class $\\widehat c$ on\n$\\widehat M$, retaining all traversals. Then')
s=once(s,'It suffices to consider $\\widehat c$ primitive. If the underlying\nprimitive geodesic downstairs is two-sided, its lifts form two','By linearity in the traversal multiplicity, it suffices to take\n$\\widehat c$ primitive. If the underlying primitive geodesic\ndownstairs is two-sided, its lifts form two')
s=once(s,'Now choose $w_n>0$ and classes $\\widehat c_n$ with',r'''Choose classes $\widehat c_n$ with projections $c_n$ and weights
$w_n>0$ such that''')
s=once(s,'Since $J$ leaves the measure on $\\mathcal G$ unchanged,','As $J$ leaves the measure on $\\mathcal G$ unchanged,')
fig=part(s,r'\begin{figure}','For nonorientable $M$')
s=s.replace(fig,'')
s=once(s,'We can choose representatives',fig+'We can choose representatives')
s=once(s,r'\begin{definition}[Geodesic',r'''\begin{samepage}
\begin{definition}[Geodesic''')
s=once(s,'functions on $\\mathcal G$.\\n' if False else 'functions on $\\mathcal G$.\n\nTwo lines','functions on $\\mathcal G$.\\par\\nopagebreak\n\nTwo lines')
s=once(s,'\\end{definition}\n\n\\begin{figure}',r'''\end{definition}
\end{samepage}

\begin{figure}''')
w(17).write_text(s)
log('U017 初排 47 页无警告。图 16 第 35 页，在首次引用之后隔开整页。将图移至相交定义后，收紧局部有限性的论证，另核实 c 对应的共轭与取逆。')
