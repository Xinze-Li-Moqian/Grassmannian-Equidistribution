# 全文记号迁移报告

2026-12-14 · 作者审阅稿 · [正文 PDF](../../../overleaf/main.pdf) · [完整上传包](../../../overleaf/overleaf-source.zip) · [数学等价性审计](MATHEMATICAL_EQUIVALENCE_AUDIT.md)

## 阅读路径

论文标题、作者及七节正文和五个附录的次序保留。摘要与引言从 Li–Staffa 的底面等分布出发。全文的问题是，对长度加权的反向对称轨道概率 $\mu_N$，何时能从 $\pi_*\mu_N\rightharpoonup\mathrm dA_g/A_g$ 推出 $\mu_N\rightharpoonup\bar\mu_g$？

- 第 1 页定义流、投影、反向、Liouville 测度和有限轨道测度。第 2 页定义两种序列极限，陈述 1.1，并以平坦环面的水平轨道说明底面信息可能丢失方向。图示不描述 Li–Staffa 的具体构造。
- 第 3 页保留 1.2、1.3、1.4 的编号和次序。1.2 处理任意度量的指定初值。1.3 在 $\mathcal C$ 内识别所有可容许聚点。1.4 在 $\mathcal O$ 内选单条轨道。
- 第 4–5 页将变度量的弱收敛固定在同一空间。2.2 直接在相空间结束。§2 区分两种归约，也说明用微分同胚拉回度量时应校正哪一个向量。
- §§3–4 沿用支撑、正频率、解析正则性、局部双曲周期及横截同宿的论证。§§5–6 用底面投影和 geodesic current 共同识别极限。§7 的无焦点情形保留单一定向的独立结论。
- 附录 A–E 继续给出几何、Fourier、微局部、动力系统和 geodesic currents 的背景。附录 C 未改，D 仅调整定理 D.1 分页。参考文献标题、顺序、引文定位及链接均沿用原稿。

## 逐项对照

下表中旧记号仅供核对。$T=\ell_g(\gamma)>0$ 取指定周期，包含重复遍历。

| 原稿 | 本稿 | 使用约定 |
|---|---|---|
| $SM$ 或 $S_gM$ | $S_gM$ | 纤维为完整单位圆，测地流写作 $\varphi_t^g$ |
| $G_1(M)$ 上的 $V_\gamma$ | $S_gM$ 上的 $\nu_\gamma$ | 先作对称提升，两个空间上的测度不能直接相等 |
| $\widetilde V_\gamma$ | $\nu_\gamma$ | 未归一化，每个定向贡献 $T/2$ |
| $\Vert V_\gamma\Vert$ | $\pi_*\nu_\gamma$ | 底面弧长测度，按参数积分，计重数 |
| $\Vert V_\gamma\Vert(M)$ | $\ell_g(\gamma)$ | 也等于 $\nu_\gamma(S_gM)$ |
| $V_\gamma/T$ 的对称提升 | $\nu_\gamma/\ell_g(\gamma)$ | 单条轨道的反向对称概率 |
| $\sum_j V_{\gamma_j}/\sum_j T_j$ 的对称提升 | $\mu_N=\sum_{j=1}^N\nu_{\gamma_j}/\sum_{j=1}^N\ell_g(\gamma_j)$ | 对单轨概率按长度加权 |
| $q_*\bar\mu_g=\Lambda_g$ | $\bar\mu_g$ | 弱极限改在 $S_gM$ 上测试，反向对称保证等价 |
| $\widetilde\Lambda_g$ | $\bar\mu_g=\mu_g/(2\pi A_g)$ | 概率，底面投影为 $\mathrm dA_g/A_g$ |
| Liouville 测度 $\mu_g$ | $\mu_g$ | 质量 $2\pi A_g$，与 §5 的 $\mu_g/(2\pi)$ 区分 |
| $q$ 及任意测度的对称提升 | 正文无需该映射 | 直接对单位向量和反向向量各取一半，逆向核验见审计 |
| $\nu_x$（§5） | $\mu_x$ | 若 $\pi_*\nu=\mathrm dA_g$，取 $\mu=\nu/A_g$ 的条件概率。$\mu_y$ 只换了底点字母 |
| $S_yM$（附录 B） | $\pi^{-1}(y)$ | 角度模 $2\pi$，反向加 $\pi$ |
| 变度量时在无向线空间的极限 | 经 $(\rho_h^{-1})_*$ 搬运的轨道概率 | 参考空间为 $\operatorname{Prob}(S_{g_*}M)$，弱拓扑相容度量为 $d_w$ |
| $\mathrm L_g(c)$ 或 $\mathrm L_g(\alpha)$ | 保留 | current 的长度泛函。对闭曲线类等于标记长度 |
| $\mathcal C_g(\widetilde V_\gamma)$ | $\mathcal C_g(\nu_\gamma)$ | 端点对无序，交数中的两条线有序 |
| 原图的 $\delta_0,\mathrm d\theta/\pi$ | $\tfrac12(\delta_0+\delta_\pi),\mathrm d\theta/(2\pi)$ | 图 1 只标有向弧 $I$，反向一半不计入该弧 |

## 宏与引用

- 删除旧的对称提升宏，新增 <code>\orbmeas{...}</code>。<code>\geoflow{g}{t}</code> 参数次序未变，展开从原来的 $\varphi_g^t$ 调为 $\varphi_t^g$。保留直立微分、面积与长度泛函的字体。<code>\Ar{g}</code> 表示总面积，<code>\dd\Ar{g}</code> 表示面积测度。
- 宏文件共 13 个命令或算子，全部有调用。保留 $X,V,H=[V,X]$，Fourier 分布 $F$、迭代次数 $q$、有限测度 $\nu$、理想端点无序对和 §7 的动力系统商。旧稿已使用 $d_w$，没有恢复其他距离或参考空间别名。
- 移除旧定义标签 <code>def:symmetric-lift</code> 和公式标签 <code>eq:varifold</code>、<code>eq:liouville-varifold</code>。<code>eq:orbital</code> 从 (2.1) 移到 (1.2)，<code>eq:averages</code> 从 (2.2) 移到 (1.3)，后者定义 $\mu_N$。其余保留标签编号不变。主极限 (1.4)、闭合条件 (1.5)、单轨极限 (1.7) 及 (i)–(iii) 保留。
- 新旧稿均有 33 个定理类环境（包括局部引理和 Remark），定义由 4 个变为 3 个。10 个实际开启的证明环境全部保留，8 个源码逐字相同。另两处是引理 2.2 的等价转换和引理 B.1 的纤维记号变更。所有 22 行 WRITE HERE 逐文件、逐行、按序相同，以此次备份为准。

## 交付与复现

[源码入口](../../../overleaf/main.tex) · [图 1 源码](../../../overleaf/figures/equidistribution.tex) · [图 1 矢量预览](../figures/figure-1.pdf) · [PNG 预览](../figures/figure-1.png) · [修订前备份](../backups/before-dynamics-revision.zip)

上传包根目录直接含 main.tex，另有宏、参考文献、7 节、5 个附录和 TikZ 图，共 16 个 TeX 文件。解压至空目录，以 pdfLaTeX 运行以下命令。

- 编译命令为 <code>latexmk -pdf -halt-on-error -interaction=nonstopmode main.tex</code>。
- 独立重建得到 16 页。两次构建的辅助引用数据、版面文本与逐页渲染全部一致。最终日志无未定义引用、重复标签、缺字、溢出版框或其他 LaTeX 警告。17 条书目及 32 处引文命令保留。
- 逐页检查了第 1–3 页的标题、图注与主结果，第 4–6 页的推前和支撑证明，第 7–9 页的局部引理、交数、变分与单轨选择，第 10–15 页的附录公式、跨页和角度密度，以及第 16 页的书目。独立图由同一 TikZ 文件和正文图注生成。矢量 PDF 无嵌入位图，PNG 为 400 dpi。
- 恢复时将备份解压至独立目录即可取回修订前的完整文件集，包含旧源码、主 PDF、图、旧上传包及原有本地文件。备份和报告不进入上传包。作者批准后已单独发布至 Overleaf，版本为 <code>f800e7b</code>。合并线上 PDF 元数据标题中的闭合引理表述后，正文标题不变。重新从上传包独立构建，16 页渲染与审阅稿逐页一致。
