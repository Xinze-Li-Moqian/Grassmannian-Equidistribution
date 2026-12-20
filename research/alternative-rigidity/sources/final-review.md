# 底面序列分支核验 · 对象、边界情形与反例

复查范围为 `Target13`、正 Fourier 部分、弱方程、各类核及连续谱入口。逐字比对隔离副本与工作区的目标、测试、可容许概率、Liouville 概率、条件核、低模和弱不变性以及谱入口等 14 个 Lean 文件，均相同。以下核查考察的是定义的数学含义。[该阶段日志](../verification/sequence-stage/final/Replay.log)中的 94,646 项空内核重放验证了十个指定条件入口的联合依赖，未验证实际宽度满足那些前提，也未重放直接调用文献登记项的短证（最终名为 `theorem13_via_liStaffa`）。后续无此输入的独立证明见[最终重放](../verification/pure/PureReplay.log)。

## 1. 测度和 Fourier 约定

- `IsAdmissible` 的三项是每个实时间的推前等式、反向推前等式和归一化面积边缘。`liouville` 是面积概率与圆周 Haar 概率的混合。`symmetrizedOrbit` 自身质量为 1，`cumulative` 再按实际标记周期加权，故与论文中质量为长度的轨道测度相合。任意重走合法。在紧度量空间上 Borel 概率均为 Radon，连续测试与有界连续测试一致。弱收敛只保证开集下界。可数条曲线像可同时包含在任意小面积的开集内，而前缀概率始终给它质量 1。
- `fiberKernel π μ` 是给定底点时恒等随机变量的条件分布，落在**整个球丛**上。`conditional_admissible` 只对面积几乎处处的底点给出纤维集中、反向不变和支撑条件。在一个零面积底点任意更改条件分布不影响原测度。`angleCharacter` 在异底点延为零，故 `modeDensity_bound` 可逐点成立，不能据此把选定版本的所有奇系数逐点设为零。
- `HasMode o u k v` 表示 \(P_k u=v\) 在光滑测试上成立。`dualMode o k` 是 \(Q_k=P_{-k}\)，`dualMode_verticalDerivative` 给 \(Q_kV=-ikQ_k\)，分布转置再变号，故 \(VP_k u=ikP_k u\)。`strictPart` 的 1 是 \(m_0(\psi)=\int\psi\,d\bar\mu_g\)。复测试须用 \(\mu(\psi)=m_0(\psi)+u(\psi)+\overline{u(\bar\psi)}\)。平坦环面上归一化面积乘水平两向等权测度，取 \(\psi=i e^{-2i\theta}\)，左侧为 \(i\)，误写成 \(m_0(\psi)+2\Re u(\psi)\) 则得 0。再改为单一水平方向，流不变与面积边缘仍在，第一模不消失。平坦例中 \(\mathcal K_g\) 为空。
- `TestNull` 使用角图紧集上的各阶一致收敛，另列全局零阶一致收敛。紧性给有限个内缩图覆盖，光滑变换的各阶导数在较小紧集有界，由链式法则得到标准可数半范数拓扑，故序列判据足够。定义中的泛函虽写在全体函数上，等式只用于光滑测试。`chartDist_lawOn` 推前分布密度，`ChartRepresentative` 再除以光滑正的坐标 Liouville 密度。若遗漏相除，即使常数 1 也通常不会在图中变成常数。

## 2. 弱方程与核

- `WeakFirstIntegral` 为 \(u(X\psi)=0\)。沿流积分测试 \(b=\int_0^T\psi\circ\varphi_t\,dt\)，则 \(Xb=\psi\circ\varphi_T-\psi\)。`WeakFirstIntegral.invariant` 用分布线性得到全时间不变。`RepresentsOn.flowDerivative_zero` 使用 Liouville 不变性、局部积分分部和非空开集正质量，再在整条轨道位于正则开集时得到逐点不变。仅有 \(Xh=0\) 的局部函数，若只知轨道两端在两个不相交流盒中，可在两盒赋不同常数，无法断言端值相等。此处 \(\mathcal K_g\) 流不变，故没有这一缺口。
- [BLP 刊本第 10 页 Definition 2.3](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=10) 是非负模投影。若[第 18 页式 (4.2)](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=18) 指整个球丛的 Schwartz 核，其对角等式遗漏水平协方向。略去光滑正因子，异角处的核为 \(\delta(x-y)/(1-e^{i(\theta-\phi)})\)，角差 \(\pi\) 时系数为 \(1/2\)，底变量仍奇异。遗漏项的垂直分量为 0，因此式 (4.3) 的半空间包含及[第 19 页 Corollary 4.2](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19) 的应用不受影响。Lean 直接估计 \(k-2\pi\langle \xi,V\rangle\)，未使用该等式。原文若按复内积写投影，换到本文双线性约定须反转测试指标。
- `SupportBridge.derivative_on_gap` 只在 \(\mathcal K_g\) 内的支撑空隙证明 \(-V\Im F\ge1/2\)。这是 Herglotz 核给出的充分正下界。反向配对后 \((\csc^2 a+\sec^2 a)/4=\csc^2(2a)\ge1\)。论文第 3 节用更强的分布测试不等式及尖锐常数 1，Lean 这条路径只重证所需支撑包含，不宜称已逐字证明该尖锐估计。

## 3. 连续谱与拓扑边界

- `TauCeti.MetricCInfty` 取各坐标紧集上所有有限阶导数的紧开拓扑，`tendsto_chartCk_iff` 将它写成一致收敛，`smoothMetric_baire` 另给 Baire 性。`Target13` 是相对开集 \(\mathcal C\) 上的残余断言。单测试路线只对可数稠密测试和容差取交，`exists_admissible_of_single_test` 在 \(C(M)^*\) 的弱星拓扑中分离紧凸投影像。没有交换“每个测试存在轨道”与“存在一条同时适合所有测试的轨道”。
- `GeodesicSegments` 在中心度量与固定标记时间求能量变分，再计入末时刻变化，得到 \(dT=T\,\mathrm{avg}_{\gamma}f\,dt+p(dY-dX)\)。修正量 \(T-p(Y-X)\) 在闭合处消去边界项，允许初始数据和协向量独立变化，未要求退化轨道可延续。常数 \(f=1\) 时长度乘 \(e^t\)、面积乘 \(e^{2t}\)，\(\log W-\tfrac12\log A\) 的变化为 0，符号和倍数吻合。
- `secant_le_of_critical_selection` 要求连续选择、每个内点有实现、模型族可数。若允许不可数族，取 \(A_r(t)=2r-t\) 及 \(w(t)=t\)，每点选 \(r=t\) 都有斜率 \(-1\)，但选择递增。若只要求几乎处处实现，Cantor 函数在补集可由可数个常值模型实现，仍可递增。`SegmentModel.assemble` 中图号和正整数重数给出可数族，连续参数属于各模型内部。这里不能把重数擅改为任意随时间变化的实权。
- 对同一 \(W_n(g)=\omega_{n+1}(M,g)\)，[Chodosh–Mantoulidis，Theorem 1.2，第 246 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2) 给出正整数重数闭测地线实现，[Lemma 2.4，第 252 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8) 给出度量 \(C^0\) 连续性，故每条共形射线上连续。[式 (1.1) 和 Corollary 1.5，第 248 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=4) 明确同一谱的极限常数为 \(\sqrt\pi\)，参见 [Liokumovich–Marques–Neves，第 934 页](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2)。曲面定理没有可定向性限制。这些结果可直接实例化 `theorem13_of_continuous_spectrum` 的数学前提，省去对扫掠空间的额外辨认。
- 若采用 `IsSurfaceMinmax`，应固定原文 Definitions 2.1–2.3 的扫掠类。两光滑度量在紧底面上双 Lipschitz 等价，一、二维质量分别按比较常数的一次和二次幂控制，故同一 flat 拓扑和无质量集中条件保持，切片长度测度乘 \(e^{tf}\)。这没有断言 flat 拓扑与更强的 varifold \(\mathbf F\) 拓扑相同。`RayMinmax` 只是极小极大质量公式的抽象接口，Lean 未构造几何测度论中的实际扫掠族。

**结论**　未发现上述条件入口与原始目标失配的反例。连续谱至刚性的蕴含已验收，实际谱的实现、连续性或极小极大公式、Weyl 律仍为显式数学输入。直接使用登记文献项的入口须按其独立公理清单报告。
