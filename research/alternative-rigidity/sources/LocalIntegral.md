# 独立动力学推论：共轭开片上的光滑首积分

## 命题

闭连通曲面 \(M\) 上存在一个 \(C^\infty\) 度量的剩余集 \(\mathcal R\)，满足下述同时性。任取 \(g\in\mathcal R\)、任取开集 \(U\subseteq\mathcal K_g\) 以及 \(f\in C^\infty(U,\mathbb C)\)。假设
\[
 z,\ \varphi_t^g z\in U \quad\Longrightarrow\quad
 f(\varphi_t^g z)=f(z)\qquad(t\in\mathbb R).
\]
则 \(f\) 在 \(U\) 上局部常值，因而在其中的每个连通子集上常值。

这里不要求 \(U\) 在流下不变。若 \(U\) 不变，条件等价于 \(X_gf=0\)。若 \(U\) 不流不变，在流盒中任取与时间坐标无关且非常值的函数便能满足片内 \(X_gf=0\)，却可能在一次离开再返回之后取不同值。因此端点条件不可省。

## 证明

取同时满足周期向量逼近性质和双轨闭图性质的度量 \(g\)。两性质各自在全体光滑度量的剩余集上成立，只用一次可数交，与之后选择的开集或函数无关。记
\[
 D_g=\{z\in S^gM: \ \exists T>0,\ \varphi_T^g z=z,\ 
        1\notin\operatorname{spec} D_z\Phi_T\}.
\]
这里使用任一光滑横截面上的相应返回芽。逼近性质说所有周期向量均在 \(\overline{D_g}\) 中。双轨闭图性质在 [共同角速度的环面族](BandProof.md) 所述扰动论证中排除所有带共轭中心层的此类环面族。

**第一步。每个非空开集 \(V\subset U\) 含有一点，\(f\) 在其邻域常值。**

若 \(V\subset\overline{D_g}\)，则 \(D_g\) 在 \(V\) 中稠密。沿流移动标记不改变非退化性。任取 \(p\in V\) 的小流盒，将 \(D_g\) 投影到横截盘，便得稠密的非退化周期点。在这些点的返回映射芽上，片内的端点条件给出 \(F\circ\Phi_T=F\)，其中 \(F\) 是 \(f\) 的截面限制。由 \(dF(D\Phi_T-\mathrm{id})=0\) 得 \(dF=0\)。连续性使其在横截盘内消失，而流向上的常值性直接来自端点条件。

若 \(V\not\subset\overline{D_g}\)，取 \(V\setminus\overline{D_g}\) 的任一非空开片 \(W\)。其中没有周期向量。假如 \(f\) 在 \(W\) 内某一点不能在邻域内取常值，其实部或虚部的某个横向微分在某个非空小开片上非零。由 Liouville 概率的满支撑与复现性，可在此开片内找到正向复现点。移回横截盘后，函数仍然在相应返回的两端取相同值。这就给出 \(Seed\ g\)。已验证的接触条带构造把它变成共同角速度的环面族，与双轨闭图性质矛盾。

**第二步。处理 \(\partial\overline{D_g}\) 上的点。**

第一步只是推出局部常值点在 \(U\) 中稠密。连续函数在稠密开集上局部常值，未必在整个开集上局部常值，本步用到连续微分。

任取 \(p\in U\) 的小流盒，使盒内相关轨道端点均在 \(U\)。写横截盘为 \(\sigma(x)\)，投影和时间坐标为 \(P(z),\tau(z)\)。若 \(f\) 在某个邻近 \(z\) 的开邻域中常值，则由
\[
 \varphi_{\tau(z)}\sigma(P(z))=z
\]
及固定时间 \(\tau(z)\) 的连续性，\(f\circ\sigma\) 在 \(P(z)\) 近旁也常值。这里用端点条件将等式从流后的邻域拉回横截盘。由第一步，取 \(z\to\sigma(x)\)，便有 \(P(z)\to x\)。所以 \(d(f\circ\sigma)\) 在稠密集上为零，继而由连续性在整个小盘上为零。由均值定理及流向常值性，\(f\) 在 \(p\) 的邻域常值。最后在连通子集上利用相对开闭性即可。证毕。

## Lean 的确切范围

入口为单独的文件 LocalIntegral.lean，命名空间为 Grassmannian.NoWidth。其最终命题是 genericLocalIntegralRigidity B M，类型见 LocalIntegralAudit.log。文件中的函数定义在整个单位切丛上，只约束 \(U\) 内的取值、光滑性与端点关系，故 \(U\) 外可任意赋值。AmbientSmoothOn 对 \(U\) 的每点要求一个环境切丛上的光滑局部延拓，限制回单位切丛时与 \(f\) 在该点附近一致。对于按通常嵌入子流形意义理解的光滑函数，可通过非零向量的径向归一化得到延拓。后一句是数学约定的说明，Lean 入口的直接假设是此局部延拓条件。

更一般的固定度量定理 locally_constant_of_pair_stability 只使用 SmoothOnDisks。此条件要求函数沿任意环境切丛中相应阶数的二维参数片有同阶正则性。由 AmbientSmoothOn.disks 推得。对于论文的定向角坐标定义，可直接应用已有的 Grassmannian.Surface.SmoothAtDirection.comp_param。

| 步骤 | Lean 声明 |
|---|---|
| 环境延拓蕴含截面正则性 | AmbientSmoothOn.disks |
| 任意开片有常值芽 | dense_germs_of_pair_stability |
| 含边界的连续微分论证 | constant_if_dense_germs |
| 固定度量的局部常值性 | locally_constant_of_pair_stability |
| 统一泛型度量集 | genericLocalIntegralRigidity |
| 任意连通子集上的常值性 | constant_on_connected_patch |

以上六条均已编译并实际运行公理检查，仅出现 propext、Classical.choice、Quot.sound。Audit 在当时的隔离版本还显示静态导入中没有 Grassmannian.External 模块，且工程内的声明依赖闭包不经过 theorem13 或 theorem13_alternative。旧 StableManifold 目录中的命中对象是局部截面、逆函数、参数族与线性化连续性，未使用稳定流形存在定理。旧 Fourier 目录只用到圆周角参数化与标架括号，未用 Fourier 展开或分布正则性。声明依赖的完整清单应以最终集成时对该版本的复检为准。

## 与主定理的关系

这个推论是单独的动力学结果。它不假设 \(g\) 已经具有测度唯一性，不使用存在性意义上的等分布序列。它给出的局部常值性比证明测度唯一性所需的一个非空常值芽更强。它单独不能推出所有光滑首积分在整个 \(S^gM\) 上常值，不能保证 \(\mathcal K_g\) 连通，也没有证明周期向量在 \(\mathcal K_g\) 稠密。

若要把它用于论文的测度问题，仍要证明单侧 Fourier 部分在共轭区域上光滑，继而由一个常值芽全局延拓。不可定向情形仍需在双覆盖上构造具有端点不变性的局部分支。原有 Theorem 1.3 的独立 Lean 入口无需增加本推论作为前提。
