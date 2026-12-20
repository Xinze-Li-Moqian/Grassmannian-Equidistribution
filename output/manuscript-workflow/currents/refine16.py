from paper import *
s=(N/'units/U016/v1/source'/un(16)).read_text()
s=swap(s,r'We shall approximate','When the limiting',r"""We approximate the Liouville current by positive multiples of
counting currents. For small $s>0$, the mass of pairs of
intersecting segments of length $s$ is bounded below by $s^2$
times the self-intersection of the weighted current. For an upper
bound we use the fact that nearly parallel segments can meet only
for a narrow range of relative positions.
""")
w(16).write_text(s)
log('U016 在节首写明交数乘以 s² 才是相交质量的下界，避免读者把自交数直接与质量比较。')
