# 高维 Grassmannian 等分布的文献核查

2026-12-12 · 对照本仓库 Theorem 1.1、Lemma 3.1 和 §§4–5。下文区分论文陈述、直接计算和待复核的推论。新预印本按作者的定理陈述引用，未逐一复核全文证明。未检索到对应定理不构成优先权结论。

## 两个问题

**闭测地线。** 对闭连通 $M^n$ 上的 $C^\infty$ 泛型黎曼度量 $g$，能否选取同一个 $g$ 的闭测地线，使累积长度归一化后在 $G_1(M)$ 上趋于归一化体积乘各纤维的旋转不变概率？允许重复。按两个定向等权提升，就是在 $S_gM$ 上逼近 Liouville 概率。

**任意余维。** 对每个 $1\leq k<n$，能否用同一个 $g$ 的非零 stationary integral $k$-varifolds 实现上述结论，测试全部 $H\in C(G_k(M))$？这里 $k=1$ 允许分叉网络。即使这个问题有肯定答案，仍需另外证明能用闭测地线实现。

## 一、变分方法的已知输入

| 文献和定位 | 可直接使用的结论 | 应保留的限制 |
|---|---|---|
| [Wu，Thm 1.1，2026 年 12 月](https://arxiv.org/pdf/2612.08553) | $\mathbb Z_2$ 的 $k$-cycle 宽度满足 $\omega_p^k\sim a_{n,k}\operatorname{Vol}_g(M)^{k/n}p^{(n-k)/n}$，覆盖 $1\le k<n$ | 黎曼质量的渐近式。任意方向依赖的能量需要另证 |
| [Gaudet–Talipov，Thms 1.2–1.3，2026](https://arxiv.org/pdf/2601.02860) | 每个宽度有平稳整 varifold 实现，在环域中几乎极小，指标至多 $p(n-k)$。$k=1$ 时得到不交的嵌入平稳测地网络 | 宽度的实现、实现者随参数的可微性、实现者的光滑性是不同命题 |
| [Staffa，Thms 1.1–1.2](https://arxiv.org/pdf/2410.23192) 与 [Li–Staffa，Thm 1.5](https://arxiv.org/pdf/2205.13694) | 一维 Weyl law 已有独立证明。$n\ge3$ 时固定泛型 $g$ 有连通嵌入平稳测地网络在底空间等分布 | Thm 1.2 测试 $f(x)$。结论允许网络节点 |
| [Talipov，Main Theorem](https://arxiv.org/pdf/2510.02588) | $n\ge3$ 时泛型度量下，仅取不能分解为闭测地线之并的嵌入平稳网络，其并已在 $M$ 稠密 | 不能从网络稠密推出周期方向稠密。也没有排除另选闭测地线的可能 |
| [Marques–Neves–Song，Main Theorem，式 (2)](https://arxiv.org/pdf/1712.06238) | 环境维数 $3$ 到 $7$，泛型度量下极小超曲面可同时测试任意对称二阶张量的切向迹 | 角向仅含常数和二次信息 |
| [De Rosa–Halavati，Thms 1.2–1.4，Props 6.2、7.2、7.4，2026](https://arxiv.org/abs/2610.18599) | 余维一的各向异性 Weyl law。环境维数 $3$ 到 $6$ 时，对任意固定背景 $g$ 得到全部 Grassmannian 测试的等分布 | 每张超曲面对各自的 $F_j$ 平稳，$F_j\to1$ 光滑。没有断言它们对 $g$ 的面积平稳。作者用旋转平均处理未知的 Weyl 常数导数，再用非退化分支表示宽度导数 |
| [Liu–Liu，Thm 1.2 后一段及 Thms 1.3–1.4](https://arxiv.org/html/2206.15152v3) | 在闭曲面上，作者指出泛型可逆 Finsler 情形的式 (1.1) 可测试单位余切丛上所有偶函数，一般 Finsler 情形可去掉偶性 | 这是关于加权 currents 的说明。黎曼版本 Thm 1.4 写的是底空间测试。泛型 Finsler 结论不能直接限制到黎曼子空间 |

## 二、截图里争论的关键

固定 $g$，在一点取 $g$-单位向量 $v$ 和对称二阶张量 $h$。基本计算给出

$$
\left.\frac{d}{dt}\right|_{0}|v|_{g+th}=\frac12h(v,v),
\qquad
\left.\frac{d}{dt}\right|_0 J_k(g+th,g;P)=\frac12\operatorname{tr}_{P,g} h .
$$

这里 $J_k$ 是 $k$-平面上两种体积元的比。取 $h=fg$ 只能看到位置，允许一般 $h$ 已经看到方向。固定 $x$ 后这些测试是投影矩阵的线性函数。它们可以区分两个不同的平面，却不能确定平面上的概率分布。知道线性函数的平均值，不等于知道它们乘积的平均值。

各向异性变分 $F_t(x,P)=1+tH(x,P)$ 可直接产生任意光滑 $H$，小参数下保持所需的椭圆性。对曲线可写成 $|w|_g(1+tH(x,[w]))$，这通常给出可逆 Finsler 长度。把解留在同一个黎曼度量下，仍需要独立的论证。直接再求一次宽度导数还会涉及临界对象的移动和分支切换。

### 一个同时满足二次矩和流不变性的三维例子

在单位圆球 $S^3$ 上把点 $q$ 看成单位四元数。令 $V_1(q)=qi$、$V_2(q)=qj$、$V_3(q)=qk$。它们构成正交单位标架。每条流线形如 $q\exp(ti)=q\cos t+qi\sin t$，是闭大圆，右乘单位四元数保持体积。取

$$
d\mu(q,v)=d\overline{\mathrm{vol}}(q)\,
\frac16\sum_{r=1}^3(\delta_{V_r(q)}+\delta_{-V_r(q)})(dv).
$$

此概率具有均匀底投影、测地流不变性和反向对称性。每个方向场生成的流保持体积，沿一个周期平均再对起点积分，得到同一测度。因此它甚至是实际闭轨概率的平均。逐纤维有

$$
\int h_q(v,v)\,d\mu_q(v)=\tfrac13\operatorname{tr}_g h_q.
$$

但取 $H(q,[v])=\langle v,V_1(q)\rangle^4$，上式的离散分布给 $1/3$，旋转均匀分布给 $\frac12\int_{-1}^1t^4dt=1/5$。所有大圆都有共轭点，支撑却只含六个有向方向。这同时否定了 Lemma 3.1 对任意高维度量的直接照搬，且加强到二次矩仍无效。圆球另有均匀大圆平均能实现目标。这个例子不反驳泛型存在性。

## 三、闭测地线证明的其余环节

| 环节 | 查到的依据 | 对高维的判断 |
|---|---|---|
| 网络与输运方程 | [Gaudet–Talipov，Thm 1.3](https://arxiv.org/pdf/2601.02860) 和下方节点计算 | 节点平衡只自动消去线性测试下的边界项 |
| 纤维分解及微局部分析 | [Guillarmou–Paternain–Salo–Uhlmann，§3](https://arxiv.org/pdf/1502.04720)；[Bohr–Lefeuvre–Paternain，Cors 4.2–4.3](https://arxiv.org/pdf/2301.07391) | 高维球谐分解仍有 $X=X_++X_-$，次数改变 $\pm1$。曲面按有符号频率截取一侧的步骤需要额外结构 |
| 投影刚性 | [Han，Thms 1.1、1.3，2026 年 11 月](https://arxiv.org/pdf/2611.18817) | 有限面积完备定向曲面上，Liouville 遍历时均匀投影决定不变概率。在闭流形 $K_{\rm sec}\le -a^2<0$ 情形，高维结论是几乎所有遍历分量的时间一熵至少 $(n-1)a/2$ |
| 同宿轨道 | [Contreras，Thms A、C](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf)；[Contreras–Oliveira，Thm A](https://arxiv.org/pdf/2205.14848) | 高维 $C^2$ 开稠密的非平凡双曲基本集、泛型横截性，都不足以保证指定双曲轨道存在同宿。后一篇的存在定理以曲面为假设 |
| 无共轭点分支 | [Guillarmou–Lefeuvre，Prop 4.5 前对 Sigmund 的说明](https://arxiv.org/pdf/1806.04218)；[Mella，Prop B](https://arxiv.org/pdf/2509.04916) | 闭 Anosov 测地流可直接用单条周期轨道概率逼近 Liouville，任意维数均可。Mella 的非正曲率结果还要求 $\Omega_{NF}$ 开、至少含三条周期轨道，且目标测度给 $R_w$ 满质量 |
| 秩一非正曲率 | [F. Liu–X. Liu，2026 年 9 月，摘要](https://arxiv.org/abs/2609.12381) | 摘要在一个无限阶消失集合体积为零的条件下给出奇异集零测和遍历性。本次只核到摘要，不据此断言所有秩一情形 |
| 周期点与 closing | [Xue，Thm 1.2](https://arxiv.org/pdf/2207.06208)；[高维 Reeb 强闭合的椭球情形](https://arxiv.org/pdf/2206.04738)；[Chen–Deng–Zhang，Thm 1.1，2026](https://arxiv.org/pdf/2610.21054) | 平坦环面扰动的渐近稠密、特殊接触形式的闭合、特定流形上无穷多条闭测地线，都没有给出任意流形上泛型黎曼度量的周期方向稠密 |

**节点计算。** 令网络切向测度 $\eta$ 按总长 $L$ 归一化，两定向各半。对光滑 $f$ 令 $f_o(x,v)=(f(x,v)-f(x,-v))/2$。逐边用微积分基本定理，令 $v_{xe}$ 指向从顶点 $x$ 沿边 $e$ 离开的方向，环按两个端点计，得到

$$
\int Xf\,d\eta=-\frac{1}{L}\sum_x\sum_{e\ni x}m_e f_o(x,v_{xe}).
$$

平稳性给 $\sum_{e\ni x}m_e v_{xe}=0$。例如同一平面内三个相隔 $120^\circ$ 的方向满足平衡，$\cos(3\theta)$ 在三者上却同时等于 $1$。可用相应三次齐次多项式延拓到高维。若能证明未被对径配对的加权半边总数为 $o(L)$，任何弱极限便满足输运方程。这是充分条件，仍需另证，也不能把网络自动换成同一度量的闭测地线。

## 四、最值得先复核的推论

**候选命题，非文献原文。** 对 $n\ge3$ 和泛型光滑黎曼度量，应能选取连通平稳测地网络 $\Gamma_j$，使每个连续对称二阶张量 $h$ 满足

$$
\lim_{N\to\infty}
\frac{\sum_{j\le N}\int_{\Gamma_j}h(v,v)\,ds_g}
{\sum_{j\le N}L_g(\Gamma_j)}
=\frac{1}{n\operatorname{Vol}_g(M)}\int_M\operatorname{tr}_g h\,dV_g .
$$

**复核路线。** 给定有限多个线性无关的光滑测试 $h_1,\dots,h_m$，在任意给定光滑邻域内取 $g(t)=g_0+\delta\sum t_i h_i$，再按 [Li–Staffa，Prop 4.1](https://arxiv.org/pdf/2205.13694#page=14) 作足够小的参数族扰动。记扰动后仍为 $g(t)$。取

$$
B_p(t)=\log\frac{\omega_p^1(g(t))}
{a_{n,1}p^{(n-1)/n}\operatorname{Vol}_{g(t)}(M)^{1/n}}.
$$

度量比较和紧参数域给出 Weyl 收敛的一致性。对几乎处处参数，Prop 4.1 给出同一个实现网络 $\Gamma$，同时有

$$
2\partial_i B_p(t)
=\frac{\int_\Gamma(\partial_i g)(v,v)\,ds}{L(\Gamma)}
-\frac{\int_M\operatorname{tr}_{g(t)}(\partial_i g)\,dV}{n\operatorname{Vol}_{g(t)}(M)}.
$$

先固定 $\delta$，控制 $\partial_i g-\delta h_i$，再以远小于 $\delta$ 倍目标误差的容差应用 Lemma 4.6。它提供趋于同一参数的几个梯度序列，极限向量的凸包接近零。固定 $p$ 后按 Prop 5.1 的证明取 varifold 极限。切线测试在 Grassmannian 上连续，故可保留。再用 Prop 4.5、非退化延拓和 Baire 选取。最后需把凸权重换成按长度加权的重复次数，同时控制每个部分和。

建议独立复核上述最后两步，特别是同一光滑度量上的同时延拓和部分和。任意 $k$ 的对应计划还需核实适用于所选整 varifold 类的宽度导数表示及跨参数选取。宽度有实现者本身没有给出这些结论。

**优先研究问题。** 若目标是闭测地线，先问在固定泛型 $g$ 下，能否针对有限个张量直接选闭轨概率的凸组合达到上式精度。若目标允许网络，则先完成上述推论，随后研究四次方向测试。两条路线中，任一项进展都不能单独取代另一项。
