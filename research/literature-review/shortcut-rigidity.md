# 专项复核一　由支撑定理和非退化周期向量得到 Theorem 1.3

[报告](README.md) · [逐定理对应](theorem-map.md) · [不变分布原文](references/06-projection.md) · [同宿路线](references/04-homoclinics.md)

**性质**　这是调研中独立推导的替代证明，供作者复核。没有把它归给任何一篇文献。下文先完整保留稿件 Proposition 3.1，只检验能否简化 §4。最后另给一条可选择的 §3 加强。两条建议可以单独采用。未改论文。

## 一、固定度量的判据

设 $g$ 是闭连通曲面上的光滑黎曼度量。作三个假设。

1. $\mathcal K_g\ne\varnothing$。
2. 存在一条在底面等分布的闭测地线序列，权重如稿件 (1.2) 的底面投影。
3. 每条闭测地线及其迭代的横截 Poincaré 回归没有乘子 $1$。对定向曲面可以只要求下面实际用到的周期点非退化。

则借助[稿件 Proposition 3.1](../../overleaf/sections/03-conjugate-points/00-opening.tex) 有

$$
 \mathcal P_g=\{\bar\mu_g\}.
$$

证明只需要某个非空开集 $U\subset\mathcal K_g$ 中非退化周期向量稠密。第 2、3 条是从现有输入产生这一性质的充分条件。

### 1　把 Corollary 3.2 的开集取得更小

取第 2 条那一条序列的对称前缀平均 $\mu_N$。紧性和 Lemma 2.5 给一条收敛子列，设极限为 $\rho\in\mathcal P_g$。对于任意非空开集 $W\subset\mathcal K_g$，

$$
 0<\rho(W)\le\liminf_j\mu_{N_j}(W).
$$

第一个不等式来自 $\mathcal K_g\subseteq\operatorname{supp}\rho$，第二个来自开集弱收敛不等式。故某个前缀中的一条闭轨或其反向经过 $W$，二者上的向量都是周期向量。得到 $\mathcal K_g$ 中周期向量稠密。这里的 $\rho$ 只为提供稠密性，**没有**先用 1.1、1.2 或 1.3，也不必为每个 $W$ 找不同的度量。

### 2　每个待判定的分布在同一开集都光滑

先令 $M$ 定向。任取 $\mu\in\mathcal P_g$，不要求它就是 $\rho$。按 [Lemmas 3.7–3.8](../../overleaf/sections/03-conjugate-points/30-fourier.tex) 令

$$
 u=\sum_{k\ge1}\mu_k,\qquad Xu=0,\qquad u_0=u_1=0,\qquad \mu=1+2\Re u.
$$

这里常数 1 代表相对于 $\bar\mu_g$ 的单位密度。由 [Bohr–Lefeuvre–Paternain，Corollary 4.2，刊本 pp. 18–19](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19)（[预印本 p. 17](https://arxiv.org/pdf/2301.07391v3#page=17)），$u$ 的奇异支撑不含整条测地线上有共轭对的向量。故 $u\in C^\infty(\mathcal K_g)$。该文不要求解析性、遍历性或曲率符号。若考虑复分布，可直接用复版本。实部与虚部也都有光滑的 0、1 模，因为 $u_{-1}=0$。

### 3　回归映射把微分消去

取周期点 $z\in\mathcal K_g$，短横截盘 $\Sigma$ 和固定该点的局部回归映射 $P$。由于 $\mathcal K_g$ 开且流不变，$a=u|_\Sigma$ 在点附近光滑，且 $a\circ P=a$。变回归时间不产生额外项，沿流 $Xu=0$。在不动点求导得到

$$
 (da)_z\circ(DP_z-I)=0 .
$$

由非退化，$DP_z-I$ 可逆，故 $(da)_z=0$。再用 $du_z(X)=0$ 和 $T_zS^gM=T_z\Sigma\oplus\mathbb RX(z)$，得 $du_z=0$。椭圆与双曲点同样适用。此为经典的乘子障碍，参看 [Llibre–Valls，Theorem 2 与 Corollary 4](references/04-homoclinics.md#LliVal)。**稠密的是这些临界点**。连续性给 $du=0$ 于整个 $\mathcal K_g$，因而在其中任取一个小连通流盒就有 $u=c$。无需先证明不同连通分支上的常数相等。

### 4　只保留原 Proposition 4.4 的最后一步

令 $U_0$ 为 $u-c$ 在分布意义下局部为零的点集。它非空、开、流不变。对任意支撑紧含于 $U_0$ 的光滑测试 $\psi$，取

$$
 h(t)=\langle u-c,\psi\circ \exp(-tV)\rangle .
$$

它光滑，只有非负频率，在包含 0 的开弧上消失。选有限个平移使这些零弧覆盖圆周。平移函数的乘积恒为零，但若 $a_ne^{int}$ 是 $h$ 的最低非零项，乘积最低项系数等于 $a_n^N$ 乘一个非零相位，矛盾。故 $h\equiv0$，$U_0$ 在旋转下不变。任意两向量由旋转、沿连接底点的测地线流动、再旋转相连，故 $U_0=S^gM$。由 $u_0=0$ 得 $c=0$，从而 $\mu=\bar\mu_g$。这里必须传播**单侧分布**，仅有实密度在小块上常值不足以完成此步。见[原稿结尾](../../overleaf/sections/04-rigidity/30-local-rigidity.tex)。

### 5　不可定向情形

先在原曲面上完成第 1 步。方向双盖 $\Pi:S^{\hat g}\widehat M\to S^gM$ 是局部微分同胚，$\mathcal K_{\hat g}=\Pi^{-1}\mathcal K_g$。每个开片投影为开片，周期向量的任一提升在 $T$ 或 $2T$ 后闭合，故上层所需的稠密性成立。提升回归与 $P$ 或 $P^2$ 局部共轭，第 3 条保证两者都没有乘子 $1$。按 Lemma 3.5 将任一待判定概率在双盖上等分提升，应用第 2–4 步后推回。没有对双盖上的任意度量调用泛型性，也不要求提升的整条曲线序列仍满足某种未经证明的取样性质。

### 6　回到 Baire 陈述

[Li–Staffa Theorem 1.1](https://arxiv.org/pdf/2205.13694v3#page=1) 或 [Liu–Liu Theorem 1.4](https://arxiv.org/pdf/2206.15152v3#page=3) 给第 2 条。[Contreras Theorem C(i) 及其 $\mathcal G_0$ 的构造](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=5) 中只需所有迭代的非退化性，见[其核查](references/04-homoclinics.md)和[稿件 Theorem 4.6](../../overleaf/sections/04-rigidity/40-finding-orbit.tex)。两剩余集交于开集 $\mathcal C$ 仍相对剩余。对每个这样的固定度量，第 1–5 步给投影唯一性。再对**任意**底面等分布序列用 Lemma 2.5 和概率紧性得 1.3 的序列结论。

因此可省去由稠密再用闭图得到剩余性的这一次转换，仍需固定度量弱极限的封闭性。§6 对 $\mathcal O$ 的另一次 Baire 选择与此无关。原稿“解析度量、一条指定的双曲轨道加横截同宿”这一固定度量判据有自己的内容，以上论证没有从单条同宿轨道推出周期向量在开集内稠密，不能宣称已经证明了同一个 Proposition 4.4。

## 二、还可在哪些条件下使用

**不依赖微局部工具的光滑版本**　若想保持原文自足性，在 [Lemma 4.1 的非驻相论证](../../overleaf/sections/04-rigidity/10-regularity.tex) 中用一个固定光滑截断 $\alpha(r)\chi(x)$，在紧流盒直接作光滑估计。每个非零横向频率 $\xi$ 都可从三个时刻选 $t$ 使 $\partial_\theta(k\theta-\langle\xi,x_t\rangle)\ge c(k+\lvert\xi\rvert)$，$k>0$。归一化相位各阶导数在固定小盒上一致有界。只在角变量分部积分 $N$ 次，用系数一致有界，得到

$$
 \lvert\widehat{\chi b f}(\xi)\rvert
 \le C_N\sum_{k\ge1}(k+\lvert\xi\rvert)^{-N}
 \le C'_N(1+\lvert\xi\rvert)^{1-N}\quad(N\ge2,\ \lvert\xi\rvert\ge1).
$$

这里 $u=f(x)$，$b(x)>0$ 为流盒中 Liouville 密度。无需对底点处仅可测的系数求导。取任意 $N$ 得所需光滑性。此替代仅为当前有界系数的测度版本。

**分布层面的推论**　在定向情形，若同一开片上非退化周期向量稠密，则每个纤维单侧、流不变的复分布都是常数。事实上其第 0、1 模由最下面两条递推满足 $\eta_-u_0=\eta_-u_1=0$，椭圆正则性使之光滑，故 BLP Corollary 4.2 和第 3–4 步可用。由 [BLP Theorem 1.1](https://arxiv.org/pdf/2301.07391v3#page=3) 得相应 twistor 空间 $\mathcal A_{\rm pol}(Z)=\mathbb C$，这里仍有边界多项式增长条件。进一步，对实不变分布若差 $f$ 满足 $f_0=f_1=0$，对 $1+f$ 用 Lemma 3.8，得 $f=0$。因此在上述泛型集上，偶不变分布由投影确定。该推论不依赖差分布的正性，但**产生稠密周期点**这一步仍使用 Proposition 3.1 的正测度版本。

**不自动去掉反向条件**　在标准圆球 $S^2\subset\mathbb R^3$ 取 $J(x,v)=\langle x\times v,e_3\rangle$。沿大圆 $J$ 守恒且关于 $v$ 为奇函数。$0<\varepsilon<1$ 时 $(1+\varepsilon J)\bar\mu_g$ 是不同的流不变概率，投影仍为均匀面积。它的第一模不再为零。球面所有光滑度量的偶分布唯一性与此完全相容。此例仅排除不加条件的固定度量说法。

## 三、独立的 Proposition 3.1 加强

以上主路线可以直接沿用稿件原有的支撑证明。以下推导说明，若愿意引 BLP，还可以把支撑包含改进为 **$\mathcal K_g$ 上光滑且严格正的密度**。此项不使用周期点、泛型性或 1.3。

取任意定向闭曲面与 $\mu\in\mathcal P_g$，令 $F=1+2\sum_{k>0}\mu_k$。由 Lemma 3.8 和 BLP Theorem 4.1、Corollary 4.2，$XF=0$，$F$ 的每个角系数光滑，且 $F$ 在 $\mathcal K_g$ 光滑。实部在那里给出相对于 $\bar\mu_g$ 的非负光滑密度。

1. 在局部角坐标定义 $F_r(x,\theta)=1+2\sum_{k>0}r^k a_k(x)e^{ik\theta}$，$0<r<1$。每个系数的模至多 1，先由概率分解几乎处处成立，再由光滑性处处成立，奇模同理为零。于是每个固定 $r$ 的和关于 $(x,\theta)$ 连续。对几乎处处的 $x$，实部是条件概率的 Poisson 积分。将反足点配对可得

   $$
    \Re F_r(x,\theta)
    =\int\frac{1-r^4}{\lvert1-r^2e^{2i(\theta-\alpha)}\rvert^2}\,d\mu_x(\alpha)
    \ \ge\ \frac{1-r^2}{1+r^2}.
   $$

   实部的下界由连续性对所有 $x$ 有效。无需在每个例外纤维上任意挑条件概率。

2. 说明在 $\mathcal K_g$ 可逐点评价 Abel 极限。各 $a_k$ 光滑且一致有界，故纤维分布 $F_x$ 对 $x$ 弱连续，阶数至多 2 且局部一致有界，证法是对圆周光滑测试的 Fourier 系数分部积分两次。若 $F$ 在底面小片乘角弧内光滑，$F_x$ 在该角弧与光滑代表一致，先测试角变量再用底点连续性。于内缩角弧用截断把 $F_x$ 分成光滑近项和远离该弧的项。前者的 Poisson 卷积连同一阶角导数收敛，远项因 Poisson 核及其任意固定阶导数在离角零处为 $O(1-r)$ 而趋零。故在该处 $F_r\to F$，$V F_r\to V F$。

3. 若 $z\in\mathcal K_g$ 且 $\Re F(z)=0$，由角级数直接有 $r\partial_r\Re F_r=V\Im F_r$。取径向导数的单侧极限并用上式，

   $$
     V\Im F(z)
     =\lim_{r\uparrow1}\frac{\Re F(z)-\Re F_r(z)}{1-r}
     \le -\lim_{r\uparrow1}\frac{1+r}{1+r^2}=-1.
   $$

   $XF=0$ 且 $\mathcal K_g$ 流不变，故同一轨道上每点都有此不等式。对 [Lemma 3.4](../../overleaf/sections/03-conjugate-points/20-transport.tex) 中的三时刻正关系作用于 $\Im F$，得到

   $$
    0=\sum_{t\in E}c_t (V\Im F)(\varphi_tz)
    \le -\sum_{t\in E} c_t < 0 .
   $$

   这排除了密度零点。不可定向情形仍用双盖，归一化的等分提升在局部保留相对密度。没有断言密度在 $\mathcal K_g$ 的边界有统一正下界。

**取舍建议**　若重点只是缩短主证明，保留原 §3 并用第一部分即可。若还希望提供更强的支撑命题，再考虑第三部分。原稿的分布二阶差分法有不需引用 BLP 正则性定理的优点。以上两种改法均需作者单独决定，不能在编辑 Related Work 时默默替换。
