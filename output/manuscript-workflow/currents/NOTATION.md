# Geodesic currents 的记号对照

这里的 geodesic current 指无序理想端点对空间 $\mathcal G$ 上的 $\Gamma$ 不变 Radon 测度。它与 $S^g M$ 上的测地流 $\varphi_t^g$ 类型不同。下表沿用英文术语区分二者。

|数学对象或运算|修订前|修订后|核对位置与理由|
|---|---|---|---|
|面积、面积元|$\mathrm A_g,\ \mathrm d\mathrm A_g$|保留|总质量与底面积分的测度分开。|
|自由同伦类|$c$|$c$|非平凡类按反向识别，保留幂次。|
|曲线代表|$\gamma_c(h)$|保留|§6.1 的极小代表取到参数平移和反向。|
|标记长度|$\mathrm L_g(c)$|保留|取该类中长度的最小值，按遍历计。任意曲线的实际长度仍用 $\mathrm L_g(\gamma)$。|
|Counting current|$c$|$\eta_c$|定义 5.3。类的计数流可以加权、相交和取弱极限。|
|Liouville current|$C_g,C_h$|$\mathcal L_g,\mathcal L_h$|定义 5.4。下标始终指出构造它的度量。|
|Liouville 测度和概率|$\mu_g,\ \bar\mu_g$|保留|质量分别为 $2\pi\mathrm A_g$ 和 1。$\mu_g/(2\pi)$ 的质量为 $\mathrm A_g$。|
|轨道测度|$\nu_\gamma$|保留|式 (1.3) 两个方向各半，满周期质量为曲线的实际长度。|
|交数|$i(\alpha,\beta)$|保留|每条线无向，交错线对有序。|
|自交|$i(c,c)$|$i(\eta_c,\eta_c)$|一般写法。§5.3 实际用的是带下标的 $c_n$。|
|计数流与 Liouville current|$i(c,C_g)$|$i(\eta_c,\mathcal L_g)$|式 (5.2) 仍为 $(2/\pi)\mathrm L_g(c)$。|
|自交与混合配对|$i(C_g,C_g),\ i(C_g,C_h)$|$i(\mathcal L_g,\mathcal L_g),\ i(\mathcal L_g,\mathcal L_h)$|前者为 $(2/\pi)\mathrm A_g$。后者按带交点的线对计数给出上界。|
|流的长度|$(\pi/2)i(\alpha,C_g)$|$(\pi/2)i(\alpha,\mathcal L_g)$|式 (5.3) 给出 $\mathrm L_g(\eta_c)=\mathrm L_g(c)$。|
|定向双覆盖|$Jc=\widehat c+\tau_*\widehat c$|$J\eta_c=\eta_{\widehat c}+\tau_*\eta_{\widehat c}$|投影保留全部遍历。$J$ 限制作用群，$\tau_*$ 在表示测度上由 $F_\#$ 实现。|
|加权逼近|$w_n c_n\rightharpoonup C_g$|$w_n\eta_{c_n}\rightharpoonup\mathcal L_g$|用 $\mathcal G$ 上的紧支连续函数测试。|
|变分极限|$\mathrm L_{g_t}(C_g)$|$\mathrm L_{g_t}(\mathcal L_g)$|固定 $g$ 和流序列，只改变评价它们的长度泛函。|
|对角子列|$w_{n(m)} c_{n(m)}$|$w_{n(m)}\eta_{c_{n(m)}}$|同一子列的轨道测度记为 $\nu_m$，经径向识别才在公共单位切丛上比较。|
|覆盖变换群及周期元|$\Gamma,\delta$|保留|$\Gamma$ 仍为万有覆盖变换群。$\delta_{a\ell}$ 为 Dirac 质量，$[a]$ 为左陪集。|
|两条提升的变换|$a,b\in\Gamma$|$\delta_1,\delta_2\in\Gamma$|§5.3 右乘 $\delta^{-1}$ 改满周期代表，共同左乘改变交点提升。|
|轨道跟踪容差|$\delta$|$\varepsilon$|§7.2 的周期拼接。$\delta$ 用来指认横截区间上两向量的覆盖变换。|
|图 16 两对端点|$\{a,b\},\{c,d\}$|$\{a,b\},\{a',b'\}$|避免把理想端点与自由同伦类混读。|

## 复用约定

只增加 `\LiouvilleCurrent{g}` 与 `\CountingCurrent{c}`。嵌套下标写成 `\CountingCurrent{c_{n(m)}}`。保留 `\Len`、`\Ar`、`\Liouville`、`\LiouvilleProb` 和 `\orbmeas` 的原有定义。

§3、§7 的 $\eta_\pm$ 是移频算子。§4 局部的 $c$ 是不变函数沿周期轨道的值，$\Gamma$ 是该节的周期轨道，$\delta(\theta)$ 是径向位移。$\delta_{h_n}$ 是参数空间中度量 $h_n$ 处的点质量。它们各自有清楚的局部定义，均予保留。

