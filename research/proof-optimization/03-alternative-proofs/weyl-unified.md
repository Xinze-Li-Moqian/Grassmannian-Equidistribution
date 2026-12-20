# 单参数变分能否统一两个分支

本稿保留一条独立的肯定答案。它用同一个临界值引理和同一种单测试选择在两个分支上构造 Liouville 概率的**周期凸闭包**逼近。若目标包含每个相对内点的有向单轨道逼近，则 [固定度量的反向选择](currents-selection.md) 更强，也更适合投稿正文。以下构造没有预设该较强结论。

## 1. 一条带拓扑约束的周期见证

记 $\alpha_h=d\mathrm A_h/\mathrm A_h$，$b_h=2/(\pi\mathrm A_h)$。对 $\chi(M)<0$，用原稿的无向 counting currents 及**有序**交数，取任一非平凡自由同伦类 $c$，定义

$$
D_h(c)=\inf_{a\ne1}
 \frac{i(\eta_c,\eta_a)}{\mathrm L_h(c)\,\mathrm L_h(a)} .
$$

这里对所有度量取最短长度，保留重数。该量非负且有限，因为包含任一固定的比较类。若 $e^{-u}|v|_h\le|v|_{h'}\le e^u|v|_h$，则

$$
e^{-2u}D_h(c)\le D_{h'}(c)\le e^{2u}D_h(c).
$$

因此即使邻近度量出现共轭点，该量仍连续。无需上确界意义的双边交数逼近。

给定实光滑 $f$ 和正整数 $m$，定义环境开见证 $V_{f,m}$。它要求有一次非退化周期标记 $\gamma$，满足

$$
\frac{\int_\gamma f\,ds_h}{\mathrm L_h(\gamma)}>\alpha_h(f)-1/m,
$$

并且或者 $h\in\mathcal C$，或者 $\chi(M)<0$、$c=[\gamma]\ne1$ 且 $D_h(c)>b_h-1/m$。返回方程持续性给出近旁周期标记，保持自由同伦类，各项都是严格条件，因此确为环境开集。这里在一般度量上区分 $\mathrm L_h(\gamma)$ 与 $\mathrm L_h(c)$。只有进入无共轭点分支才使用二者相等。

## 2. 沿每个共形类验证稠密

任取一个共形类的非空相对开集 $W$。若与 $\mathcal C$ 相交，直接在其交中使用 [宽度临界选择](../04-independent-audit/weyl-review.md) 及保轨扰动。以下设 $W\subset\mathcal N$。如同 [原稿 §6.1](../../../overleaf/sections/06-selection/10-minimizers.tex)，在 $W$ 中的局部共形缩短足以保证同一类代表的唯一性，并借中心甲板变换的位移函数排除 $\chi=0$。故 $\chi<0$。

固定 $g\in W$，取 $w_n\eta_{c_n}\to\mathcal L_g$，$w_n>0$。原稿 Crofton 规范给出

$$
w_n\mathrm L_g(c_n)\to\mathrm A_g,\quad
\frac{\eta_{c_n}}{\mathrm L_g(c_n)}
 \to\frac{\mathcal L_g}{\mathrm A_g},\quad
i\left(\frac{\mathcal L_g}{\mathrm A_g},
 \frac{\eta_a}{\mathrm L_g(a)}\right)=b_g .
$$

这蕴含 $\liminf_n D_g(c_n)\ge b_g$。的确，对近似取到下确界的 $a_n$ 选择相应归一化闭轨道概率并取收敛子列。由 [端点 current 映射的连续性](currents-selection.md) 得 $\eta_{a_n}/\mathrm L_g(a_n)\to J_gp$，$\mathrm L_g(J_gp)=1$。交织对核非负下半连续，对角线值为零，故极限下界至少是 $i(\mathcal L_g/\mathrm A_g,J_gp)=b_g$。若直接使用 Bonahon 的交数连续性，亦可得到相同结论。

取 $g_t=e^{-2tf}g$，选足够小的 $s>0$，使 $g_t\in W$ 且全部大 $n$ 满足 $D_{g_t}(c_n)>b_{g_t}-1/m$ 于 $[0,s]$。这从第 1 节的统一乘法比较立即得到。用

$$
Z_n(t)=w_n\mathrm L_{g_t}(c_n),\qquad
w_n^*(t)=-\log\frac{Z_n(t)}{\sqrt{\mathrm A_{g_t}}}+\frac{t}{2m}.
$$

最短长度沿路径连续，原稿的交数上界和 Cauchy–Schwarz 给

$$
\lim_{n\to\infty}\frac{Z_n(s)}{\sqrt{\mathrm A_{g_s}}}
\le
\frac{\int e^{-sf}d\mathrm A_g}
 {(\int e^{-2sf}d\mathrm A_g)^{1/2}}
\le\sqrt{\mathrm A_g}
=\lim_{n\to\infty}\frac{Z_n(0)}{\sqrt{\mathrm A_g}} .
$$

故大 $n$ 有 $w_n^*(s)>w_n^*(0)$。对 $g_t$ 的任意最短代表使用折线临界模型，在某个内点有

$$
0\le\partial_tG=m_{\gamma}(f)-\alpha_{g_t}(f)+\frac1{2m}.
$$

同一条闭轨道符合底面严格不等式和 $D$ 约束。保轨平方扰动使标记非退化并保持所有严格条件。至此证明 $V_{f,m}$ 在每个共形类内稠密。这个步骤没有要求随度量可微地选出最短代表，也没有把同一 $t$ 用于多个底面测试。

## 3. 从凸组合回到角刚性

对可数一致稠密的光滑实测试族和全部 $m$ 取交，得到同一环境 $G_\delta$。取其中一个 $g$。若 $g\in\mathcal C$，直接由 [支撑及局部刚性接口](../04-independent-audit/weyl-review.md) 得到结论。

若 $g\in\mathcal N$，则上述开见证迫使 $\chi<0$。对固定 $m$ 取所有满足 $D_g(c)>b_g-1/m$ 的见证轨道的对称归一化概率。任意更大精度指标 $m'\ge m$ 的见证仍属该集合。先在每一个可数测试上令 $m'\to\infty$，再作一致逼近与 Hahn–Banach 分离，知此集合的弱闭凸包内有底投影恰为 $\alpha_g$ 的概率。取有限凸组合 $\rho_m$ 逼近它，使底投影弱收敛到 $\alpha_g$。无需同一条轨道满足所有底测试。

固定度量无共轭点。任两条轨道的实际横截有序交率等于 $i(\eta_c,\eta_a)/(\mathrm L_g(c)\mathrm L_g(a))$，包含同一轨道和重复遍历。因而

$$
I_g(\rho_m,\rho_m)\ge b_g-1/m .
$$

沿任一弱收敛子列 $\rho_m\to\rho$，极限投影是面积，短弧交叉的端点和相切例外均为零概率。于是 $I_g(\rho,\rho)\ge b_g$。由 [面积投影角刚性](currents-energy.md) 有 $I_g(\rho,\rho)\le b_g$ 且等号恰给 $\rho=\bar\mu_g$。故 $\rho_m\to\bar\mu_g$。整数化和完整前缀控制按独立审计第 5 节即可。

## 4. 价值和限制

* 统一处是归一长度的端点比较、首次到达引理、保轨扰动和单测试分离。几何输入仍不同。有共轭点分支用宽度，无共轭点分支用逼近 Liouville current 的最短长度和交数下界。
* 对 $\mathcal N$，只有高自交比不足以保障任意两个不同见证之间的互交。定义 $D_h(c)$ 正是为了让有限凸组合的所有交叉项都有同一下界。若只取 $a=c$，第 3 节的双线性论证即失效。
* 这条路线得到 Theorem 1.1 所需的累积平均。若另外在该固定 $g$ 上证明有向周期概率闭包凸，才能把有限对称凸组合升为单有向轨道。已获 [固定度量反向选择](currents-selection.md) 后，这里的单参数统一路线宜作为独立研究记录保留。
