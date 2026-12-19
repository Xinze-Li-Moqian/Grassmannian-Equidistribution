# 绿色材料归档与本地版本恢复

仓库检查时处于 `main`，起点为 `071ab8d71e3327061ef7ff12ad146b66c7c34121`，暂存区为空。正式稿另有 10 个尚未提交的文件。已在同一提交上创建本地分支 `manuscript/restore-preliminaries`，先保存这 10 个文件。未暂存并行的 Lean、研究笔记或旧稿。所有提交均在本地。

## 版本索引

|提交|内容|要查看该阶段之前的状态|
|---|---|---|
|`e65b1b59`|26 页完整基线，包含 20 个 TeX 文件、8 幅图、全部 47 条文献、源码包及 PDF|`071ab8d7` 为原主分支，缺少工作区的记号更新，不能当作本轮有效基线|
|`762a109f`|从编译树撤下两段绿色文字、配色入口和仅由其引用的文献，保留必要背景和新路线简介|`e65b1b59`|
|`405ba6b9`|恢复 §2，顺延原证明章节，提取持续性和谱定理|`762a109f`|
|`8a528bfe`|重写 §3 的临界选择、单项测试、凸分离|`405ba6b9`|
|`524f4d1c`|全文数学环境、插图、语义宏及文内引用|`8a528bfe`|
|本分支的 `Validate and package the restructured manuscript`|独立解压编译后的 PDF、ZIP 及本目录验收材料|`524f4d1c`|

用 `git log --oneline 071ab8d7..manuscript/restore-preliminaries` 查看实际提交号。中间步骤只记录源码，PDF 和 ZIP 仅在基线与最终验收提交中对应当时正文。阅读中间版本请重新编译。

## 单独读取绿色原文

完整检查点为 `e65b1b5942297cf6f51327b44078628c3cf350ec`。两份原文保留 `\aiheading`，原 `macros.tex` 保存其来源标记，配色和输入位置位于原 Introduction 末尾。可在仓库根目录只读查看。

~~~sh
git show e65b1b59:overleaf/sections/01-related.tex
git show e65b1b59:overleaf/sections/01-outline.tex
git show e65b1b59:overleaf/sections/01-introduction.tex
git show e65b1b59:overleaf/macros.tex
git show e65b1b59:overleaf/references.tex
~~~

一次导出完整原稿和 PDF 到新目录，不改动当前工作区。

~~~sh
review_dir=$(mktemp -d)
git archive e65b1b59 overleaf | tar -x -C "$review_dir"
printf '%s\n' "$review_dir/overleaf"
~~~

新稿没有把旧绿色段落转为已审文字。原 `sec:related-work` 仅在归档中，`sec:outline` 现在指向简短的策略介绍。若逐段恢复，需从同一基线提取相关文献并对照新标签，避免同时输入新旧两个 `sec:outline`。

## 安全回看或回退

在版本表中选取目标提交，创建独立工作树。下面示例回到恢复 Preliminaries 后、重写选择引理前的版本。

~~~sh
review_root=$(mktemp -d)
git worktree add --detach "$review_root/paper" 405ba6b9
(cd "$review_root/paper/overleaf" && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex)
~~~

如需以这个版本继续修订，可在该独立工作树创建新分支。若要通过反向提交撤销某一阶段，在独立的干净分支按从新到旧的次序执行 `git revert <提交号>`。后续阶段使用了先前引入的文件和标签，跨阶段单独反做可能产生冲突。若只需要取回研究材料，直接用上面的只读导出即可。不要对并行工作区执行硬重置。
