from paper import *
s=orig(16)
s=swap(s,'In the proof of','upper bound we use',r"""For $\chi(M)<0$, the proof of Theorem~\ref{thm:individual}
uses two measures associated with a closed geodesic. Its counting
current depends only on the free homotopy class, whereas its
orbital measure records the tangent directions along the geodesic.

We shall approximate the Liouville current by positive multiples
of counting currents. The self-intersection of each weighted
current gives a lower bound for the mass of pairs of short
segments that meet. For an
""")
s=once(s,'segments that meet. For an\nupper bound we use the fact that nearly parallel segments can meet\nonly for a narrow range of relative positions.','segments that meet. For an upper bound we use the fact that nearly\nparallel segments can meet only for a narrow range of relative\npositions.')
w(16).write_text(s)
log('U016 开头明确同一闭测地线给出的两类测度各记录什么，交数下界由带权计数流给出。回读全节，复查 §5.2 原有五个编号公式的标签以及双覆盖和取向平均的不同用途。')
