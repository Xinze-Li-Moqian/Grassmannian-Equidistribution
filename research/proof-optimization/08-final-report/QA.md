# 交付与验收

本次工作限制在 research/proof-optimization/ 和临时构建目录。未覆盖正式稿、旧研究或原 Lean 项目，未提交、推送或同步 Overleaf。[原始档案清单](../00-baseline/files.sha256)含 1,210 项，原始工作树包含其他会话的未提交内容。

## 清洁构建

[验收脚本](verify.py)校验冻结归档，从中提取原稿，并把[独立源码包](optimized-source.zip)的 47 个文件解到新的临时目录。分别运行 latexmk 和 pdfLaTeX。六份输出的版面文本与对应阅读本逐份一致。日志和 aux 检查未见未定义或重复的标签、缺失或多余书目键、警告、水平或垂直盒溢出。已按页查看候选与补篇拼版，详稿末页为最后四条参考文献。两稿保留绿色生成标记。

| 文件 | 页数 | 标签 | 文献 |
|---|---:|---:|---:|
| 原稿 | 47 | 138 | 41 |
| 强化详稿 | 34 | 78 | 50 |
| 强化精简稿 | 26 | 65 | 47 |
| 角律 | 3 | 9 | 2 |
| 互异轨道 | 7 | 18 | 4 |
| 周期条带 | 8 | 16 | 5 |

[完整构建数据](checks.json)及[成品 SHA-256](delivery.sha256)。检查比较的是 pdftotext -layout 输出，PDF 元数据时间戳不要求一致。仅需排版时可用[独立构建说明](../07-optimized-manuscript/README.md)。两稿均配有各自的 main.tex、macros.tex、references.tex、sections 和 figures。三个补篇各自调用 proofnote.sty，数学编号参照强化详稿。

## 数学与 Lean

[主稿盲审](../04-independent-audit/blind-review.md)、[补篇及单纤维](../04-independent-audit/supplement-review.md)、[条带](../04-independent-audit/strip-review.md)、[变分](../04-independent-audit/weyl-review.md)、[Fourier](../04-independent-audit/fourier-review.md)、[currents](../04-independent-audit/currents-review.md)、[椭圆反例](../04-independent-audit/elliptic-review.md)、[同宿周期](../04-independent-audit/distinct-review.md)、[交叉审查](../04-independent-audit/cross-check.md)均为研究过程中的独立纸笔核对，未经外部期刊评审。

[Lean 最终审计](../05-formalization/logs/check-summary.json)覆盖 132,401 个声明，其中扩展 870 个。扩展无新增公理、直接未证声明或编译警告。旧目标的传递未证项为 9、9、8、1。对照路线仍可达 Bonahon 与 Li–Staffa。Common.common_frozen 只依赖 Lean 标准三个公理，但其类型保留谱、端点及稠密性等显式输入。[输入说明](../05-formalization/EXTERNAL-INPUTS.md)及[分批耗时](../05-formalization/logs/timing.json)给出可复核边界。
