from paper import *
s=(N/'units/U025/v1/source'/un(25)).read_text()
s=swap(s,r'Each fiber of',r'Suppose a deck',r'''Each fiber of $\chi$ is a point or a compact interval
\cite[Theorem~3.2, Lemmas~3.4--3.5 and Definition~4.1]{GR}.
A nontrivial fiber is the projection of a transverse interval of
parallel vectors cut out by a horosphere in a maximal flat strip.
''')
w(25).write_text(s)
log('U025 原试排图 21 插在横截区间说明的句中。把来源放到纤维分类句尾，让覆盖变换的几何解释与图在同一页。候选图原件存档，两份备选图与英文图注已按定稿记号独立编译并查看。')
