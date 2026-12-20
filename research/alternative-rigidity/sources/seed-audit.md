# 从刚性失败到复现横截盘

## 定理和假设

入口为 Seed.lean 中的 Grassmannian.NoWidth.seed_of_failure。以实二维内积空间 \(B\) 为模型，\(M\) 为连通紧 Hausdorff 二可数光滑流形，带 Borel 可测结构。对给定的 SmoothMetric B M，入口的完整命题为

    theorem seed_of_failure (g : SmoothMetric B M)
        (hg : ¬ g.noConjugatePoints)
        (ha : Grassmannian.Surfaces.Alternative.PeriodicApproximation g)
        (hf : g.admissible ≠ {g.liouville}) : Nonempty (Seed g)

其中 ha 只说对任意存在某个正周期的向量 \(p\)，有 \(p\in\overline{\mathcal D_g}\)。不要求给定周期或其迭代本身非退化。这里 \(\mathcal D_g\) 是具有至少一个正非退化周期的向量集合。入口不接收轨道等分布、周期稠密、恰当的同宿轨道、分析度量逼近或覆盖上的泛型性，亦不需要指定一个非 Liouville 概率的具体代表。结论是一个存在性命题。

## 结构的实际内容

NoWidth.Basic 中 Seed 的 Lean 全名为 Grassmannian.NoWidth.Seed。取 \(P=\mathbb R^2\)，\(z\in S^gM\)，\(e\) 为以 \(z\) 为中心、横截参数空间为 \(P\) 的 FlowCoordinates。记横截参数化为 \(j=e.\mathrm{slice}\)。由盒坐标公理，\(j(0)=z\)，附近点写成 \(\varphi_{\mathrm{clock}(w)}j(\mathrm{project}(w))\)。结构给出下列信息。

* p 和 e 给出所选 \(z\) 及其流盒。sl 表示 \(j\) 作为取值于 \(TM\) 的映射，在原点附近的每一点都 \(C^\infty\)。Fp、Fc 分别从 \(TM\) 映至 \(P,\mathbb R\)，pj、cl 表示其在 \(z\) 的一个环境邻域内均 \(C^\infty\)。pe、ce 给出它们在单位切丛上分别与 project、clock 的局部一致性。
* recurs 给出 \(t_n\to+\infty\) 且 \(\varphi_{t_n}z\to z\)。conjugate 表示 \(z\in\mathcal K_g\)。free 表示对充分小的每个 \(y\in P\)，任何 \(t\in\mathbb R\) 满足 \(\varphi_tj(y)=j(y)\) 都有 \(t=0\)。
* h 是实值圆盘函数，zero、smooth、reg 分别给出 \(h(0)=0\)、原点附近处处 \(C^\infty\) 及 \(D_0h\ne0\)。invariant 对充分接近 \((0,0)\) 的任何 \(x,y\) 及任何实数 \(t\)，只要 \(\varphi_tj(x)=j(y)\) 就保证 \(h(x)=h(y)\)。轨道中段无需留在流盒内。

关于位置和正则性，Seed 只规定中心属于 \(\mathcal K_g\)、微分在中心非零。后续如需整个小盘具有这些性质，分别用 \(\mathcal K_g\) 开性、\(j\) 连续性和微分连续性缩盘。Seed 不包含长时坐标单射或存在封闭环面等信息。

## 证明的实现

1. Seed.free_patch_of_failure 使用 Alternative.fixedMetric 的逆否命题。若 \(\mathcal K_g\subseteq\overline{\mathcal D_g}\)，则已经刚性，故
   \[
   U=\mathcal K_g\setminus\overline{\mathcal D_g}
   \]
   非空且开。ha 排除 \(U\) 上的任何正周期。对负周期以逆流得到正周期，于是所有非零的实返回时间均被排除。
2. SeedRecurrence.dense_recurs 由项目的 liouvilleMemAdmissible 与 liouville_open_pos 得到时间一映射保持有限、满支撑的 Liouville 概率。Mathlib 的 Conservative.ae_frequently_mem_of_mem_nhds 给出几乎处处复现，由二可数性选严格递增子序列。Recurs.shift 说明沿任意固定流时间平移仍复现。slice_recurs 由局部流盒投影把环境中的复现向量移到给定横截盘，从而在充分小的盘内稠密。这里没有对横截盘直接套用三维 Liouville 概率下的复现定理，横截盘可能是零测集。
3. SeedRecenter.seed_at_regular 在给定的光滑流盒中固定小参数 \(y\)。若 \(j(y)\) 复现且 \(D_yu\ne0\)，把横截坐标平移为 \(j'(a)=j(a+y)\)。投影延拓变为 \(Fp-y\)，时钟延拓不变。实函数变为 \(h(a)=u(a+y)-u(y)\)，因平移微分是恒等，有 \(D_0h=D_yu\)。所有光滑性、无周期与端点条件在邻域上保留。
4. SeedPatch.constant_of_no_seed 假设不存在 Seed。对给定复值函数分别取实部和虚部，在同一个横截盘考察。第 3 步迫使这两个实函数在每个附近复现点的微分都为零。第 2 步的稠密性和 \(C^1\) 性使微分在小圆盘上恒零。constant_if_critical_recurrent 使用凸球上的均值定理得到局部常值，再用端点不变性恢复流盒中的常值胚。此处不需要 \(\mathcal K_g\) 连通。
5. Seed.seed_of_failure 在可定向情形直接用 Alternative.oriented_of_germ。由第 4 步，任何在 \(\mathcal K_g\) 光滑且流不变的复函数都有常值胚，于是刚性成立，与 hf 矛盾。与先选择一具体反例测度的数学写法相比，这里把否定结论放到量词外，保留同样的正 Fourier 部分和传播论证。
6. 不可定向情形使用联通定向双覆盖。TwoSheeted.invariant_branch 将两片的值域作局部分离，或利用两片处处相等，在楼下较小邻域 \(V\subset U\) 选出端点不变的分支。SmoothBranch.smooth_lift_param 用 SelectJetsFlowBox 中的 smooth_ambient_inverse，把楼下盘提升到覆盖的切丛上，得到盘上每个附近点的 \(C^\infty\) 性。localLift 只提供的一阶参数光滑性没有被误当成各阶光滑性。应用第 4 步后，由局部左逆把常值胚带回楼上，用 oriented_of_germ 得到楼上刚性，再由 orientationDoubleCover 下降。所选盘和所有复现时间都在楼下。

上述文件前缀用于指明模块名，各公开引理均位于 Grassmannian.NoWidth 命名空间。

## 编译和验收

独立验证目录的模块关系为

    NoWidth.Basic → SeedRecurrence → SeedRecenter → SeedPatch → Seed
    SelectJetsFlowBox + Alternative.ReturnCover → SmoothBranch → Seed
    Alternative.GenericRigidity → Seed
    TorusRank → TorusDensity → BandDensity
    NoWidth.Basic → BandDensity
    Seed + BandDensity → SeedAudit

SmoothBranch 显式使用 import all 访问已有私有引理，保留旧源码。SeedAudit.lean 以 example 逐字匹配上面的函数类型，并列出 Seed 全部字段及十项 #print axioms。日志 SeedAudit.log 中各项只列 propext、Classical.choice、Quot.sound。该结论属于给定输入下的 A 类蕴涵定理。ha 是入口中明写的前提，没有被暗中当作无条件定理。这里的核验范围包括刚性失败到 Seed 和 Band 到不能有界密度两端，不单独宣称已生成 Band 或已经完成整个 Target13 的核验。

从隔离 formalization 根运行，设置 W 为本目录，Z 为包含 NoWidth/Basic.olean 的目录。先把 W、Z 导出到环境。按顺序运行

    for m in SmoothBranch SeedRecurrence SeedRecenter SeedPatch Seed TorusRank TorusDensity BandDensity
    do
      export m
      lake env sh -c 'LEAN_PATH="$W:$Z:$LEAN_PATH" lean -j2 -R "$W" -o "$W/$m.olean" "$W/$m.lean"' || exit 1
    done
    lake env sh -c 'LEAN_PATH="$W:$Z:$LEAN_PATH" lean -j2 -R "$W" "$W/SeedAudit.lean"'

文件签名、模块顺序、导入与禁用声明扫描见 seed-check.json。可用 python3 seed-check.py 重查编译日志与签名，若移动目录，传入 NoWidth/Basic.lean 的绝对路径作为第一个参数。
