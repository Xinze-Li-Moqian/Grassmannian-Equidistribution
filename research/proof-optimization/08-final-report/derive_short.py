"""Regenerate an independent, shorter candidate. Only files below compact/ are written."""
from pathlib import Path
import re
root = Path(__file__).resolve().parent.parent / '07-optimized-manuscript'
target = root / 'compact'
def save(name, t):
    f = target/name
    f.parent.mkdir(exist_ok=True, parents=True)
    f.write_text(t.rstrip()+'\n')
def splice(t, a, b, replacement=''):
    i = t.index(a)
    j = len(t) if not b else t.index(b, i+1)
    return t[:i]+replacement+t[j:]
def rep(t, a, b):
    assert a in t, a
    return t.replace(a, b)
def get(name):
    return (root/name).read_text()
def sec(k):
    return get('sections/'+k+'.tex')
def publish(k, t):
    save('sections/'+k+'.tex', re.sub(r'\n{3,}', '\n\n', t))
s = get('main.tex')
s = rep(s, ' In both cases\nthe periods can be chosen to be $j+o(1)$.','')
s = rep(s, '\\input{sections/05-periods}\n','')
save('main.tex', s)
save('macros.tex', get('macros.tex'))
s=sec('01-introduction')
s=rep(s, r'with repetition allowed,', r'with repetitions allowed,')
s=rep(s,r'such that $L_j=\Len g(\gamma_j)\to\infty$ and',
      r'such that, writing $L_j=\Len g(\gamma_j)$,')
s=splice(s, 'It can be chosen so that', r'\end{theorem}')
s=rep(s,r'See Sections~\ref{sec:jets} and~\ref{sec:periods}.',r'See Section~\ref{sec:jets}.')
s=splice(s, 'In both assertions the primitive lengths',r'\end{theorem}')
s=splice(s, 'Recording the angles at these crossings', r'\begingroup',
   r'See Corollary~\ref{cor:count}.'+'\n\n')
publish('01-introduction', s)
s=sec('01-related')
s=rep(s,r'We include a direct argument so as'+'\n'+r'to allow the prescribed jets above.',
 r'We only need the persistence of the orbit supplying a strict'+'\n'+r'inequality, which allows us to fix the prescribed jets.')
s=splice(s,'For metrics without focal points, a result',r'\subsubsection{Topology','\n\n')
s=splice(s,'We will use this law in the converse direction.', 'The key is an identity',
 r'''Our converse criterion uses the total self-intersection count.
Once the base is equidistributed, its leading coefficient detects
equidistribution of the symmetrized tangent lifts.
''')
publish('01-related', s)
s=sec('01-outline')
s=splice(s, 'The angles test whether', 'Without conjugate')
s=splice(s,'Joining long pieces of two periodic axes',r'Section~\ref{sec:fixed}','\n\n')
s=splice(s,r'Section~\ref{sec:closing} removes short orbits','',
 r'''Section~\ref{sec:closing} passes from the convex hull to
length-weighted averages and proves the closing statements.''')
publish('01-outline', s)
publish('02-selection',sec('02-selection'))
s=sec('03-rigidity')
s=splice(s,'Suppose $E_g$ has positive','Then every flow-invariant',r'''Suppose that $E_g$ contains a nonempty open subset.
''')
s=splice(s,'On an oriented surface the preceding argument',r'\begin{corollary}\label{cor:conj}',r'''On an oriented surface the preceding argument gives $\dd u=0$
on $E_g$. On a nonorientable surface let $u_1,u_2$ denote the two
local values upstairs. Their sum and product are smooth invariant
functions downstairs. Both have zero differential on $E_g$.
On a connected open box in $E_g$ they are therefore constant.
The unordered pair of roots is fixed, hence each branch is
constant. This reasoning uses the marked period downstairs
without an assumption about the return after twice that period.

In either case $u$ is constant, say $c$, on some nonempty open
set. The open set on which $u-c$ vanishes locally is invariant
under the flow and under rotation. Indeed, for a test supported
there its pairing with $u-c$ after rotation is a smooth one-sided
Fourier series vanishing on an arc. Finitely many translates of
this series have identically zero product. A lowest nonzero
term would give a nonzero lowest term of the product. Thus the
pairing vanishes at every angle. Rotations and geodesic segments
connect any two points of the oriented unit bundle. The zero
mode now gives $c=0$. Consequently $\delta=0$, also after descent.
\end{proof}

On $S^2$ and $\mathbb{RP}^2$ no dynamical hypothesis is needed.
On the Riemann sphere there are no nonzero holomorphic differentials
of positive order, so the lowest-mode argument alone suffices
\cite{BLP}. For the projective plane apply it on the orientation
cover.

''')
s=splice(s,r'\begin{remark}[The first moment]','')
publish('03-rigidity',s)
s=splice(sec('04-intersections'),'At a self-crossing use','')
publish('04-intersections',s)
s=sec('05-currents')
s=splice(s,r'The conclusions about $\chi(M)$',r'\end{lemma}','\n')
s=splice(s,'Under the alternative nondegeneracy hypothesis',r'Now let $\delta$','\n\n')
s=splice(s,'Under the alternative hypothesis, if the two extremal axes','Every finite convex',
 r'''Compare the periodic strip assertion of
\cite[Lemma~3.2]{GRgreen} on orientable surfaces.

''')
publish('05-currents',s)
s=sec('06-approximation')
s=splice(s,'At a relative interior point, or under the alternative',r'\subsection{A common')
s=rep(s,r'\mathcal R_0',r'\mathcal R')
s=splice(s,'The prescribed lengths will follow',r'For $g\in\mathcal R\cap\Conj$',r'''The observation following
Proposition~\ref{prop:extend} gives geometric distinctness and
proves Theorem~\ref{thm:individual}, since the approximants
in $\mathcal B_n$ are hyperbolic. ''')
s=splice(s,r'\subsection{Two further fixed-metric consequences}','')
publish('06-approximation',s)
s=sec('07-closing')
s=splice(s,'We use a local perturbation twice.',r'\subsection{The endpoint of a',
 r'''We first pass from a convex hull of orbit probabilities to a
sequence of actual geodesics. To close a prescribed ray in a
conformal class we shall need a separate local perturbation.

\begin{proof}[Proof of Theorem~\ref{thm:main}]
For $g\in\mathcal R$, Corollary~\ref{cor:conj} and
Theorem~\ref{thm:individual} put $\LiouvilleProb g$ in the closed
convex hull of the oriented primitive periodic probabilities. In
the conjugate case use both orientations of each symmetrized orbit.

Use a summable weighted sum of absolute differences on a dense
sequence in the unit ball of continuous tests to measure weak
approximation. For each $k\ge1$ choose a finite block with
length-weighted average within $1/k$ of $\LiouvilleProb g$.
Indeed, given a finite convex combination with coefficients $a_i$
and lengths $L_i$, taking $\lfloor na_i/L_i\rfloor$ copies of
each orbit approximates that combination as $n\to\infty$. Let $b_k$
be the total length of the block. Repeat each block at least
once and sufficiently often that the cumulative length after
stage $k$ is at least $k(1+b_{k+1})$. Completed blocks converge in
average by splitting off any fixed initial part. An incomplete
block at stage $k+1$ contributes a fraction at most $1/k$.
This gives convergence along all prefixes, and symmetrization
preserves the limit.
\end{proof}

''')
s=splice(s,r'Let $\mathcal E$ consist',r'\subsection{Prescribing a ray}')
s=splice(s,r'\subsection{An open obstruction','')
publish('07-closing',s)
content='\n'.join((target/f).read_text() for f in ['main.tex']+['sections/'+n+'.tex' for n in
 ['01-introduction','01-related','01-outline','02-selection','03-rigidity','04-intersections','05-currents','06-approximation','07-closing']])
for f in set(re.findall(r'\\input\{(figures/[^}]+)\}',content)):
    save(f+'.tex',get(f+'.tex'))
keys={k for s in re.findall(r'\\cite(?:\[[^\]]*\])?\{([^}]+)\}',content) for k in s.split(',')}
bib=get('references.tex')
head, *entries=bib[:bib.index(r'\end{thebibliography}')].split(r'\bibitem{')
save('references.tex',head+'\n\n'.join(r'\bibitem{'+b.strip() for b in entries if b.split('}')[0] in keys)+'\n\n'+r'\end{thebibliography}')
print('Compact version,',len(keys),'references')

