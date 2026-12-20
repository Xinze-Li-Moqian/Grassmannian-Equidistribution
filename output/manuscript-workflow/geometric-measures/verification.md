# 正式稿几何测度记号验收

本轮以[修改前的本地正式稿](before/source/)为基线，保留了此前 §2 的修改。[修订 PDF](../../../overleaf/main.pdf) 与[全部源码](../../../overleaf/overleaf-source.zip) 已在本地更新。另见[记号对照](notation.md)和[写作规范](../STYLE.md)。

## 数学核对

- **§1 与 §7**　沿参数积分计入自交和重复遍历。记 $L=\mathrm L_g(\gamma)>0$。有向概率对常数 $1$ 的积分为 $L/L=1$，反向推前保持质量。两向平均保留 $1/2$，故 $\bar\nu_\gamma$ 质量为一，$\nu_\gamma=L\bar\nu_\gamma$ 质量为 $L$。两种概率的投影对 $f$ 的作用都为 $\int_\gamma f\,\mathrm d\bar{\mathrm L}_g$。式 (1.2) 的有向分子用 $L_j\bar\nu_{\gamma_j}^+$，对称分子直接用 $\nu_{\gamma_j}$。两者均除以 $\sum_j L_j$。§7 的重复次数 $\lfloor na_i/L_i\rfloor$ 对应同一长度权重。单轨道弱极限仍使用有向概率，变动度量的单位切丛通过正射线识别。
- **§1 至 §3**　对纤维积分 $\int_0^{2\pi}\mathrm d\theta=2\pi$，故 $\mu_g$ 质量为 $2\pi\mathrm A_g$。归一化后 $\pi_\#\bar\mu_g=\mathrm d\bar{\mathrm A}_g$，两边质量均为一。式 (2.1) 完整显示长度和面积分母。引理 2.2 各曲线的权重为 $m_i\mathrm L_{g_t}(\gamma_i)$，面积元导数的 $2$ 与平方根的 $1/2$ 抵消。命题 2.3 取对称概率的闭凸包。§3 以 $\bar\mu_g$ 为参考，因此规定投影给出 $\sigma_0=1$。
- **§4**　式 (4.1) 按有序横截参数对计数，除以两条遍历长度之积。双点贡献 $2$，三重点贡献 $6$，遍历 $m$ 次的自交数乘 $m^2$。式 (4.2) 的范数以原始面积计算，规定投影对应 $a_0=1/\mathrm A_g$。利用 $\sum_{k\ge1}(4k^2-1)^{-1}=1/2$，正弦绝对值展开给出零模因子 $2/\pi$ 和其余偶模因子 $-4/[\pi(4k^2-1)]$。Liouville 概率的自交率为 $2/(\pi\mathrm A_g)$。
- **§5**　式 (5.1) 两个端点推前分别是 $\eta_c^+/\mathrm L_g(c)$ 与 $\eta_c/\mathrm L_g(c)$。忘掉方向将两向平均送到同一无向计数流。幂次同时乘入计数流和标记长度。$\mathcal L_g=J_g(\mu_g/(2\pi))=\mathrm A_gJ_g\bar\mu_g$。式 (5.2) 中两段起始时间贡献 $s^2$，抵消短弧分母。对横截密度积分给出 $\int_0^\pi\sin\theta\,\mathrm d\theta/\pi=2/\pi$，与长度配对的 $\pi/2$ 抵消。因此 $\mathrm L_g(J_gm)=1$、$\mathrm L_g(\eta_c)=\mathrm L_g(c)$。换度量时每单位 $g$ 时间的因子为 $2|v|_h/\pi$，给出 (5.4) 的系数一。
- **§6**　$\beta_t=J_hm_t$ 满足 $\mathrm L_h(\beta_t)=1$，$b_t=\mathrm L_g(\beta_t)$，$\beta_t=b_tJ_gp_t$。式 (6.1) 中从 $h$ 到 $g$ 取 $e^{-tf}$，反向取 $e^{tf}$，第二式保留 $b_t$。一般概率的对称化仍为 $(p+R_\#p)/2$。§6.3 的面积误差已改成对概率面积的积分。

## 源码和排版

- 共检查 20 个 TeX 文件，含 8 幅图及正文图注。实际修改 `macros.tex`、`sections/01-introduction.tex`、`02-selection.tex`、`03-rigidity.tex`、`04-intersections.tex`、`05-currents.tex`、`06-approximation.tex` 和 `figures/comparison.tex`。§7 的普通积分变量 $\mathrm ds$、移频算子 $\eta_\pm$、复共轭和闭包保留。旧几何测度宏及旧写法无残留。
- 以 `latexmk -pdf` 编译完整主文件，最终 [main.log](build/main.log) 无错误、警告、未定义引用及过满或欠满盒。新旧均为 26 页。核对了首次定义、式 (1.1)、式 (2.1)、第一变分、命题 2.3 和式 (5.1) 的排版。
- 60 个正文标签及编号、83 处交叉引用、51 处引文调用、47 条文献编号以及原有来源标记保持一致。§6 起页由 19 变为 20，图 7 由 20 变为 21，推论 7.2 由 23 变为 24。页码随重排更新。
- 源码 ZIP 含 20 个 TeX 文件，逐项与工作区比对一致。保留[原 PDF](before/source/main.pdf)、[原源码包](before/source/overleaf-source.zip)、[原写作规范](before/STYLE.md)及[前](before.sha256)、[后](after.sha256)校验清单。未改动 Lean 和历史归档，未提交、推送或同步 Overleaf。
