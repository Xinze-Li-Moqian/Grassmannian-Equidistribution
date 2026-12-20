from paper import *
s=orig(3)
s=swap(s,r'For $g\in\mathcal O$ we approximate',r'When the limiting orbital measure',r'''For $g\in\mathcal O$ we choose
free homotopy classes $c_n$ and weights $w_n>0$ so that the
weighted counting currents $w_n\CountingCurrent{c_n}$ converge
to the Liouville current $\LiouvilleCurrent{g}$
(Definitions~\ref{def:counting-current} and~\ref{def:liouville-current}).
Their self-intersections give a lower bound for the mass of
intersecting pairs of short segments. An upper bound involves
the absolute sine of the angle between the segments.
''')
w(3).write_text(s)
log('U003 回到证明概要，首次指明带权计数流、Liouville current 和两个定义的定位，保留主结果、摘要、人工审读与来源标记。')
