# Theorem 1.3 的替代证明

**结论**　建议正文采用底面等分布序列的五页短证。另有一条不依赖等分布存在性的双轨道证明，已在 Lean 中证明原始 `Target13 B M`。正式论文及旧证明均保留。未同步 Overleaf，未提交或推送 GitHub。

| 先读什么 | 用途 |
|---|---|
| [中文研究报告](研究报告.pdf) · [Markdown](研究报告.md) | 十页逐步解释两条路线及易错点 |
| [候选 Section 4](section4-alternative.pdf) · [源文件](section4-alternative.tex) · [整稿试排](candidate-full.pdf) | 采用底面序列。短版的跨节链接指向同目录的整稿 PDF |
| [双轨道附记](local-first-integrals.pdf) · [源文件](local-first-integrals.tex) | 附记的 Corollary 5.1 对应原 Theorem 1.3，第 6 节给出低模与投影推论 |
| [完整数学证明](mathematical-proof.md) · [双轨道推导](no-width-rigidity.md) · [低模与投影](distribution-rigidity.md) | 分开阅读短证、独立证明及加强结果 |
| [依赖比较](dependency-comparison.md) · [形式化状态](formalization-status.md) · [外部义务](external-obligations.md) | 各命题的准确类型、等级、输入与定位 |
| [选稿建议](recommendation.md) · [文献与数学核查](sources/README.md) · [验证记录](verification/README.md) | 旧 Proposition 4.4 建议保留为附录候选 |
| [论文源码包](paper-source.zip) · [Lean 源码包](lean-sources.zip) | 论文包内含四份 PDF，形式化包含锁定文件，不含上游构建缓存 |

## 两种证明的验证边界

- **A**　[`Grassmannian.theorem13_alternative`](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/Proof.lean) 在原有曲面与度量类型上给出唯一性和等分布升级，只使用 `propext`、`Classical.choice`、`Quot.sound`。这一证明不产生底面等分布序列。分布版 `theorem13_via_distributions` 复用同一动力学引理。
- **B**　[`theorem13_via_liStaffa`](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/SequenceProof.lean) 是五页正文对应的入口。唯一外部输入为 Li–Staffa 的底面序列定理。显式蕴含 `theorem13_of_liStaffa` 的 A 级验证只覆盖从这一前提到结论的推导。原 `theorem13` 仍有八项输入。
- **C**　文献接口、反例及部分不同于 Lean 的纸面推导单列。BLP 低模推论已经覆盖本文的闭连通定向曲面。一般带势输运方程超出本项工作。
- **D**　在上述边界内没有发现阻断两条路线的未解数学缺口。原项目其余外部定理的形式化状态保持不变。

原论文 Theorem 1.1、Corollary 1.2 均未用于推出 1.3。独立证明的主结论也不宣称一般的 closing lemma。建议先核查见证概率与任意可容许概率的量词，再看双盖上返回的选取以及双轨道变分中的极限顺序。

