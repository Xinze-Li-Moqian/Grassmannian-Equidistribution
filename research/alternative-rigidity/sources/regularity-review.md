# 共轭方向上的光滑性与支撑引理交叉复核

本次检查的对象是光滑波前集证明及其对定向支撑和单侧延拓的影响。检验边界是 Lean 源码、已编译证明项和文献定理的数学接口。本报告不据此断言主定理中其他输入已全部形式化。

## 结论与检查方法

这条证明可以绕开旧的 `externalSingularSupport`。新支撑证明使用光滑正则性，导数符号由旧的局部角坐标与测度论引理给出。正则性本身只使用 Jacobi 方程和共轭点判据，与支撑引理没有循环引用。该段的 17 个受检入口均仅依赖 `propext`、`Classical.choice`、`Quot.sound`。

验收目录的 `RegularityClosure.lean` 用 `#print axioms` 追踪公理，并沿类型、证明项、构造子和递归器遍历项目内的声明。[RegularityClosure.log](../verification/final/RegularityClosure.log) 保存运行结果。在本次编译样本中，`smooth_of_cone`、`smooth_positive`、`smooth_completion` 的项目声明闭包数分别为 567、612、920。三者均不再经过旧模块的 `regular_glue`。`support_of_regular` 的 877 项中涉及旧支撑构造的只有 `jacobi_angular_box`、`jacobi_borel_angle` 和 `jacobi_local_angle_law`。`support_oriented` 共 1104 项，监测的旧模块中仅使用这三条。作为对照，旧 `regular`、`positiveJacobi`、`supportInclusion` 三项均检出 `externalSingularSupport` 和 `sorryAx`。

这里统计的是当前编译版本的项目声明，数量随实现变化。不是模块文件数，也不包括 Mathlib 与 TauCeti 的声明计数。导入包含待证命题的文件会扩大模块依赖图。实际使用的已编译声明须另行追踪，包括私有项。本次检查对旧接口有阳性对照，也检查了上游依赖传入的公理。后续如修改相关文件，请用同一脚本复跑。

## 弱方程与特征方向

`SmoothChart` 将角向图内部紧支撑试验函数延零到单位切丛。固定紧支撑时，用坐标变换的各阶估计验证连续性，再利用试验函数拓扑。实试验函数上的 `chartDist` 用 `complexPairing` 复线性延伸。这一步传送的是密度配对。此时额外乘除坐标 Jacobian 会导致后续弱方程系数错误。

`WeakCharacteristic` 和 `WeakField` 处理的是 `F(Xψ)=0`。令 \(T\) 为图中的密度分布，\(Y\) 为该图内的测地向量场。局部试验函数满足 \(T(d\phi\,Y)=0\)。在点附近取恒为一的光滑截断 \(\chi\)，正交基分量记成 \(a_i=\chi\langle b_i,Y\rangle\)。作用在密度上的算子为
\[
 P(T)=\sum_i a_i\,\partial_{b_i}T+(\partial_{b_i}a_i)\,T .
\]
逐项配对时零阶项恰好抵消导数落到系数产生的项。局部 \(P(T)[\phi]=-T(d\phi\,Y)=0\)。TauCeti 的 `WaveFrontSet/EllipticRegularity.lean` 中的一阶微分算子特征集包含关系便给出 \(\langle \xi,Y\rangle=0\)。该结论适用于复值分布，不使用实部与虚部波前集的错误等式。

## 沿流输运

`WeakInvariance` 对光滑测试函数取有限时间积分的原函数。恒等式
\[
 X\int_0^t\phi\circ\varphi_s\,ds=\phi\circ\varphi_t-\phi
\]
对反向时间同样有效，直接将弱方程转成配对不变性，无需对分布在单点求导。`FlowPushforward` 在两端分别取图 \(c,d\)，令 \(x=c(z)\)、\(y=d(\varphi_t z)\)，使用
\(G=c\circ\varphi_{-t}\circ d^{-1}\)。在其定义域内取靠近 \(y\) 恒为一的紧支撑截断。\(T_c\) 在 \(x\) 处的芽等于 \(G_\#(\chi T_d)\) 在该点的芽，因而推前估计不会受到远处非紧性的影响。轨道中间部分无需留在同一坐标图内。

`WaveFrontSet/Pushforward.lean` 和 `Localization.lean` 给出的包含关系需要检查原像与零协向量例外。\(x\) 在该局部定义域内只有原像 \(y\)。若 \((x,\xi)\) 为波前方向，则 \(dG_y^*\xi\) 在 \(y\) 为波前方向，或它为零。后一步以垂直配对严格为负同时排除这两种可能。这里使用的是逆时间微分的对偶，与 \(X\) 方向的传送一致。

## 正频率与垂直符号

`SmoothVertical` 与 `PositiveWaveFront` 中作用于测试函数的转置投影为
\[
 \mathrm{dualMode}_k \phi(z)=\int_0^{2\pi} e^{ik\theta}
   \phi(R_\theta z)\,\frac{d\theta}{2\pi}.
\]
因此测试端取 \(-k\) 模。令 \(V=L(0,1)\)。坐标傅里叶核用 \(e^{-2\pi i\langle x,\eta\rangle}\)，沿 \(V\) 微分产生 \(-2\pi i\langle V,\eta\rangle\)。分部积分给出因子 \(k-2\pi\langle V,\eta\rangle\)。当 \(\delta|\eta|<-2\pi\langle V,\eta\rangle\) 且 \(k\ge0\) 时，因子控制 \(k+\delta|\eta|\)。在该锥中可给每个 \(N\) 同时获得频率方向的 \((1+|\eta|)^{-N}\) 衰减与模序方向可和的 \((1+k)^{-2}\) 界。取概率测度配对并在模序上求和保持估计。零模由整周积分单独处理。

`smoothCone` 处理严格正频，`smoothCone_completion` 处理其两倍加常数项，两者的结论都是闭半锥 \(\xi(V)\ge0\)。不能仅凭单侧谱将等号删去，例如在基点为原子的测度乘纤维匀测度有水平奇性。该例一般不满足流不变性。这里无须对投影核的全部波前集作精确等式断言。

## Jacobi 方程与函数代表

`ConjugateCovectors` 把 Hilbert 模型中 \(\xi\) 识别为原坐标中的协向量 \(\eta=\langle \xi,L\,\cdot\rangle\)。若 \(\eta\ne0\) 且 \(\eta(X)=0\)，则沿流输运后对 \(V\) 求值得到 Jacobi 解
\[
 j(t)=\eta\bigl(D_{\varphi_t z}\varphi_{-t}\,V_{\varphi_t z}\bigr).
\]
`jacobiCotangentTransport` 给出零点单纯性。处处非负的解若取零，局部极值将使其导数消失。因此它在整条测地线上严格为正，这由 `positiveJacobiSolutions` 与指标判据排除。存在严格负值即同时排除了上述两种波前输运分支。共轭方向由完整的测地线定义，此处没有把共轭点限定为从当前点出发的一对。

`ChartRepresentative.regular_of_empty_fiber` 应用 TauCeti 光滑波前集第一投影等于奇异支撑的定理。在较小邻域内得到 Lebesgue 测度的光滑密度，再用 `smooth_liouville_chart` 给出的正密度 \(\rho_{\rm base}/(2\pi\mathrm A_g)\) 相除。这一步将密度转回相对归一化 Liouville 测度的函数。最终版通过 `representsOn_of_local` 和局部代表的一致性粘合，`invariant_on_conjugate` 再以局部测试和分部积分获得逐点不变性。以上均不需要 \(K_g\) 连通。

## 支撑包含与依赖边界

`SupportBridge` 在 \(K_g\setminus\operatorname{supp}\mu\) 取角向盒，复用三个局部构造和 `derivativeSign`。得完成式 \(F=1+2u\) 的光滑代表 \(f\) 满足 \(-\operatorname{Im}Vf\ge1/2\)。支撑与 \(K_g\) 均流不变，该下界沿整条轨道保持。`jacobi_on_regular_locus` 直接由光滑代表和弱方程得到对应 Jacobi 方程，正解与共轭点矛盾。`positiveJacobiSolutions` 是独立的正解判据，勿与历史上调用 `regular` 的 `positiveJacobi` 混同。

本次复核未发现该链中的数学漏洞。应保留三个限制。其一，支撑结论在此文件止于定向版本。其二，单侧谱结论针对概率测度的正频部分及其完成式，不能无条件升级为任意分布上的一般 BLP 定理。其三，`propagate` 的公理检查只证明该复用引理本身不传入待证输入，调用时仍须核对其全部前提。
