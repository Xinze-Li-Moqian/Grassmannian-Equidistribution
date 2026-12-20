# 周期返回、非退化性与 Jacobi 方程的复核

## 1. 非退化量词的范围

固定光滑闭曲面 \(M\)、度量 \(g\)、单位向量 \(p\) 和**已知闭合的标记周期** \(T>0\)，即 \(\varphi_T^g(p)=p\)。此时项目的 `g.NondegenerateReturn p T` 与通常的横截面判据严格等价。在任意一张正则横截图中，若相应返回映射为 \(P\)，则

\[
  g.\mathrm{NondegenerateReturn}(p,T)
  \iff 1\notin\operatorname{Spec}_{\mathbb C}(D_0P)
  \iff \ker(D_0P-I)=0
  \iff \det(D_0P-I)\ne0.
\]

`Dynamics/PoincareMap/Multipliers.lean` 定义 `HasMultiplier` 时对一张返回图取存在量词，`NondegenerateReturn` 取其在 \(1\) 处的否定。这一谓词**自身没有断言** \(T>0\) 或闭合。若脱离闭曲面的维数条件，也不能从否定存在量词直接断言返回图非空。因此使用时须另行给出周期条件。

* **排除真空。** `Dynamics.exists_smooth_surface_flowBox` 在每个单位向量处构造光滑流盒，切片、投影、时钟都有光滑的局部表示，不要求底面可定向。测地流由光滑喷射流限制得到。新文件 `Alternative/ReturnCriterion.lean` 中的 `exists_smooth_returnChart` 证明每个闭合时刻都有 `ReturnChart`，且切片、返回映射和返回时间在同一开邻域内处处光滑。这里使用 `∀ᶠ x in 𝓝 0`，避免把只在中心逐阶成立的光滑性当成一个共同的光滑邻域。
* **正则性的内容。** `FlowCoordinates` 是局部同胚，逆图沿第一坐标按真实流时间移动。`FlowCoordinates.Regular` 另要求横截参数化在中心可微，沿流投影有一个在中心可微的环境延拓。两者的复合在横截面上局部等于恒等映射。特别是参数化的微分单射，投影微分消灭流方向，所以切片的微分给出真正的横截平面。在闭合时刻，`returnChart_of_regular` 以喷射流的可微性证明所需的返回映射可微性。
* **单图足够。** 对两张正则流盒 \(e,d\)，过渡函数 \(d.\mathrm{project}\circ e.\mathrm{slice}\) 与反向过渡互为局部逆，微分为同构 \(L\)，且 \(LD_0P_e=D_0P_d L\)。旧引理 `FlowCoordinates.Regular.transition_equiv`、`deriv_commutes` 和 `SmoothMetric.hasMultiplier_iff` 已给出任意两图的谱不变性。新引理 `nondegenerateReturn_iff_no_fixed`、`nondegenerateReturn_iff_det` 和 `nondegenerateReturn_iff_invertible` 则将原谓词分别化为实固定向量、行列式和隐函数定理所需的可逆性判据。复特征值 \(1\) 的实化由 `Planar.multiplier_ofReal` 处理。
* **任一命中分支。** 设 \(s=e.\mathrm{slice}\)，\(r=e.\mathrm{project}\)，\(a=e.\mathrm{clock}\)。项目取
  \[
      P(y)=r(\varphi_T s(y)),\qquad
      \tau(y)=T-a(\varphi_T s(y)).
  \]
  由流盒关系，\(s(P(y))=\varphi_{\tau(y)}s(y)\) 在零点附近成立，\(\tau(0)=T\)，因而附近 \(\tau>0\)。若另有 \(G(y)\to0\)、\(t(y)\to T\)，且 \(s(G(y))=\varphi_{t(y)}s(y)\) 局部成立，则沿流平移 \(t(y)-T\) 不改变投影，故 \(G=P\) 在一个邻域内相等。新引理 `nondegenerateReturn_iff_det_of_hitting` 据此允许直接在 \(G\) 上验算。`nondegenerateReturn_iff_exists_smooth_return` 进一步给出正周期非退化性与**存在一张具有光滑正返回时间的非退化横截图**的双向等价。命中时刻必须趋于指定的 \(T\)，任意其他迭代的判据不能混用。
* **横截面维数。** 判据作用于二维返回微分。三维时间映射的微分总固定非零流方向，直接要求它减去恒等算子可逆将得到错误条件。横截面返回并不要求选择最小正周期。对首周期 \(T_0\) 的 \(-1\) 乘子，\(T_0\) 处可以非退化，\(2T_0\) 处必然退化。

## 2. 固定横截面上的稠密性

`Alternative/ReturnGeometry.lean` 中 `NondegenerateVectors g` 只要求每个被选向量有一个正的、闭合且非退化的周期。`NondegeneratePeriods g` 对一切正闭合时刻量化，后一条件还检查每次迭代。`nondegenerateReturn_flow` 和 `nondegenerateVectors_flow` 沿时间映射搬运流盒，保持选定标记。若一族这样的向量在流不变开集 \(K\) 内稠密，把附近向量在流盒中沿流投回切片，就得到切片上的稠密性。单从环境稠密性不能直接与余维一集合取交。

`Dynamics/Flow/RecenterDerivative.lean` 以平移重定中心，局部有 \(P_e(y)=x+P_d(y-x)\)。因此 \(D_xP_e=D_0P_d\)。`regularReturnBoxesAt` 对同一张切片上的所有邻近点和各自符合条件的标记周期成立。无需在整个切片上选取连续的周期函数。对可微限制 \(f\)，在每个这样的 \(x\) 附近有 \(f\circ P_e=f\)，从而 \(df_x(D_xP_e-I)=0\) 且 \(df_x=0\)。连续微分把零传到小圆盘全体，最后沿流得到局部常值。这一步不需要 \(K\) 连通。

## 3. 退化推出标量 Jacobi 障碍

`Dynamics/Flow/ReturnCovector.lean` 和 `Alternative/DegenerateJacobi.lean` 仅使用下述方向。令 \(K(t)=\mathrm{Scal}_g(\pi\varphi_t^g p)/2\)，则

\[
 \neg g.\mathrm{NondegenerateReturn}(p,T)
 \Longrightarrow
 \exists j\in C^2(\mathbb R),\quad
 j''+Kj=0,\quad (j(0),j'(0))\ne(0,0),\quad
 (j(2T),j'(2T))=(j(0),j'(0)).
\]

**从右特征向量到余向量。** 记横截微分为 \(A\)。若 \(A-I\) 有非零核，则其像是真子空间。取非零线性泛函 \(F\) 消灭此像，得到 \(FA=F\)。这个步骤不要求 \(A\) 可对角化。取光滑相空间坐标 \(c\)，写 \(Y=e.\mathrm{project}\circ c^{-1}\)、\(Z=c\circ e.\mathrm{slice}\)、\(G=c\circ\varphi_T\circ c^{-1}\)。由 \(YZ=\mathrm{id}\) 得 \(\xi=F\circ dY\ne0\)。投影沿流局部恒定，故 \(\xi(X)=0\)。又 \(YG=P_eY\) 在一个邻域内相等，微分后得 \(\xi\circ dG=\xi\)。这些等式由 `FlowCoordinates.invariant_covector` 实现。

**逆时间与两个端点。** 在定向曲面上，`jacobiCotangentTransport` 使用逆时间微分。因此先以返回映射的逆得到 \(-T\) 的退化性，再在这个时刻构造上述固定余向量。令 \(\xi_t=\xi\circ d\varphi_{-t}|_{\varphi_t p}\)，取 \(j(t)=\xi_t(V)\)。已有输运定理给出 \(j'(t)=-\xi_t(H)\) 以及 Jacobi 方程。为直接比较两个端点的分量，角坐标架由相空间点的函数选定，故返回同一点时使用同一架。因 \(\xi_T=\xi_0\)，函数值与导数均匹配。若 \(j(0)=0\)，非零且消灭 \(X\) 的余向量所给 Jacobi 零点必为单零点，故 \(j'(0)\ne0\)。这给出 `jacobi_of_degenerate_oriented`，在定向曲面只需 \(T\)。

**任意曲面。** 在定向双覆盖上，时间 \(T\) 的流在给定两点纤维上诱导置换，因此每个提升至迟在 \(2T\) 闭合。若楼下 \(T\) 退化，则任一非零固定向量仍被返回微分的平方固定，故楼下 \(2T\) 退化。一旦标记在楼上闭合，局部覆盖图使楼上楼下的返回映射在同一参数域内相等，保持该时刻的退化性。应用定向情形，再用拉回度量的标量曲率等式投回原轨道，即得 `jacobi_of_degenerate_return`。全过程无需假定楼下存在全局周期法向架。

**逻辑强度。** 从 \(2T\) 的周期 Jacobi 解不能反推 \(T\) 退化。例如常曲率 \(1\) 的标量方程在长度 \(\pi\) 的区间上转过半圈，周期延长为 \(2\pi\) 后线性返回成为恒等映射。实际的定向闭曲面例子也可以由环面度量 \(dr^2+a(r)^2d\theta^2\) 给出，其中 \(r,\theta\in\mathbb R/2\pi\mathbb Z\)，\(a(r)=(3+\cos 2r)/8\)。沿 \(r=0\) 平行圈有 \(a=1/2\)、\(a'=0\)、\(a''=-1/2\)，故它是长度 \(\pi\) 的闭测地线，沿线曲率 \(-a''/a=1\)。法向返回为 \(-I\)，原周期非退化，双周期退化。此例仅用于人工核查方向，未列为 Lean 定理。对规避退化的扰动论证，只需已形式化的正向蕴含。若沿保留轨道的曲率为 \(K-\lambda a\)，其中 \(a\ge0\) 连续且在 \((0,T)\) 内某点严格为正，则 `Grassmannian.countable_periodic_jacobi` 在 \(2T\) 上给出至多可数个例外参数。退化参数集包含于该例外集。每条轨道都要另行验证曲率变分和正性，不能仅由轨道保留推出。

## 4. 双覆盖中两个相反的传递方向

`periodic_lift_alternative` 及 `lift_periodic_dense` 使用两点纤维和开映射性，不需要 Baire 范畴。若只知道楼下的 \(T\) 非退化，且 \(T\) 在楼上闭合，非退化性随局部截面提升。若 \(T\) 在楼上交换两点，要由此推楼上非退化，须另知楼下 \(2T\) 非退化。`nondegenerateVector_lift_of_period` 精确保留了此条件。`NondegeneratePeriods.lift` 是更强的充分条件。上一节证明的是退化向倍周期传递，不能倒过来据此提升单一非退化周期。弱版本可以在楼下单位切丛上选定的局部逆分支上讨论函数，避开对双周期非退化性的要求。

## 5. 形式化审计与原有注释

* `criterion-audit.log`、`degenerate-audit.log`、`periodic-lift-audit.log` 与 `audit.log` 的相应定理仅使用 `propext`、`Classical.choice`、`Quot.sound`。这些几何桥接定理属于 A 级，不能由此推断总入口的公理状态。
* `GenericReturns.lean` 的 `nondegeneratePeriods_of_charts` 在其明确的单图输入下是纯推理。`genericNondegeneratePeriods` 是复用旧 `externalGenericJets` 的备用路线，在 `generic-audit.log` 中仍显示 `sorryAx`。基于局部扰动取得稠密非退化向量的路线可与这条备用路线完全分开。
* `import-review.log` 检查工程文件的静态导入，含有旧模块并不等于调用这些模块中每一个定理。数学依赖应以实际调用的常量闭包和 `#print axioms` 一同审查。
* 旧文件 `Paper/Theorem_1_4/Lemma_6_1/Preserve.lean` 的 `conformal_same_orbit` 文档末句写有 “hence also the marked monodromy”。正式结论只保证同一参数化、周期及切丛轨道。沿测地线的一阶 jet 相同不能保证横截线性返回相同，法向二阶导数可改变曲率。这是原注释的表述风险，本轮没有改动任何旧文件。

## 6. 同一 Jacobi 输运在光滑性论证中的作用

这里使用的余向量与第 3 节的退化余向量来源不同。光滑性论证从分布的光滑波前集取非零余向量，不预设该向量在周期返回下固定。

在局部坐标内，复值分布 \(U\) 对实测试函数满足 \(U(X\phi)=0\)。写 \(X=\sum_i a_i\partial_i\)，在待考察点附近将系数乘上恒等于一的光滑截断。按对偶定义得到
\[
  \sum_i \partial_i(a_i U)
  =\sum_i\big(a_i\partial_i U+(\partial_i a_i)U\big)=0
\]
在截断平台内成立。这里必须保留零阶项。主符号的零集由 \(\xi(X)=0\) 给出。\(U\) 允许复值，检验实函数已经足够，分布的复值由实线性对偶保留。`Analysis/Microlocal/WeakField.lean` 使用 TauCeti 的光滑微局部椭圆正则性，`WeakCharacteristic.lean` 将其应用于角坐标中的弱首积分。

沿轨道输运这个非零特征余向量。若竖直分量 \(j(t)\) 从不为负，每个零点都是局部极小点，必有 \(j'(t)=0\)，这与特征余向量的 Jacobi 零点单性冲突。因此 \(j\) 必处处严格为正。正 Jacobi 解将排除这条轨道上的共轭点，和 \(z\in K_g\) 矛盾。`Alternative/ConjugateCovectors.lean` 的 `exists_negative_vertical` 因而得到某个有限实时间的严格负竖直分量。此处允许负时间。结合波前集随流的输运以及单侧 Fourier 频谱给出的非负竖直约束，就排除了 \(K_g\) 上的波前。这一步不需要解析度量或解析波前集，也未提升为整条单位切丛的光滑性断言。
