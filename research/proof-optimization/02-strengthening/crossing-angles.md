# 实际交角、底面条件与有向概率的锐稳定性

本页的第 1–3 节核对[候选稿 §4](../07-optimized-manuscript/sections/04-intersections.tex)。第 4–6 节是由该节推出的新结果，面向进一步研究。这里不使用曲率、遍历性、双曲性或反向不变性，除非专门声明。所有定量估计都对**极限的底面投影为归一化面积**或已具备这个投影的概率适用。单条有限长闭测地线并不满足这个投影假设。

## 1　为什么需要有序参数对

设 $A=\mathrm A_g$，$\lambda=\bar\mu_g$，$\alpha=d\mathrm A_g/A$。对两条有向闭轨把周期圆上的横截参数对 $(s,t)$ 各计一次。对同一条曲线普通双点计两次，三重横截计六次。法向不用整体定向，角度 $\theta=\arccos g(v,w)\in(0,\pi)$。把两速度同时反向不改变夹角，单独反向则变为 $\pi-\theta$。取无向直线的锐角会丢失所有奇频。

取长度 $L_i$ 的有向闭测地线，轨道概率 $p_i$。对任意凸组合 $\rho=\sum_i c_i p_i$，总交角测度为
$$
 \Xi_\rho=\sum_{i,j}\frac{c_i c_j}{L_iL_j}\!
       \sum_{(s,t)\ {\rm transverse}}\delta_{\theta_{ij}(s,t)}.
$$
这是双线性泛函 $I_b(\rho,\rho)$ 对角上的表示。长度加权时系数全变成 $(\sum_i L_i)^{-2}$。只加每条曲线自身的双点会遗漏异轨道交叉项。对一般不变概率用短弧定义同一测度。对 $g_n\to g$，若 $\rho_n\to\rho$ 且 $\pi_\#\rho=\alpha$，则 $\Xi_{\rho_n}\to\Xi_\rho$。这是开窗口端点的零测性、切触对的第二起点必须落在第一短弧的有限延伸上、以及乘积测度弱收敛的结果。兼容半径 $s$ 可统一选取，配对的是每个 $n$ 自己的流。

因此候选稿的两条判据同样适用于每个 $n$ 为有限加权族的情形。若 $\lambda$ 遍历，则对称化趋于 $\lambda$ 已足以推出有向收敛。任意聚点 $p$ 满足 $(p+R_\#p)/2=\lambda$，遍历概率在不变概率集中的极端性给 $p=\lambda$。在一般情形，平坦环面上取面积乘角密度 $1+\epsilon\cos\theta$ 即得对称化正确、有向错误的概率。离散逼近方向为有理斜率、以均匀平移的平行闭轨逼近底面面积，能用闭轨的有限加权族实现它。

## 2　总数相等不能替代底面条件

即使要求**固定闭双曲曲面、不同的本原闭轨、无限增长的长度**，正确的二次自交率也未必蕴含底面等分布。取闭定向双曲曲面上仅有一次横截交点的两条简单闭测地线 $a,b$，长为 $T,S$。取杀掉二者的满同态 $H_1(M;\mathbb Z)\to\mathbb Z$，例如在另一把手上取坐标。取其模 $d$ 的连通循环覆盖。选交点的一个提升，两条曲线通过该点的提升仍简单、长度未变，恰交一次。面积 $A$ 随 $d$ 增长。故对某个固定的充分大覆盖，存在 $0<t<1/2$ 满足
$$
          \frac{2t(1-t)}{TS}=\frac{2}{\pi A}.
$$
取对应的两条有向周期概率的凸组合 $\rho=t p_a+(1-t)p_b$。其交率正好是右边，投影只在两条曲线上。对辅助双曲流使用单条有向周期概率的稠密性，得 $p_{\gamma_j}\rightharpoonup\rho$。去掉重绕和取子列使几何互异，长度趋无穷。这里极限投影有奇异性，不能再援引上面的短弧连续性。改用 $J_g$ 连续和 Bonahon 交数联合连续性，得到
$$
       D(\gamma_j,\gamma_j)/\mathrm L_g(\gamma_j)^2
             \longrightarrow i(J_g\rho,J_g\rho)=2/(\pi A).
$$
见 Bonahon 的[原文英译 Proposition 4.4 及后续交数连续性](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=5)及候选稿 §§5.2–5.4。这个反例只否定**总数**单独充分。它没有判断完整的交角测度单独充分与否。

## 3　文献定位

* M. Pollicott 与 R. Sharp，[Angular self-intersections for closed geodesics on surfaces](https://doi.org/10.1090/S0002-9939-05-08382-6)，Proc. Amer. Math. Soc. **134** (2006), no. 2, 419–426。[作者本 pp. 1–2，Theorems 1–2](https://warwick.ac.uk/fac/sci/maths/people/staff/richard_sharp/p2/intersect.pdf) 研究紧负曲率曲面按长度计数的典型闭轨，交角还可带位置权。在常负曲率下，无序自交对的极限密度为 $\sin\theta/(2\pi A)$，本文有序数乘二。变负曲率的典型极限来自最大熵分布。
* Y. A. Herrera Jaramillo，[Intersection numbers of geodesic arcs](https://doi.org/10.15446/recolma.v49n2.60450)，Rev. Colombiana Mat. **49** (2015), no. 2, 307–319。[作者稿 Theorems 1.3、1.5，p. 2](https://arxiv.org/pdf/1301.7713#page=2) 给常负曲率下成对以及自交偏差的估计。其总体统计量与任意指定序列的等价判据量词不同。
* J. Jung 与 N. Talebizadeh Sardari，[Intersecting geodesics on the modular surface](https://doi.org/10.2140/ant.2023.17.1325)，Algebra Number Theory **17** (2023), no. 7, 1325–1357。[作者本 Theorems 1.1、1.8，Remark 1.7，pp. 2–3](https://arxiv.org/pdf/2101.08768v2#page=3) 对模曲面按判别式汇集的闭轨作有效估计。短弧和双族交点的角密度为 $3\sin\theta/\pi^2$，与模曲面的 $A=\pi/3$ 相符。作者已明确指出切向等分布可以推出这类角分布。

因此正向正弦律有明确先例。本文关注反向、任意闭曲面、任意底面等分布序列及奇频的恢复。下两节给出独立的定量版。


## 4　角分布的定量逆定理

**定理。** 任意闭曲面，令 $\rho$ 是不变概率，$\pi_\#\rho=\alpha$。置
$$
 \delta=\sup_{\|b\|_\infty+\operatorname{Lip}(b)\le1}
 \left|A\,\Xi_\rho(b)-\int_0^\pi b(\theta)\sin\theta\,\frac{d\theta}{\pi}\right|.
$$
则对 Sasaki 距离有绝对常数 $C$ 使
$$
 \boxed{ W_2(\rho,\lambda)^2\le C\delta^{1/3}.}
 \tag{1}
$$
这条估计在所述测度类中不能用任何更大的幂次代替。它和偶概率的锐常数线性估计控制的对象不同。在 $\rho$ 偶时主文的总数已经给线性上界。对一般 $\rho$，偶部分可以恰好是 $\lambda$，其余误差全部来自奇频。

**第一种证明。** 在 $x$ 处条件概率写作 $p_x$。定义
$$
 d_n=\int_M|\widehat p_x(n)|^2\,d\alpha(x)=A\|a_n\|_2^2.
$$
有 $0\le d_n\le1$，$d_0=1$。主文的截断积分、核平均与竖直运输给
$$
 2\sum_{k\ge1}\frac{d_{2k}}{4k^2-1}
       =1-\frac{\pi A}2 I(\rho,\rho)\le C\delta,\qquad
 W_2^2\le2\sum_{n\ge1}d_n/n^2 .
 \tag{2}
$$
第二式不限于偶测度，正负频按实测度各贡献一次。对奇数 $j\ge3$，设 $b_j=(\cos\theta-\cos j\theta)/\sin\theta$，两端取零。由于 $b_j=2\sum_{l=1}^{(j-1)/2}\sin(2l\theta)$，其有界 Lipschitz 范数为 $O(j^2)$。角核恒等式给
$$
 |d_1-d_j|=A|\Xi_\rho(b_j)|\le Cj^2\delta .
 \tag{3}
$$
这里对非偶概率直接作核平均合法，因为底面为面积，每个 $a_j$ 均有界。

若给定 $x$ 后独立取两个方向，差角的第 $n$ 个 Fourier 系数为 $|\widehat p_x(n)|^2$。把 $2N$ 阶 Fejér 核平移 $\pi$ 后在差角上积分，再对 $x$ 积分，由非负性
$$
 0\le1+2\sum_{n=1}^{2N-1}(1-n/(2N))(-1)^n d_n.
$$
故 $\sum_{j\le N,\ j\ {\rm odd}}d_j\le 1+C N^2\delta$，这里用 (2)。再用 (3) 得
$$
          d_1\le C(N^{-1}+N^2\delta).
$$
在 (2) 的奇频和中，$j\le N$ 的部分由 (3) 控制为 $O(d_1+N\delta)$，其余用 $d_j\le1$ 得 $O(N^{-1})$。对小的正 $\delta$ 取 $N\asymp\delta^{-1/3}$，得到 (1)。零误差时先任取 $N$ 再让它增大。大误差时只需竖直距离至多 $\pi$。

**第二种证明。** 令 $W$ 是在同一 $x\sim\alpha$ 取两个独立 $p_x$ 的速度后，两者夹角在 $[0,\pi]$ 上的概率分布。实际上有测度恒等式
$$
       A\,d\Xi_\rho=\sin\theta\,dW.
 \tag{4}
$$
对 $\cos(n\theta)-\cos(m\theta)$，$m,n$ 同奇偶，主稿的核计算给出除以 $\sin\theta$ 后的积分等式。若 $b$ 连续紧支在内部，先用 $\cos\theta$ 的多项式一致逼近 $b/\sin\theta$，再乘 $\sin^2\theta$。所得三角多项式在两端为零，偶频系数和、奇频系数和分别为零，故是上述差的线性组合。除回 $\sin\theta$ 后逼近 $b$，给内部等式。等式两侧在端点都无质量。这个论证没有先验假设条件概率无原子。

由 (2) 的运输估计和余弦级数，在 $H(\theta)=\pi\theta-\theta^2/2$ 时
$$
 W_2^2\le\int\left(\frac{\pi^2}3-H(\theta)\right)dW
             =\frac{\pi^2}3-\int H\,dW .
$$
对 $\lambda$，$W=d\theta/\pi$，等号右边为零。取非负函数 $b_r$ 在 $[0,\pi-2r]$ 等于 $H/\sin\theta$，在 $[\pi-r,\pi]$ 为零，中间乘线性截止。该商在 0 光滑延拓，$0<r<1/4$ 时 $\|b_r\|_\infty\le C/r$，$\operatorname{Lip} b_r\le C/r^2$。由 (4) 有 $\int H\,dW\ge A\Xi_\rho(b_r)$。对均匀 $W$ 截断损失至多 $Cr$，故
$$
            W_2^2\le C(r+\delta/r^2).
$$
这也给 (1)。若改用总变差 $\delta_{\rm TV}$ 度量误差，则上界为 $C(r+\delta_{\rm TV}/r)$，得到 $C\sqrt{\delta_{\rm TV}}$。这项证明由另一条独立审查路线同时得到，见[相交复核](../04-independent-audit/cross-check.md)。

## 5　指数最优的光滑不变概率

在面积 1 的正方形平坦环面取乘积概率 $dx\,p_N(\theta)d\theta/(2\pi)$，所有 $p_N$ 均光滑且在 $[1/2,3/2]$ 之间。取
$$
 F(s)=(1+2s^2)e^{-s^2},\qquad q(s)=\sqrt{F(s)} .
$$
取一列符号 $\epsilon_m\in\{-1,1\}$ 使每个 $k\ge1$ 都有
$$
 \sup_{|z|=1}\left|\sum_{m=0}^{k-1}\epsilon_m z^m\right|
                 \le C\sqrt k .
$$
为自足起见，用 Rudin–Shapiro 递推 $P_0=Q_0=1$，
$P_{l+1}=P_l+z^{2^l}Q_l$，$Q_{l+1}=P_l-z^{2^l}Q_l$。取嵌套的 $P_l$ 的系数。圆上 $|P_l|^2+|Q_l|^2=2^{l+1}$，长度 $k$ 的前缀按二进制展开成各尺度至多一个带符号移位的 $P_l$ 或 $Q_l$，相加得所需界。

令 $c>0$ 是固定的小常数，定义
$$
 p_N(\theta)=1+\frac{2c}{\sqrt N}\sum_{m\ge0}
 \epsilon_m q((2m+1)/N)\cos((2m+1)\theta).
$$
对 $z=e^{2i\theta}$ 使用分部求和。$q$ 迅速衰减，且
$\sum_{m\ge0}\sqrt{m+1}\int_{(2m+1)/N}^{(2m+3)/N}|q'(s)|\,ds\le C\sqrt N$，
故取同一个 $c$ 可保证上述正性界。所有偶非零频均为零，因而反向对称化**精确等于** Liouville 概率。Sasaki 度量是乘积度量，$\cos\theta$ 是 1-Lipschitz 函数。Cauchy–Schwarz 作用于任意耦合给
$$
 W_2^2\ge (c q(1/N)/\sqrt N)^2\ge c_1/N.
 \tag{5}
$$

现在估计交角误差。设 $\widehat F(u)=\int_{\mathbb R}F(s)e^{-ius}ds$，则
$$
 \widehat F(u)=\sqrt\pi(2-u^2/2)e^{-u^2/4},\qquad
             \int_0^\infty u\widehat F(u)\,du=0 .
$$
由差角的独立乘积和 (4)，其交角密度与 $\sin\theta/\pi$ 的差为
$$
 \frac{c^2\sin\theta}{\pi N}
       \sum_{n\ {\rm odd},\, n\in\mathbb Z}F(n/N)e^{in\theta}
 =\frac{c^2\sin\theta}{2\pi}
       \sum_{k\in\mathbb Z}(-1)^k\widehat F\big(N(\theta-k\pi)\big).
 \tag{6}
$$
末式是 Poisson 求和取奇数项，可对右侧直接在 $2\pi$ 周期上算 Fourier 系数。仅 $k=0,1$ 的项需保留，其余在区间上一致为 $O(e^{-c_2 N^2})$。在靠 0 的项，对有界 Lipschitz 单位球测试，
$b(\theta)\sin\theta=b(0)\theta+O(\theta^2)$，常数统一。线性项由 $\widehat F$ 的消矩只留下指数小的尾部，二阶余项积分为 $O(N^{-3})$。靠 $\pi$ 的项同理以 $\pi-\theta$ 代换。由此 $\delta\le C N^{-3}$。若只取有界测试，直接积分得 $\delta_{\rm TV}\le C N^{-2}$。结合 (5)，(1) 的 $1/3$ 和总变差版本的 $1/2$ 均无法增大。例子不主张在只允许单条闭轨成为极限的更小类中同样尖锐。

## 6　为什么有限多个连续角测试一般仍然不够

在**有向不变概率**问题中，给定任意有限多个连续角权 $b_1,\ldots,b_r$，存在与 $\lambda$ 不同、底面正确、偶部分完全正确的光滑正概率，使这些测试的交角积分都与 $\lambda$ 一致。仍在平坦环面上。对正奇数 $n$ 置
$$
 v_n=\left(\frac1\pi\int_0^\pi b_l(\theta)\sin\theta\cos(n\theta)\,d\theta\right)_{l=1}^r .
$$
原点属于这些向量的有限凸包。否则在其线性张成空间存在一非零线性泛函，所有值非负且至少一个为正。这里可先取闭凸包的支撑超平面，因凸集与其闭包有相同相对内部，且 $v_n\to0$。但对任一坐标，$\sum_{n>0,\ n\ {\rm odd}}v_n t^n\to0$ 当 $t\uparrow1$，因为它等于偶延拓的 $b_l(\theta)\sin\theta$ 的 Poisson 平滑在 0 与 $\pi$ 处之差的四分之一。两端原值都为零。非负且有一项为正与此矛盾。

取有限非负系数 $\sum a_n=1,\ \sum a_nv_n=0$。以 $1+\epsilon\sum\sqrt{a_n}\cos(n\theta)$ 为角密度，$\epsilon>0$ 足够小。条件差角的 Fourier 系数正好是相应概率的模方。由 (4)，所有指定角测试与均匀分布吻合。这也解释了为何总自交率对偶概率足够而有向版本采用完整角测度。这个例子允许用有限闭轨族弱逼近，不宣称同一平坦环面上的一条周期轨道可逼近该概率。

