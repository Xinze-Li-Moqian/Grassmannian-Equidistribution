# 文献到 Lean 的逐项复核

本核查针对候选 Section 4。最终的双轨道入口 `theorem13_alternative` 独立于这里的等分布文献输入，见[联合审计](../verification/final/closures.json)。

## 验收边界

底面序列分支 `Grassmannian.theorem13_via_liStaffa` 的唯一外部数学输入是 X. Li 与 B. Staffa 的**曲面闭测地线**等分布定理。它给出光滑实底函数的测试极限。非退化近似、共轭方向上的正则性与支撑包含均在证明内处理。Liu–Liu 的有限正和是可替换的独立输入。BLP 的一般定理用于核对光滑性结论的数学出处。

`GeodesicSourceTranslation.lean` 可在已有构建产物的 `formalization` 目录用 `lake env lean <脚本路径>` 单独核查。`GeodesicSourceTranslation.log` 记录四个入口的 `#print axioms` 输出。每项均仅出现 `propext`、`Classical.choice`、`Quot.sound`。采用命名空间 `Grassmannian.Surfaces.Alternative.SourceAudit`。

| 声明 | 已由 Lean 验证的结论 | 验证的起点 |
|---|---|---|
| `li_staffa_at_metric` | 每个既定度量上，按弧长参数写出的前缀极限存在性等价于项目的标记轨道极限存在性 | `g.IsClosedGeodesic` 表示带正周期的单位速闭测地线 |
| `target_of_closed_geodesics` | 从上述曲线陈述在度量空间上的残余性到原始 `Target13 B M` | Li–Staffa 的曲面定理，以显式假设传入 |
| `liu_liu_at_metric` | 有限正和、单张回归图中的非退化性及未归一化弧长极限推出 `SmoothPositiveOrbitSums g` | 已经把余切丛上的 Reeb 数据写回底面和回归盘 |
| `target_of_positive_arclength` | 从此曲线数据的残余性到相同 `Target13 B M` | Liu–Liu 经过下述几何翻译后的陈述，以显式假设传入 |

两项条件主定理的证明项均未借用项目 `externalLiStaffa` 的证明体。原登记项仍有 `sorry`，直接实例化它的 `theorem13_via_liStaffa` 因而依赖 `sorryAx`。这些验收证明了条件蕴含与接口翻译，尚未在 Lean 内证明等分布定理本身。

## 1. Li–Staffa 的唯一输入

### 1.1 维数及对象

正式刊载见 [Trans. Amer. Math. Soc. 376 (2023), 8825–8855](https://doi.org/10.1090/tran/9028)。原文定位用 [2023 年 7 月 19 日接收版记录](https://arxiv.org/abs/2205.13694) 的 [v3, Theorem 1.1，第 1–2 页](https://arxiv.org/pdf/2205.13694v3#page=1)。未将 arXiv 页码当作期刊页码。

设 \(M\) 是闭二流形。对 \(C^\infty\) 度量空间中的 Baire 泛型 \(g\)，有一列闭测地线 \(\gamma_j:S^1\to M\)，对所有 \(f\in C^\infty(M,\mathbb R)\)，
\[
 \frac{\sum_{j=1}^N\int_{\gamma_j} f\,ds_g}
      {\sum_{j=1}^N \ell_g(\gamma_j)}
       \longrightarrow \frac1{\mathrm A_g}\int_M f\,d\mathrm A_g .
\]
这里 \(N\) 是前缀长度。曲线维数为一，底流形维数为二，单位切丛维数为三。定理不限曲率、可定向性或共轭点。它不给出每条曲线均非退化的结论。

[Theorem 1.2，第 2 页](https://arxiv.org/pdf/2205.13694v3#page=2) 的环境是三流形，给出平稳测地线网。[Theorem 1.5，第 3 页](https://arxiv.org/pdf/2205.13694v3#page=3) 在一维 cycles 的 Weyl 律假设下处理一般维数，也只直接给出线网。指标 \(k=1\) 表示一维对象时，不能据此断定它是单个周期轨道。三个成 \(120^\circ\) 角的单位半边可满足顶点平衡，却无两边共线，不能平滑地穿过该顶点。

曲面强化有额外依据。[Chodosh–Mantoulidis, Theorem 1.2，第 3 页](https://arxiv.org/pdf/2107.11684#page=3) 给出带重数的本原闭测地线表示，见[第 38 页证明](https://arxiv.org/pdf/2107.11684#page=38)。其陈述不设可定向性，另见[第 47 页](https://arxiv.org/pdf/2107.11684#page=47) 对不可定向情形的讨论。本原单位速闭测地线的两支若同向相切，则由初值唯一性得到更短周期。若反向相切，则两支互为反向，取两个时间的中点会使速度等于自身的负数。因此不同分支均横截。[Li–Staffa, Definition 2.19，第 9–10 页](https://arxiv.org/pdf/2205.13694v3#page=9) 要求的 almost embedded 曲线允许这种自交。[§6, Proposition 6.1，第 33–34 页](https://arxiv.org/pdf/2205.13694v3#page=33) 额外记录半边配对 \(r\)，使相对的单位切向量在每个穿越点恰好相反，恢复光滑浸入曲线。

### 1.2 原证明中应谨慎使用的两处

[Remark 1.3，第 2 页](https://arxiv.org/pdf/2205.13694v3#page=2) 对所有开集写出的等式不能按字面使用。曲线像的可数并面积为零，可取覆盖这一并集且面积小于总面积一半的开集。每个前缀给该开集质量 1。本项目用弱极限测试、支撑与开集下界即可。

[第 34 页末](https://arxiv.org/pdf/2205.13694v3#page=34) 缩写了从线网论证到曲线论证的若干步骤。[第 28–29 页 Proposition 5.1 末尾](https://arxiv.org/pdf/2205.13694v3#page=28) 的线网隐函数定理只延续平稳线网。遇到高价顶点时，单从平衡条件无法保证配对 \(r\) 在延续中保持。若要独立重证曲面版本，可在该处对成组的闭曲线分别作非退化扰动和延续。具体可把重合影像归到同一本原曲线，重数放入系数。有限条互异的几何曲线分别选一条无自交且避开其他曲线的短弧，使用互不相交的支撑，沿自身一阶消失的法向平方共形扰动使所选返回非退化。局部回归的隐函数定理对每条曲线分别适用，弧长积分连续，原来的有限组严格不等式在光滑逼近下保留。这里还须在 \(C^q\) 度量下完成相应有限正则性论证，并为给定 \(C^\infty\) 邻域取充分大的 \(q\)。本项目 `perturb_period` 是光滑度量的单轨版。此处列出原证明的可补步骤，未将整项文献证明计作形式化成果。

### 1.3 曲线到带标记周期

* 在 \(S^1\) 上的非恒定测地线等速。改用弧长参数并周期延拓到 \(\mathbb R\)，得到 \(c(t)\)、\(T=\ell_g(\gamma)>0\)，其单位切提升在 \(T\) 后闭合。若采用允许常曲线的定义，删去零长度项不影响任何正分母的前缀极限。若只剩有限条正长度曲线，极限将支在面积零集上，矛盾。重复走行时用实际长度 \(T\)。
* `Paper/Preliminaries/ClosedGeodesics.lean` 中 `g.exists_trajectory_of_closed` 给出相同正周期和逐时底曲线，`g.trajectory_isClosedGeodesic` 给出逆向构造。`MarkedOrbit g` 为 `g.flow.PeriodicTrajectory`，允许非最小周期。单位速度保证有时刻离开原点。`li_staffa_at_metric` 用这两个结论逐项重写弧长测试和分母。Lean 的 `Finset.range (n+1)` 恰含索引 \(0,\ldots,n\)，对应原文 \(1,\ldots,n+1\)。
* `areaProbability g` 在积分中是 \(d\mathrm A_g/\mathrm A_g\)。`extendTests` 用概率测度及一致逼近，误差最多为 \(2\|f-f_\epsilon\|_\infty\)。仅需同一列对所有光滑实底函数成立。选方向、改起点和反向均不改变这些测试。
* `Fact (Module.finrank ℝ B = 2)` 与实二维内积空间的标准线性坐标等价。无边界的图、光滑流形、紧、Hausdorff、第二可数、Borel 空间符合经典闭曲面条件。项目按各图紧集上的有限阶度量系数邻域生成光滑拓扑，紧底面上这是常用的 \(C^\infty\) 拓扑。残余性在整个度量空间陈述，随后限制到 \(\mathcal C\)。
* `Target13` 假设 `ConnectedSpace M`。历史登记 `externalLiStaffa` 只要求非空。如将文献流形约定读成连通，紧流形有有限个开闭分支，有限乘积度量空间向各因子的投影连续、开且满，残余集逆像残余。各分支选越来越精确的有限前缀并做整数次重复，使各分支总长度比例趋于总面积比例。依次拼接这些块，在过渡到下一块前充分重复前块，使下一块长度与既有总长之比趋零。任意不完整块的误差遂消失。此扩展对当前目标无需使用。

结论是就 `Target13` 所需的连通闭曲面而言，`externalLiStaffa` 没有把线网、单位切丛等分布或额外非退化性并入文献断言。

## 2. Liu–Liu 的对照输入

取 [arXiv:2206.15152v3，2025 年 7 月 6 日](https://arxiv.org/abs/2206.15152)，未据此声称存在独立的已发表版本。[Theorem 1.2，第 3 页](https://arxiv.org/pdf/2206.15152v3#page=3) 直接在黎曼度量空间给出有限非退化正和。定理之后明确涵盖所有闭曲面。任意 Finsler 度量空间的残余性不能自动限制到黎曼度量子空间，故须引用专门的黎曼版本。

### 2.1 从接触几何回到回归盘

[第 5 页 §2.1](https://arxiv.org/pdf/2206.15152v3#page=5)、[第 7 页式 (2.6)](https://arxiv.org/pdf/2206.15152v3#page=7)、[第 9–10 页 Proposition 2.5(3)–(8) 及式 (2.13) 附近](https://arxiv.org/pdf/2206.15152v3#page=9) 给出所需对象。原文的 1-current 在这里指有限条带参数闭测地线按正实系数求和。取其中一条对应的 Reeb 轨道 \(\gamma\)，标记其周期为 \(T>0\)，接触形式为 \(\lambda\)。非退化性逐项要求 \(P_\gamma=D\varphi_T|_{\ker\lambda}\) 无乘子 \(1\)。没有必要把它强化到每条曲线的每个多重走行。

由 \(v\mapsto v^\flat\) 共轭单位切丛测地流和单位余切丛 Reeb 流，参数与长度相同。令 \(z\) 为回归点，\(X\) 为流向。接触平面 \(\ker\lambda_z\) 与回归盘 \(T_z\Sigma\) 均补于 \(\mathbb RX_z\)，投影到 \(T_zS^gM/\mathbb RX_z\) 是同构。局部回归导数中 \(X_z\,d\tau_z\) 在商空间消失。接触平面受流保持，故 \(P_\gamma\) 与 \(D_z\Phi\) 共轭。只须在一张正则盘中核对 \(\det(D_z\Phi-I)\ne0\)。`nondegenerateReturn_iff_det` 所在模块把这一条件转换为 `g.NondegenerateReturn`。由已给定的弧长曲线确定初速度这一点在脚本内由 `g.flow_is_velocity` 验证。接触分布及 Legendre 变换的共轭是这里从原文到脚本的纸面翻译。

\(S^*_gM\) 即便在不可定向底面上也由 \(\lambda\wedge d\lambda\) 定向。在正交余标架中 \(\lambda=\cos\theta\,e^1+\sin\theta\,e^2\)。反向换架同时改变底面与纤维取向，接触体积的正密度始终为 \(d\mathrm A_g\,|d\theta|\)。由 \(\lambda(X)=1\) 和纤维积分得
\[
 \int_\gamma (f\circ\pi)\lambda=\int_0^T f(c(t))\,dt,\qquad
 \int_{S_g^*M}(f\circ\pi)\lambda\wedge d\lambda=2\pi\int_M f\,d\mathrm A_g .
\]
测试常数 1 给出正的总质量极限 \(2\pi\mathrm A_g\)，允许删去有限个初始空和。`MixtureTests` 用此质量归一化，`MixtureDensity` 给每个归一化轨道测度的相对权重为 \(w_iT_i/\sum_jw_jT_j\)。不需要先把系数调整为整数，也不需令同一闭轨重复走行后仍非退化。

### 2.2 对原文内部论证的保留意见

下列意见区分定理的通常数学含义与预印本证明中的技术细节。它们未给出等分布定理本身的反例，底面序列分支也不使用这些步骤。

1. [式 (2.2)，第 6 页](https://arxiv.org/html/2206.15152v3#S2.E2) 的无穷和缺少可和权重。取平坦 \(2\pi\) 周期环面、乘积单位切丛和光滑正比值 \(1+\epsilon\sin(2x)\)。它来自共形变形，任意阶导数半范数的差对 \(k\ge1\) 为 \(\epsilon 2^k\)，式中一般项趋于 1。通常的 \(C^\infty\) 拓扑可用各项乘 \(2^{-k}\) 生成。在黎曼子空间，固定单位向量上的正函数取平方，再由极化恢复张量，与图上的各阶拓扑一致。
2. [第 15 页 Lemma 3.2 末](https://arxiv.org/pdf/2206.15152v3#page=15) 的小弧应按互异的几何曲线选择，反向和重复走行需先合并。另有一个对偶化问题。若 \((\widehat F^*)^2=p^\top(G^{-1}+sA)p\)，对应的底面度量是 \((G^{-1}+sA)^{-1}\)。按原度量的 Legendre 映射 \(p=Gv\) 直接代入 \(\widehat F^*\) 会得到 \(G+sGAG\)，一阶符号已经相反。这里应对扰动后的对偶度量重新取对偶。小扰动仍为正定，沿原轨道的函数值及一阶导数保持。
3. [第 15–16 页 Theorem 3.1 和 Lemma 3.3](https://arxiv.org/pdf/2206.15152v3#page=16) 的参数族在 \(\tau=0\) 固定。对常值圆球度量族，在 \(\tau=0\) 取本原大圆回归。此时族变分在该点为零，参数方向导数也为零，固定时间返回的微分为恒等，周期变分仅产生流向，故全域上的对角横截性按字面不成立。几乎处处结论只需对开立方体内部做参数横截性。应先以径向映射统一各度量的相空间，并取充分大的有限阶正则性以容许流、导数和 Sard 定理的阶数损失。
4. [第 20 页 Lemma 3.5 与第 21 页 Theorem 3.1 的证明](https://arxiv.org/pdf/2206.15152v3#page=20) 中 \(\mathrm{CG}_p\) 在式 (3.20) 前定义为最小周期的轨道。仅要求短本原周期无乘子 1，不能推出所有迭代无乘子 1。例如本原矩阵 \(-I\) 在第二次返回即退化。长度截断应放在**所有**标记周期 \(0<T\le L\) 上。该条件开，因为在紧相空间上非消失流有局部一致的正周期下界。若有反例序列，取极限得到仍退化的同范围回归，矛盾。
5. 同页从有限 \(C^r\) 残余集取交不能自动断言其对 \(C^\infty\) 仍残余。可对每个 \(L\) 取满足上述全周期截断的参数测度大于 \(1-1/L\) 的族。由开性和 Fatou 引理得此族开。给定一个光滑邻域，先选足够大的有限 \(r\) 控制指定的有限阶导数。若已验证经内部参数修正的 Lemma 3.5，便可取该 \(C^r\) 邻域中几乎处处 bumpy 的族，再用光滑族逼近，并在参数零点减去逼近的初值误差。正定性和前述严格下界保留。这样逐 \(L\) 得到开稠密。相交后随 \(L\) 增大的坏参数集测度均至多 \(1/L\)，因此并集为零。
6. [第 24 页式 (4.6)](https://arxiv.org/pdf/2206.15152v3#page=24) 中若要求整族落在任意非空开集 \(\mathcal U\) 内，初始度量须取 \(g\in\mathcal U\)。测试函数的稠密列可令首项为常数 1 以先控制质量。

建议把这一预印本作为独立的对照推导。底面序列分支只引 Li–Staffa，可以避开对该预印本技术修订的依赖。

## 3. BLP 与直接正则性证明

[Bohr–Lefeuvre–Paternain，刊本第 18 页 Theorem 4.1](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=18) 在定向闭曲面上允许复值分布，假设 \((X+\pi^*\phi)u=f\) 且 \(f,\phi\) 光滑。三个等价条件是余水平线丛附近的开锥无波前方向、所有模式光滑、零和一次模式光滑。[第 19 页 Corollary 4.2](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19) 在 \(Xu=0\) 下由 \(u_0,u_1\) 光滑得到奇异支撑闭、流不变，其上的测地线没有共轭点。

[第 8–9 页](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=9) 采用 \(\Omega_k=\ker(V-ik)\)。其 Hermitian 配对与项目的双线性配对由 \(\overline{P_k\bar\psi}=P_{-k}\psi\) 对应。复值时不可由 \(u_1=0\) 单独推出 \(u_{-1}=0\)。原定理的归纳从
\[
 \eta_-u_{k+1}+\eta_+u_{k-1}+\phi u_k=f_k
\]
开始。取 \(k=0\) 得 \(\eta_+u_{-1}\) 光滑，由椭圆性得到 \(u_{-1}\) 光滑。项目的正频部分由定义消去所有非正频，反向对称性另给 \(\mu_1=0\)。完成式 \(1+2u\) 也满足低次光滑。两者均满足推论的条件。不可定向底面的应用在定向双盖上进行。

对刊本式 (4.2) 的波前核等式有保留意见，见 `sources.md` 第 5 节。项目 `SmoothRegularity` 直接对正频部分及其完成式估计，采用 \(\xi(V)\ge0\) 的闭半锥条件，并未主张一般投影核只在全对角线上有奇性。`regularity-review.md` 记录这一段的声明闭包。`SupportBridge` 也没有通过旧 `positiveJacobi` 引入待证项。BLP 对本次应用的专门推论已独立获得，一般形式未形式化。

## 4. 延续的实际使用范围

`OpenReturns.lean` 给出选定非退化返回的开放性，可让初始点与周期同时落入给定邻域，允许非本原周期。`OpenReturnsClosure.lean` 和 `OpenReturnsClosure.log` 的六个受检入口仅含三个标准基础公理。导入旧 `MarkedOrbits` 是为了度量插值以及径向流的参数连续性。实际证明未调用双曲延续、稳定流形或同宿定理。

`GenericApproximation.lean` 只需相点逼近。配套的 `MarkedApproximation.lean` 还在同一度量上同时逼近原周期。其方法是把开集命中论证放在 \(S^rM\times\mathbb R_{>0}\) 的可数基上。`perturb_period` 在度量扰动时保留同一速度和周期，`nondegenerateReturn_persists` 保障相点与周期联合开性。按相同的 Baire 论证可得残余度量上每个标记 \((z,T)\) 可由非退化标记逼近。只用相点逼近一般不足以控制轨道平均。

这还给出从 Li–Staffa 到 Liu–Liu 所用有限和的纸面推导。在上述两个残余集的交上，给底面连续函数取可数稠密列，首项取 1。把原序列第 \(j\) 个标记换成同度量下的非退化标记，使周期差和前 \(j\) 个函数的未归一化轨道积分差均小于 \(2^{-j}\)。连续性来自固定有限时间的流及积分上限的连续性。对每个固定测试，累积误差有界，原累积长度因正周期下界而发散，故归一化极限不变。第 \(N\) 个有限正和取前 \(N\) 条新标记，系数统一为 \(2\pi\mathrm A_g/\sum_{j\le N}T_j'\)，得到预期的未归一化极限。这是可选的进一步推论。底面序列分支不依赖它。

