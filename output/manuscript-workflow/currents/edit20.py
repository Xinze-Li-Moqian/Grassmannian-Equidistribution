from paper import *
s=swap(orig(20),'For $g','Differentiating',r'''Let $g\in\mathcal O$ and suppose $\chi(M)<0$. Once we have chosen
classes $c_n$ and weights $w_n>0$ with
$w_n\CountingCurrent{c_n}\rightharpoonup\LiouvilleCurrent{g}$,
Proposition~\ref{prop:angular} reduces the problem to arranging
that the weighted orbital measures of the geodesic representatives
project in the limit to $\dd\Ar{g}$. ''')
s=once(s,r'''project in the limit to $\dd\Ar{g}$. Differentiating
marked lengths along $e^{2sf}g$ gives the integral of $f$ along
a minimizing geodesic. We shall vary the metric to approximate
finitely many area integrals at once.''',r'''project in the limit to $\dd\Ar{g}$. Differentiating the marked
length of a fixed class along $e^{2sf}g$ gives the integral of
$f$ along a minimizing geodesic. We shall vary the metric to
approximate finitely many area integrals at once.''')
w(20).write_text(s)
log('U020 第 6 节开头给出流空间上的逼近，单独说明待实现的极限投影。保留定类变分与有限个测试函数的目标。')
