# 单项测试怎样控制全部前缀

设 $Y$ 为紧度量空间，$a$ 为目标概率，$u\in U$ 对应概率 $\nu_u$ 和正长度 $L_u$。记 $m(F)=\int F\,dm$。以下两种选取已逐项写入 Lean。两者都允许重复。第一种不要求能剔除短轨道，第二种处理同一条序列的任意指定可数个实次幂。

## 一个费用函数，不剔除短轨道

条件为每个连续实函数 $F$ 和每个 $\epsilon>0$ 都有
$a(F)<\nu_u(F)+\epsilon$，且每条无限序列的费用总和发散。取 $F_i$ 稠密于 $C(Y,\mathbb R)$，定义
$$
 d_i(m)=\frac{m(F_i)-a(F_i)}{2(1+\|F_i\|_\infty)},\qquad
 B(m,p)=\sum_{i=0}^{\infty} 2^{-i}d_i(m)d_i(p).
$$
级数一致收敛，$B(m,m)=0$ 等价于 $m=a$。固定 $m$ 时，$B(m,p)$ 是对单个连续测试积分后减去它在目标处的积分。令 $T$ 为当前费用总和，$m$ 为当前加权平均，从
$$
 \max\{0,\ 2B(m,\nu_u)+(L_u/T)B(\nu_u,\nu_u)\}
$$
的下确界上方 $1/T$ 内选一个 $u$。参数 $1/T=0$ 时一项测试即保证每个正容差内有可选项。对每个固定 $u$，相应严格不等式对 $(1/T,m)$ 开。概率空间紧，故 $1/T\downarrow0$ 时选择的正部一致趋零。这里从未假设 $L_u$ 一致有界。直接展开下一次平均 $m'$ 给
$$
 (T+L_u)B(m',m') \le T B(m,m)+L_u\,o(1).
$$
累加并除以发散的总费用，得到 $B(m,m)\to0$。任一聚点等于 $a$，所以整列前缀弱收敛。该论证不要求任何一个 $\nu_u$ 独自接近 $a$。

代码依次为 [Energy](proofs/Optimization/Energy.lean)、[Selector](proofs/Optimization/Selector.lean)、[Evolve](proofs/Optimization/Evolve.lean)、[Greedy](proofs/Optimization/Greedy.lean)。在 [OrientedPrefix](proofs/Optimization/OrientedPrefix.lean) 中从一个对称平均序列抽出单测试可选性，再从一条轨道的两个方向中选其一给出的有向测试值至少达到平均值。重新选择全序列后得到有向前缀结论。此步不会把单条对称测度直接等同于有向测度。

## 可数个实次幂，同一个有向序列

给定可数 $Q\subset\mathbb R$，可并入 $0,1$。这次加强假设为
$$
 \forall T,\ F,\ \epsilon>0,\quad
 \exists u,\quad L_u>T,\qquad \nu_u(F)<a(F)+\epsilon .
 \tag{1}
$$
此处 $T$ 任意实数，$F$ 任意连续实值函数，正性仅施于 $\epsilon$。测试换号即交换单侧不等式。条件 (1) 等价于 $a$ 属于任意长度截断后的闭凸包。Lean 直接使用 (1)，无需将 Hahn–Banach 再用一次。

列出可数个条件 $(q_i,F_i,r_i)$，遍取 $Q\cup\{0,1\}$、稠密连续测试族及 $1/(j+1)$ 的笛卡尔积，令
$$
 w_i(u)=L_u^{q_i},\quad
 d_i(u)=w_i(u)\left(\nu_u(F_i)-a(F_i)-r_i\right).
$$

### 有限个条件的统一选择

对任意 $k$ 和任意非负且总和为 1 的系数 $c_0,\ldots,c_k$，存在 $L_u>k$ 使
$$
 \sum_{i\le k}c_i d_i(u)<0 .
$$
在正系数上取最大幂 $q_*$。先对 $\sum_{q_i=q_*} c_i F_i$ 用 (1)，取容差为 $\frac12\sum_{q_i=q_*} c_i r_i$。将上式除以 $L_u^{q_*}$ 后，最高幂项之和小于一个固定负数。其余项的上界随 $L_u\to\infty$ 趋于零。测试可以先固定，再把 (1) 的截断值取得足够大。负幂在这里同样成立。

固定 $u$ 时严格不等式对系数开。按单纯形紧性，每个 $k$ 只需一组有限备选项。将非零系数按总和归一化，零向量任取一项。因此存在递增的 $D_k\ge k+1$，对每个非负系数向量可选一个 $L_u>k$ 使
$$
 \sum_{i\le k} c_i d_i(u)\le0,\qquad
 \sum_{i\le k} d_i(u)^2\le D_k,\qquad
 w_i(u)D_k\ge1\quad(i\le k).
 \tag{2}
$$

### 逐项选取

从 $n=0$ 开始。令 $k_n$ 为 $k\le n$ 中满足 $D_k^4\le n$ 的最大者，空集时取 0，令 $B_n=D_{k_n}$。于是 $k_n$ 非降、趋于无穷，且 $B_n^4\le n$ 最终成立。按已开始计入的条件定义
$$
 A_i(n)=\sum_{j<n,\ i\le k_j} d_i(u_j).
$$
用 $c_i=\max(0,A_i(n))$ 代入 (2) 选下一项。对任意实数 $x,y$ 有
$$
 (x+y)_+^2\le x_+^2+2x_+y+y^2 .
$$
新增条件此前未计入，初值为零。因此 $E_n=\sum_{i\le k_n} A_i(n)_+^2$ 满足
$E_{n+1}\le E_n+B_n$，从而 $E_n\le nB_n$。

固定 $i$，当 $n$ 足够大时，$i$ 已在至少最后 $n/2$ 次选择中计入。于是
$$
 T_i(n)=\sum_{j<n} w_i(u_j)\ \ge\ \frac{n}{2 B_n}
 \ \longrightarrow\ \infty,\qquad
 \frac{A_i(n)_+}{T_i(n)}\le 2\sqrt{B_n^3/n}\longrightarrow0 .
$$
未计入的有限初段贡献除以 $T_i(n)$ 后也趋于零。每个 $i$ 给出相应加权前缀测试值的上极限至多 $a(F_i)+r_i$。让容差趋零并用测试的稠密性，对任一聚点 $m$ 得到所有 $F$ 上的 $m(F)\le a(F)$。换号给相等，故每个指定幂的全部前缀均弱收敛到目标。同一条序列满足 $L_{u_n}>k_n\to\infty$。

### 对应 Lean 声明

| 环节 | 代码 |
|---|---|
| 最高幂与其余项分离 | [Dominant.powers_feasible](proofs/Optimization/Dominant.lean) |
| 紧单纯形、有限备选项和统一常数 | [Menu.menu](proofs/Optimization/Menu.lean) |
| 选择 $k_n$ 和一步能量不等式 | [Clock.slow_clock](proofs/Optimization/Clock.lean) |
| 构造同一条序列并归纳估计 | [Play 中的 Clock.run](proofs/Optimization/Play.lean) |
| 所有分母发散、每个单侧差异均受控 | [Ratios.all_constraints](proofs/Optimization/Ratios.lean) |
| 可数测试、全部实幂和弱收敛 | [Powers 中的 Drift.simultaneous](proofs/Optimization/Powers.lean) |

这是对原稿中有限块拼接法的替代推导。没有证成每个实幂同时成立的不可数版本。条件 (1) 需要任意长备选项，不能仅由投影稠密推出。应用时还要核查短原始闭轨对目标为零以及所选费用对应原始长度。下节在曲面上查明了这两点。

## 从冻结族选择到同一个全空间集合

1. **先固定参考球丛。** [Witness](proofs/Optimization/Witness.lean) 和 [Universal](proofs/Optimization/Universal.lean) 取一个任意参考度量 $r$，在 $S^rM$ 中固定可数稠密测试和可数正容差。对每一对，考虑存在单条有向闭轨道使测试平均小于 Liouville 平均加容差的度量集，并取其在**全度量空间**的内部。该开集在每个允许族 $F$ 中的原像都稠密。理由是先由该族中的 `Both` 稠密性找到满足严格不等式的一条轨道，再对该度量使用支撑避开 $K$ 的共形变化，保持标记并令所选返回非退化。非退化标记在全空间开条件下持续，因此确实到达全空间内部。这些开集的交给一个与 $F$ 无关的单测试集合。
2. **短轨迹的零面积闭覆盖。** [Isolate](proofs/Optimization/Isolate.lean) 中在一非退化标记 $(p,T)$ 的流盒里，若 $(z,t)$ 邻近且返回，$x=\operatorname{proj}(z)$ 满足 $P_T(x)=x$。因为 $t$ 同样使该切片点返回，流动 $T$ 等价于流动 $T-t$，横坐标不变。$D_0P_T-I$ 单射，故这个方程的零点在 0 附近孤立，$z$ 与 $p$ 同轨。[CountableTraces](proofs/Optimization/CountableTraces.lean) 对所有非退化标记抽出可数覆盖。若每个周期点有某次非退化正返回，则所有周期轨道至多可数。每条投影轨迹零面积。另由统一的正最小返时下界 $s$，给定 $T$，所有周期不超过 $T$ 的轨迹投影是
   $
   \{\pi(z):\ (z,t)\in S^gM\times[s,T],\ \varphi_t z=z\},
   $
   即紧集的连续像。因而它本身闭且零面积，记为 `Sparse` 条件。此处没有要求全体有界轨道的个数有限。
3. **一个开条件同时控制所有短轨。** [Small](proofs/Optimization/Small.lean) 中对每个整数 $n$ 要求存在 $F\ge0$ 连续，$\alpha_g(F)<1/(n+1)$，且所有时间在 $[1/(n+1),n]$ 返回的向量的底点上均有 $F>1$。固定 $F$ 后，违反最后一条的度量组成闭集，因参考球丛与时间窗之积紧。面积积分连续，故这个条件在全空间开。`Sparse` 与光滑截断给出这样的 $F$，所以每族 `Sparse` 度量稠密便足以令这些开条件在每族中稠密。
4. **单项惩罚剔除短轨。** [Tail](proofs/Optimization/Tail.lean) 对给定 $H,\epsilon,T$ 取 $C=2\|H\|+1+\epsilon$。令 $n\ge T$ 足够大，$1/(n+1)<s$ 且 $C/(n+1)<\epsilon/2$。在第 1 步对 $H+C\,F\circ\pi$ 和 $\epsilon/2$ 选单条轨道，化为本原周期不改概率。若原始长度 $\le T$，则整条轨道均有 $F\circ\pi>1$，左侧至少 $-\|H\|+C$，右侧小于 $\|H\|+\epsilon$，矛盾。保留 $F\ge0$ 即得 (1)。由 [CommonPowers](proofs/Optimization/CommonPowers.lean) 在交集上得到全部指定幂和相应对称前缀。
5. **再取一次共同交集。** [Every](proofs/Optimization/Every.lean) 把前述稠密性用于每个冻结族。[DenseMarks](proofs/Optimization/DenseMarks.lean) 另证非退化周期向量稠密本身是全空间 $G_\delta$ 条件。用参考球丛的可数开基，再次使用全空间的标记开性。[AllPowers](proofs/Optimization/AllPowers.lean) 在各族中验证这个集合剩余，与前述集合相交推出 `Common.common_frozen`。

所以共用的是一列全空间的开条件，每个条件的稠密性在任一给定族中独立验证。未对不可数多个族的残余集求交。所用几何输入和未验证加强列在 [外部清单](EXTERNAL-INPUTS.md#共同集合与可数实幂)。

