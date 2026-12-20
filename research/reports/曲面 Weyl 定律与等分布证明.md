# 从曲面宽度到方向等分布，证明可以缩到哪里？

**曲面的 Weyl 律已有精确结果，现稿最值得缩短的是有共轭点时从位置到方向的证明。** 对闭连通光滑黎曼曲面，余维一体积谱满足 $\omega_p\sim\sqrt{\pi p A_g}$，每个宽度都能写成有限条闭测地线长度的正整数和（[LMN 定理 1.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2)，[CM 定理 1.2、推论 1.5](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2)）。若保持[李与李工作稿的四条主结论](../../overleaf/sections/01-introduction/00-main-results.tex)，建议直接引用底面等分布，用一次支撑论证找到稠密非退化周期点，再让这些点消去任意候选分布的微分。这样，原 §4 的解析正则性、寻找双曲轨道及横截同宿的步骤都可退出主证明。若愿意增加一段独立变分论证，**更有价值的目标是预先指定任意共形类，仍在类内得到泛型方向等分布**。下文给出这条候选证明及其复核要点，其中无共轭点部分仍用原稿 §§5–6，Lean 记录也只支持特定条件下的推导。

## 一　已刊宽度定理给足了底面信息，一阶变分仍看不到第四角模

设 $A_g$ 为总面积，$\alpha_g=dA_g/A_g$，$\bar\mu_g=\alpha_g\,d\theta/(2\pi)$。将单位速闭测地线 $\gamma$ 的弧长测度沿正、反切向各提升一半，再除以长度 $\ell_\gamma$，记所得概率为 $s_\gamma$。稿件 1.1 要在**同一度量**上选曲线，使
$$
 \sigma_N=\frac{\sum_{j\le N}\ell_{\gamma_j}s_{\gamma_j}}
                {\sum_{j\le N}\ell_{\gamma_j}}\ \rightharpoonup \bar\mu_g.
$$
允许重复，要求每个前缀都参与极限。只在底面测试就是 $\pi_\#\sigma_N\to\alpha_g$。单条轨道概率收敛则是更强的取样要求，出现在 1.4。这里没有按长度截断全体本原闭轨，Weyl 律中的 $p$ 也不计数闭轨。

**核对同一个谱。** 以模二一维周链的零分支即边界空间为靶，取立方子复形上的平坦连续扫掠，要求无质量集中、一次生成元的第 $p$ 次杯幂拉回非零。对每族取切片长度的上确界，再对所有合格族取下确界，得到 $\omega_p$（[CM 定义 2.1–2.3](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8)，[零分支约定](https://arxiv.org/pdf/1803.04273#page=6)）。Liokumovich–Marques–Neves 的余维一定理在环境维数二，即 $n=1$，给出 $\omega_p/\sqrt p\to a(1)\sqrt{A_g}$，其中 $a(1)>0$ 与度量无关（[Annals 2018，定理 1.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2)）。Chodosh–Mantoulidis 证明对每个 $p\ge1$ 存在互异的本原浸入闭测地线，使
$$
 0<\omega_p(g)=\sum_{i=1}^{N(p)}m_i\ell_g(\gamma_i),\qquad m_i\in\mathbb N_{>0}.
$$
允许交叉，定理不要求可定向或泛型，也没有断言每个临界网都分解为闭轨。他们还证明固定宽度对度量的 $C^0$ 拓扑连续，并由单位圆球的 $2\pi\lfloor\sqrt p\rfloor$ 算出 $a(1)=\sqrt\pi$（[IHÉS 2023，定理 1.2、1.4 与推论 1.5](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2)，[引理 2.4](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8)）。下面只需普适正常数。若把闭轨实现归给经典 Almgren–Pitts 正则性，就会漏掉 CM 用相变方法解决的曲面难点。

**为什么不直接变分到方向？** 在正交标架中写 $v=(\cos\theta,\sin\theta)$，任意度量变化 $h$ 对长度的一阶贡献为
$$
 \tfrac12 h(v,v)=\tfrac14(h_{11}+h_{22})
 +\tfrac14(h_{11}-h_{22})\cos2\theta+\tfrac12 h_{12}\sin2\theta.
$$
即使能同时匹配一切张量测试，也只得到 $0,\pm2$ 模。取单位平坦方环面和无理数 $a$，交替选水平线 $y=ja\bmod 1$ 和竖线 $x=ja\bmod 1$。每条长一，截距的非零整数频率平均由几何级数趋零。于是所有前缀的极限是面积乘四个坐标方向的等权概率。它流不变、反向不变，二阶矩为 $I/2$，却把 $\cos4\theta$ 积成 $1$，Liouville 概率给 $0$。这个例子只检验推理的充分性，未声称这些线实现宽度，也不反驳泛型定理。

取流平移仍给同一积分。改求二阶导数还要处理轨道移动，首项渐近没有提供导数收敛。扩大到接触形式或可逆 Finsler 度量可以增加测试方向，但大空间的剩余集可能避开黎曼子空间。局部给范数平方加入小项 $\epsilon\chi(x)|v|^2\cos4\theta$，即能保持强凸和可逆而破坏二次型条件（[Irie 定理 1.1](https://arxiv.org/pdf/1812.01869#page=2)，[Liu–Liu 对偶函数的说明](https://arxiv.org/pdf/2206.15152v3#page=3)）。各向异性谱也要分开看，[De Rosa–Halavati 预印本定理 1.2–1.4](https://arxiv.org/pdf/2610.18599#page=3) 的 Weyl 律包含二维，方向等分布定理限于环境维数 3–6，且各项的平稳泛函可以变化。

## 二　用 Poisson 核和 Jacobi 方程缩短 §3，再用稠密回归替换 §4

**最短的外部输入。** [Liu–Liu 预印本 v3，定理 1.4](https://arxiv.org/pdf/2206.15152v3#page=4) 直接给光滑泛型黎曼度量上一列非退化闭测地线，满足上述长度加权底面极限。若正文希望全用刊本，取 [Li–Staffa 定理 1.1](https://doi.org/10.1090/tran/9028) 的底面序列与 [Anosov 的非退化度量定理，§2 定理 1](https://doi.org/10.1070/IM1983v021n01ABEH001637) 的两个剩余集之交即可。光滑测试经一致逼近扩至连续测试。两种入口任选其一，以下固定这样的 $g$。论证也可从有限凸组合出发。

记 $\mathcal P_g$ 为流不变、速度反向不变且投影为 $\alpha_g$ 的概率集合，$\mathcal K_g$ 为整条轨线上某处出现共轭对的单位向量组成的流不变开集。下述是对[原稿 §3](../../overleaf/sections/03-conjugate-points/00-opening.tex) 与[备选 §4](../alternative-rigidity/section4-alternative.tex) 的纸面简化。先证**每个** $\mu\in\mathcal P_g$ 的支撑包含 $\mathcal K_g$，此步不需泛型性。

**把正性变成一个有符号的导数。** 先设曲面定向。以 $\bar\mu_g$ 为参照，把 $\mu$ 看作标量分布。投影给 $\mu_0=1$，反向不变使奇模消失。取
$$
 F=1+2\sum_{k>0}\mu_k,\qquad q=\Im F,\qquad V=\partial_\theta .
$$
因测地向量场 $X$ 只将频率升降一级，$XF$ 只有严格正频率。又 $\Re F=\mu$，故 $\Re XF=0$，从而 $XF=0$。逐模有 $Vq=|D_\theta|\mu$，这里乘子为 $|k|$（[原稿 Fourier 约定](../../overleaf/sections/03-conjugate-points/30-fourier.tex)）。Bohr–Lefeuvre–Paternain 证明闭定向曲面上流不变且第零、第一模光滑的分布，其奇异支撑内的轨线无共轭对。因此 $F$ 在 $\mathcal K_g$ 光滑，$\mu$ 在此有光滑非负密度（[刊本推论 4.2](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19)）。正性还要另证。

令 $P_r$ 是纤维上归一化 Poisson 卷积，核为 $p_r(t)=(1-r^2)/(1-2r\cos t+r^2)$。对任意非负反向对称测度 $\sigma$，将相差 $\pi$ 的两项配对，得到
$$
 \frac{p_r(t)+p_r(t+\pi)}2=p_{r^2}(2t)\ge\frac{1-r^2}{1+r^2},
 \qquad P_r\sigma\ge\frac{1-r^2}{1+r^2}\sigma_0.
$$
乘子 $(r^{|k|}-1)/(1-r)$ 的绝对值至多 $|k|$，光滑测试的 Fourier 系数快速衰减，故 $(P_r\sigma-\sigma)/(1-r)\to-|D_\theta|\sigma$ 于分布意义。对支撑外的非负测试，$\sigma$ 项为零，而 $(1+r)/(1+r^2)\to1$。取 $\sigma=\mu$，即得 $-Vq\ge1$ 于支撑外，在 $\mathcal K_g$ 上可按点读取。

**一个无零点解就产生矛盾。** 若 $z\in\mathcal K_g$ 在支撑外，整条轨道 $z_t$ 也在支撑外。按[原稿的标架](../../overleaf/sections/03-conjugate-points/20-transport.tex)，$H=[V,X]$，$[X,H]=KV$。由 $Xq=0$ 得
$$
 w(t)=Vq(z_t)\le-1,\qquad w'=-Hq(z_t),\qquad w''+K(\pi z_t)w=0.
$$
共轭对给同一方程的非零解 $j$，在 $a<b$ 两端为零。Wronskian $W=j'w-jw'$ 恒定，故
$$
 0=[j/w]_a^b=W\int_a^b w^{-2}\,dt .
$$
这迫使 $W=0$，进而 $j=0$，矛盾。至此已得支撑命题，无需再选三个时刻。

若要把结论加强为**共轭区内密度处处严格正**，仅需处理支撑内的零点。若 $\mu(z)=0$，取光滑偶截断 $0\le\chi\le1$ 紧支于共轭区，靠近 $z$ 及其反向时为一。写 $b=\chi\mu$，$\sigma=\mu-b$。前者全局光滑，后者在 $z$ 附近为零。上式给 $-|D_\theta|\sigma\ge1-b_0$ 于该邻域，左边等于 $-Vq+|D_\theta|b$，故可在此取值。对 $b$ 的光滑极限则给 $-|D_\theta|b(z)=\lim P_rb(z)/(1-r)\ge b_0(z)$。相加得 $Vq(z)\le-1$。密度沿流不变，逐点重复即可使用同一个 Wronskian 矛盾。这里没有从分布收敛直接推出点态收敛，也没有断言到区域边界仍有统一正下界。

**用一个极限找点，再对任意分布求导。** 先取上述底面序列对称提升的一个弱极限 $\rho$。由紧性和不变性，$\rho\in\mathcal P_g$。记 $D$ 为至少有一个非退化正回归的周期向量集，反向回归与原回归的逆共轭。因所有近似概率载于 $D$，
$$
 \mathcal K_g\subseteq\operatorname{supp}\rho\subseteq\overline D.
$$
现在假设 $\mathcal K_g\ne\varnothing$。对**任意另取**的 $\mu\in\mathcal P_g$ 构造上面的 $F$。在 $D\cap\mathcal K_g$ 的点取横截盘 $\Sigma$ 和相应回归 $P$。令 $a=F|_\Sigma$，则
$$
 a\circ P=a,\qquad da_z(DP_z-I)=0.
$$
非退化使括号内可逆，故 $da_z=0$。再用 $XF=0$ 得 $dF_z=0$。稠密性和光滑性给 $dF=0$ 于共轭区，从而在一个连通小球上 $F=c$。这里没有预先使用 1.1 的方向等分布。

要把常值延拓到全局，对紧支于局部消失区的测试 $\psi$，将 $F-c$ 与旋转后的 $\psi$ 配对。所得圆周光滑函数只有单侧频率，在零附近的开弧上消失。取有限个平移，使平移后的零弧盖住圆周。乘积恒零，但若原函数有最低非零频率，乘积最低项系数为该系数的幂乘非零相位，矛盾。故配对恒零。局部消失区遂在纤维旋转和测地流下都不变，连通性给全空间。由 $F_0=1$ 得 $c=1$，即 $\mu=\bar\mu_g$。此步要传播单侧分布，单独传播实部会缺少频率条件（[原稿 §4 的延拓步骤](../../overleaf/sections/04-rigidity/30-local-rigidity.tex)）。

**不可定向时只对两个对称多项式求导。** 将概率等权提升到连通定向双盖。局部等距保持共轭对，故楼上支撑结论先推回楼下，照旧得到 $D$ 在共轭区内稠密。对任意候选概率的提升构造 $\widehat F$。它在楼下共轭区有两个局部值 $h_1,h_2$，换图只置换这两个值。于是 $h_1+h_2$ 与 $h_1h_2$ 都是楼下光滑流不变量，因流将两张纤维双射到下一对。对两者应用横截论证，在一个均匀覆盖的连通小球上得常数 $s,p$。每个提升球上 $\widehat F$ 连续且只能取方程 $z^2-sz+p=0$ 的根，故为常数。楼上作单侧延拓再推下即可。这样只需一次回归无乘子 $1$，避开了乘子 $-1$ 平方后变成 $1$ 的漏洞。

于是 $\mathcal P_g=\{\bar\mu_g\}$。任何底面等分布序列的每个对称弱极限都在这个单点集中，紧性给全列收敛。这就同时解释了 1.3 和 1.1 的有共轭点分支。原稿[解析度量下从一条横截同宿轨道出发的判据](https://yangyanglisite.com/math_papers/CLGE.pdf#page=11)仍有独立内容，本论证使用了开集上的稠密回归。

## 三　只用两个端点的 Weyl 律，也能在指定共形类中选轨

若目标到此为止，可以跳过本节。若要绕过 Li–Staffa、Liu–Liu 的底面等分布定理以及多参数族的几乎处处可微性，以下推导只取第一节的连续性、闭轨实现和 Weyl 渐近。关键是**先对一个测试选一条轨，待度量固定后才用分离定理同时处理全部测试**。这也是在预定共形类 $\mathscr F=\{e^{2u}g_0:u\in C^\infty(M)\}$ 中重做泛型论证的理由。

**首次到达引理。** 设连续函数 $w$ 在 $[a,b]$ 上满足 $w(b)>w(a)$。每个内点的值都由可数个光滑有限维模型之一实现为 $w(t)=G(t,x)$，$D_xG(t,x)=0$。模型定义于开域，空间维数 $d$ 可变，只计预先指定的合格实现。则至少有一个合格实现满足 $\partial_tG\ge0$。

反设所有合格实现的时间偏导都为负。对 $w(a)<y<w(b)$，取首次到达时间 $t_y$ 和一个实现 $x_y$。连续性保证 $y<z$ 时 $t_y<t_z$。逐模型证明这些水平值构成外测度零集，按 $d$ 归纳。用可数小矩形覆盖负偏导区，闭包仍在该区。$d=0$ 时每块至多有一个水平。若某个纯空间导数非零，取最低阶 $k\ge2$，便有某个 $k-1$ 阶导数 $H$ 满足 $H=0$ 且 $H_{x_i}\ne0$。按导数和坐标分组，在可数张隐函数图上消去 $x_i$。链式法则中新增各项含 $G_{x_i}=0$，故空间临界性和时间偏导均保留，可用低一维的结论。

余下各点的所有正阶纯空间导数都为零。在同一矩形内，先用时间严格递减，再在 $x_y$ 作 Taylor 展开，得
$$
 0<z-y\le G(t_y,x_z)-G(t_y,x_y)\le C|x_z-x_y|^{d+1}.
$$
空间网格只需 $O(\delta^{-d})$ 个边长 $\delta$ 的小盒，每盒所对应水平的直径至多 $O(\delta^{d+1})$。总外长度趋零。可数并无法覆盖整个水平区间，证毕。该论证不需要连续或可测地选取实现。

**应用到宽度。** 给定任意非空相对开集 $U\subset\mathscr F$，光滑实函数 $f$ 和 $\epsilon>0$，取 $g_t=e^{2tf}g\in U$，$0\le t\le b$，$b>0$。由两端各自的 Weyl 律，对充分大且固定的 $p$，
$$
 w(t)=\log\frac{\omega_p(g_t)}{\sqrt{A_{g_t}}}+\frac{\epsilon t}{2}
 \quad\Longrightarrow\quad w(b)-w(0)\longrightarrow\epsilon b/2>0
 \quad(p\to\infty).
$$
把每条实现轨道切成正长度且短于注入半径的弧，以各顶点为独立变量 $x$。相邻端点避开对角线和割迹，距离在附近光滑。记各闭折线的总长为 $L_i(t,x)$，用 $\sum_i m_iL_i$ 代替分子得到模型 $G$。切分数、重数和坐标图仅需可数多种。真实闭轨上入射与出射切向相同，顶点变分抵消。固定端点求时间导数，测地性消去弧内变分，而 $A_{g_t}=\int e^{2tf}dA_g$。写 $a_i(f)=\ell_i^{-1}\int_{\gamma_i} f\,ds_{g_t}$，即得
$$
 \partial_tG
 =\sum_i\frac{m_i\ell_i}{\sum_j m_j\ell_j}\,a_i(f)
  -\alpha_{g_t}(f)+\epsilon/2 .
$$
首次到达引理遂给某一条轨满足 $a_i(f)\ge\alpha_{g_t}(f)-\epsilon/2>\alpha_{g_t}(f)-\epsilon$。只对模型求导，未对谱或极限求导。

**让这个严格不等式在邻域中持续成立。** 设选中的度量为 $h$，周期为 $T$。取轨迹上一小段无其他分支经过的嵌入弧。可先取本原轨，同向切触由唯一性排除，反向切触会在两参数中点给零速度，自交因横截和紧性只有有限个。令 $a$ 为带截断的横坐标，沿全轨为零且一段上 $da\ne0$。变化 $h_s=e^{2sa^2}h$ 保持沿轨的一阶喷射，故保持轨道、参数和周期。面积平均连续，严格余量仍在。沿轨曲率为 $K_h-sB$，其中 $B=2|da|_h^2\ge0$。

平行法向经过 $2T$ 必复原。若二次回归退化，则有非零 $2T$ 周期解 $j_s''+(K_h-sB)j_s=0$。对不同例外参数的方程交叉相乘相减，积分得 $\int_0^{2T}B j_sj_r=0$。由方程唯一性，$\sqrt B j_s$ 均非零。可分的 $L^2$ 空间中此类两两正交向量至多可数，故可选任意小参数使 $2T$ 非退化，顺带保证 $T$ 非退化。这一步可参照 [White 引理 2.6](https://arxiv.org/pdf/1503.01803v1#page=3) 的局部扰动。双盖对称多项式只需后一个结论。

**固定度量后再取凸包。** 横截不动点由隐函数定理延续，周期允许变化。存在满足严格不等式的非退化轨道遂是相对开稠密条件。对一致稠密的可数光滑测试和容差 $1/n$ 取交，同一 $g$ 对所有连续实函数都满足
$$
 \sup_{\gamma\ \mathrm{非退化}} a_\gamma(f)\ \ge\ \alpha_g(f).
$$
令 $Q$ 为这些 $s_\gamma$ 的弱闭凸包。$\pi_\#Q$ 紧凸，若不含 $\alpha_g$，严格分离将给一个违反上式的连续测试。故存在 $\rho\in Q$ 投影为 $\alpha_g$，正好可供第二节使用。不同测试可以用不同轨，整个推导没有把它们误当成同一条。

在有共轭点分支，唯一性给 $\bar\mu_g=\rho\in Q$。要恢复 1.1 的全前缀形式，先选逼近目标的有限凸组合，再按 $\lfloor N a_i/\ell_i\rfloor$ 次重复权为 $a_i$ 的轨，使归一化长度权误差之和小于 $1/k$。预选所有块 $B_k$，记总长为 $b_k$。每阶段至少走一整块，并重复至累计长度至少 $k b_{k+1}$。完整块端点按长度加权收敛，第 $k\ge2$ 阶段未完成块对测试 $\psi$ 的额外误差至多 $2\|\psi\|_\infty/(k-1)$。因而所有前缀均收敛，仍允许重复。

## 四　固定共形类要重做两支的泛型论证，尤其要保住交数条件

**候选加强。** 对每个预先给定的 $\mathscr F$，其中存在依赖该类的相对剩余集，使 1.1 成立。令 $\mathcal N$ 为无共轭点度量闭集，取
$$
 C_F=\mathscr F\setminus\mathcal N,\qquad
 O_F=\operatorname{Int}_{\mathscr F}(\mathscr F\cap\mathcal N).
$$
前两节的刚性与第三节的相对选择给 $C_F$ 中相对泛型的 1.3。取相对内点很重要，不能擅自把 $O_F$ 换成全空间内点与 $\mathscr F$ 的交。两支相对开集的并只漏掉相对闭集的边界，故开稠密。将各支的第 $k$ 个相对开稠密条件取并，再对 $k$ 取交即可拼接。相同的论证也可在全度量空间独立运行。

**为什么保留 §§5–6？** 在 $O_F$ 中 $\mathcal K_g$ 为空。原稿[§6.1](../../overleaf/sections/06-selection/10-minimizers.tex) 在第二个代表独有的弧段共形缩短，保留第一个代表，利用无共轭点下同类闭测地线均最短得到矛盾。相对内点足以容许此扰动，代表唯一性、连续性与排除非负 Euler 特征的论证仍适用。[§6.2](../../overleaf/sections/06-selection/20-selection.tex) 选加权计数 current $w_n\eta_{c_n}\to\mathcal L_g$，其中 $\mathcal L_g$ 是由稿件所取 Liouville 横截测度定义的 geodesic current。对多个底面测试同时极大化
$$
 w_n\ell_{g_t}(c_n)-\int_M e^{t\cdot f}\,dA_g-|t|^2,\qquad g_t=e^{2t\cdot f}g .
$$
极限上界为 $-|t|^2$，原点取等。线元比较控制移动参数，故极大点趋零。内点一阶条件在同一条曲线上给全部底面矩。这解释了为什么本支不宜改成单测试后取凸包，它还要求单条曲线保有指定的交数极限。

[§5 的短段角刚性](../../overleaf/sections/05-currents/30-angular-rigidity.tex) 只用无共轭点和光滑收敛。交数给下界，局部放大后的角概率 $\lambda$ 满足
$$
 \iint|\sin(\theta-\phi)|\,d\lambda(\theta)d\lambda(\phi)\le 2/\pi.
$$
交数迫使几乎处处取等，核的非恒定偶 Fourier 系数全负，故偶模消失，反向对称消去奇模。这才恢复全部方向。随后在 $O_F$ 内作原稿的开稠密选择，得到相对泛型的 1.4，单轨概率收敛也给长度加权平均收敛。全支撑进而给周期向量稠密。给定初值，可用共形度量使**附近向量**周期化，[§6.3](../../overleaf/sections/06-selection/30-closing.tex) 将向量精确移回的微分同胚一般会改变共形类。

**下一轮调研只需盯住两个缺口。** 若想删去这支的选参，先查 [Mamani 的商流和周期提升](https://arxiv.org/pdf/2309.08091#page=12) 能否对 Liouville 概率证明几乎处处单点纤维或唯一提升。仅有同一推前不足以识别极限，[Climenhaga–Knieper–War 定理 1.1](https://arxiv.org/pdf/1903.09831#page=2) 的统计目标是最大熵概率。另一方向是把 [Ruggiero 定理 A–B](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN266833020_0208/LOG_0014.pdf#page=2) 的 $C^2$ 内点判据推进到光滑相对内点。已知拓扑包含方向只保证 $C^2$ 内点包含于光滑内点。本轮没有核到填补这两个缺口的一般定理。

**Lean 的证据边界。** 令 $W(n,g)=\omega_{n+1}(g)$。[WidthSourceTranslation.lean](../alternative-rigidity/verification/WidthSourceTranslation.lean#L51) 的 target_of_continuous_widths 把共形射线连续性、有限正整数长度实现、逐度量普适 Weyl 极限作为三个前提，结论为 Target13。[存档日志](../alternative-rigidity/verification/staged/WidthSourceTranslation.log) 仅列 propext、Classical.choice、Quot.sound，说明条件推导的依赖。具体宽度满足前提仍靠刊本文献。[另一入口](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/Proof.lean#L56) 显式调用 externalLiStaffa。本次核对源码和存档，未重跑 Lean。上述 Poisson 截断、双盖多项式、短弧模型和固定共形类拼接须按纸面证明复核，不能据此宣称整个猜想已形式化。

## 结论　建议正文把篇幅留给两种方向判据

建议引言在写出宽度公式后立即给出方环面的四方向例子，让读者看到还缺哪类测试。§3 引 BLP 后写 Poisson 估计和 Wronskian，严格正性可作短推论。§4 开头单列固定度量判据，先用一个极限取得稠密性，再换任意分布证明唯一性，最后引用 Li–Staffa 与非退化度量定理。这样读者能单独检查 1.3 的逻辑，也能看清原解析同宿判据为何值得另存附录。

若把固定共形类提升为正式贡献，建议用第三节的标量引理替换正文中底面定理的调用，仍在引言交代两条既有底面路线。把 §§5–6 的工作域统一写成全空间或指定共形类中的相对开集，逐处检查扰动、代表连续性和相对 Baire 交集。把精确闭合放在恢复全空间之后，避免在定理陈述中多承诺保持共形类。这一改法让新增篇幅换来一个可逐条核验的更强量词。
