from trial import *
s=(N/'checks/join/source'/un(14)).read_text()
s=once(s,r'''\begin{enumerate}[label=\textup{(\alph*)},leftmargin=*,itemsep=2pt,parsep=0pt]''',r'''\begin{enumerate}[label=\textup{(\alph*)},leftmargin=*,itemsep=2pt,parsep=0pt,
                  beginpenalty=10000]''')
s=once(s,r'''return. We shall use the first Birkhoff coefficient, which
measures the variation of the rotation angle to lowest order in
the action (Section~\ref{sec:twist}). Its nonvanishing is an
additional generic property. It does not follow from the
Kupka--Smale condition.''',r'''return. We use the first Birkhoff coefficient, which measures
the cubic twist in the normal form of Section~\ref{sec:twist}.
Its nonvanishing is an additional generic property and does
not follow from the Kupka--Smale condition.''')
s=once(s,r'''The orbit is hyperbolic and we keep it.''',r'''Both multipliers may be negative. In either case the orbit
is hyperbolic and we keep it.''')
s=once(s,'Both multipliers may be negative. In either case the orbit\nis hyperbolic and we keep it.','The two multipliers can both be negative. For either sign we\nkeep this orbit, which is hyperbolic.')
a=once(s,r'''The two multipliers can both be negative. For either sign we
keep this orbit, which is hyperbolic.''',r'''For either sign of the multipliers the orbit is hyperbolic,
so we keep it.''')
b=once(s,r'''The two multipliers can both be negative. For either sign we
keep this orbit, which is hyperbolic.''',r'''If both multipliers are negative, each eigendirection is
reversed on the first return. For either sign we keep this
orbit, which is hyperbolic.''')
b=b.replace('each eigendirection is\nreversed','the orientation on each\neigenline is reversed')
trial(14,1,{'complete':(14,s),'pair':(14,a),'negative':(14,b)},[24,25,26,27,28,29])

