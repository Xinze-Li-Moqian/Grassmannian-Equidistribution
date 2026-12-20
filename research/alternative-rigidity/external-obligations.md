# 外部数学输入与未完成义务

## 怎样读这个清单

**双轨道证明已经闭合。** 对 [theorem13_alternative](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/Proof.lean) 和独立的 [genericLocalIntegralRigidity](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/NoWidth/LocalIntegral.lean)，待补外部数学命题为零。只承认 Lean 中的 `propext`、`Classical.choice` 和 `Quot.sound`。复用 mathlib、TauCeti 和原项目中带证明的引理，其传递依赖同样受检查。[独立重放](verification/pure/PureReplay.log)与[局部首积分审计](verification/final/LocalIntegralAudit.log)分别给出证据。此项结论限于当前的 `Target13` 及所列推论。

**五页候选正文使用另一条证明。** 它依赖一个仍待独立形式化的标准文献结果 Li–Staffa Theorem 1.1。选用这条路线时，即使把 `theorem13_of_liStaffa` 的条件蕴含重放到空内核，仍须提供等分布前提。整库保留九项原有文献登记，见[旧登记表](../../archive/lean/OBLIGATIONS.md)。下文区分旧库证明义务、可选替代前提和已经独立解决的特例。

## 1. 底面等分布分支所需的一个输入

### Li–Staffa，曲面上的闭测地线

[正式出版记录，Trans. Amer. Math. Soc. 376 (2023), 8825–8855](https://doi.org/10.1090/tran/9028)。原文定位采用 [v3，Theorem 1.1，PDF 第 1–2 页](https://arxiv.org/pdf/2205.13694v3#page=1)。对闭曲面上的泛型光滑度量，有**同一列**闭测地线，对每个光滑实函数满足
\[
 \lim_{N\to\infty}
 \frac{\sum_{j=1}^N\int_{\gamma_j} f\,ds_g}
      {\sum_{j=1}^N\ell_g(\gamma_j)}
 =\int_M f\,\frac{d\mathrm A_g}{\mathrm A_g}.
\]
允许重走，不要求无自交、逐条非退化、逐条等分布、底面可定向或某种曲率符号。这里只取曲面结论。高维平稳网络未必能分解为光滑周期轨道。只用光滑测试，不能援引同文 Remark 1.3 对一切开集的表述。可数条曲线像可由面积任意小的开集覆盖。对所有前缀该开集都具有质量一。

- **Lean 精确接口。** [externalLiStaffa](../../formalization/Grassmannian/External/LiStaffa.lean) 取 `∀ᶠ h in residual …, ∃ a : ℕ → MarkedOrbit h, ∀ f, ContMDiff … ∞ f → Tendsto …`，从 0 到 n，分母为正周期总和。[SequenceProof](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/SequenceProof.lean) 的 `theorem13_of_liStaffa` 逐字列出此前提。[核对日志](verification/final/CheckAlternative.log)用类型检查比对连通底面实例与登记项。[曲线到标记的翻译](verification/GeodesicSourceTranslation.lean)及[运行结果](verification/final/GeodesicSourceTranslation.log)给出参数和积分的一致性。
- **用途。** 按长度对称提升并取弱聚点，给出一项由周期向量闭包承载的可容许概率。原稿 §3 或替代 `supportInclusion` 把每个共轭开片送到该闭包。唯一性的量词随后对任意可容许概率重新开始。
- **完成度。** 平滑测试到连续测试的扩张、支撑和后续步骤已证。直接使用 `externalLiStaffa` 的 `theorem13_via_liStaffa` 属 B，登记处仍有 `by sorry`。不应把旧登记改成新公理。双轨道证明不提供所需序列。
- **更弱输入。** 只需上述见证概率，甚至只需在某个非空共轭开片内有非退化标记稠密。逐测试的近似上界也足够，见第 3 节。
- **形式化前景。** 若目的仅为 1.3，已可绕开。若要取得序列本身，还需从实际几何输入构造周期测度的逼近族。解析路径、可数化、分离及标记替换已有不少代码，曲面极小极大理论仍是独立项目。[接口复核](sources/source-interface-review.md) §1 细列原文 §5 的网络与 §6 的曲线之间的区别。未以对证明细节的保留意见否定文献定理。

## 2. 本次已经独立处理的正则性与动力学

### Bohr–Lefeuvre–Paternain

[正式版 Theorem 4.1，第 18 页](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=18) 和 [Corollary 4.2，第 19 页](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19)，[JLMS 109 (2024), e12894](https://doi.org/10.1112/jlms.12894)。对闭定向黎曼曲面，取复分布 \(u\) 满足 \(Xu=0\)，低模 \(u_0,u_1\) 光滑，则奇异支撑闭、流不变，且其上的完整测地线没有共轭点。Theorem 4.1 可有光滑势和光滑右端，此处二者均为零。原文 \(\Omega_k=\ker(V-ik)\) 与本项目双线性测试约定由 \(\overline{P_k\overline\psi}=P_{-k}\psi\) 对应。

- [externalSingularSupport](../../formalization/Grassmannian/External/SingularSupport.lean) 的一般版本仍为文献登记，旧证明通过它得到支撑包含。两个新证明均不依赖它。
- 实际所需的是正模和 \(u\) 的光滑性，短证的独立支撑论证另需完成式 \(F=1+2u\) 的光滑性。两者均有弱一阶方程，且低模分别为 \((0,0)\) 与 \((1,0)\)。不可定向时在定向双盖上做这一分析。
- [SmoothRegularity](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/SmoothRegularity.lean) 中 `smooth_positive`、`smooth_completion` 及 `invariant_on_conjugate` 均为 A。[闭包审计](verification/final/RegularityClosure.log)包括旧支撑引理作对照。光滑波前集被限制在 \(\xi(X)=0,\ \xi(V)\ge0\)，沿流输运后共轭性排除非零纤维。新纸稿另用角向分部积分给出直接证明，未把该逐行计算另行编码。
- [lowModeSingularSupport](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/LowModeRegularity.lean) 进一步独立证明了连通情形的 Corollary 4.2，等级 A。允许复分布和双侧频谱。截断只留下两个光滑项，无需额外的椭圆递推。与旧登记在连通曲面上的类型比较见[核查记录](verification/final/LowModeAudit.log)。去掉连通性可逐分支推导，属 C。未将含一般势的 Theorem 4.1 计为已形式化。计算见[两个低模](distribution-rigidity.md)。对其式 (4.2) 的核等式应留意固定底点、异角度的水平余向量，详见[文献复核 §5](sources/sources.md)。所需半锥估计有独立证明，未采用该核等式。

### 非退化性

经典充分输入可取 [Anosov，§2 Theorem 1](https://www.mathnet.ru/eng/im1639) 所涉及的 bumpy metrics 结论或下列 Contreras 结论。实际只需要对残余度量
\[
 \operatorname{Per}(g)\subseteq\overline{\mathcal D_g},\qquad
 \mathcal D_g=\{p:\exists T>0,\ \varphi_T^g p=p,\ D_p\Phi_T-I\ \text{可逆}\}.
\]
[genericPeriodicApproximation](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/GenericApproximation.lean) 及更强的 [genericMarkedApproximation](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/MarkedApproximation.lean) 均为 A。后者还同时逼近周期。证明利用保留标记轨道的共形扰动、Wronskian 正交性、隐函数定理和开命中集。\(2T\) 仅用于退化所蕴含的 Jacobi 障碍。提升到双盖的二次返回可退化，主证明用局部分支规避此问题。没有证明所有迭代同时非退化，也不需要这种全称结论。


## 3. 可选输入之间的关系

下列入口均把前提列作参数。作为蕴含式，它们只用标准基础公理。若用它们单独得出 1.3，必须另行提供相应前提。主入口没有调用它们。

### A. 有限正和

[Liu–Liu，v3，Theorem 1.2，第 3 页](https://arxiv.org/pdf/2206.15152v3#page=3)，[Proposition 2.5，第 9–10 页](https://arxiv.org/pdf/2206.15152v3#page=9)。取黎曼度量版本，限制到从底面拉回的测试。单位余切丛的 Reeb 轨道经度量对偶对应单位速测地线，横截返回微分共轭。未归一化的有限正和收敛到
\[
             2\pi\int_M f\,d\mathrm A_g .
\]
常数测试给出总质量 \(2\pi\mathrm A_g\)，故对称概率的系数为 \(w_iT_i/\sum_jw_jT_j\)。使用非退化标记的轨道和时，直接得到由 \(\overline{\mathcal D_g}\) 承载的见证概率。

[MixtureTests，SmoothPositiveOrbitSums](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/MixtureTests.lean) 给出精确量词。[GenericRigidity，target_of_smooth_positive_sums](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/GenericRigidity.lean) 完成其余推理。Reeb 几何到标记的翻译以纸面核对为界。若提供前述 Li–Staffa 前提，亦可用 [MarkedBlocks](verification/MarkedBlocks.lean) 和 [泛型桥接测试](verification/verify-marked-generic.sh) 推出所需正和，免去另引此预印本。详见[带权和核对](sources/MarkedBlocks.md)及[原文技术保留意见](sources/source-interface-review.md) §2。后者包括光滑拓扑级数、参数边界、扰动后重新对偶和全部迭代的截断处理，属于核查意见。

### B. 每次只给一个光滑底面测试

[SingleTestUpper](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/MixtureSeparation.lean) 要求给定光滑实函数 \(f\) 和 \(\varepsilon>0\) 时存在一个标记 \((p,T)\)，其底面时间平均大于 \(m_g(f)-\varepsilon\)。这已排除归一化面积与投影轨道概率闭凸包之间的严格分离。[SingleTest](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/SingleTest.lean) 接受泛型度量上的此前提。[ScalarCriterion](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/ScalarCriterion.lean) 的 `theorem13_of_dense_tests` 只要求每个固定测试与误差的好度量稠密。证明在保持一条闭测地线的同时使其非退化，严格不等式延续到开集，再对稠密测试列和可数误差取交。

这是本次从证明用途抽出的充分条件。无需假设有一条周期轨道同时适合所有测试，也不需假设所有度量都满足该不等式。该条件可由 Li–Staffa 或由以下谱值途径提供。引入测试函数的量词仍不可省略。单一基点的命中性质不推出面积属于闭凸包。

### C. 曲面宽度或连续谱列

[CriticalTestDensity](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/CriticalTestDensity.lean) 的 `theorem13_of_continuous_spectrum` 对同一族 \(W_n(g)\) 要求三项不同性质。保留它们的分项是为了能分别推进证明，未登记一个笼统的谱论公理。

| 条件和数学内容 | 文献与精确定位 | 实际需要、状态与可行性 |
|---|---|---|
| `RealizedLengths W`，每个谱值由有限条闭轨长度、正整数重数实现 | [Chodosh–Mantoulidis, Theorem 1.2，刊本 p.246](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2) | 原文可取几何互异的本原闭测地线。Lean 只取有限正和，用于临界值选择。真实宽度的该实现尚未形式化，须处理曲面极小极大极限的正则性与重数，难度高 |
| `hW`，每个固定指标在 \(e^{2tf}g\) 上连续 | [同文 Definitions 2.1–2.3 及 Lemma 2.4，p.252](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8) | 不需全度量空间的一致 Lipschitz 常数。`theorem13_of_ray_minmax` 已从共同扫掠族的 `IsSurfaceMinmax` 推出所需连续性。实际扫掠类、无质量集中与共形质量换算还有几何接口工作 |
| `hlim`，\(W_n(g)/a_n\to c\sqrt{\mathrm A_g}\)，\(a_n,c>0\) 与度量无关 | [Liokumovich–Marques–Neves，§1.1，p.934](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 与 [Chodosh–Mantoulidis，式 (1.1) 和 Corollary 1.5，p.248](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=4) | `theorem13_of_surface_widths` 取 \(a_n=\sqrt{n+1}\)。原常数为 \(\sqrt\pi\)，这里只需正数。统一渐近只在比较路径两端使用。实际 Weyl 律未形式化，需扫掠与局部化理论 |

文献采用模二系数，不可定向情形参见[同文 p.296](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=52)。[单测试推导](sources/single-test-from-widths.md)给出一条可读的变分证明。[临界值核查](sources/scalar-critical.md)、[宽度翻译](verification/WidthSourceTranslation.lean)及[验收日志](verification/final/WidthSourceTranslation.log)区分抽象临界值引理、闭轨分段模型与真实宽度的存在性。无需假设每个时刻都能沿光滑分支选择全部临界点。


## 4. 旧路线中其余六项输入

以下均保留旧文件和原有 `sorry`。链接指向完整 Lean 量词，表中为语义摘要。旧登记常把原文写成坐标化或全维数版本。定位核对不等于已经证明所有接口翻译。

| 原结论及定位 | Lean 陈述和历史用途 | 实际可弱化的内容与独立形式化前景 |
|---|---|---|
| [Contreras，Theorem C(i)，pp.763–764](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=4)，[Theorem 2.1 及三阶条件，pp.767–770](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=8)。泛型度量的周期 jet 条件及横截性 | [externalGenericJets](../../formalization/Grassmannian/External/GenericJets.lean) 对一般维数及 \(4\le r\le\infty\) 包括单谱、中心非共振、扭转及分支横截。旧证用于分类和寻找双曲轨道。仅在对照分支 `theorem13_via_genericJets` 保留 | 非退化标记逼近已独立证明。全 jet 版本另需辛坐标、jet 扰动和多参数横截性，远超本次需要 |
| [Contreras–Oliveira，Theorem A，v2 p.2](https://arxiv.org/pdf/2205.14848v2#page=2)，[正式版](https://doi.org/10.1007/s10884-024-10349-8)。KS 曲面上双曲闭轨两类弱流形闭包相同，每个去轨分支有同宿轨 | [externalHomoclinics](../../formalization/Grassmannian/External/Homoclinics.lean) 用半轨道一致性及相位差表达分支。旧证需要存在交点，横截性另由 KS 保证 | 旧证仅需选定轨道有一个交点。全论证需截面系统和曲面拓扑。新证不作此构造 |
| [Abbondandolo–Majer，Theorem 3.1，v2 p.10](https://arxiv.org/pdf/math/0506292v2#page=10)，[正式版](https://doi.org/10.4064/sm177-2-2)。适配范数下局部稳定集为切于稳定方向的图像 | [externalStableGraph](../../formalization/Grassmannian/External/StableGraph.lean) 用 Banach 乘积最大范数、对角导数及小闭球上的全正向迭代刻画图。旧证用于局部叶片 | 二维局部图和参数依赖足够。序列空间隐函数法有明确路径。实际导入名含 `StableManifold` 的若干坐标工具不消耗此项 |
| [Whitney，§8 Theorem 1，p.654](https://users.ime.usp.br/~gorodski/teaching/mat5799-2015/whitney.pdf#page=11)。\(C^r\) 流形在 \(2m+1\) 维欧氏空间中有解析像的实现 | [externalWhitneyEmbedding](../../formalization/Grassmannian/External/WhitneyEmbedding.lean) 要求解析模型、原流形到模型的微分同胚及单射微分。旧证选择相容解析结构 | 旧证只需紧光滑曲面。构造解析模型比单有光滑嵌入更强。新证留在光滑范畴 |
| [Whitney，§8 Theorem 2(a),(d)，p.654](https://users.ime.usp.br/~gorodski/teaching/mat5799-2015/whitney.pdf#page=11)。在解析流形间按给定误差控制至有限阶的映射逼近 | [externalWhitneyApproximation](../../formalization/Grassmannian/External/WhitneyApproximation.lean) 包括局部有限图族和零阶项。历史 Lean 获得解析系数逼近 | 紧源、欧氏靶、常数误差已足。可延拓后卷积再限制。当前正式稿另有具体构造，不能按旧登记数推断纸面引用数 |
| [Strohmaier–Witten，Proposition D.2，PDF p.36](https://arxiv.org/pdf/2302.02709#page=36)。无相反解析波前的分布跨超曲面唯一延拓 | [externalUniqueContinuation](../../formalization/Grassmannian/External/UniqueContinuation.lean) 列出局部及连通流形上的全局结论。旧证从开片传播分布常值 | 对这里的单侧频谱，有限平移乘积、旋转测试和流饱和已经足够并完成形式化。一般命题需解析波前的边界支撑定理 |

连同前两节的 Li–Staffa 与 BLP，共计原 1.3 的八项。局部解析正则性本身已在旧库中有大量 A 类证明，见[十二项抽检](verification/final/OldAnalytic.log)。不把它再计一次。

## 5. 与其余主定理的边界

第九项 [externalBonahon](../../formalization/Grassmannian/External/Bonahon.lean) 用 Klein 圆盘的无向直线、群作用和有序相交对写出带权闭曲线流的稠密性及连续交数。参见 Bonahon [Chapter IV，Proposition 4.4，英译 p.5](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=5) 与 [Proposition 4.5，pp.7–8](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=7)。它用于 1.4 及下游，三条 1.3 路线均未使用。若只为 1.4，应先处理闭曲面及文中给定的群作用，具体工作包括离散逼近、无向归一化及连续性。该一般项仍未独立形式化。

[下游代入实验](verification/Downstream.lean)对 1.1、1.2 保留原陈述，直接依赖 Li–Staffa 与 Bonahon 两项，见[日志](verification/final/Downstream.log)。原 1.1、1.2 未改写，实际仍各有九项。实验既未将它们作为前提，也未声称仅靠 1.3 得到了闭轨存在性。

