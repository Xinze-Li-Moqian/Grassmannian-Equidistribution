# 验收记录

最新版本在隔离目录中以锁定的 Lean 4.37.0-rc2 及项目依赖构建。工作区和隔离目录的 697 个源文件与配置逐字一致，见 [SHA-256](sources.json)。[原稿清单](baseline/source.json)保存本轮开始时的工作区状态，未对正式论文执行写入或远端同步。

- [项目全量构建](final/lake.log)及四个单独入口 [主定理](final/alternative.log)、[序列](final/sequence.log)、[分布](final/distribution.log)、[低模](final/low-mode.log)全部成功。旧库的登记和警告依然保留。主入口可在[无 External 的 305 模块源码包](pure/lean-standalone.zip)中独立构建，见[独立构建](pure/lake.log)与[实际公理打印](pure/NoWidth.log)。
- [类型比对](final/CheckAlternative.log)、[目标展开](final/StatementAudit.log)与[旧结论替换测试](final/Downstream.log)检查目标而非名称。原验证器只追踪历史入口，另用 [audit.py](audit.py) 和 [register.py](register.py) 追踪新证明的类型与证明体。
- [逐文件编译](final/independent.json)记录加入最后六个低模模块之前的 122 个新模块、旧入口及原型。后续改动见 [installation.json](installation.json)，相关新增结果见 [低模审查](final/LowModeAudit.log)及[分布审查](final/DistributionAudit.log)。[十三根联合重放](final/Replay.log)为较早阶段的记录。`earlier/`、`sequence-stage/`、`staged/`、`isolated/` 均为阶段数据。最后一轮复用了已有测试，未重复逐文件测试和全库冷构建。
- [论文及原稿](tex/results.json)、[内部与跨文件链接](tex/links.json)、[英文附记](supplement/results.json)、[中文报告](report/results.json)、[源码包](packages/results.json)各自记录结果。正式论文以外的改动仅见[试排差异](tex/context.patch)。网络链接只检查语法。
- 在具备依赖的 `formalization/` 内执行 `lake build Grassmannian.Paper.Theorem_1_3.Alternative.Proof` 即构建主入口。全量复现实验脚本为 `sh research/alternative-rigidity/verification/reproduce.sh`，从仓库根目录运行，产物存入新的临时目录。使用 `--check-only` 仅读取记录。完整复现需要已缓存的 Lake 依赖、TeX Live、Pandoc、Poppler 和含 pypdf 的 Python。


主入口与稠密集推论的[最新独立重放](pure/PureReplay.log)合计 81,786 个常量，两个根均获内核接受。[汇总](acceptance.json)包含 111 个闭包的审计规模与四个旧入口的回归结果。
