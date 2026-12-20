# 实际横截相交与零投影测度的能量恒等式

本次独立推导。主张适用于任意闭光滑黎曼曲面，允许有共轭点、不可定向以及奇异投影。本文中所有测度实值。无须先行假定处处有条件密度。核查与应用另见[独立审计](../04-independent-audit/currents-review.md)和[标量选择](currents-selection.md)。

## 1　交叉率的定义与计数

令 $S=S^gM$，$\varphi_t$ 为单位测地流，$\pi$ 为投影，$R(x,v)=(x,-v)$。取 $s>0$ 使 $10s<\operatorname{inj}(M,g)$。令 $E_s^\times$ 为所有有序对 $(z,z')\in S^2$，使长 $s$ 的两段
$\alpha_z(u)=\pi\varphi_u z$ 和 $\alpha_{z'}(v)=\pi\varphi_v z'$ 在各自开区间内部横截相交。此条件开，交点至多一个。否则由两交点间最短弧唯一性，两段在公共区间有相同几何像，因而没有横截交叉。令 $\vartheta$ 为该交点的夹角，以下只用它的正弦绝对值或偶余弦。

对有限流不变符号测度 $\rho,\sigma$，定义
$$
 I_b(\rho,\sigma)=s^{-2}\int_{E_s^\times}b(\vartheta)\,d(\rho\otimes\sigma),
 \qquad I=I_1,
$$
其中 $b$ 有界 Borel，且 $b(\theta)=b(\pi-\theta)$。总变差也流不变。端点处横截相交的事件在 $|\rho|\otimes|\sigma|$ 下是零集。事实上把两个参数原点分别沿各自流平移一个短时间区间，固定原有两条略长的弧后，横截交点只有有限个，要求其中任何一个成为任一弧的端点给二维时间零集。不变性与 Fubini 即得断言。这里没有排除两条弧**重合**的事件，其质量确可为正。

**窗口无关性。** 对每个初值对，沿两条完整测地线把全部横截交叉的有序参数对记为 $\mathbb R^2$ 上的点测度，赋权 $b(\vartheta)$。每个边长不超过 $s$ 的开方块内至多一个横截交叉，故它局部有界。用可数个小方块和隐函数定理可见可测。按 $\rho\otimes\sigma$ 平均后得到平移不变的局部有限符号测度，必为 Lebesgue 测度的常数倍，在 $(0,s)^2$ 上读出系数为 $I_b$。这同时说明窗口 $s$ 可换成任意充分小的长度，也可在两变量中取积分为 1 的光滑紧支时间权，极限给同一 $I_b$。若只使用固定窗口，下文的证明只需上一段的端点零集。

对单位质量的周期概率 $m_\gamma^\pm$，
$$
 I(m_\gamma^\pm,m_\beta^\pm)
 =\frac{D(\gamma,\beta)}{\mathrm L_g(\gamma)\mathrm L_g(\beta)},
$$
$D$ 为每对参数圆上的实际横截参数对数。每个参数交点的起始时刻形成面积 $s^2$ 的开矩形，不同矩形不交。方向选择不影响此数，对称概率亦然。普通本原双点贡献 2，三重点贡献 6，完整走 $m$ 遍使自身的计数乘 $m^2$。

## 2　定理

设 $\delta$ 为 $S$ 上有限流不变、反向不变的实符号测度，且 $\pi_\#\delta=0$。在局部正交标架中，以 $d\mathrm A_g$ 为参照写
$$
 a_n(x)\,d\mathrm A_g(x)=\pi_\#(e^{-in\theta}\delta),\quad n\in\mathbb Z.
$$
此处先将右端定义为底面测度，接着证明有光滑密度。则
$$
 \boxed{
 I(\delta,\delta)=
 -\frac4\pi\sum_{k\ge1}
 \frac{\int_M|a_{2k}(x)|^2\,d\mathrm A_g(x)}{4k^2-1}
 } .\tag{1}
$$
特别地 $I(\delta,\delta)\le0$，等号当且仅当 $\delta=0$。这首先是关于**实际相交**的陈述。它不要求 $\delta$ 的总变差投影绝对连续或具有平方可积密度。

**系数正则性。** 把 $\delta$ 当作相对于 $d\mathrm A_g\,d\theta/(2\pi)$ 的分布。零投影给 $a_0=0$，反向对称给所有奇模为 0。取局部定向，输运递推为
$$
 \eta_-\delta_{j+1}=-\eta_+\delta_{j-1}.
$$
限制在单个模上时 $\eta_-$ 是底面一阶椭圆算子。由 $j=1,3,\dots$ 归纳，所有正偶模光滑。负模由实性处理。局部翻转标架会使系数共轭并乘单位相位，故模长及其积分均为全局对象。主线需要各个**固定**模光滑，不需高阶模随阶数的一致估计。这个环节只用局部椭圆正则性，不要求 BLP 在共轭区域上的整体正则性。

## 3　平滑角核的两次计算

取 $\kappa\in C^\infty_c(\mathbb R^2)$ 非负、径向、支撑在单位开盘且积分为 1。写 $\kappa(|u|)$ 表示其径向值。令
$$
 K_\epsilon(x,y)=\epsilon^{-2}\kappa(d_g(x,y)/\epsilon),\qquad
 b_k(\vartheta)=1-\cos(2k\vartheta).
$$
当核非零时，将第二向量沿 $y$ 到 $x$ 的唯一短测地线平行移回，与第一向量比较得到 $\vartheta_{x,y}$。考虑有限积分
$$
 D_\epsilon=\iint K_\epsilon(x,y)b_k(\vartheta_{x,y})
                  \,d\delta(x,v)\,d\delta(y,w).
$$

**先按纤维积分。** 常数项消失，因为 $\pi_\#\delta=0$。局部定向标架中，用 $\omega(x,y)$ 表示平移产生的角偏差。余弦项化为
$$
 -\iint K_\epsilon(x,y)
       \operatorname{Re}\left(a_{2k}(x)\overline{a_{2k}(y)}
                               e^{2ik\omega(x,y)}\right)
       d\mathrm A_g(x)d\mathrm A_g(y)
$$
（角偏差取为从 $y$ 平移到 $x$ 后增加的角）。取从属单位分解在第一变量中局部化，令核半径足够小，二点落在同一标架图。因为 $\omega(x,x)=0$，固定模光滑且核在法坐标中是近似恒等，得到
$$
 D_\epsilon\longrightarrow -\int_M |a_{2k}|^2\,d\mathrm A_g.\tag{2}
$$
右端为底面积分，绝不对同一条奇异纤维上的两份条件测度预先相乘。

**再沿流平均。** 不变性使 $D_\epsilon$ 等于按 $\delta\otimes\delta$ 积分下列函数
$$
 s^{-2}\int_0^s\int_0^s K_\epsilon(\alpha(u),\beta(v))
  b_k\big(\angle(\dot\alpha(u),{\rm PT}_{\beta(v)\to\alpha(u)}\dot\beta(v))\big)\,du\,dv.
 \tag{3}
$$
这里 $\alpha,\beta$ 由初值 $z,z'$ 决定。若两闭弧不交，内积分最终为 0。若两段相切，无向延长线在交点相同；以足够短的公共参数区间包含两段。因为并区间长度不超过 $2s$，任意近邻二点的最短连线就是该线的一段，两切向量经平行移动完全相同或相反。因而 $b_k$ 恒为零。同一条很长的周期轨道在别处自交不影响这段局部论证。若横截相交在两段的内部，唯一解处用向量坐标
$$
 (u,v)\longmapsto \exp_{\alpha(u)}^{-1}\beta(v)
$$
（用 $\alpha$ 沿线的平行标架同一到 $\mathbb R^2$）。在零点导数两列为 $-\dot\alpha,\dot\beta$，行列式绝对值为 $|\sin\vartheta|$。故 (3) 趋于 $s^{-2}b_k(\vartheta)/|\sin\vartheta|$。端点横截事件已证明可略。若用积分为 1 的时间权，权函数在唯一交叉参数处取值，平均后由窗口无关性给同一个结果。

### 一致可积性，尤其是趋于相切时

令 $s$ 再小，使每条 $\alpha$ 的延长弧存在统一 Fermi 坐标管，其中有初点半径 $4s$ 的球，法向坐标 $r$ 满足 $|dr|=1$，轴上 $r=0$，且 Hessian 一致有界。这可由在任意单位初值的零点对 Fermi 坐标映射应用带参数局部逆定理、再用 $S$ 紧性得到。非定向时仅在该小邻域选择单位法向。若某对参数使距离小于 $\epsilon<s$，则整条 $\beta$ 落在此坐标管内，所有核非零处的短连接线亦在其中。若不存在这样的参数，积分本已为零。

记 $r(v)=r(\beta(v))$，则 $|r'|\le1$ 且 $|r''|\le C$。在核非零处有 $|r(v)|\le\epsilon$。沿连接线将第一弧的单位法向平移，与第二点的 $\nabla r$ 相差 $O(\epsilon)$，因为 $\nabla r$ 的协变导数有界。所以
$$
 |\sin\vartheta_{\alpha(u),\beta(v)}|\le |r'(v)|+C\epsilon,\qquad
 b_k(\vartheta)=2\sin^2(k\vartheta)\le2k^2\sin^2\vartheta .
$$
固定 $v$，满足距离小于 $\epsilon$ 的 $u$ 的集合直径至多 $2\epsilon$，因为 $\alpha$ 短段最短。故 (3) 的绝对值至多
$$
 C_{k,s}\left(\epsilon+
 \epsilon^{-1}\int_{\{|r(v)|<\epsilon\}} |r'(v)|^2\,dv\right).
$$
令 $q_\epsilon(r)=\max(-\epsilon,\min(r,\epsilon))$。一维分部积分给
$$
 \int_{\{|r|<\epsilon\}} |r'|^2\,dv
  =[q_\epsilon(r)r']_0^s-\int_0^s q_\epsilon(r)r''\,dv
  \le\epsilon(2+Cs).
$$
链式法则在几乎处处有效，水平集 $r=\pm\epsilon$ 上 $r'=0$ 几乎处处。也可用光滑截断。由此得到不依赖于初始对和 $\epsilon$ 的常数主控，允许对总变差的乘积使用有界收敛，而不需要 $\pi_\#|\delta|$ 的任何密度界。由 (2) 得
$$
 I_{b_k/|\sin|}(\delta,\delta)=-\int_M |a_{2k}|^2\,d\mathrm A_g.
 \tag{4}
$$

### 求和与常数

角恒等式
$$
 |\sin\vartheta|=\frac4\pi\sum_{k=1}^\infty
 \frac{1-\cos(2k\vartheta)}{4k^2-1}
$$
来自绝对收敛 Fourier 级数，常数项用 $\sum_{k\ge1}(4k^2-1)^{-1}=1/2$ 核实。在横截交叉上逐项除以 $|\sin\vartheta|$，所得部分和非负且不超过 1。即使 $\delta$ 是符号测度，仍可在 $|\delta|\otimes|\delta|$ 下用有界收敛。把 (4) 求和即为 (1)，同时证明谱和有限。等号时所有固定模为零。局部平凡化、底面单位分解和三角多项式的一致逼近表明 $\delta=0$。

## 4　应用与推广

**投影与端点的联合单射性。** 无共轭点且 $\chi(M)<0$ 时，按工作稿的无向端点约定，记 $J_g$ 为先沿弧长分解再忘向、推送到端点对的线性映射。对任意两份有限不变符号测度，
$$
 I(\rho,\sigma)=i(J_g\rho,J_g\sigma).
 \tag{5}
$$
这里只用 linked 的几何定义，不需引用所有 currents 的交数连续性。证明为在万有覆盖上先沿流分解 $d\widetilde\rho=dT_\rho\,du$，$d\widetilde\sigma=dT_\sigma\,dv$。横截相遇等价于四端点交织且恰有一次相遇。二线相遇固定后，两起点参数在交点前各取开区间长 $s$，给出面积 $s^2$。下面两种取商方式的结果相同。对横截线段的有序初值对，若在底面相交，则给定第一段的任一提升后，第二段有且仅有一个提升与它相交，因为交点参数对唯一。故底面的乘积测度等于相交提升对在对角甲板作用下的商测度。这由覆盖局部等距以及可数局部平凡化对两测度的局部拉回验证。对无参数线对，在以实际交点取代表的基本域和以辅助双曲交点取代表的基本域之间，按唯一甲板元分片移动即可。两者均自由，推前到端点时连同纤维内全部重数保留。结果为 (5)。以上先对正测度证明，再取 Jordan 分解。流不变性保留其正负部分。

于是若 $\rho,\sigma$ 是翻转对称流不变有限测度，$\pi_\#\rho=\pi_\#\sigma$ 且 $J_g\rho=J_g\sigma$，对 $\delta=\rho-\sigma$ 应用 (1) 和 (5) 得 $\rho=\sigma$。还可把第二条件减弱为 $i(J_g\rho-J_g\sigma,J_g\rho-J_g\sigma)=0$。尤其固定任意给定投影时，交数平方型在相应对称不变测度仿射空间上严格凹。对 $0<t<1$ 有
$$
 I((1-t)\rho+t\sigma,(1-t)\rho+t\sigma)-
 (1-t)I(\rho,\rho)-tI(\sigma,\sigma)=-t(1-t)I(\rho-\sigma,\rho-\sigma).
$$

**面积投影的极值。** 写 $\lambda=\bar\mu_g$，$A=\mathrm A_g$。短弧横截的局部换元给每个不变概率 $\rho$ 有 $I(\rho,\lambda)=I(\lambda,\lambda)=2/(\pi A)$，不要求无共轭点。对固定第一条单位速弧，第二条轨道的起点由相交时两时间参数、第二条的方向确定。体积 Jacobian 为 $|\sin\theta|$，角积分为 $4$，两时间积分给 $s^2$，归一化除以 $2\pi A$。投影为归一面积的翻转对称流不变概率 $\rho$ 满足
$$
 I(\rho,\rho)=\frac{2}{\pi A}-
 \frac4\pi\sum_{k\ge1}\frac{\|a_{2k}(\rho)\|_{L^2(d\mathrm A_g)}^2}{4k^2-1}.
$$
这里相对于面积定义的系数等于稿件中条件概率的 Fourier 系数除以 $A$。等号判据涵盖带共轭点的度量。若去除反向条件，只能确定对称化。

**自交判据。** 对光滑变化度量 $h_n\to g$ 及单位弧长对称概率 $\rho_n$，若底面投影收敛为归一面积，沿任意弱收敛子列 $\rho_n\to\rho$ 有 $I_{h_n}(\rho_n,\rho_n)\to I_g(\rho,\rho)$。理由是固定共同小 $s$ 后，横截内部相交开，容许相切与端点的相遇闭。横截端点已由窗口论证排除。相切时，第二起点落在第一弧有限延长段上，对投影为归一面积的第二次抽样是零事件。故由开闭集弱极限界得两者相同。这给实际有序自交比趋于 $2/(\pi A)$ 当且仅当单条对称概率趋于 $\lambda$，以及带互交项的族版本。注意这一连续性论证用了极限投影光滑，不能直接推广到有周期原子的概率。

**更一般的零投影关系。** 如果 $\pi_\#\rho=\pi_\#\sigma$，但两者未翻转对称，可先求翻转平均。式 (1) 右端只见偶模，左端对任一测度反向也不变。故等号时两者的对称化相同，不能由此恢复奇模。该限制在有向单轨逼近定理中由周期端点唯一和有向周期闭包凸性另外处理。

## 5　一般平方可积投影

(1) 可延拓至任意实流不变有限符号测度 $m$，要求仅为 $\pi_\#m=a_0\,d\mathrm A_g$，$a_0\in L^2(M)$。无需 $\pi_\#|m|$ 的密度假设。允许非对称，忽略奇模。输运递推和 $H^{-1}\to L^2$ 的一阶椭圆正则性依次给出每个固定 $a_{2k}\in L^2$。局部残差 $H^{-1}$ 可用椭圆参数逆或通常局部内估计处理，$L^2$ 归纳无需一致的高阶模估计。近似恒等算子在 $L^2$ 上一致有界，因为两变量行、列积分一致有界。先对光滑输入验证再用稠密性即得强收敛，平行移动相位同理。因此 (2) 的极限变为 $\|a_0\|_2^2-\|a_{2k}\|_2^2$；(3) 及其 Fermi 界完全不变。求和得到
$$
 \boxed{ I(m,m)=\frac2\pi\|a_0\|_2^2-
 \frac4\pi\sum_{k\ge1}\frac{\|a_{2k}\|_2^2}{4k^2-1} } .
 \tag{6}
$$
若 $I(m,m)=2\|a_0\|_2^2/\pi$，则对称化后所有非零模消失，所得测度为 $a_0\,d\mathrm A_g\,d\theta/(2\pi)$。流不变迫使 $d a_0=0$，因为 $Xa_0=0$ 的 $\pm1$ 模恰检测其两个一阶导数。连通时即为 Liouville 的常数倍。对奇异投影，不能对两项发散量各自赋值，零投影差值仍可直接用 (1)。

## 6　定量稳定性与最优常数

令 $d_S$ 是单位切丛 Sasaki 度量的距离。记 $W_p$ 为此距离的 Wasserstein 距离。在每个单位圆纤维内，连接同一基点向量的竖直圆弧长度等于角长度。Sasaki 距离至多为该长度。以下均用单位圆周长 $2\pi$。

### 6.1　相同任意投影的两个概率

设 $\rho,\sigma$ 为偶流不变概率且 $\pi_\#\rho=\pi_\#\sigma$，令 $\delta=\rho-\sigma$。对任意光滑实函数 $\psi$，其纤维系数记为 $\psi_n$。Cauchy–Schwarz 与 Parseval 给
$$
 \begin{aligned}
 |\delta(\psi)|^2
 &\le\left(\sum_{n\in 2\mathbb Z\setminus\{0\}}
       \frac{\|a_n(\delta)\|_2^2}{n^2-1}\right)
       \sum_{n\in 2\mathbb Z\setminus\{0\}}(n^2-1)\|\psi_n\|_2^2\\
 &\le \frac\pi2[-I(\delta,\delta)]
       \int_{S^gM}|V\psi|^2\,\frac{d\mu_g}{2\pi}.
 \end{aligned}
$$
对 $1$-Lipschitz 试验函数可先在角变量作 Fejér 平均。所得有限和的底面系数连续，故可直接对纤维 Fourier 测度使用上式第一行，竖直导数的绝对值仍不超过 1。令 Fourier 阶数趋于无穷，Kantorovich–Rubinstein 对偶性给
$$
 W_1(\rho,\sigma)^2\le\frac{\pi A}{2}[-I(\delta,\delta)] .
$$
$A=\mathrm A_g$。不涉及选择两个条件测度并在任意共同奇异投影下逐纤维作乘法。

### 6.2　面积投影相对于 Liouville 的锐 $W_2$ 界

若 $\pi_\#\rho=d\mathrm A_g/A$ 且 $\rho$ 偶、流不变，
$$
 \boxed{\quad W_2(\rho,\lambda)^2
       \le 1-\frac{\pi A}{2}I(\rho,\rho).\quad}
 \tag{7}
$$
若 $\rho$ 不对称，应换成 $(\rho+R_\#\rho)/2$。右边不变。将 $\rho$ 按 $d\mathrm A_g/A$ 分解为条件概率 $\rho_x$。写 $\widehat{\rho_x}(n)=\int e^{-in\theta}\,d\rho_x$，则 (1) 或 (6) 给
$$
 D:=1-\frac{\pi A}{2}I(\rho,\rho)=
 \frac1A\int_M\sum_{n\in2\mathbb Z\setminus\{0\}}
 \frac{|\widehat{\rho_x}(n)|^2}{n^2-1}\,d\mathrm A_g(x).
 \tag{8}
$$
右侧同时含正、负偶模，故没有额外因子 2。

在每个圆上先用同一正的圆周热核正则条件概率，得到光滑密度 $p\,d\theta/(2\pi)$，$p>0$ 且均值 1。令 $H$ 为唯一均值零且 $H'=p-1$ 的周期原函数。映射 $T(\theta)=\theta+H(\theta)$ 模 $2\pi$ 的导数为 $p$ 且次数 1，故将正则化的概率推到均匀概率。其竖直输运费用至多
$$
 \int_0^{2\pi}H^2 p\,\frac{d\theta}{2\pi}
 =\int_0^{2\pi}H^2\,\frac{d\theta}{2\pi}
 =\sum_{n\ne0}\frac{|\widehat p(n)|^2}{n^2}
 \le \sum_{n\ne0}\frac{|\widehat{\rho_x}(n)|^2}{n^2}.
$$
首等号用 $\int H^2 H'=0$。每项对基点可测，可以取可数可测标架分区；实际变换在标架旋转或反射下等变，因为均值零原函数唯一，转向时 $H$ 也变号。逐纤维耦合后积分，去掉平滑时使用紧空间上概率弱紧性与费用的连续性。$n^2>n^2-1$ 及奇模消失给 (7)。此处不要求正则化的测度继续流不变，因为 (8) 始终用于原测度。

一维比较另有更强的已发表结果。[Graham，Proposition 2 (5)，预印本 p. 2](https://arxiv.org/pdf/1910.14181v1#page=2) 证明了均匀目标下 $W_p$ 与负 Sobolev 范数的等式。其周长 1 改为 $2\pi$ 后，圆上 $W_2^2$ 正是 $\sum_{n\ne0}|\widehat{\rho_x}(n)|^2/n^2$。于是条件圆周费用有双边界
$$
 \tfrac34 D\le
 \frac1A\int_M W_{2,S_x}(\rho_x,\mathrm{unif}_x)^2\,d\mathrm A_g(x)
 \le D.
$$
左界使用 $n^2/(n^2-1)\le4/3$，因 $|n|\ge2$。它是**固定基点逐纤维**费用的下界，不能由此推给准许跨基点搬运的 $W_2$。

**最优性。** 平坦二维环面的平行标架把 Sasaki 度量等距分解成直积。取正偶数 $N$，位置均匀、角度为 $N$ 等分点上均匀概率的直积 $\rho_N$。每个定向平移保持面积，所以 $\rho_N$ 流不变且反向对称。目标每个角到最近网点的平均平方距离为 $\pi^2/(3N^2)$，任意耦合至少支付这一角费用；固定基点，以各网点的等长 Voronoi 弧耦合即达到。因此
$$
 W_2(\rho_N,\lambda)^2=\frac{\pi^2}{3N^2},\qquad
 D_N=\sum_{m\in\mathbb Z\setminus\{0\}}\frac{1}{m^2N^2-1}
     \sim\frac{\pi^2}{3N^2}.
$$
后一式由 (8) 和有界收敛得。故 (7) 中 $D$ 的系数 1 在**所有闭黎曼曲面组成的类别**中最优。未断言在限定负 Euler 特征或固定某一度量后仍最优。由 $n^2>n^2-1$ 可知单个非均匀目标不会取等，仅在趋于均匀的高频序列上逼近最佳比值。

