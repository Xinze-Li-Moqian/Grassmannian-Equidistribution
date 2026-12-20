# Geodesic currents 记号修订与验收

[论文 PDF](final/main.pdf) · [60 份 TeX](final/source.zip) · [五页中文报告](final/report.pdf) · [离线校读](final/review.html) · [发布记录](final/published.json) · [校验与恢复](RESUME.md)

**结论**　从 [Overleaf](https://www.overleaf.com/project/6b1db90be7923ed7e3c571b0) 的 `4e4ae68` 开始，发布并重新克隆核对至 `0da7531`。共修订 9 个正文单元、1 份 TikZ 图源、宏文件和参考文献。其余 48 份 TeX 逐字节保留。已核对其余 16 个单元，无阻塞。四个主结果的原文、定理假设、证明路线和归一化保持不变。

## 读者最需要辨明的区别

原稿的 $c$ 兼指自由同伦类和计数流。于是 $w_n c_n$ 的数乘、$i(c,c)$ 的配对与 $\mathrm L_g(c)$ 的取极小值记号混用了同一个对象。定稿让读者从自变量辨认是在选择代表、计算交数，还是在讨论切丛上的测度。

|对象|原稿|定稿|
|---|---|---|
|自由同伦类、面积、标记长度|$c,\ \mathrm A_g,\ \mathrm L_g(c)$|保留|
|两种流|$c,\ C_g$|$\eta_c,\ \mathcal L_g$|
|加权流的收敛|$w_n c_n\rightharpoonup C_g$|$w_n\eta_{c_n}\rightharpoonup\mathcal L_g$|
|自交和长度配对|$i(c,c),\ i(c,C_g)$|$i(\eta_c,\eta_c),\ i(\eta_c,\mathcal L_g)$|
|切丛测度|$\mu_g,\ \bar\mu_g,\ \nu_\gamma$|保留，质量依次为 $2\pi\mathrm A_g,1,\mathrm L_g(\gamma)$|
|覆盖变换、群、拼接容差|$\delta,\Gamma,\delta$|$\delta,\Gamma,\varepsilon$|

[完整的 21 项对照](NOTATION.md) · [CSV](final/notation.csv) · [63 处计数流与 Liouville 流](final/currents.csv) · [16 处配对](final/pairings.csv) · [另列的虚数单位](final/imaginary-unit.csv) · [更新后的写作规范](STYLE.md)

## 建议先读的段落

1. [第 34–35 页](final/main.pdf#page=34)。定义 5.2 在无序理想端点对空间 $\mathcal G$ 上定义流。交数使用**有序**的交错线对。定义 5.3 先按原始轴稳定子的左陪集枚举所有不同提升。满周期元生成的子群在稳定子中的指数为 $m$，因此 $\eta_{c^m}=m\eta_c$，自交乘 $m^2$。单侧原始曲线在定向双覆盖上周期加倍。图 16 改用 $\{a,b\}$ 与 $\{a',b'\}$。
2. [第 36–38 页](final/main.pdf#page=36)。定义 5.4 从 $\mu_g/(2\pi)$ 出发，沿流线分离弧长、合并两个方向，再将横截测度推到端点空间。正文明确在推前之前写横截密度，允许不同的实际测地线共享端点。对不同度量仍按带标记交点的线对计数，只用上界。命题 5.6 分开端点空间上的流收敛和径向识别后的轨道测度收敛。
3. [第 41–42 页](final/main.pdf#page=41)。式 (6.1) 三项对遍历次数同次齐性。命题 6.2 中保持流序列不动，在固定 $t$ 评价 $\mathrm L_{g_t}(w_n\eta_{c_n})$。取对角子列后分别保持端点极限、建立投影极限，再用角刚性。归一为概率时遍历次数抵消。
4. [第 44–46 页](final/main.pdf#page=44)。图 21 的商流和测度前推保持原义。正文给识别横截向量的覆盖变换命名为 $\delta$。拼接容差改为 $\varepsilon$，16 处反向改名后整段逐字相同。第 7 节的 $\eta_\pm$ 仍为移频算子。

## 归一化复算

两个方向各贡献 $1/(2\pi)$。在无向直线的横截坐标中得到

$$
\mathrm d\mathcal L_g=\pi^{-1}\sin\theta\,\mathrm d\theta\,\mathrm ds,\qquad 0<\theta<\pi.
$$

角积分为 $2/\pi$。沿指定曲线的完整周期积分得到长度配对，改用第一条线的横截测度乘弧长积分得到自交。

$$
i(\eta_c,\mathcal L_g)=\frac{2}{\pi}\mathrm L_g(c),\qquad
i(\mathcal L_g,\mathcal L_g)=\frac{2}{\pi}\mathrm A_g,\qquad
\mathrm L_g(\alpha)=\frac{\pi}{2}i(\alpha,\mathcal L_g).
$$

直接由交数恢复标记长度的双曲度量约定取 $(\pi/2)\mathcal L_g$，参见 [Bonahon 的命题 14](https://doi.org/10.1007/BF01393996)。定稿仅说明换算。已对照 [12 处系数](final/normalization.csv)，另作[角积分与 Fourier 系数复算](final/normalization-tests.json)和[单侧、双侧各八种重数检验](final/multiplicities.csv)。相应论证见[数学复核](MATH.md)。

## 数学待核项

本次修改中没有发现需要改动结论或增补假设的问题。原稿 §7.2 引用的 [Mamani 预印本 v2 引理 6.2](https://arxiv.org/pdf/2309.08091v2#page=13) 未限制时间范围。周期点走任意多整周后距离仍为零，故仅凭接近不能推出回返时间小。这一反例针对辅助引理，不能据此断言其定理 6.1 错误。本文无焦点情形还有已引用的 [Gelfert–Ruggiero 推论 6.4](https://arxiv.org/pdf/1703.07455v2#page=28) 作为独立依据。保留作者引用，详见[问题记录](ISSUES.md)、[出处及核查范围](SOURCES.md)。

## 修改文件

以下路径均相对于正式稿根目录。[完整差异](final/manuscript.diff)与[逐项哈希表](final/changes.csv)可单独核查。

|文件|位置|处理|
|---|---|---|
|[`figures/05-currents/10-currents/10-endpoints.tex`](final/source/figures/05-currents/10-currents/10-endpoints.tex)|34|图 16 的第二对理想端点改为带撇字母|
|[`macros.tex`](final/source/macros.tex)|全稿|加入两种 current 的语义宏，明确轨道测度按实际长度计重|
|[`references.tex`](final/source/references.tex)|46|补 Bonahon 的长度归一化依据，保留原有书目及引用键|
|[`sections/01-introduction/20-outline.tex`](final/source/sections/01-introduction/20-outline.tex)|4–5|引言明确两种流及定义链接|
|[`sections/05-currents/00-opening.tex`](final/source/sections/05-currents/00-opening.tex)|33|从同一条曲线分出计数流与轨道测度|
|[`sections/05-currents/10-currents.tex`](final/source/sections/05-currents/10-currents.tex)|33–35|用 η_c 表示计数流，核对稳定子、幂次与定向双覆盖|
|[`sections/05-currents/20-liouville-current.tex`](final/source/sections/05-currents/20-liouville-current.tex)|35–37|定义 Liouville current 并解释 π/2 换算|
|[`sections/05-currents/30-angular-rigidity.tex`](final/source/sections/05-currents/30-angular-rigidity.tex)|37–39|将端点流自交的极限与轨道测度的上界分开|
|[`sections/06-selection/00-opening.tex`](final/source/sections/06-selection/00-opening.tex)|39|区分计数流逼近与轨道测度投影|
|[`sections/06-selection/10-minimizers.tex`](final/source/sections/06-selection/10-minimizers.tex)|40–41|核对固定类变分和重复遍历|
|[`sections/06-selection/20-selection.tex`](final/source/sections/06-selection/20-selection.tex)|41–43|用固定流序列评价变动的标记长度|
|[`sections/07-consequences/20-quotient.tex`](final/source/sections/07-consequences/20-quotient.tex)|44–46|区分覆盖变换与周期拼接容差|

## 结构、编译与同步

- [25 个单元](units.csv)与[27 份图源记录](assets.csv)均有归档。21 幅编号图及 4 个无编号图式保留。两幅候选图在[本地预览](CANDIDATES.md)，未加入论文。图 16 的标签与定义 5.2 位于同页。
- 原有 131 个语义标签全部保留。新增两个定义，原引理 5.3、命题 5.4 顺延为 5.5、5.6。[26 个公式号](final/equations.csv)均保留，仅式 (5.1)–(5.5) 改记号。原 36 项[正式数学陈述](final/statements.csv)中有 33 项逐字保留，另三项为定义 5.2、混合上界引理及角刚性命题。28 个证明有 25 个逐字保留。
- [原稿](base/main.pdf) 46 页，定稿 47 页。用 TeX Live 2026 的 pdfLaTeX 进行三次独立完整构建。每次再跑一遍，核对辅助文件稳定。定稿无引用、溢出、欠满、缺字警告。核对了 [47 页版面](final/pages.csv)、[133 个标签](final/labels.csv)、[41 个书签](final/headings.csv)、[265 处交叉引用](final/references.csv)、[68 次引用](final/citations.csv)和 [396 处链接](final/links.csv)。[试排记录](final/anchor.csv)列出了定义 5.2 的页码与分段修复。历史中间稿第 43 页曾有疏松提示，定稿已消失。
- [比较表](final/remote-files.csv)核对了独立工作副本、Overleaf 新克隆、交付 ZIP 与本地正式稿。复编后逐页渲染、正文文本、命名目标与链接位置相同。各次 PDF 的生成时间等元数据允许不同。仅在独立 Overleaf 仓库正常提交并推送，未向 GitHub 主仓库暂存、提交或推送。原工作区的历史 PDF 和 ZIP 原样保留。
- [离线校读](final/review.html)提供 44 组排印稿与源文双栏对照。原段拆写时左侧保留相应上下文。记号表可直接定位，验收页可展开 12 份源码差异。断网测试覆盖 340–1440 像素的 5 种宽度，10 个嵌入文件逐项核对。见[校读索引](final/reading-index.csv)与[测试记录](checks/reader/reader-qa.json)。

## 各单元结论

|单元|节次|定稿页|本次状态|
|---|---|---|---|
|[U001](units/U001/review.md)|1. Introduction|1–3|原样核对|
|[U002](units/U002/review.md)|1.1. Related work|3–4|原样核对|
|[U003](units/U003/review.md)|1.2. Outline of the proof|4–5|修订后核对|
|[U004](units/U004/review.md)|2. Preliminaries|5–8|原样核对|
|[U005](units/U005/review.md)|3. Conjugate points and the support of invariant measures|8–9|原样核对|
|[U006](units/U006/review.md)|3.1. Conjugate points and positive dependence|9–10|原样核对|
|[U007](units/U007/review.md)|3.2. Transport of the vertical vector field|10–11|原样核对|
|[U008](units/U008/review.md)|3.3. Fourier decomposition of invariant measures|11–14|原样核对|
|[U009](units/U009/review.md)|3.4. Proof of Proposition 3.1|14–16|原样核对|
|[U010](units/U010/review.md)|4. Generic rigidity of invariant measures|16|原样核对|
|[U011](units/U011/review.md)|4.1. Analytic regularity|16–18|原样核对|
|[U012](units/U012/review.md)|4.2. Hyperbolic periodic orbits and homoclinic intersections|18–21|原样核对|
|[U013](units/U013/review.md)|4.3. Rigidity near a hyperbolic periodic orbit|21–23|原样核对|
|[U014](units/U014/review.md)|4.4. Finding the hyperbolic orbit|23–29|原样核对|
|[U015](units/U015/review.md)|4.5. Homoclinic intersections and analytic approximation|29–33|原样核对|
|[U016](units/U016/review.md)|5. Geodesic currents and angular rigidity|33|修订后核对|
|[U017](units/U017/review.md)|5.1. Marked lengths and currents|33–35|修订后核对|
|[U018](units/U018/review.md)|5.2. Ideal endpoints and the Liouville current|35–37|修订后核对|
|[U019](units/U019/review.md)|5.3. Angular rigidity from short segments|37–39|修订后核对|
|[U020](units/U020/review.md)|6. Selection of closed geodesics|39|修订后核对|
|[U021](units/U021/review.md)|6.1. Minimizers in a fixed class|40–41|修订后核对|
|[U022](units/U022/review.md)|6.2. Selection by conformal variation|41–43|修订后核对|
|[U023](units/U023/review.md)|6.3. Proofs of Theorems 1.1 and 1.2|43–44|原样核对|
|[U024](units/U024/review.md)|7.1. Equidistribution for fixed metrics|44|原样核对|
|[U025](units/U025/review.md)|7.2. Individual approximation without focal points|44–46|修订后核对|
