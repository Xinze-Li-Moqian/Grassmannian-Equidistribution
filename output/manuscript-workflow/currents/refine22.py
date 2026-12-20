from paper import *
s=(N/'units/U022/v1/source'/un(22)).read_text()
s=swap(s,'We may now',r'\begin{proposition}',r'''We may now assume $\chi(M)<0$. For $g\in\mathcal O$ we evaluate
the length functionals of nearby metrics on a fixed sequence of
weighted counting currents converging to $\LiouvilleCurrent{g}$.

''')
s=once(s,r'''Fix smooth real test
functions $f_1,\ldots,f_m$ with $f_1=1$. Take a closed ball $B$
of positive radius centered at zero in $\R^m$ so small that''',r'''Fix smooth real test functions $f_1,\ldots,f_m$ with $f_1=1$.
Take a closed ball $B$ of positive radius centered at zero in
$\R^m$ so small that''')
s=once(s,r'''Uniform approximation gives the first limit below.
The second holds along every subsequence by the choice of $c_n,w_n$.''',r'''The moment estimates therefore extend to all
continuous tests by uniform approximation, while the counting
currents retain their limit along the chosen subsequence. Thus''')
s=once(s,'while the counting\ncurrents retain','while the weighted\ncounting currents retain')
w(22).write_text(s)
log('U022 初排第 43 页的疏松警告已经消失。回读改用同一列流与邻近度量的长度泛函描述选择步骤，点明常数测试对一致逼近的作用。')
