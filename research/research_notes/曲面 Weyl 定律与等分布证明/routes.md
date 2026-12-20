# 黎曼曲面方向等分布的替代路线

## 一、直接变分能检测多少方向信息

### Takeaway
黎曼长度的一阶变分即使用任意对称张量，也只能检测纤维的零模和正负二模。将所有这类测试与流不变性合用，仍不足以在所有度量上刻画 Liouville 概率。值得优先尝试的是下节给出的支撑和刚性的光滑短证。

### Cited Findings
- [Li–Staffa，Theorem 1.1](https://arxiv.org/pdf/2205.13694#page=1) 的二维结论在底面测试。[Proposition 6.1](https://arxiv.org/pdf/2205.13694#page=33) 给一般有限参数度量族经小扰动后几乎处处的宽度导数公式，允许讨论张量测试。
- [Liu–Liu，Theorems 1.2、1.4 及式 (1.2) 后的说明](https://arxiv.org/pdf/2206.15152#page=3) 的黎曼结论使用底面函数。作者提出在泛型可逆 Finsler 度量下可对余单位球丛上的偶函数测试。一般 Finsler 还可去偶性。[Irie，Theorem 1.1 和 Corollary 1.4](https://arxiv.org/pdf/1812.01869#page=2) 允许任意接触流形上的函数，但泛型性取在固定三维接触结构的接触形式空间。
- [De Rosa–Halavati，2026 年 10 月预印本](https://arxiv.org/abs/2610.18599) 的 [Theorems 1.2–1.4](https://arxiv.org/pdf/2610.18599#page=3) 划分很关键。各向异性 Weyl 律覆盖环境维数 2，Grassmannian 等分布结论限于维数 3–6，而且各超曲面分别对趋向面积的不同被积函数平稳。
- [Yangyang Li 研究页](https://yangyanglisite.com/research.html) 将与 Xinze Li 合作的 [CLGE.pdf](https://yangyanglisite.com/math_papers/CLGE.pdf) 标成 2026 年 12 月草稿。它就是本次研究对象的公开版本，以下只用来标注已有步骤，不能充当独立先例。其 [§4](https://yangyanglisite.com/math_papers/CLGE.pdf#page=11) 走解析正则性与同宿路线。公开版与本地版的引理编号有差别。

### Inferences
- 对单位向量 $v=(\cos\theta,\sin\theta)$，长度的一阶被积函数为
  $$
  \tfrac12 h(v,v)=\tfrac14(h_{11}+h_{22})+\tfrac14(h_{11}-h_{22})\cos 2\theta+\tfrac12h_{12}\sin 2\theta .
  $$
  这也解释了为什么允许在底面任意局部化仍检测不到四模。取时间平移并无额外信息，因为不变测度在平移前后积分相等。二阶变分虽可能出现四次项，却还有闭轨随度量变化的项，Weyl 渐近本身也不给二阶导数收敛。此处只排除从上述一阶矩直接推断的做法。
- **闭轨反例**　在单位平坦方环面取无理数 $a$，第 $2j-1$ 条为水平线 $y=ja\bmod1$，第 $2j$ 条为竖线 $x=ja\bmod1$。长度全为 1。非零整数频率上的截距指数和除以项数趋零，由三角多项式逼近得截距等分布。故全部前缀的对称极限为面积乘 $\frac14(\delta_{e_1}+\delta_{-e_1}+\delta_{e_2}+\delta_{-e_2})$。它有流和反向不变性，条件二阶矩为 $I/2$，与 Liouville 概率对所有 $h(v,v)$ 的积分相同，但 $\cos4\theta$ 积分为 1 而均匀角测度给 0。这里没有构造宽度实现族，也没有反驳任何泛型命题。
- 从可逆 Finsler 限制到黎曼度量时，$F^2$ 须满足逐纤维的平行四边形恒等式，故黎曼子集相对闭。任一黎曼度量附近都可向 $F^2$ 加支在局部的一项 $\epsilon\chi(x)|v|_g^2\cos4\theta$，小扰动保持强凸且可逆，同时离开黎曼子集。因此黎曼子集无内点，较大空间中的剩余集甚至可以完全避开它。

### Gaps
检索未找到能直接从经典 Weyl 律在单个泛型黎曼度量上获得全部偶模的独立论文。这个结论只限定本轮核对范围，不能用作优先权证明。

## 二、如何同时缩短支撑命题和有共轭点时的刚性证明

### Takeaway
可直接引用 BLP 的光滑性，再用 Poisson 核和一维 Jacobi 方程证明支撑。进一步局部化可得共轭区内严格正的光滑密度。下列推导保留原稿最优常数 1，省去逐纤维的边界正则性讨论及三时刻正关系。

### Cited Findings
- [Bohr–Lefeuvre–Paternain，Corollary 4.2 与证明，预印本第 17 页](https://arxiv.org/pdf/2301.07391#page=17) 对闭定向曲面上的分布 $u$ 只要求 $Xu=0$、$u_0,u_1$ 光滑。奇异支撑流不变，经过其点的完整测地线没有共轭对。故 $u$ 在完整轨道出现共轭对的开集 $\mathcal K_g$ 上光滑。这里无需曲率符号、遍历性或解析性。该推论本身没有给出支撑或正性。
- [公开稿 §3.3](https://yangyanglisite.com/math_papers/CLGE.pdf#page=9) 和[本地 Fourier 引理](/Users/moqian/grassmannian-equidistribution/overleaf/sections/03-conjugate-points/30-fourier.tex) 给出取正频率后仍不变的条件。[本地标架关系](/Users/moqian/grassmannian-equidistribution/overleaf/sections/03-conjugate-points/20-transport.tex) 取 $V=\partial_\theta$，$H=[V,X]$，$[X,H]=KV$。
- [本地已有替代稿](/Users/moqian/grassmannian-equidistribution/research/alternative-rigidity/section4-alternative.tex) 已用稠密非退化回归点消去一阶导数。[先前笔记第三部分](/Users/moqian/grassmannian-equidistribution/research/literature-review/shortcut-rigidity.md) 给过逐纤维 Abel 加三时刻的严格正性方案。下面的改动集中于分布估计、局部截断及无零点 Jacobi 解的矛盾。

### Inferences
**一、正频率与符号。** 先在定向曲面上工作。用归一化 Liouville 概率 $L$ 将测度视作标量分布。若 $\mu\in\mathcal P_g$，则 $X\mu=0$，$\mu_0=1$，所有奇模为零。设
$$
 F=1+2\sum_{k>0}\mu_k,\qquad q=\Im F.
$$
因 $X$ 只将角频率升降一级，$XF$ 仅有严格正频率。由 $\Re F=\mu$ 和 $XF+\overline{XF}=0$ 得 $XF=0$。故 BLP 适用于 $F$，也可分用在实部和虚部。特别地，$q$ 及 $\mu$ 在 $\mathcal K_g$ 上光滑，后者在那里指相对于 $L$ 的非负密度。在 $V e^{ik\theta}=ik e^{ik\theta}$ 的约定下，$q_k=-i\operatorname{sgn}(k)\mu_k$，因此
$$
 Vq=|D_\theta|\mu,\qquad (|D_\theta|\mu)_k=|k|\mu_k .
$$

**二、一般估计。** 令 $P_r$ 表示归一化圆周卷积，核 $p_r(t)=(1-r^2)/(1-2r\cos t+r^2)$，$0<r<1$。乘子为 $r^{|k|}$。对任意非负偶测度 $\sigma$，反向配对给出
$$
 \tfrac12[p_r(t)+p_r(t+\pi)]=p_{r^2}(2t)\ge\frac{1-r^2}{1+r^2},\qquad
 P_r\sigma\ge\frac{1-r^2}{1+r^2}\sigma_0.
$$
后一不等式在非负测试上成立，$\sigma_0$ 表示旋转平均，允许其底面投影有奇性。另一方面
$$
 \frac{P_r\sigma-\sigma}{1-r}\longrightarrow -|D_\theta|\sigma\quad\text{于 }\mathcal D'.
$$
确实，乘子绝对值至多 $|k|$，对每个光滑测试 $\psi$ 有 $|\langle\sigma_k,\psi\rangle|\le \|\sigma\|\,\|\psi_{-k}\|_\infty$，测试模快速衰减，可逐项取极限。若 $\sigma$ 光滑，同理在每个 $C^m$ 范数收敛。故对 $\psi\ge0$ 且 $\langle\sigma,\psi\rangle=0$，
$$
 \langle -|D_\theta|\sigma,\psi\rangle\ge \langle\sigma_0,\psi\rangle,
$$
因为 $(1-r^2)/((1-r)(1+r^2))\to1$。取 $\sigma=\mu$ 即得原稿的 $-Vq\ge1$ 于支撑之外。与 $\mathcal K_g$ 相交后可按点解释。

**三、可选的严格正性加强。** 设 $z\in\mathcal K_g$ 且 $\mu(z)=0$。取光滑偶截断 $0\le\chi\le1$ 紧支于 $\mathcal K_g$，在 $z$ 与其反向附近为 1。记 $b=\chi\mu$，$\sigma=\mu-b$。则 $b$ 是全局非负光滑偶函数，$\sigma$ 是在 $z$ 附近消失的非负偶测度。由上一步，$-|D_\theta|\sigma\ge1-b_0$ 于该邻域。左边等于 $-Vq+|D_\theta|b$，故在那里光滑，可以在 $z$ 取值。同时 $b(z)=0$，由光滑极限
$$
 -|D_\theta|b(z)=\lim_{r\uparrow1}\frac{P_r b(z)}{1-r}\ge b_0(z).
$$
两式相加得 $Vq(z)\le-1$。此步骤只用对光滑 $b$ 逐点取极限，避免把分布收敛当成逐点收敛。若只需支撑包含，可略过这一步，直接从支撑外的 $z$ 出发。

**四、沿轨道产生矛盾。** 记 $z_t=\varphi_tz$。$\mathcal K_g$ 流不变，光滑密度沿流常值，因为 $X\mu=0$。于是若有上述零点，$w(t)=Vq(z_t)\le-1$ 对所有 $t$ 成立。支撑版本则用补集流不变得到同样结论。由 $Xq=0$ 得 $dq(X)=0$，并且 $dq_{z_t}\circ D_z\varphi_t=dq_z$。直接算
$$
 w'=([X,V]q+VXq)(z_t)=-Hq(z_t),\qquad
 w''=-([X,H]q+HXq)(z_t)=-K(\pi z_t)w .
$$
取共轭时刻 $a<b$ 和非零法 Jacobi 标量解 $j$ 满足 $j(a)=j(b)=0$。Wronskian $W=j'w-jw'$ 恒定，且 $w$ 无零点。因此
$$
 0=[j/w]_a^b=W\int_a^b w(t)^{-2}\,dt.
$$
积分严格为正，故 $W=0$，比值恒零，矛盾。于是 $\mu$ 在 $\mathcal K_g$ 具有严格正的光滑密度，特别 $\mathcal K_g\subset\operatorname{supp}\mu$。

**五、转到固定度量的刚性。** 只需一列有限正闭轨概率组合有底面极限为归一化面积，且参与的周期向量有非退化回归。对称化并取子列极限 $\rho\in\mathcal P_g$。所有参与的周期向量及其反向的闭包承载 $\rho$，故其中的周期向量在 $\mathcal K_g$ 稠密。对任意另一个 $\mu\in\mathcal P_g$ 构造 $F$。在回归截面上令 $a=F|_\Sigma$，由 $a\circ P=a$ 得 $da(DP-I)=0$。非退化使 $da=0$，加 $XF=0$ 得 $dF=0$，连续性将此推广到整个共轭区。在非空小盒上 $F=c$。对支于该盒的测试函数作纤维旋转，$F-c$ 与旋转测试的配对为单侧 Fourier 光滑函数，在开弧上消失，故恒零。具体地，有限个平移的零弧可覆盖圆周，其乘积恒零，若原函数有最低非零频率则乘积的最低项非零，矛盾。于是 $F-c$ 的局部消失集在旋转和测地流下均不变。连通性给全局消失，$F_0=1$ 决定 $c=1$。

**六、不可定向。** 在定向双盖将概率在两张上等权提升，归一化面积及 Liouville 概率的提升方式相同，局部等距保持 Jacobi 方程。故严格正性和支撑可下推。楼下稠密周期向量的全部提升在楼上稠密；周期为 $T$ 的向量提升至多需 $2T$ 闭合。要应用微分论证，保证所用回归 $P$ 及 $P^2$ 均无乘子 1 即可，不能只检验一次回归。无须把楼上度量当作泛型。

### Gaps
这是对稿件和已有笔记的独立推导。引用 BLP 替代了原稿的自足正则性论证。稠密回归的证法不保留原来仅假设一条双曲同宿轨道的解析度量判据。上述正性不保证趋近共轭区边界时有统一的正下界。

## 三、无共轭点分支与预先固定的共形类

### Takeaway
若在每个预定共形类内建立底面有限矩逼近及非退化见证，则两支可在该类内重新拼接。无共轭点分支只需在类内取相对内点，不要求此内点等于全空间内点与该类的交。

### Cited Findings
- [Irie，Theorem 1.5](https://arxiv.org/pdf/1508.07542#page=2) 给预先固定共形类中底面稠密，未给方向等分布。[公开稿 §§5–6](https://yangyanglisite.com/math_papers/CLGE.pdf#page=17) 提供以下推导依赖的交数与选参方法。[本地已有共形笔记](/Users/moqian/grassmannian-equidistribution/research/literature-review/shortcut-conformal.md) 已提出这项加强。
- [Climenhaga–Knieper–War，Theorem 1.1](https://arxiv.org/pdf/1903.09831#page=2) 在闭高亏格无共轭点曲面上给周期向量稠密，统计极限为最大熵测度。[Mamani，Theorem 6.1](https://arxiv.org/pdf/2309.08091#page=12) 说明商流有 specification 等性质，[Lemma 7.1 及后文](https://arxiv.org/pdf/2309.08091#page=18) 讨论周期轨道提升。二者未直接证明 Liouville 概率的单轨逼近。
- [Han，Theorem 1.1](https://arxiv.org/pdf/2611.18817#page=3) 假设有限面积完备定向曲面的 Liouville 遍历性。[Rodriguez Hertz–Rodriguez Hertz–Wu](https://arxiv.org/abs/2610.27697) 的闭高亏格遍历定理要求非正曲率。[Ruggiero，Theorems A–B](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN266833020_0208/LOG_0014.pdf#page=2) 对应的是 $C^2$ 内点，亦见 [2026 年无焦点稳定性预印本的引言](https://arxiv.org/pdf/2609.15185#page=1)。

### Inferences
- 设 $\mathscr F=\{e^{2u}g_0:u\in C^\infty(M)\}$，$\mathcal N$ 为无共轭点度量闭集。令 $N_F=\mathscr F\cap\mathcal N$，$O_F=\operatorname{Int}_{\mathscr F}N_F$，$C_F=\mathscr F\setminus N_F$。两个开集之并只遗漏 $\partial_{\mathscr F}N_F$，这是相对闭且无处稠密的集合。不能直接丢弃 $\mathscr F\cap\partial\mathcal N$，此交集原则上可包含 $O_F$ 的点。
- [本地 §5 角刚性](/Users/moqian/grassmannian-equidistribution/overleaf/sections/05-currents/30-angular-rigidity.tex) 的证明只用光滑收敛及无共轭点几何，不在度量空间内扰动。其陈述中的 $\mathcal O$ 可换为 $O_F$。[§6.1](/Users/moqian/grassmannian-equidistribution/overleaf/sections/06-selection/10-minimizers.tex) 用 $e^{-2\epsilon f}h$ 在第二条代表独有的短弧缩小长度，同时保持第一条在邻域内不变。相对内点就足以使扰动后仍无共轭点，故唯一性和代表连续性照旧。中心甲板变换排除 $\chi=0$ 的论证不变，$\chi>0$ 已由万有盖为平面排除。
- [§6.2](/Users/moqian/grassmannian-equidistribution/overleaf/sections/06-selection/20-selection.tex) 全部试探度量 $g_t=e^{2t\cdot f}g$ 都在 $\mathscr F$。在 $O_F$ 可取小闭球连同其邻域。极大化、取对角及开集 $E_k$ 的稠密性均在 $O_F$ 内完成。固定类极小元连续性给这些集合相对开。由此得到 $O_F$ 中相对泛型的单条对称等分布。
- 若在 $C_F$ 得到相对开稠密条件 $U_k$，在 $O_F$ 得到 $V_k$，则 $\bigcap_k(U_k\cup V_k)$ 是 $\mathscr F$ 的剩余子集。若有共轭点一侧的输入只有有限凸组合，需要把权重除以轨长后取整成有限块。先选全部近似块，再重复第 $k$ 块至累计长度至少为下一块长度的 $k$ 倍，控制未完成块对任意前缀的误差。无共轭点一侧单条概率收敛即可按长度平均。得到的是每个预定共形类上的泛型结论，剩余集可依赖该类。由此可逼近给定初值，[§6.3](/Users/moqian/grassmannian-equidistribution/overleaf/sections/06-selection/30-closing.tex) 末步拉回度量通常不保持共形类。

### Gaps
单独完成固定共形类的结论仍需给出 $C_F$ 中相对泛型的底面逼近与非退化见证，不能直接限制全空间的剩余集。若目标是再缩短无共轭点分支，优先核查商映射对 Liouville 概率是否几乎处处单纤维，以及光滑相对内点是否已有 Anosov 判据。本轮检索未找到足够强的一般结论。商上周期轨道逼近某个推前概率时，提升后的极限只知有相同推前；要指定 Liouville 极限还须补唯一提升或其他选择论证。
