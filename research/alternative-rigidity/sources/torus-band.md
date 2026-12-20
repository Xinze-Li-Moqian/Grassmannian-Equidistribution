# 无周期点的正则首积分与接触环面区

这是独立于候选 Section 4 的数学推导。本文中的结论均属手稿证明，尚未经过 Lean 验证。前四节证明局部环面区，后半部分独立检查它与 Baire 论证、共形扰动和共轭点之间的关系。

## 1. 精确命题

设 \(Q\) 是光滑三维流形，\(\alpha\) 是接触形式，\(X\) 是其 Reeb 场，\(\varphi_t\) 为相应的流。设 \(\Omega\subset Q\) 是开集，在 \(\Omega\) 上 \(X\) 的流对一切 \(t\in\mathbb R\) 存在并保持 \(\Omega\)。设
\[
H\in C^\infty(\Omega,\mathbb R),\qquad XH=0.
\]
假定非空开集 \(W\subset\Omega\) 上 \(dH\ne0\)，且 \(W\) 不含 \(X\) 的周期点。设 \(z\in W\) 正向复现。

则存在 \(0\) 的开区间 \(J\)、开嵌入 \(G:J\times\mathbb T^2\to\Omega\)、两个线性无关常协向量 \(A,B\in(\mathbb R^2)^*\) 及常向量 \(\omega\in\mathbb R^2\)，使得
\[
\begin{split}
 &G(0,0)=z,\qquad G(I,0)\in W,\qquad H(G(I,\theta))=c(I),\quad c'(I)\ne0,\\
 &G^*\alpha=(A+IB)\cdot d\theta,\qquad A\omega=1,\quad B\omega=0,\\
 &\varphi_t G(I,\theta)=G(I,\theta+t\omega),\qquad
 k\cdot\omega\ne0\quad(0\ne k\in\mathbb Z^2).
\end{split}
\]
本文 \(\mathbb T^2=\mathbb R^2/\mathbb Z^2\)，Haar 测度 \(d\theta\) 的总质量为一。环面区在 \(\Omega\) 中，允许它大部分位于 \(W\) 以外。我们只要求 \(G(I,0)\) 落在 \(W\)。

论文中 \(Q=S^gM\) 紧致，\(X\) 是测地场，\(\alpha\) 是度量诱导的接触形式。\(\alpha\wedge d\alpha\) 给出有限的满支撑不变体积，故每个非空 \(W\) 有这样的点 \(z\)。直接证明如下。对时间一映射，任一开集内永不返回的点集的非负整数次像两两不交，因而该点集为零测。仅有限次返回的点在其可数个逆像的并中。对可数拓扑基同时去掉这些零测集，即得到几乎处处的正向复现。

若只给出 \(W\) 上的首积分 \(h\)，并已知
\[
h(\varphi_t p)=h(p)\quad\text{只要 }p,\varphi_t p\in W,
\]
就在 \(\Omega=\bigcup_{t\in\mathbb R}\varphi_t W\) 上定义 \(H(\varphi_t p)=h(p)\)。端点条件保证定义无歧义，在每个 \(\varphi_t W\) 上与 \(h\circ\varphi_{-t}\) 一致，故光滑且不变。仅知 \(Xh=0\) 在非不变的 \(W\) 上成立，不能这样延拓。

## 2. 两次复现与局部横向流

沿流饱和后仍有 \(dH\ne0\)。必要时可缩小 \(\Omega\) 为 \(\{dH\ne0\}\) 中包含 \(W\) 的流不变开集。定义 \(Y\) 为
\[
\alpha(Y)=0,\qquad \iota_Y d\alpha=dH .
\]
由于 \(dH(X)=0\)，接触平面上 \(d\alpha\) 的非退化性给出唯一光滑解。且 \(YH=0\)，\(X,Y\) 线性无关。由 \(\varphi_t^*\alpha=\alpha\) 及 \(H\circ\varphi_t=H\)，有 \((\varphi_t)_*Y=Y\)。以下不要求 \(Y\) 完备。

令 \(c_0=H(z)\)。在 \(z\) 附近的接触平面中选取光滑向量场 \(V\) 使 \(dH(V)=1\)，并取其通过 \(z\) 的短积分曲线 \(\sigma(c)\subset W\)，满足 \(\sigma(c_0)=z\)。于是
\[
H(\sigma(c))=c,\qquad \alpha(\sigma'(c))=0.
\]
以 \(\psi_s\) 记 \(Y\) 的局部流。在 \(c_0\) 附近的一个开区间 \(J_0\) 及某个 \(a>0\) 上定义
\[
F(t,s,c)=\varphi_t\big(\psi_s(\sigma(c))\big),
\qquad (t,s,c)\in\mathbb R\times(-a,a)\times J_0 .
\]
只有短时间 \(\psi_s(\sigma(c))\) 需要局部存在。任意长的时间均由 \(\varphi_t\) 承担。因 \(F_t=X\)、\(F_s=Y\)、\(H\circ F=c\)，\(F\) 处处为局部微分同胚。又
\[
 F^*\alpha=dt+D(s,c)\,dc,\qquad D(0,c)=0,\qquad
 \partial_sD\,dc=\iota_{\partial_s}d(F^*\alpha)=dc.
\]
其中 \(D\) 与 \(t\) 无关来自 \(\varphi_t^*\alpha=\alpha\)。故
\[
                         F^*\alpha=dt+s\,dc.                 \tag{1}
\]

取 \(T_n\to+\infty\) 使 \(\varphi_{T_n}z\to z\)。在 \((0,0,c_0)\) 处的固定逆图中，写
\[
 \varphi_{T_n}z=F(t_n,s_n,c_0),\qquad(t_n,s_n)\to(0,0).
\]
置 \(P_n=T_n-t_n\)、\(q_n=-s_n\)。充分大 \(n\) 时 \(P_n>0\)，且 \(q_n\ne0\)，否则 \(z\) 有周期 \(P_n\)。因 \(q_n/P_n\to0\) 且各比值非零，可选两个 \(n\)，重新编号为 \(1,2\)，满足
\[
 |q_i|<a/10,\qquad P_1q_2-P_2q_1\ne0 .
\]
固定这两个真实时间 \(T_1,T_2\)。在同一逆图中对 \(\varphi_{T_i}\sigma(c)\) 取坐标 \((t_i(c),s_i(c),c)\)，第三坐标由 \(H\) 不变决定。由此 \(P_i(c)=T_i-t_i(c)\)、\(q_i(c)=-s_i(c)\) 光滑。缩小 \(J_0\)，两条严格不等式对全部 \(c\) 保持。

下面的等式是构造环面区的关键。对 \(i=1,2\) 以及任意 \(t\in\mathbb R\)，若 \(|s|<a\) 且 \(|s+q_i(c)|<a\)，则
\[
 F(t+P_i(c),s+q_i(c),c)=F(t,s,c).                          \tag{2}
\]
事实上，由构造 \(\varphi_{P_i(c)}\sigma(c)=\psi_{-q_i(c)}\sigma(c)\)，故两边在 \(s=-q_i(c)\) 相等。固定 \(t,c\) 后，两边都是 \(Y\) 的积分曲线，二者定义区间的交为包含该点的区间。唯一性给出 (2)。这样避开了对长时间横向流的任何假设。把 (1) 代入 (2)，比较 \(dc\) 系数，得
\[
                              P_i'(c)=-q_i(c).              \tag{3}
\]

## 3. 从局部条带到嵌入的环面区

写行协向量 \(P=(P_1,P_2), q=(q_1,q_2)\)，令 \(L(c)\) 为以 \(P,q\) 为两行的可逆矩阵。先在 \(\theta\in(-1/8,9/8)^2\) 上定义
\[
                  G_0(c,\theta)=F(P(c)\theta,q(c)\theta,c).
\]
此处 \(|q(c)\theta|<a\)。方块内两点相差某个整数向量时，逐坐标平移一个单位即可相连，所有中间点仍在方块内，故 (2) 使该公式光滑下降至 \(J_0\times\mathbb T^2\)。它是局部微分同胚，且由 (1)、(3)
\[
 H\circ G_0=c,\quad
 G_0^*\alpha=P(c)\cdot d\theta,\quad
 (G_0)_*\partial_{\theta_i}=P_i(c)X+q_i(c)Y .              \tag{4}
\]
目前的两个周期向量未必给出完整周期格。对于长时间平均和导数估计，(4) 已经足够。以下说明还可得到真正的嵌入。

固定 \(c\)。若 \(G_0(c,\theta)=G_0(c,\theta')\)，由 (4) 及常微分方程唯一性，
\[
       G_0(c,\theta+v)=G_0(c,\theta'+v)\quad(v\in\mathbb T^2).
\]
确实，可将 \(v\) 提升为实向量，比较参数 \(r\in[0,1]\) 上的两条直线像。两条像均已在整个区间定义，且服从同一向量场 \((Pv)X+(qv)Y\)。故每层的纤维恰为有限平移群
\[
 \Lambda_c=\{v\in\mathbb T^2:G_0(c,v)=G_0(c,0)\}
\]
的陪集。有限性由局部单射和紧致性给出。

群 \(\Lambda_c\) 在 \(c_0\) 附近恒定。对 \(\Lambda_{c_0}\) 中每个 \(v\)，用 \(G_0\) 在 \((c_0,v)\) 处的局部逆延续 \(G_0(c,0)\) 的这一原像。由 \(H\circ G_0=c\)，逆像的第一坐标必为 \(c\)。第二坐标是连续的，取值于有限子群的并，即 \(\mathbb Q^2/\mathbb Z^2\)。该集的连通子集均为单点，故每个延续均为常值。若收缩区间仍有新原像，取 \(c_n\to c_0\) 和相应原像的收敛子列，极限必为原有某个原像，与局部逆的唯一性矛盾。

以这一固定有限平移群取商，得到开嵌入。具体地，\(\Lambda_{c_0}\) 在 \(\mathbb R^2\) 的全逆像是包含 \(\mathbb Z^2\) 的秩二格，选其一组基构成常可逆矩阵 \(S\)。用 \(\theta\mapsto S\theta\) 从 \(\mathbb R^2/\mathbb Z^2\) 参数化商环面，复合后的映射在每层单射，不同层由 \(H\) 分开。因其仍是局部微分同胚，故为开嵌入。将 \(P,q,L\) 同时右乘 \(S\) 并沿用原记号，(3)、(4) 不变。

## 4. 无理方向与速度

令 \(\omega(c)=L(c)^{-1}(1,0)^{\mathsf T}\)。由 (4)
\[
  \varphi_t G_0(c,\theta)=G_0(c,\theta+t\omega(c)),\qquad
         P(c)\omega(c)=1,\quad P'(c)\omega(c)=0 .
\]
若某层上的 \(\omega(c)\) 与一个整数向量平行，则 \(\sigma(c)=G_0(c,0)\in W\) 周期，与假设矛盾。故第一分量非零，比值 \(\omega_2(c)/\omega_1(c)\) 连续且总为无理数。由区间的连通性，该比值恒定。于是 \(\omega'(c)\) 平行于 \(\omega(c)\)。再对 \(P(c)\omega(c)=1\) 求导得 \(P(c)\omega'(c)=0\)，故 \(\omega'(c)=0\)。这一步用到了接触形式，单有方向恒定尚不足以排除速度随层变化。

置 \(A=P(c_0),B=P'(c_0)\)。二者线性无关，因为 \(P'=-q\) 且 \(L\) 可逆。由 \(P(c)\omega=1\)，\(P(c)-A\) 属于固定一维空间 \(\mathbb R B\)。写成 \(P(c)=A+I(c)B\)，则 \(I(c_0)=0,I'(c_0)=1\)。取局部逆 \(c=c(I)\)，得到命题中的 \(G\)。

**假设的反向检验。** 仅针对某个固定的黎曼度量，上述环面区确实可能在共轭点区域内出现。取球面赤道邻域上的旋转度量
\[
 g=dr^2+a^2\cos^2r\,d\vartheta^2,\quad |r|<r_0<\pi/2,\quad
 \vartheta\in\mathbb R/(2\pi\mathbb Z),\quad a>0\text{ 无理}.
\]
在稍大的环带之外将正的翘曲因子光滑过渡至标准极帽。守恒量 \(\ell=a^2\cos^2r\,\dot\vartheta\) 处在 \(a\cos r_0<\ell<a\) 的单位速轨道被困于该环带。展开经度 \(a\vartheta\) 后得到单位球上的非赤道、不过极点的大圆，纬度的相点 \((r,\dot r)\) 每 \(2\pi\) 返回一次，原经度增加 \(2\pi/a\)，故无周期。这一开片中 \(d\ell\ne0\)，所有测地线沿途曲率为一，均有共轭点。因而排除该现象时确实需要使用度量变化或额外条件。



## 5. 独立复核后续推论所需的扰动方向

现在令 \(Q=S^gM\)，\(\Omega\subset\mathcal K_g\)，设 \(G\) 如上。以下只用 \(G\) 为局部微分同胚，故可跳过第 3 节的取商步骤。记
\[
 R_I(\theta)=\pi G(I,\theta),\qquad
 F(I,\theta)=f(R_I(\theta)),\quad
 \bar F(I)=\int_{\mathbb T^2} F(I,\theta)\,d\theta .
\]
此处 \(F\) 与第 2 节的条带坐标相互独立。我们证明存在 \(f\in C^\infty(M,\mathbb R)\) 和内点 \(I_*\) 使 \(\bar F''(I_*)\ne0\)。

先证 \(R_0\) 至少在一点降秩。取 \(\theta_0\) 和 \(v\in\mathbb R^2\) 使 \(v,\omega\) 线性无关。在测地变分
\[
    \gamma_r(t)=R_0(\theta_0+rv+t\omega)
\]
中，记沿 \(\gamma_0\) 的法向 Jacobi 分量为 \(j\)。由 \(G(0,\theta_0)\in\mathcal K_g\)，存在 \(a<b\) 和同一法向 Jacobi 方程的非平凡解 \(y\)，满足 \(y(a)=y(b)=0\)。若 \(j\) 在 \([a,b]\) 上无零，则
\[
  (y/j)'=\frac{y'j-yj'}{j^2}
\]
的分子为常数，积分后由端点同比为零推出此常数为零，从而 \(y=0\)，矛盾。故某时刻 \(j=0\)。此时 \(dR_0(v)\) 与 \(dR_0(\omega)=\dot\gamma_0\) 共线。只在实时间区间中选平行法向，无需 \(M\) 可定向。

在降秩点的角坐标附近取半径 \(r\) 的闭盘。选中心在其像点的底面坐标，使导数像位于水平轴。由一阶可微性，整个盘的像在宽 \(O(r)\)、高 \(o(r)\) 的矩形中。取 \(0\le f_r\le1\) 光滑，在此矩形等于一，并支撑在稍大一倍的矩形内。于是
\[
             \bar F_r(0)\ge c r^2,\qquad
          \int_M f_r\,d\mathrm A_g=o(r^2).                 \tag{5}
\]
另一方面，取固定 \([-d,d]\Subset J\)。由 \(G^*\alpha=(A+IB)\cdot d\theta\)，拉回的接触体积的绝对值为正常数乘 \(dI\,d\theta\)。接触体积与 Liouville 体积成常数比，底投影与面积成常数比。在紧条带上选有限个 \(G\) 的单射图，逐图换元，利用 \(f_r\ge0\) 得
\[
           \int_{-d}^d\bar F_r(I)\,dI\le C\int_M f_r\,d\mathrm A_g.
\]
常数与 \(r\) 无关。若 \(\bar F_r\) 在该区间仿射，则左边为 \(2d\bar F_r(0)\)，与 (5) 矛盾。固定任一充分小的 \(r\)，得到所需的 \(f,I_*\)。这是共轭点进入后半段的唯一位置。

## 6. 共形扰动与慢时间平均

设 \(g_\varepsilon=e^{2\varepsilon f}g\)。从 \(S^gM\) 至 \(S^{g_\varepsilon}M\) 使用 \((x,v)\mapsto(x,e^{-\varepsilon f(x)}v)\)，接触形式拉回为 \(e^{\varepsilon f\circ\pi}\alpha\)。在环面区记
\[
 \lambda=(A+IB)\cdot d\theta,\qquad
 X=\omega\cdot\partial_\theta,\quad Z=\eta\cdot\partial_\theta,
 \qquad A\eta=0,\quad B\eta=1 .
\]
此处 \(A\omega=1,B\omega=0\)。令
\[
 V=(ZF-I\,XF)\partial_I-F_I(Z-IX).
\]
直接代入 \(d\lambda=dI\wedge B\cdot d\theta\)，得到
\[
 \lambda(V)=0,\qquad
 \iota_Vd\lambda=dF-(XF)\lambda,\qquad VF=0.
\]
因此 \(e^{\varepsilon F}\lambda\) 的 Reeb 向量场恰为
\[
 X_\varepsilon=e^{-\varepsilon F}(X+\varepsilon V)
             =X+\varepsilon C+O(\varepsilon^2),\qquad C=V-FX .
\]
余项在每个较小紧条带上连同一阶导数一致有界。角平均为
\[
 \bar C(I)=(0,b(I)),\qquad
 b(I)=(I\bar F'(I)-\bar F(I))\omega-\bar F'(I)\eta,\qquad
 b'(I)=(I\omega-\eta)\bar F''(I).
\]
特别 \(b'(I_*)\ne0\)。这里零径向漂移和角向剪切均来自直接计算。

固定任意有限 \(S>0\)，取慢时间 \(s=\varepsilon t\) 及随动角 \(\vartheta=\theta-t\omega\)，只用 \(\varepsilon>0\)。设初态在某一较小紧条带中。则
\[
 (I_\varepsilon(s),\vartheta_\varepsilon(s))=
 (I,\theta+s b(I))+o(1)\quad(0\le s\le S),                 \tag{6}
\]
其中误差对初态和所示慢时间一致。

证明时把角变量提升到 \(\mathbb R^2\)。慢变量 \(w=(I,\vartheta)\) 满足
\[
 \dot w=C(I,\vartheta+\omega s/\varepsilon)+O(\varepsilon).
\]
先在大一圈的紧条带中估计，若离开则停在首次退出时。慢变量导数一致有界。对 \(C\) 的每个分量，快速平移时间长度为 \(L\) 的平均一致收敛到 \(\bar C\)。事实上，在紧条带上可用有限个角向三角项及连续的径向系数一致逼近 \(C\)。每个非零频率 \(k\) 的平均绝对值至多 \(1/(\pi L|k\cdot\omega|)\)，故只需 \(k\cdot\omega\ne0\)。将慢时间分为长 \(\sqrt\varepsilon\) 的小段，在每一段冻结慢变量为左端值。由 Lipschitz 界，冻结对积分的总误差为 \(O_S(\sqrt\varepsilon)\)，最后不足一段的误差亦然。每一完整段对应长 \(1/\sqrt\varepsilon\) 的快速平均，故替换为 \(\bar C\) 的积分总误差为 \(o_S(1)\)。由此
\[
  w(s)=w(0)+\int_0^s\bar C(I_\varepsilon(u))\,du+o_S(1)
\]
在停止前一致成立。径向分量先给出 \(I_\varepsilon(s)=I+o_S(1)\)，从而小 \(\varepsilon\) 时不会退出大条带。再代回角向分量得 (6)。局部微分同胚 \(G\) 把该短条带内的解送到真实的扰动测地流，因为初态及微分方程一致。没有假定整块环面在扰动后仍不变。也没有要求小除数下界或时间趋于无穷时的误差一致性。


## 7. 只用振幅的 Baire 论证

取固定参考单位丛 \(Q_*=S^{g_*}M\)、其上相容距离 \(d_*\)、可数开基 \(U\)。记 \(\rho_g:Q_*\to S^gM\) 为径向同构，\(\Phi_t^g=\rho_g^{-1}\varphi_t^g\rho_g\)。对各个基开集及正整数 \(m\)，定义
\[
 E_{U,m}=\left\{g:\ \forall p,q\in U,\ \forall t\ge0,\ 
 d_*(\Phi_t^g p,\Phi_t^g q)\le 1/m\right\}.
\]
固定 \(p,q,t\) 时，测地流对度量连续。这些集合是闭集，即使其定义涉及不可数个时间。排除可数多个边界 \(\partial E_{U,m}\)，得到与 \(W,H,f\) 的选择无关的剩余集。下面证明其中每个 \(g\) 均不能有第 1 节所述且位于 \(\mathcal K_g\) 的环面区。

设存在此环面区，写 \(G_*=\rho_g^{-1}G\)。取第 5 节的 \(I_*,f\)。因 \(G_*\) 局部单射、\(b'(I_*)\ne0\)，可取小 \(a>0\) 及整数 \(m\)，使
\[
 d_*\big(G_*(I_*,0),G_*(I_*,a b'(I_*))\big)>1/m.            \tag{7}
\]
在较小紧条带上，\(G_*\) 一致连续。其上的平移 \((I,\theta)\mapsto(I,\theta+t\omega)\) 对所有 \(t\) 等距。用 \(G_*\) 在 \((I_*,0)\) 处的一张局部逆图，可选含 \(G_*(I_*,0)\) 的基开集 \(U\) 足够小，使 \(g\in E_{U,m}\)。由去掉边界知 \(g\) 为内点。所以一切充分小的 \(g_\varepsilon\) 仍属于同一 \(E_{U,m}\)。径向同构复合相容，故第 6 节的初态在 \(Q_*\) 中总用同一个 \(G_*\) 表示。

固定一个足够大的 \(S\)，使 \((I_*,0)\) 和 \((I_*+a/S,0)\) 的像都在 \(U\) 内。选 \(T_n\to+\infty\) 使 \(T_n\omega\to -S b(I_*)\pmod{\mathbb Z^2}\)。这种时间存在，因为第 6 节的快速平移均值对每个非空开集中的非负非零连续测试函数给出正极限。令 \(\varepsilon_n=S/T_n\)。对两个固定初态应用 (6)，先使 \(n\to\infty\)，再用 \(g_{\varepsilon_n}\in E_{U,m}\) 得
\[
 d_*\left(G_*(I_*,0),\
 G_*\big(I_*+a/S,S[b(I_*+a/S)-b(I_*)]\big)\right)\le 1/m.
\]
这对每个充分大的固定 \(S\) 成立。令 \(S\to\infty\)，与 (7) 矛盾。先固定 \(S\) 再取扰动极限，最后才让 \(S\) 增大。整个过程只需有限时间映射对度量的连续性和慢时间平均的一致值收敛。

## 8. 接回候选 Section 4

把上面的剩余集与候选引理 **Generic returns** 的剩余集相交，再限制到开集 \(\mathcal C\)。固定其中任一度量。若 \(\mathcal K_g\) 内某个非空开片上存在光滑实函数 \(h\)，满足第 1 节的端点不变性，则 \(dh\) 在该片的每个非退化返回向量处为零。这只用候选 **Critical returns** 证明的点态部分。若 \(dh\ne0\) 于某一点，可缩至一个非空正则开片。因
\(\operatorname{Per}(g)\subset\overline{\mathcal D_g}\)，该片无周期点。沿流饱和后得到 \(\Omega\subset\mathcal K_g\) 和光滑首积分 \(H\)，由第 1–7 节推出矛盾。因此该 \(h\) 在每个连通分支上恒定。

对任意 \(\mu\in\mathcal P_g\)，在定向情形取 \(\mathcal K_g\) 内一小球，分别应用上述结论于正频部 \(u\) 的实部与虚部。若不可定向，使用候选固定度量命题中的等权提升和分支分离。取一小球使两局部分支相同或像互不相交，于是所选分支在原曲面的该球上满足端点不变性，对其实部与虚部分别应用同一论证。这样无须假设提升两倍周期仍非退化，也无须在覆盖空间独立地扰动度量。

由候选单侧 Fourier 传播引理，常值胚推出全局常值，再由零模消失得 \(u=0\)。不可定向时将所得等式从连通的定向双盖推下。故 \(\mathcal P_g=\{\bar\mu_g\}\)。此时才对任意给定的底面等分布序列使用闭图引理和紧性，推出整个累计提升序列弱收敛。这个条件蕴涵没有断言每个 \(g\) 上都存在底面等分布序列。

这条推导如经独立复核，可在 Theorem 1.3 中省去外部等分布存在性、宽度、支撑包含、解析近似、同宿相交及双曲周期轨道的输入。仍然需要正频光滑性、单侧传播、非退化返回的局部扰动与 Baire 逼近。它没有证明整个 \(\mathcal K_g\) 中周期向量稠密，也不直接解决文中其他地方需要等分布序列存在性的陈述。Lean 若采用这条路线，新增的主要工作是接触坐标、横向流与复现、坐标中一阶均值、大时间极限及临界投影的局部面积估计。已验证的宽度分支与这条数学候选应继续分开报告。

