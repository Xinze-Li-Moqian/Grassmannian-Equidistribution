# 从连续的临界值选择到单测试稠密性

这里给出与论文主线独立的另一种数学论证。目标是单个测试函数、单个容差的稠密性。以下推导将几何输入降到连续谱值、闭测地线实现和两个端点的 Weyl 渐近。不要求给出关于度量的可微临界点选择，也不要求每条实现轨道非退化。

## 1. 单侧临界值引理

取 \(a<b\)，\(w\in C([a,b],\mathbb R)\)。设 \(A_j:U_j\to\mathbb R\) 是可数族光滑函数，\(U_j\subset\mathbb R\times\mathbb R^{d_j}\) 开，\(d_j<\infty\) 不要求一致有界。设每个 \(a<t<b\) 均可找到 \(j,x\) 使
\[
 (t,x)\in U_j,\qquad A_j(t,x)=w(t),\qquad
 D_xA_j(t,x)=0,\qquad \partial_t A_j(t,x)\le c .
\]
则 \(w(b)-w(a)\le c(b-a)\)。

先证明一个零测结论。在开集 \(U\subset\mathbb R\times\mathbb R^d\) 上取光滑 \(A\)，任取子集 \(S\subset U\)，满足
\[
 D_xA=0,\quad \partial_t A<0\quad\text{在 }S\text{ 上},\qquad
 (s,x),(t,z)\in S,\ s\le t\Longrightarrow A(s,x)\le A(t,z).
\]
则 \(A(S)\) 的 Lebesgue 外测度为零。

对 \(d\) 归纳。令 \(k=d+1\)，把 \(S\) 分成平坦部分和各阶非平坦部分。平坦部分在点上所有 \(1,\ldots,k\) 阶纯 \(x\) 导数均消失。用可数个紧包含于 \(U\) 的开长方体覆盖这部分，使每个长方体上 \(\partial_t A<0\)，且 \(D_x^{k+1}A\) 有界。若同一长方体内两个平坦点 \(p=(s,x),q=(t,z)\) 满足 \(s\le t\)，则
\[
 0\le A(q)-A(p)\le A(s,z)-A(s,x)
 \le C\lVert z-x\rVert^{k+1}\le C\lVert q-p\rVert^{k+1}.
\]
第二步用了固定空间坐标 \(z\) 时的严格递减性，第三步是在 \(x\) 处的 Taylor 余项估计。用 \(O(h^{-d-1})\) 个边长 \(h\) 的小立方体覆盖这个有界长方体，平坦点像的外测度至多 \(O(h^{k+1-d-1})=O(h)\)。故平坦部分的像零测。这也包含 \(d=0\) 的起始情形。

其余部分按首个非零纯空间导数的阶 \(m=2,\ldots,k\) 分层。每一层的每一点附近均可找到一个 \(m-1\) 阶纯空间偏导 \(\phi\)，它在该层上为零，且在该点某个空间方向导数不为零。隐函数定理把局部零集写成 \((t,y)\mapsto (t,X(t,y))\) 的图，\(y\in\mathbb R^{d-1}\)。在该层上，复合函数 \(B(t,y)=A(t,X(t,y))\) 满足 \(D_yB=0\)、\(\partial_tB=\partial_tA<0\)，并保留同一时间次序条件。归纳假设适用于该层的局部原像。每层取可数子覆盖即可。整个证明只用外测度，无须选择映射可测。

回到引理。若端点斜率大于 \(c\)，取 \(c'\) 严格介于两者之间，给 \(w,A_j\) 同时减去 \(c't\)。记所得函数为 \(\widetilde w,\widetilde A_j\)。现在 \(\widetilde w(b)>\widetilde w(a)\)，而选取的临界表示有严格负的时间偏导。每个 \(y\in(\widetilde w(a),\widetilde w(b))\) 都有首次到达时刻
\[
 t(y)=\min\{t\in[a,b]:\widetilde w(t)=y\}\in(a,b).
\]
介值定理给出 \(y_1<y_2\Rightarrow t(y_1)<t(y_2)\)。对每个 \(j\)，只取所有在这些首次到达时刻、给出所到达值且满足上述导数条件的表示点。其像按时间非减，故零测。可数个这样的像不可能覆盖非空开区间，矛盾。

普通 Sard 定理直接作用于 \((t,x)\mapsto(t,A(t,x))\) 只能推出某个平面集合零面积，不能据此排除一段递增曲线。上面的归纳用单调性先消去时间方向的一阶项，再做标量像的体积估计。

## 2. 闭测地线的有限维临界值表示

设 \(M\) 是闭曲面，\(g_t=e^{2tf}g\)，\(f\) 光滑实值。将 \(z\in S^gM\) 径向送到 \(S^{g_t}M\)，以该初值记 \(g_t\) 单位速测地线为 \(\gamma_{t,z}\)。对 \(T>0\)，在起点和终点同处某一局部坐标图 \(\chi\) 的开集上记
\[
 X_0=\chi(\gamma_{t,z}(0)),\qquad X_T=\chi(\gamma_{t,z}(T)),\qquad
 p_0=(d\chi^{-1}_{X_0})^*(\dot\gamma_{t,z}(0)^{\flat_{g_t}}).
\]
定义光滑函数
\[
 H(t,z,T)=T-\langle p_0,X_T-X_0\rangle.
\]
在周期向量和相应周期处 \(H=T\)，并且
\[
 dH=\left(\int_0^T f(\gamma_{t,z}(s))\,ds\right)dt.
\]
为核对此式，取任意参数曲线 \((t(r),z(r),T(r))\)，把对应测地线按 \(u\in[0,1]\) 写成 \(\sigma_r(u)=\gamma_{t(r),z(r)}(uT(r))\)。每条曲线的长度等于 \(T(r)\)。在 \(r=0\) 处微分长度积分，度量变分项为
\(\frac12\int_0^T2t'(0)f(\gamma)\,ds\)。曲线变分项为
\(\int_0^1g_t(\nabla_u\partial_r\sigma,\dot\gamma)\,du\)，分部积分后内部项因测地线方程为零。周期向量条件同时给出两端相同的位置与单位速度，故边界项是 \(\langle p_0,X_T'-X_0'\rangle\)。又因 \(X_T=X_0\)，修正项中 \(p_0'\) 的系数消失。代回即得公式。全过程在单个周期点求微分，附近的测地线无须闭合。自交和多重遍历均无妨，曲面也无须定向。

## 3. 从宽度到稠密性

取光滑度量空间中任意非空开集 \(U\)，选 \(g\in U\) 和 \(\delta>0\) 使 \(g_t\in U\) 对 \(0\le t\le\delta\) 成立。以下使用两个原始结果。

* [Chodosh–Mantoulidis, *The p-widths of a surface*, Theorem 1.2，正式版第 246 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2) 给出每个正整数 \(p\) 的宽度由有限条互异本原闭测地线以正整数重数实现。在闭曲面情形，所用宽度为模二循环的余维一体积谱。
* [Liokumovich–Marques–Neves, *Weyl law for the volume spectrum*, `1.1，正式版第 934 页](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 在 \(n=1\) 时给出 \(\omega_p(g_t)/\sqrt{p\,\mathrm A_{g_t}}\to a(1)>0\)。这里只需 \(t=0,\delta\) 两个端点。

还需沿路宽度连续。这由长度比较直接给出。若 \(h=|t-s|\|f\|_\infty\)，则所有一维循环质量至多改变因子 \(e^h\)，交换 \(s,t\) 得反向估计。各度量在闭流形上一致等价，平坦拓扑、无质量集中条件与扫掠族的上同调条件均保留。对同一扫掠族取上确界再对族取下确界，即得 \(e^{-h}\omega_p(g_s)\le\omega_p(g_t)\le e^h\omega_p(g_s)\)。

令
\[
 W_p(t)=\log\frac{\omega_p(g_t)}{\sqrt{p\,\mathrm A_{g_t}}}.
\]
在任意实现 \(\omega_p(g_t)=\sum_i m_iT_i\) 附近，取上节的 \(H_i(t,z_i,T_i)\)，在分子为正的开集上令
\[
 A(t,(z_i,T_i)_i)=\log\frac{\sum_i m_i H_i(t,z_i,T_i)}{\sqrt{p\,\mathrm A_{g_t}}}.
\]
每个 \(p\) 所需的函数族可数，因为轨道条数、重数列、球丛与底面坐标图都只需可数选择。开集不必覆盖全部参数，只要包含每一闭合配置的某个表示。由上节和 \(dA_{g_t}=e^{2tf}dA_g\)，该表示处 \(A=W_p(t)\)，所有 \(z_i,T_i\) 偏导为零，并且
\[
 \partial_t A=
 \frac{\sum_i m_i T_i\operatorname{avg}_{\gamma_i} f}{\sum_i m_i T_i}
 -\int_M f\,d\overline A_{g_t},
 \qquad
 \operatorname{avg}_{\gamma_i} f=\frac{1}{T_i}\int_0^{T_i}f(\gamma_i(s))\,ds.
\]
若 \(U\) 中没有一条轨道满足 \(\operatorname{avg}_\gamma f+\varepsilon>\int_M f\,d\overline A_{g_t}\)，则上式始终至多为 \(-\varepsilon\)。单侧临界值引理推出每个 \(p\) 均有 \(W_p(\delta)-W_p(0)\le-\varepsilon\delta\)，与两端 Weyl 渐近矛盾。因此每个单测试严格上界条件均稠密。

## 4. 依赖边界

上述证明没有使用 Li–Staffa 的等分布结论，没有要求光滑或连续地选择实现宽度的轨道。所得稠密性距离残余性仍有一步。需对一条严格见证轨道进行保轨扰动使其非退化，再由返回映射的持续性取得稠密内部。随后才能取可数测试、容差交集，并用分离定理构造支持在周期向量闭包中的 admissible 概率。

`ScalarSpectral.lean` 与 `SingleTestDensity.lean` 已验证另一条有条件实变路线，输入是 Lipschitz 谱函数和几乎处处的导数上界。它们本身不证明本页的临界选择引理，也不证明宽度定理。

## 5. 连续临界值路线的 Lean 实现

通用模块 `Grassmannian/Analysis/Calculus/CriticalSelection/` 已完成以下部分，详见 `CriticalAudit.lean` 与 `CriticalAudit.log`。

| 模块 | 入口 | 核查内容 |
|---|---|---|
| Chart | `exists_parameter_graph` | 通过零集局部降维，保持线性时间参数 |
| Flat | `image_null_flat` | 在时间不变的方向使用 Taylor 估计，借助 TauCeti 的高阶振幅判据得到零测性 |
| Null | `image_null_of_descendingAt` | 较低阶的非平坦层降维，允许任意取点集，局部只假定所取点处光滑 |
| Secant | `secant_le_of_critical_selection` | 可数族表示、首次到达时刻及端点斜率上界 |
| Normalize | `corrected_critical`、`normalizedSum_critical`、`normalized_endpoint_limit` | 从含边界项的一阶变分消去端点，再对正和与面积作对数归一化 |
| Test | `exists_above_of_length_models` | 可数多种有限和配置给出某时刻的单测试严格见证 |
| Segments | `exists_above_of_segments` | 只需可数个单段坐标模型，任意有限正整数组合在证明内组装 |

实际 Lean 证明允许任意有限维实赋范空间和线性时间形式 \(\tau\)。在非平坦层，令 \(w\) 是选定的低一阶导数，\(L=Dw(p)\)，取 \(u\in\ker\tau\) 且 \(Lu=1\)。映射 \(H(x)=x+(w(x)-Lx)u\) 在 \(p\) 的微分是恒等，且 \(LH(x)=w(x)\)。所以 \(w=0\) 的点在局部可由 \(\ker L\) 上的图表示。只延拓标量位移 \(L\circ H^{-1}\)，让所得图在所有点都保持 \(\tau\)。为在每次降维后保留足够阶的导数，归纳采用 \((\dim D+1)^2\) 阶光滑的充分条件，不主张该界最优。

组装单段模型时还可把 \(p_0\) 视为独立的对偶变量，在闭合配置处给出其正确取值。修正项对该变量的偏导在闭合点自动为零，无须让选取协向量的过程依赖参数光滑。归一化使用 \(\log\omega_p-\tfrac12\log\mathrm A\)，端点相减时与除去公共尺度 \(\sqrt p\) 后再取差完全相同。此处只需共同的正常数和任意正尺度序列。

这些定理均仅使用三项标准基础公理。它们不假定任何几何对象自动满足谱值条件，尚须单独验证所用曲面上的几何输入。

## 6. 共形面积与极小极大比较

`ConformalAreaRay.lean` 在项目原有的 `SmoothMetric`、`area.mass`、`areaProbability` 上实现
\[
 A(t)=\int_M e^{2tf}\,dA_g,\qquad
 A'(t)=2 A(t)\int_M f\,d\overline A_{g_t}.
\]
使用 TauCeti 的度量缩放体积公式时，维数 \(2\) 使密度的幂次为 \(2/2=1\)。对积分的反复求导通过 mathlib 的实矩母函数积分引理完成。测试函数在闭曲面上有界，因此实指数的可积参数域是整条实轴。这里的光滑性只关于标量变形参数，不要求底面度量实解析。

`CriticalSelection/Minmax.lean` 的 `RayMinmax` 具体表达沿一条共形路径的极小极大定义。先在固定度量下把每个切片的一维质量写为底面上的有限测度 \(\nu\)。把一族扫掠的切片质量测度组成集合 \(S\)，所有允许的族组成 \(\mathscr S\)。则 \(W(t)\) 是
\[
 \left\{r\in\mathbb R:\exists S\in\mathscr S,\
 \forall\nu\in S,\ \int e^{tf}\,d\nu\le r\right\}
\]
的最大下界。该表述与对有界族的上确界取下确界一致，也允许把无界族保留在 \(\mathscr S\) 中。无需求极值族。若 \(|f|\le K\)，对任何 \(s,t\) 先逐切片比较，再通过最大下界传递不等式，得到 \(W(t)\le e^{|t-s|K}W(s)\)，交换参数后由夹逼得连续性。这已在 `RayMinmax.compare`、`RayMinmax.continuous` 验证。

这里没有在 Lean 内建立 Almgren–Pitts 模二循环、平坦拓扑、质量测度及上同调扫掠的全部定义。把实际宽度识别为该最大下界仍需验证同一族沿变形有效。在数学层面，上述一致双 Lipschitz 比较保证同一平坦拓扑，各维质量及平坦范数互相控制，球半径可对应缩放，故无质量集中条件等价，上同调条件也与度量选择无关。对一维整流切片，度量变换使原质量测度乘以 \(e^{tf}\)。这解释了接口的来源及尚未覆盖的形式化边界。

## 7. 连接真实测地线与最终入口

`GeodesicSegments.lean` 的 `exists_segment_models` 使用任意初始非零切向量在当前共形度量中归一化。模型的空间变量为 \((B\times B)\times\mathbb R\)，分别记录切丛坐标和标记时间。选定闭轨后，在相对所选中心度量的一参数变化中计算能量变分，得固定时间的边界项。再对终点时间求微分，额外项是标记长度的微分，恰好给出第 2 节的公式。底面的有限图覆盖给出对所有时间、所有闭轨同时有效的可数模型。允许退化标记周期。

`CriticalTestDensity.lean` 使用这些模型，已将 `hchart` 消去。最终有三个入口。

* `Grassmannian.theorem13_of_continuous_spectrum` 适用于任意正尺度序列和共同正极限常数。输入是沿共形射线的连续性、标记长度正整数有限和实现、除去尺度后趋于常数乘面积平方根。
* `Grassmannian.theorem13_of_ray_minmax` 用 `IsSurfaceMinmax W` 替代射线上的连续性，后者由质量比较证明。
* `Grassmannian.theorem13_of_surface_widths` 固定正整数编号 \(p=n+1\) 与 Weyl 尺度 \(\sqrt{n+1}\)。它的显式参数是同一个函数列 \(W\) 的 `IsSurfaceMinmax W`、`RealizedLengths W` 和 \(\exists c>0,\ \forall g,\ W_n(g)/\sqrt{n+1}\to c\sqrt{\mathrm A_g}\)。结论就是项目中的 `Target13 B M`。

三个入口均不要求另一条外部泛型定理。所用度量扰动、非退化周期逼近、可数测试交集、分离定理和刚性部分由既有替代分支提供。即使检查公理只见三项 Lean 标准公理，也必须区分条件定理的形式验证与实际体积谱满足三项输入的证明。当前对后者只有数学论证和原始文献，没有在 Lean 中构造几何测度论的宽度对象或证明两个原始宽度定理。

`CriticalTestAudit.lean` 在隔离副本中抽取类型与证明项中实用的项目声明，并追踪归纳型构造子和递归器。审查 `CriticalTestAudit.log` 可见，宽度入口在此次编译的项目范围中到达 1,731 项声明、225 个模块。这里计入三个独立验证文件，未把 mathlib 与 TauCeti 的全库传递依赖计作项目声明。项目的 `External`、`Theorem_1_4`、Birkhoff、同宿相交与解析波前集模块均未进入该闭包。三个入口的 `#print axioms` 均只列标准三项公理。

旧的 `StableManifold` 目录和旧 Proposition 的文件名仍有命中。日志的 `REUSED` 行列出实际引用声明，逐项核对后均属嵌入流、横截面、参数逆映射、周期点求导及度量插值和径向识别。特别地，`Existence` 仅用 `section_of_disk`，`Diagonalize` 仅用 `poincare_eq`，`Variation` 只用 `Periodic.derivative` 和 `Periodic.tendsto_derivative`，未用稳定流形存在定理、双曲型判定及横截同宿交点的持续性。不能据此宣称没有任何旧目录的 import。

源码导入图另见 `critical_graph.log`。在本次隔离编译中，旧入口、替代入口、`ScalarCriterion`、宽度入口的项目模块导入闭包分别为 366、267、275、286 个模块，631 个文件中无循环或悬空项目导入。宽度入口的源码仍经 `SupportBridge → Lemma_3_1.JacobiObstruction → Lemma_3_1.Regularity → External.SingularSupport` 间接导入旧模块。实际声明闭包与 `#print axioms` 分别排除了对该外部声明和非标准公理的依赖。模块数只对应本次快照，后续移动或重命名模块应重新计算。
