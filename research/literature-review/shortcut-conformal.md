# 指定一个共形类后还可以推出什么

[报告](README.md) · [变分文献](references/02-variational.md) · [共形扰动来源](references/04-homoclinics.md#WhiteB) · [光滑刚性判据](shortcut-rigidity.md)

**范围**　这一节检验现有文献与工作稿合用后能够加强到什么程度。下面是独立推导，建议作者复核，不是对 Li–Staffa 或 Liu–Liu 已发表定理的转述。证明使用工作稿中的关键结论，不能用来否定其贡献。未对论文作修改。

## 结论与边界

任取闭连通曲面上的一个光滑黎曼度量 $g_0$。设

$$
 \mathscr F=\{e^{2u}g_0:u\in C^\infty(M)\},\quad
 \mathcal C_{\mathscr F}=\mathscr F\cap\mathcal C,\quad
 \mathcal O_{\mathscr F}=\operatorname{Int}_{\mathscr F}(\mathscr F\cap\mathcal N).
$$

$\mathscr F$ 取光滑拓扑，与 $C^\infty(M)$ 同胚。下列剩余集可以依赖预先固定的共形类。

1. 仅用宽度文献，可在 $\mathscr F$ 中的剩余集得到 Li–Staffa 型的**底面**结论，且产生底面极限所用的周期轨道可要求二次迭代非退化。
2. 加上稿件 Proposition 3.1 和[光滑刚性判据](shortcut-rigidity.md)，得到 $\mathcal C_{\mathscr F}$ 中相对泛型的 Theorem 1.3。无须证明解析度量在一个以光滑背景描述的共形类内部稠密，也不需要固定共形类的同宿泛型性。
3. 工作稿 §§5–6 的证明在 $\mathcal O_{\mathscr F}$ 内给相对泛型的 Theorem 1.4。该开集包含 $\mathcal O\cap\mathscr F$，这里无需声称两者相等。
4. 拼接得 $\mathscr F$ 中泛型的 Theorem 1.1，因而周期向量稠密。对任意给定 $(g,z)$，可找趋向 $g$ 的**共形**度量和趋向 $z$ 的周期单位向量。最后要把向量移回原值时，§6.3 所用微分同胚通常改变共形类。所以这一推导没有给出保持原向量的普遍共形版 1.2。

全空间和共形类上两个关于剩余性的说法不能通过简单求交相互替换。这里的证明在每个类内重新构造开稠密条件。

## 一、在一个共形类内得到有限矩

固定 $g\in\mathscr F$、给定的光滑邻域、实光滑测试 $f_1,\ldots,f_m$ 和容差 $\epsilon>0$。目标是在该邻域内找同一 $h\in\mathscr F$、有限条闭 $h$-测地线及其底面单位弧长概率的凸组合 $\rho$，使

$$
 \left|\int f_i\,d\rho-\frac{1}{\mathrm A_h}\int f_i\,d\mathrm A_h\right|<\epsilon
 \quad (1\le i\le m).
 \tag{C1}
$$

可先删去线性相关的测试，按线性组合系数缩小容差。若全为零，则加入常数 1。取小闭立方体 $Q$ 以 0 为中心，使 $g_t=e^{2t\cdot f}g$ 在给定邻域内。因测试线性独立，$t\mapsto g_t$ 为光滑嵌入。

### 1　先固定 $p$，然后才逼近这个族

由 [LMN，p. 934](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 和 [CM，v2 pp. 3–4](https://arxiv.org/pdf/2107.11684v2#page=3)，

$$
 d_p(t)=\log\frac{\omega_p(g_t)}{\sqrt{\pi p\,\mathrm A_{g_t}}}\longrightarrow0
 \quad\text{在 }Q\text{ 上一致}.
$$

确切地说，任意曲线的线元比夹在 $e^{\pm\|(t-s)\cdot f\|_\infty}$ 之间，相同估计经极小极大给所有宽度，故 $\log\omega_p$ 等度连续。面积项同理。紧集上的逐点收敛因此一致。取 $p$ 足够大，使 $F(t)=d_p(t)-|t|^2$ 的全部最大点均位于 $Q$ 内且 $2|t|<\epsilon/2$。这是由于在最大点有 $|t|^2\le2\|d_p\|_\infty$。

**保持这个 $p$ 不变。** 取有限 $q\ge m+3$，将立方体仿射重参数化，应用 [Li–Staffa，Proposition 6.1，v3 pp. 33–34](https://arxiv.org/pdf/2205.13694v3#page=33)。取一列可在全部黎曼度量空间变化的辅助族 $h^j_t$，在 $C^1(Q;C^q)$ 收敛到 $g_t$。几乎处处的 $t$ 同时给宽度可微性和整条向量梯度的闭轨公式。这个引用允许离开共形类，**只把最终极限放回共形类**。它无需断言一条纯共形族已经满足 Sard–Smale 的所有一般位置条件。

### 2　共同的极大点和有限个梯度

令

$$
 F_j(t)=\log\frac{\omega_p(h^j_t)}{\sqrt{\pi p\,\mathrm A_{h^j_t}}}-|t|^2.
$$

这些函数一致 Lipschitz 且一致收敛到 $F$，由一致正定性与参数导数上界仍可比较线元。取闭包在 $\operatorname{Int} Q$ 内的略小同心立方体，包含 $F$ 的全部最大点于内部。用半径 $\delta_j\downarrow0$ 的非负光滑单位质量核卷积 $F_j$，在小立方体取最大点 $t_j$。过子列得 $t_j\to t_*$，后者是 $F$ 的最大点，故大 $j$ 时为内部极大。此处卷积梯度为零，它是半径 $\delta_j$ 内几乎处处梯度的平均。

因此 0 属于上述满测度好参数处梯度的闭凸包。由有限维 Carathéodory 定理，存在至多 $m+1$ 个好点 $t_{ja}$ 和凸权 $\lambda_{ja}$，使

$$
 |t_{ja}-t_j|\le\delta_j,\qquad
 \left|\sum_a\lambda_{ja}\nabla F_j(t_{ja})\right|<1/j.
$$

只使梯度向量的凸组合变小。若每个坐标单独使用中值定理，不能保证得到同一度量和同一套权。

### 3　保持有限总长度，因而可以回到原共形族

在好点记 $h=h^j_{t_{ja}}$，令 $B_i=\partial_i h^j_{t_{ja}}$，令 $C_{ja}$ 是实现宽度和**全部**偏导的闭测地线族，按重数列出。[Li–Staffa Proposition 6.1](https://arxiv.org/pdf/2205.13694v3#page=33) 给

$$
 \partial_i F_j(t_{ja})=
 \frac{\sum_{\gamma\in C_{ja}}\int_\gamma B_i(v,v)\,ds_h}
      {2\omega_p(h)}
 -\frac{1}{4\mathrm A_h}\int_M\operatorname{tr}_h B_i\,d\mathrm A_h
 -2(t_{ja})_i .
 \tag{C2}
$$

这里 $v$ 为 $h$-单位切向量。集合中总长度为 $\omega_p(h)$，$p$ 已固定，故一致有界。所有非平凡闭轨有统一正长度下界，项数因而有界。对每个 $a$ 同时取子列，固定项数，取极限的初向量、周期和凸权。测地线方程给闭 $g_{t_*}$-测地线，允许不同成分合并或出现重数。无需保留角度下界、自交类型或非退化性。

所有 $h\to h_*=g_{t_*}$，同时 $B_i\to 2 f_i h_*$。在 (C2) 中前项变成相应有限族的弧长加权平均，被减去的面积导数项变成 $f_i$ 的面积平均，因为 $\operatorname{tr}_{h_*}(2f_i h_*)=4f_i$。取凸组合后，所得底面概率 $\rho$ 满足

$$
 \int f_i\,d\rho-\frac{1}{\mathrm A_{h_*}}\int f_i\,d\mathrm A_{h_*}
 =2(t_*)_i .
$$

于是有 (C1)，且留有严格裕量。若将 $p\to\infty$ 放在取 $j$ 极限之前，闭轨族不再有上述统一长度界，这个论证会少关键的一步。

## 二、在同一共形类内保持曲线与去掉退化

取上述有限族，去掉幂次并合并同一几何像的权，归一概率不变。每条本原曲线有一段嵌入开弧，除了本身该弧外不被有限族任何参数访问。确实，同向相切由常微分方程唯一性强制为同一轨，反向相切则是同一轨的反向。一条本原轨自身不能在不同参数处同向相切，反向相切会由时间对称在两参数中点给零速度。横截交叉有限，见[短段矩形证明](shortcut-intersections.md)。故可为不同几何像选互不相交的小管。

每个小管内用法向距离坐标 $y$，取 $b\ge0$ 等于 $y^2$ 乘非负光滑截断，截断在部分短弧上为正，将各管函数相加。沿全部指定曲线 $b=db=0$。因此 $h_\tau=e^{2\tau b}h_*$ 保持每条曲线、速度、长度、沿曲线的联络。取 $\Delta=\operatorname{div}\nabla$。沿曲线

$$
 K_{h_\tau}=K_{h_*}-\tau\Delta b,\qquad
 \Delta b\ge0,\quad \Delta b>0\ \text{在一段开弧上}.
$$

法向 Jacobi 算子在一次和二次遍历上均为 $A_\tau=-D_s^2-K_{h_*}+\tau\Delta b$，边界条件按实际法丛，包括单侧曲线。只讨论法向场，沿流的平移方向不在其中。

若存在 $\tau_j\downarrow0$ 与 $L^2$ 单位零模 $J_j$，方程和紧性给子列趋向非零 $J_0\in\ker A_0$。由自伴性

$$
 0=\langle A_{\tau_j}J_j,J_0\rangle
 =\tau_j\langle(\Delta b)J_j,J_0\rangle.
$$

除以 $\tau_j$ 取极限，得 $\int(\Delta b)|J_0|^2=0$。这迫使 $J_0$ 在一段开弧上消失，与 Jacobi 方程唯一性矛盾。故一次、二次周期全部非退化。有限性允许选同一个任意小的 $\tau>0$，保持 (C1)。此法直接对应 [White，Lemma 2.6 Step 1，v1 pp. 3–4](https://arxiv.org/pdf/1503.01803v1#page=3) 与 [Li–Staffa，Proposition 4.5](https://arxiv.org/pdf/2205.13694v3#page=20)。

## 三、相对 Baire 与底面、方向两种极限

取一个在 $C(M)$ 中一致稠密的光滑函数列，用前 $k$ 个测试及容差 $1/k$ 规定 (C1)，同时要求代表曲线的一次和二次迭代非退化。由上一节，这个条件在 $\mathscr F$ 稠密。用固定横截面的隐函数定理，每条轨道及其二次回归的非退化性连续保留，故条件相对开。交所有 $k$ 得剩余集。这里**不需要全体闭轨**同时非退化。

固定交集中的 $g$。将各有限族都取对称切向概率，沿 $k\to\infty$ 的任何弱极限 $\rho'$ 属于 $\mathcal P_g$。稿件 Proposition 3.1 给 $\mathcal K_g\subset\operatorname{supp}\rho'$。对每个 $\mathcal K_g$ 中的非空开片作开集估计，即有某族中一条轨道或其反向遇到此片，而且一、二次遍历均非退化。双盖上闭合所需至多两次。故[光滑刚性判据](shortcut-rigidity.md)适用于每个这样的 $g\in\mathcal C_{\mathscr F}$，给出 1.3 和有限族的全列对称收敛。若只问底面结论，则一开始即有各有限族的底面收敛。

**从有限凸组合得到稿件要求的前缀平均。** 对每个有限族中的概率权 $a_i$ 和轨长 $l_i$，用次数 $r_i$ 使 $r_i l_i/\sum_j r_j l_j$ 逼近 $a_i$，可对 $N a_i/l_i$ 取整再令 $N$ 大。按总变差误差小于 $1/k$ 得块 $B_k$，记其总长度为 $b_k>0$。各块预先选好。在第 $k$ 阶段重复整个 $B_k$ 正整数次，使截至此阶段累计总长至少 $k b_{k+1}$。完整块的加权平均趋向目标，第 $k$ 阶段任意未完块对有界测试的额外误差至多 $2\|F\|_\infty/(k-1)$。于是所有前缀都收敛。这个重排允许重复，符合 Theorem 1.1。

## 四、无共轭点一支的逐项适用性

* Lemma 5.1 和 §5.2 的长度、交数与短段论证只需相关度量无共轭点。在 Proposition 5.6 的证明中，$\mathcal O$ 仅用来保证这些条件。
* [Lemma 6.1](../../overleaf/sections/06-selection/10-minimizers.tex) 用的扰动为 $e^{-2\epsilon f}h$。相对内点即足以保持无共轭点。所以同一证明给唯一代表及连续性。中心甲板变换论证不变，$\mathcal O_{\mathscr F}$ 非空仍要求 $\chi(M)<0$。
* [Proposition 6.2](../../overleaf/sections/06-selection/20-selection.tex) 的全部试探度量是 $e^{2t\cdot f}g$。相对开性已足够选小参数球。因此得到的逼近度量 $h_j$ 都在 $\mathcal O_{\mathscr F}$，再用同一开集 $E_k$ 的相对版本，得到这支的泛型单条对称等分布。若接受[周期端点的有向提升](shortcut-orbits.md)，在相同的相对剩余集还可另选有向单条轨道。
* $\mathcal C_{\mathscr F}$ 是相对开集，$\mathcal O_{\mathscr F}$ 是其闭补集的相对内点，故并集相对开稠密。两支各自的相对剩余集合并，得 $\mathscr F$ 的剩余集。由极限全支撑推出周期向量稠密。

## 核查结论

这里引入的额外文献主要是 Li–Staffa 的**族**命题与 White 的**局部**构造。也可用 [Bernard，Theorem 1](references/04-homoclinics.md#BPgen) 单独核实光滑共形 bumpy 性。Li–Staffa Remark 1.6 明说从所有接触形式限制到由底面函数诱导的扰动需要额外工作。本论证借固定 $p$ 的长度界和迭代非退化完成这个限制。它不要求把所有度量上的任意剩余集限制到共形类。若论文只改 Introduction，建议仅在作者复核后决定是否另立命题，不把这项备选加强写作既有文献结论。
