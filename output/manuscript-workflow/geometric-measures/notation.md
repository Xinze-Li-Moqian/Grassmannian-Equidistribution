# 几何测度记号对照

下标 $g$ 表示度量，$\gamma$ 表示按参数遍历的曲线。下表中横线将非零有限正测度归一化为概率。复共轭与闭包仍按各自的语境解释。

|对象|修改前|修改后|TeX 源码|总质量或数值|
|---|---|---|---|---|
|曲线长度|$\mathrm L_g(\gamma)$|$\mathrm L_g(\gamma)$|`\Len{g}(\gamma)`|长度|
|弧长元|$\mathrm d s_g$|$\mathrm d\mathrm L_g$|`\LengthElement{g}`|$\mathrm L_g(\gamma)$|
|归一化弧长元|$\mathrm d s_g/\mathrm L_g(\gamma)$|$\mathrm d\bar{\mathrm L}_g$|`\LengthProbElement{g}`|$1$|
|总面积|$\mathrm A_g$|$\mathrm A_g$|`\Ar{g}`|面积|
|面积元|$\mathrm d\mathrm A_g$|$\mathrm d\mathrm A_g$|`\areaform{g}`|$\mathrm A_g$|
|概率面积|$\alpha_g$|$\mathrm d\bar{\mathrm A}_g$|`\AreaProbElement{g}`|$1$|
|对称轨道测度|$\nu_\gamma$|$\nu_\gamma$|`\orbmeas{\gamma}`|$\mathrm L_g(\gamma)$|
|对称轨道概率|$s_\gamma$|$\bar\nu_\gamma$|`\symorb{\gamma}`|$1$|
|有向轨道概率|$\mu_\gamma^+$|$\bar\nu_\gamma^+$|`\posorb{\gamma}`|$1$|
|Liouville 测度|$\mu_g$|$\mu_g$|`\Liouville{g}`|$2\pi\mathrm A_g$|
|Liouville 概率|$\bar\mu_g$|$\bar\mu_g$|`\LiouvilleProb{g}`|$1$|

有向概率的 $+$ 保留给定方向。全文没有另一种 $\bar\nu_\gamma^+$，一般测度 $\nu$ 与最大熵测度 $\mu_{\mathrm{MME}}$ 均沿用原记号。弧长元和面积元的宏已含 `\dd`，轨道及 Liouville 测度宏在积分中另加 `\dd`。

§2.2 为展示共形变分保留两项完整分式。§2.3 在曲线已明确时使用 $\int_\gamma f\,\mathrm d\bar{\mathrm L}_g$，投影等式写作 $\pi_\#\sigma=\mathrm d\bar{\mathrm A}_g$。§5 仍用 $\mathrm L_g(c)$ 表示标记长度，以 $\eta_c^+$、$\eta_c$ 区分有序与无序端点对上的计数流，$\mathcal L_g$ 表示 Liouville current。
