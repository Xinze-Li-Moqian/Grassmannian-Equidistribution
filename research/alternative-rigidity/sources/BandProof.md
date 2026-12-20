# 从局部首积分到共同角速度的环面族

这份补记对应已检查的 §§2–3 接触条带论证。它与早期手稿 [torus-band.md](torus-band.md) 中引入辅助向量场的方案有两处差别。证明直接计算截面坐标变换，整个过程只使用测地流的完备性。所得角参数化处处是局部微分同胚，允许同一层的不同角点映射到同一个向量。无需把两次回归补成完整周期格。

## 一、精确输入和输出

设 \(g\) 为闭连通曲面上的光滑度量，允许曲面不可定向。取 \(p\in\mathcal K_g\) 正向复现，取过 \(p\) 的光滑小截面。假设该截面中 \(p\) 的某邻域无周期点，并且有实值光滑函数 \(h\) 满足 \(h(p)=0,\ dh_p\ne0\)。对每个实时间，只要轨道段两端落在该邻域，便要求 \(h\) 在两端相等。无须规定中间轨道段的位置。

设 \(\Theta=(\mathbb R/\mathbb Z)^2\)。结论给出 \(\delta>0\)、定义在 \(\Theta\times(-\delta,\delta)\) 上的光滑局部微分同胚 \(F\)，以及 \(A,C\in(\mathbb R^2)^*\) 和 \(\omega\in\mathbb R^2\)，使得
\[
 \varphi_tF(\theta,I)=F(\theta+t\omega,I),\qquad
 F^*\alpha=(A+IC)\,d\theta,\qquad
 F(\Theta\times\{0\})\subset\mathcal K_g.
\]
每一层若 \(F(x,I)=F(y,I)\)，则 \(F(x+a,I)=F(y+a,I)\) 对一切 \(a\in\Theta\) 成立。Lean 的两个线性泛函定义在 \(\mathbb R^2\times\mathbb R\) 上，本构造中二者均消去竖直分量。配对恒等式对经过指定点的任意一阶可微曲线成立。实际构造还给出 \(\omega\) 斜率无理，且整个条带像均在 \(\mathcal K_g\)。下游仅用中心层的共轭性质。

## 二、直接由接触形式构造坐标

以 \(c=h\) 为截面的一条坐标，另一坐标记为 \(u\)。测地流是接触形式 \(\alpha\) 的 Reeb 流，故流盒内
\[
 \alpha=dt+a(u,c)\,du+b(u,c)\,dc,\qquad
 \partial_u b-\partial_c a\ne0 .
\]
第二式来自截面上 \(d\alpha\) 非退化。令
\[
 K(u,c)=\int_0^u a(v,c)\,dv+c\,b(0,0).
\]
把截面沿流移动时间 \(-K(u,c)\)，便消去了 \(du\) 项，且中心点不变。剩余系数 \(s=b-\partial_c K\) 满足 \(s(0,0)=0\) 和 \(\partial_u s\ne0\)，故 \((s,c)\) 是移动后的截面坐标。记其参数化为 \(\sigma\)，并写
\[
 F_0(t,s,c)=\varphi_t\sigma(s,c),\qquad
 F_0^*\alpha=dt+s\,dc,\quad |s|,|c|<r.
\]
完整流把时间变量延至 \(\mathbb R\)，并保持每点局部可逆。改变截面只改变同一条轨道上取标记的位置，所以无周期和端点不变性保留。由 \(\mathcal K_g\) 的开性和不变性可取整个条带像均在其中。

### 同层重叠

固定真实时间 \(T\)，将 \(\varphi_T\sigma(s,c)\) 在某次回归的落点附近写为
\[
 \varphi_T\sigma(s,c)=\varphi_{T+\tau(s,c)}\sigma(U(s,c),c).
\]
末坐标保持，取决于两端在截面上的不变性。接触形式的拉回给出
\[
 s\,dc=d\tau+U\,dc,\qquad \partial_s\tau=0,\quad
 \partial_c\tau=s-U.
\]
在小矩形上，\(\tau\) 只依赖 \(c\)，因而 \(U(s,c)=s-\tau'(c)\)。特别地，若 \(\varphi_T\sigma(s_0,c)=\sigma(s_1,c)\)，则
\[
 \varphi_T\sigma(s_0+b,c)=\sigma(s_1+b,c)
\]
对一切充分小的 \(b\) 成立。对一个固定的 \(T,c,s_1-s_0\)，等式成立的 \(b\) 构成允许范围中的相对开闭集。允许范围是两个开区间的交，故每当两端落在条带内，等式即成立。此处只使用了邻域内的坐标逆，没有定义一条全局横向流。

## 三、复现为什么给出一组稳定于层参数的角坐标

选 \(T_n\to+\infty\)，使 \(\varphi_{T_n}p\to p\)。在中心逆图读出坐标 \((t_n,s_n,0)\)。令 \(P_n=T_n-t_n,\ q_n=-s_n\)。则 \(P_n\to+\infty,\ q_n\to0\)。因 \(p\) 非周期，大 \(n\) 时 \(q_n\ne0\)。各比值 \(q_n/P_n\) 非零且趋零，可取两项使
\[
 |q_1|+|q_2|<r,\qquad P_1q_2-P_2q_1\ne0.
\]
现在固定这两次观察时间，允许起点从 \(p\) 移为 \(\sigma(0,c)\)。落点仍在原逆图中，故 \(P_j(c),q_j(c)\) 皆光滑，严格不等式在共同的层区间内保持。用上一节的重叠公式并比较 \(dc\) 系数，得到
\[
 F_0(t+P_j,s+q_j,c)=F_0(t,s,c),\qquad P_j'=-q_j.
\]
符号可由 \(\varphi_{P_j}\sigma(0,c)=\sigma(-q_j,c)\) 复核。此时 \(\tau(0,c)= -P_j(c)\) 且 \(U(0,c)=-q_j(c)\)，因而 \(-P_j'=q_j\)。

**整数格拼接。** 同一层内，上式对任意整数线性组合也成立，只要首尾都在条带中。可逐步排列剩余的有符号横向位移。若当前坐标非负，有负步长就先取它，因步长绝对值小于 \(r\) 而不会越过下端。若没有负步长，则剩余均非负，任意一步均不超过最终坐标。当前坐标为负时交换正负。归纳后全部中间点均合法。此论证使大整数的格位移也无需长时间横向流。

写 \(P=(P_1,P_2), q=(q_1,q_2)\)。\(q_2\) 不能为零，否则独立性给出非零时间的闭轨。若 \(-q_1/q_2=m/n\in\mathbb Q\)，则 \(nq_1+mq_2=0\) 而 \(nP_1+mP_2\ne0\)，也得到闭轨。故 \(-q_1/q_2=\ell\) 取无理值，在连通的层区间上恒定。由接触恒等式，
\[
 (P_1+\ell P_2)'=-(q_1+\ell q_2)=0,\qquad R=P_1+\ell P_2\ne0 .
\]
所以 \(\omega=(1,\ell)/R\) 与层无关。\(I=P_2(c)-P_2(0)\) 是局部光滑坐标，记逆为 \(c=\kappa(I)\)。则
\[
 P(\kappa(I))=(P_1(0),P_2(0))+I(-\ell,1).
\]
这一选择与用 \(P'(0)\) 作为仿射直线方向的写法只差一个非零常数缩放。

## 四、角坐标的下降、逆图和重合点

对 \(\theta\in\Theta\) 先逐分量选取 \([0,1)\) 代表元 \(x\)，定义
\[
 F(\theta,I)=F_0(P(c)x,q(c)x,c).
\]
因 \(|q_1|+|q_2|<r\)，代入合法。整数格拼接保证任何另一合法代表元都给同一点。因此在任意点的邻域均可固定一个光滑的实提升，无需对选取代表元时的取整运算求导。矩阵 \((P,q)\) 各层可逆，\(\kappa\) 有光滑局部逆，\(F_0\) 是局部微分同胚，合成即得 \(F\) 的光滑局部逆。Lean 还构造了该逆在环境切丛中的光滑延拓，逆恒等式仅在单位切丛上断言。

因 \(P\omega=1,\ q\omega=0\)，平移 \(x\mapsto x+t\omega\) 始终给合法代表元，并使流时间增加 \(t\)。同时
\[
 F^*\alpha=P\,dx+(P'+q)x\,dc=P\,dx.
\]
若同层两个参数有相同的像，上述同层重叠论证使任意共同小角位移后像仍相同。沿任意角直线再用一次开闭论证便得到所有共同角平移。该结论不使用时间一旋转的稠密性。

## 五、离散扰动中容易混淆的极限

令 \(P_s\) 是沿 \(g_s=e^{2sf}g\) 径向识别的时间一映射。紧子带上局部逆给出 \(P_sF(a)=F(a+v+sZ_s(a))\)、\(Z_s\to Z\) 一致，其中 \(v=(\omega,0)\)。每一步变分只在 \(s=0\) 计算。因为起点在底面固定，端点的能量一阶变分与单位速条件给出
\[
 (A+IC) Z^\theta(\theta,I)
       =-\int_0^1 f\big(\pi F(\theta+t\omega,I)\big)\,dt.
\]
负号来自 \(g\) 中的速度平方为 \(e^{-2sf}\)。任何 \(n\) 之前只需单位长度的变分。

对固定 \(a,a'\)，先借局部单射和同层角平移性质，取得仅依赖这对初值的 \(\varepsilon>0\)。设两个短位移 \(d,e\) 与公共相位 \(b,c\) 满足
\(F(a+b+d)=F(a+c)\)、\(F(a'+b+e)=F(a'+c)\)，其中相位只改变角坐标。若没有统一的小尺度使 \(d=e\)，可取 \(d,e\to0\)，并令 \(b\to b_0,c\to c_0\)。极限给出 \(b_0,c_0\) 在两初值的层中各自对应同一点。共同平移 \(c-c_0\) 把 \(c\) 替成 \(b_0+(c-c_0)\)。两侧遂分别落在同一局部逆图中，位移竖分量为零，角分量模整数格相同。因位移充分小，实际相同。这里的初值固定至关重要。

随后固定 \(0<L<\varepsilon/K\)，其中 \(K\) 是 \(\|Z_s\|\) 的上界，且 \(LK\) 小于子带边缘距离。取 \(s=L/n\)，有
\[
 w_{k+1}=w_k+sZ_s(a+kv+w_k),\quad
 \|w_k\|\le ksK,\qquad
 \left\|\frac{w_n}L-\frac1n\sum_{k<n} Z(a+kv)\right\|
 \le m_Z(LK)+\|Z_s-Z\|_\infty.
\]
对这个 \(L\) 令 \(n\to\infty\)。同时观察的闭图性质给出任意极限中的公共相位 \(c\)，刚才的小位移结论遂使 \(w_n(a)-w_n(a')\to0\)。**先固定 \(L\) 再除以 \(L\)**，两平均差的上极限至多 \(2m_Z(LK)\)。平均本身与 \(L\) 无关，最后令 \(L\downarrow0\)。对同相位异层的初值应用逐点结论，再用一致界和支配收敛积分，Haar 平均与层无关。无需假定所有层有公共单射半径以处理不同原像，也无需令 \(n\omega\) 稠密。

## 六、Lean 与手稿的对应

| 数学步骤 | 主要模块 | 声明 |
|---|---|---|
| 选定正则层，消去横向系数 | StripCoordinates, Levels, Normalization | level_coordinates, gauge_exists, Disk.area_ne, Seed.normal |
| 保持端点关系和接触坐标 | Panel, StripTranslation, Returns | Panel.formula, contact_translation, Panel.translation, Panel.period, Mark.row |
| 两个实际回归及共同参数区间 | Recurrence | Panel.marks, Panel.grid, strip_of_seed |
| 整数格、无理性和仿射坐标 | TorusBand | StripPeriod.lattice, slope_irrational, Grid.fixed_direction, Grid.affine |
| 角变量、逆图和流 | Phase, Inverse, Coordinates, Chart | Strip.germ, Strip.move, Good.coordinates, Strip.chart |
| 接触配对及同层重合 | Action, Pairing, Deck | action_lift, Strip.cancellation, Strip.pairing, Strip.deck |
| 完整入口 | Strip.Proof | Grassmannian.NoWidth.band_of_seed |

上述入口实际编译通过，连同十二项中间定理的公理检查均仅含 propext、Classical.choice、Quot.sound。中间计算没有隐藏的宽度、等分布、解析波前集、横截同宿或一般无理旋转稠密性输入。早期手稿构造完整周期格、进而得到全局嵌入的可选加强未进入该入口。这里对离散扰动的核查是交叉审阅，正式 Lean 声明归 NoWidth 中的 PairRelation、Observation、SmallLifts、PairLimits、Meeting、Action、Obstruction 等模块。
