from paper import *
s=orig(19)
s=once(s,r'w_nc_n\rightharpoonup C_g',r'w_n\CountingCurrent{c_n}\rightharpoonup\LiouvilleCurrent{g}')
s=once(s,'where the second limit uses radial identification.',r'''where the first limit is in the space of currents and the second
uses radial identification.''')
s=swap(s,r'Choose a lift $\widetilde',r'Fix an orientation for each segment.',r'''Choose a unit speed lift $\widetilde\gamma_n$ and let
$\delta\in\Gamma$ be the deck transformation satisfying
\[
 \widetilde\gamma_n(u+\Len{h_n}(\gamma_n))
       =\delta\widetilde\gamma_n(u).
\]
Label the translates by $\Gamma/\langle\delta\rangle$.
As in Section~\ref{sec:current}, each ideal axis occurs with
the multiplicity of $c_n$. Since the diagonal action on linked
axes is free, $i(\CountingCurrent{c_n},\CountingCurrent{c_n})$
counts the ordered linked pairs of labels modulo $\Gamma$.

''')
s=once(s,r'''there are unique $a,b\in\Gamma$ with
$a\widetilde\gamma_n(u)=\widetilde x=b\widetilde\gamma_n(v)$.
Adding a full period to either parameter multiplies the corresponding element
on the right by $\delta^{-1}$.''',r'''there are unique $\delta_1,\delta_2\in\Gamma$ such that
\[
 \delta_1\widetilde\gamma_n(u)=\widetilde x
     =\delta_2\widetilde\gamma_n(v).
\]
Adding a full period to either parameter multiplies the corresponding
element on the right by $\delta^{-1}$.''')
s=swap(s,r'    s^2w_n^2 i(c_n,c_n)',r'\begin{equation}\label{eq:short-crossing}',r'''    s^2w_n^2 i(\CountingCurrent{c_n},\CountingCurrent{c_n})
       \leq(\nu_n\otimes\nu_n)(E_{h_n,s}).
\]
By bilinearity, continuity and \eqref{eq:crofton},
\[
 w_n^2 i(\CountingCurrent{c_n},\CountingCurrent{c_n})
  =i(w_n\CountingCurrent{c_n},w_n\CountingCurrent{c_n})
  \longrightarrow i(\LiouvilleCurrent{g},\LiouvilleCurrent{g})
  =\frac2\pi\Ar{g}.
\]
For fixed $s$, continuous dependence and compactness of $[0,s]^2$
make the meeting condition closed jointly in the metric and the
radially identified vectors. Applying the closed-set bound to
$\delta_{h_n}\otimes\nu_n\otimes\nu_n$ as $n\to\infty$ gives
''')
s=once(s,'Choose a unit speed lift','Choose a unit-speed lift')
w(19).write_text(s)
log('U019 对照图 17 的矩形核实完整参数周期、两条提升的标签、四种取向和权重的平方。把流的极限与切丛测度的上极限分两步处理。')
