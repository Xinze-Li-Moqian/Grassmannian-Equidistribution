# 双轨道证明的独立核查

## 结论与边界

我对照了 `no-width-rigidity.md`、`mathematical-proof.md` 和原定理 `thm:rigidity`。在书面证明列出的假设下，没有发现能推翻双轨道论证的反例。需要分清三条路线的不同产物。

| 路线 | 如何得到刚性 | 这一步实际给出的附加信息 |
|---|---|---|
| 原 Section 4 | 解析正则性、双曲周期轨道、横截同宿交点与解析逼近 | 对一类固定解析度量的充分条件 |
| 候选 `section4-alternative.tex` | 一条底面等分布序列的聚点、支撑包含、周期点稠密及非退化标记逼近 | 对具备见证序列的度量给出 \(\mathcal K_g\subset\overline{\operatorname{Per}(g)}\) |
| 双轨道论证 | 假设不唯一，构造无周期点的环面带，利用同一时刻的两条轨道得到矛盾 | 在所选残余集上给出唯一性，随后对任意满足底面假设的序列给出蕴含式 |

第三条路线不提供见证序列，也没有推出整个共轭方向集上的周期点稠密性。对 Theorem 1.3 的第二个结论，任取一条满足底面假设的序列，所有聚点均可容许，唯一性与紧性才完成收敛。若后文需要实际构造序列，仍须另给依据。

本说明核查的 Lean 文件只证明下文列出的接口。`Band g` 的构造、泛型度量的选择、由两条轨道得到位移比较，以及整体目标的拼接分别需要独立验证。不得仅从这些接口的 `#print axioms` 推断完整 `Target13` 的证明状态。

## 反证起点和环面带的核查

1. 先固定同时具有标记逼近和双轨道闭包性质的度量。在 \(\mathcal K_g\ne\varnothing\) 及不唯一假设下，固定度量充分条件的逆否命题给出 \(\mathcal K_g\setminus\overline{\mathcal D_g}\) 非空。事实上 \(\overline{\mathcal D_g}\) 在 \(\mathcal K_g\) 中没有相对内部。由于周期向量均可由非退化标记逼近，这个开差集中没有周期向量。这里只用了逼近结论，未先假设周期向量在 \(\mathcal K_g\) 中稠密。
2. 不可定向时，在小球的两个提升分支上，若两函数不恒等，就选一个取值不同的点，再缩小到两像互不相交。流的任意回返即使交换两张覆盖片，也只能给出与起始值相等的那个分支。若两函数恒等，交换分支同样无碍。需要的是任意两端点均在球内时的相等性，仅在球内满足输运方程不能保证穿出再返回后的值。
3. 一个非零微分的实分量给出局部坐标 \(c\)。设截面接触形式为 \(A\,du+B\,dc\)，取 `no-width-rigidity.md` 中的 \(K\) 后，
\(\partial_u(B-\partial_cK)=\partial_uB-\partial_cA\ne0\)。故 \(s=B-\partial_cK\) 确为横向坐标。定义 \(\alpha(Y)=0\)、\(\iota_Yd\alpha=dH\) 时，在 \(\alpha=dt+s\,dc\) 下为 \(Y=\partial_s\)，符号为正。
4. 回返记号满足 \(F_0(P_i,0,c)=F_0(0,-q_i,c)\)。在固定 \(c\) 的连通重叠区上，沿 \(Y\) 的唯一性延拓这个等式。比较 \(dc\) 系数得 \(P_i'=-q_i\)。于是 \(F_1^*\alpha=P(c)d\theta\) 对三维带上的所有切向量成立，因为 \((P'(c)+q(c))\theta=0\)。仅在固定 \(c\) 的二维切向量上核对会漏掉这一步。
5. 无周期点排除任一分量为零或斜率有理的频率。区间上连续斜率避开所有有理数，所以方向恒定。由 \(P'\omega=-q\omega=0\) 和 \(P\omega=1\) 得 \(P\omega'=0\)，再由 \(\omega'\) 与 \(\omega\) 平行推出 \(\omega'=0\)。若只有斜率恒定，\(\omega(c)=e^c(1,\sqrt2)\) 就是反例。这里恰是接触条件固定速度之处。
6. 等像点在相同角位移下仍等像，这来自连续时间稠密性及连续性。有限多重参数化时应先用这个性质平移到同一逆图中比较，再用小提升的唯一性得到实向量相等。不加小位移限制，\((0,0)\) 与 \((1,0)\) 在商环面上不可区分。

## 变分、平均与测度的逐项核对

本说明记录 `NoWidth` 分支中的三个彼此独立的计算。这里的流是单位速度测地流，角变量在
\(\Theta=(\mathbb R/\mathbb Z)^2\)，其概率 Haar 测度记为 \(\nu\)。取
\(F:\Theta\times(-r,r)\to S^g M\) 及 \(P=\pi F\)，并约定
\[
 \varphi^g_t F(x,i)=F(x+t\omega,i),\qquad
 F^*\alpha_{(x,i)}=A+iC .
\]
\(A,C\) 是定义在**整个三维坐标空间**上的实线性泛函。三维局部图均在角坐标的局部提升中理解。允许不同片映到同一处。

## 单步公式

令 \(g_s=e^{2sf}g\)， \(r_{g,h}:S^gM\to S^hM\) 为径向归一化，固定 \(p\in S^g M\)，并记
\[
 P_{s,T}(p)=r_{g_s,g}\varphi^{g_s}_T r_{g,g_s}p,\qquad
 \gamma_s(t)=\pi P_{s,t}(p).
\]
两次归一化都保持基点。参数化的喷射流与非零向量归一化的联合光滑性给出 \(P_{s,T}\) 的光滑性。以固定度量 \(g\) 计，
\[
 |\dot\gamma_s(t)|_g^2=e^{-2sf(\gamma_s(t))}.
\]
对一半能量积分求导得到 \(-\int_0^T f(\gamma_0(t))\,dt\)。通常的第一变分公式中，中心曲线是 \(g\)-测地线，起点固定，只有终点项保留。于是
\[
 \alpha_{\varphi_T^g p}\!\left(
      \left.\partial_s P_{s,T}(p)\right|_{s=0}\right)
 =-\int_0^T f(\pi\varphi^g_t p)\,dt.
\]
这一步没有把径向映射当作保持接触形式的映射。

若 \(P_{s,1}F(x,i)=F((x+\omega,i)+sV_s(x,i))\) 且 \(V_s\to Z\)，则链式法则给出
\[
 (A+iC)Z(x,i)=-\int_0^1 f(P(x+t\omega,i))\,dt .
\]
只在已把接触形式中的横向项消掉的坐标中，才可以无条件将左侧简写成 \(\beta(i)Z^\theta(x,i)\)。一般的 \(\beta(i)\,dx+c(i)\,di\) 还会产生 \(c(i)Z^i\)。若 \(\beta(i)\omega=1\)，可用 \(x'=x+\omega\int_0^i c(u)\,du\) 消去该项。`Band.pairing` 要求整个接触配对关于 \(i\) 仿射，因而下游无须再假设某分量为零。

## 离散漂移估计

在闭带 \(I\Subset(-r,r)\) 上记 \(R_kx=x+k\omega\)，取 \(s=L/n>0\)，在提升空间递推
\[
 w_0=0,\qquad
 w_{k+1}=w_k+sD_i(s,R_kx,w_k),\qquad
 D_i(s,x,w)=V_s(x+w^\theta,i+w^i).
\]
若 \(\|D_i\|\le K\) 且 \(\|D_i(s,x,w)-Z(x,i)\|\le\varepsilon\) 对 \(\|w\|\le LK\) 成立，则对每个 \(k\le n\)，
\[
 \|w_k\|\le ksK,\qquad
 \left\|w_k-s\sum_{j<k}Z(R_jx,i)\right\|\le ks\varepsilon .
\]
两个不等式同步归纳，第一项保证递推始终未离开受控区。正的 \(\varepsilon\) 给定之后，取 \(K=\sup_x\|Z(x,i)\|+\varepsilon\)。若 \(V_s\to Z\) 在包含该片的外邻域上一致，且 \(Z\) 连续，这两个界在 \(L\) 足够小时对所有正整数 \(n\) 同时成立。

归一化得
\[
 \left\|L^{-1}w_n(x,i;L)-A_n(x,i)\right\|\le\varepsilon,\qquad
 A_n(x,i)=\frac1n\sum_{k<n} Z(R_kx,i).
\]
现在假设对任意 \(i,j\in I\) 和几乎处处的同一初相 \(x\)，存在任意小的正 \(L\) 使
\(w_n(x,i;L)-w_n(x,j;L)\to0\)。取一个 \(L\) 同时满足两片的误差界及这一收敛条件，固定 \(L\)，再令 \(n\to\infty\)。由三角不等式，
\(\limsup_n\|A_n(x,i)-A_n(x,j)\|\le 2\varepsilon\)。
左侧与 \(L\) 无关，故趋零。这个证明允许 \(L\) 依赖于两片、初相和精度。并不需要对 \(w_n\) 施加可测性，也无须选择随 \(x\) 可测变化的 \(L\)。

对两个有界的 Cesàro 平均之差应用控制收敛。每个平移均保持 \(\nu\)，所以
\[
 \int_\Theta Z(x,i)\,d\nu(x)=\int_\Theta Z(x,j)\,d\nu(x)=H .
\]
单步公式与 Fubini 给出
\[
 \int_\Theta f(P(x,i))\,d\nu(x)=-A(H)-iC(H).
\]
不需要时间一映射唯一遍历。即使连续流无理，时间一映射仍可能有共振。这里用到的仅是平移不变性。

## 仿射平均与中心投影

取 \(I=[-\delta,\delta]\) 及 \(0<\delta<r\)。所有光滑 \(f\) 的片平均若均在这个固定区间上仿射，则奇项积分为零，得到
\[
 \int_{-\delta}^\delta\int_\Theta f(P(x,i))\,d\nu(x)\,di
 = 2\delta\int_\Theta f(P(x,0))\,d\nu(x).
\]
光滑函数一致逼近连续函数，有限 Borel 测度由连续测试确定。因而左侧整个带的推前测度等于中心片推前的 \(2\delta\) 倍。Lean 选 \((0,1]^2\) 为角基本域，对应 Haar 概率测度，积分区间选 \((-\delta,\delta]\)。取闭盒只是用于得到有限覆盖。

直接考察提升的底面投影 \(Q(u,i)=P([u],i)\)。在任一参数 \(p\)，取经过 \(F(p)\) 的局部光滑单位切向量场 \(\sigma\)。将它与 \(F\) 在该分支的局部逆复合，得到 \(Q\) 的右逆。转到以 \(Q(p)\) 为中心的底面坐标 \(\chi\)，\(q=\chi Q\) 的导数 \(D_pq\) 满射。因此存在连续线性同构 \(e\) 将提升空间写成
\(\ker D_pq\times B\)，其中 \(B\) 是底面坐标空间，且 \(\mathrm{pr}_2 e=D_pq\)。此时
\[
 G(y)=e^{-1}(\mathrm{pr}_1 e(y),q(y)),\qquad D_pG=\mathrm{Id}.
\]
严格可微性和局部体积比较定理给出邻域 \(U\)，对 \(E\subset U\) 有
\(\mathrm{vol}(E)\le2\,\mathrm{vol}(G(E))\)。缩小 \(U\) 后，第一坐标 \(\mathrm{pr}_1 e(U)\) 落在有限体积闭球内。由线性同构下 Haar 测度的唯一性与乘积测度公式，对每个可测 \(S\subset B\)，
\[
 \mathrm{vol}(q^{-1}(S)\cap U)\le C_p\,\mathrm{vol}_B(S).
\]
底面的黎曼面积在该图中的密度连续且中心值严格为正，故坐标体积受实际非归一化面积控制。紧性给出有限个这样的估计。对覆盖常数求和会自动计入多个分支的重叠，无需全局单射、可定向性或单位切丛的额外体积公式。若整个带的推前受 \(C\,dA_g\) 控制，则
\[
 (P(\cdot,0))_\#\nu\le \frac{C\,\mathrm A_g}{2\delta}\,\mathrm{areaProbability}_g.
\]
中心片落在共轭方向集时，`Band.no_bounded_density` 与此矛盾。这给出在每个中心子带上至少存在一个均值非仿射的光滑测试。

## 量词与反例检验

* **泛型度量先于测试。** 闭包性质由固定参考丛四重积的可数基得到，可以同时处理任意趋于 \(g\) 的度量序列。`PairStable` 实际只要求固定两初值的版本，足够应用。选定 \(0<\delta<r\) 后，`Band.exists_nonaffine` 的量词是 \(\forall\delta\,\exists f\)，允许测试依赖带宽。取内带宽 \(r/4\)、外带宽 \(r/2\) 时，两个宽度都与测试无关。若每个测试只在某个依赖该测试的区间上仿射，不能直接把上述积分恒等式应用到同一个带。抽象例子 \(u_n(i)=\max(0,|i|-1/n)\) 各自在零附近恒为零，但没有公共正半径。
* **接触变分的系数。** 令 \(f\equiv c\)。在参考球丛上径向流恰为 \(\varphi^g_{Te^{-sc}}\)，故终点配对为 \(-cT\)。这能发现误用长度平方而多出因子 \(2\)，也能发现时间方向的错误。时间 \(T=0\) 时两边均为零。
* **共同时间。** 取 \(\omega=(1,\sqrt 2)\)。每条连续时间轨道在自身环面稠密。两条单独轨道的闭包允许彼此独立的角位移，因而无法排除两片不同的漂移。双轨道在同一时刻观测时，未扰动端点只能有共同角位移。整数时间的第一分量又恒为零，说明连续流无理无法保证时间一映射唯一遍历。
* **先定 \(L\) 再取 \(n\)。** 若只要求某个 \(L_n\downarrow0\) 下的两位移之差趋零，则常值增量 \(D_i=Z_i=v_i\) 给出 \(w_n=L_nv_i\)，即使 \(v_i\ne v_j\)，差仍趋零。在固定正 \(L\) 下检验能排除此例。`EndpointsMeet` 对每对片、几乎每个相位要求任意小的一组正 \(L\)，每个选定值都要给出完整的 \(n\to\infty\) 收敛。零测例外集可以依赖两片，因一个积分只比较固定两片。
* **方向与秩。** 仅有中心投影 \(P(\cdot,0)\) 的连续性无法推出密度有界。上界来自三维带投影的满秩性与仿射平均恒等式。反过来，若中心投影某点秩至多一，则局部角闭圆盘的像只有 \(o(\rho^2)\) 面积，原像质量至少为该闭盘的 \(\asymp\rho^2\)。用闭盘的紧像作为可测测试集即可，不需要假设所有纤维都有限。即使法向 Jacobi 解恒为零，秩缺失照样成立。不可定向情形仅需沿一条实参数曲线平行选取法向，不要求法向在回返后同向。
* **共轭点与周期性。** `no-width-rigidity.md` 末尾的球面带例子中，若 \(a\) 无理，则非赤道、小倾角的完整大圆经一个纬度振荡，原角坐标增加 \(2\pi/a\)。任何回返需整数个纬度振荡，因而这些轨道均不闭。沿轨道曲率恒为一，故有共轭点。这不违反泛型双轨道闭包论证，也没有证明该例存在非 Liouville 的可容许概率。

## 代码接口与验收

以下命名空间中，`DiscreteDrift`、`Submersion` 与 `NoWidth` 均位于 `Grassmannian` 下。

| 文件 | 可复查的声明 | 精确范围 |
|---|---|---|
| `NoWidth/FamilyStep.lean` | `step_smooth`、`action_travel`、`action_step` | 真正的 `g.conformal (s • f)` 以及 `g.radialFlow`，在输入图中心给出联合 \(C^1\) 和任意实时间的终点变分 |
| `NoWidth/DiscreteDrift.lean` | `finite_error`、`normalized_error`、`avg_sub_tendsto_zero`、`equal_means`、`affine_on_torus` | 给定单步展开、外带一致收敛、端点比较及积分恒等式，推出任意指定片集上均值仿射 |
| `NoWidth/Submersion.lean` | `local_bound`、`compact_bound` | 有限维上的满射严格导数与目标坐标体积比较，给出紧集投影上界 |
| `NoWidth/AffineSlice.lean` | `LocalChart.base_section`、`Band.integrated_slice`、`Band.center_density` | 利用 `Band.chart`、实际的黎曼面积和所有光滑测试上的仿射均值，推出投影测度不等式 |
| `NoWidth/NonAffine.lean` | `Band.exists_nonaffine` | 直接与 `BandDensity` 的 `Band.no_bounded_density` 联编，给出每个指定正宽中心带上的反例测试 |
| `NoWidth/AuditFourier.lean` | 5 个接口打印，24 个公理闭包打印 | 24 项均仅使用 `propext`、`Classical.choice`、`Quot.sound`，记录见 `NoWidth/AuditFourier.log` |

与 `no-width-rigidity.md` 第 6 节 的书面推导相比，代码直接对三维到二维的底面投影估计，省去了先与 Liouville 体积比较的中间步骤。两边最终都与 `g.areaProbability.toMeasure` 比较，没有把面积本身误用为面积概率。`FamilyStep` 调用此前的 `CriticalSelection.conformal_boundary` 和 `smooth_conformal_family`，只利用光滑度量族与能量变分的基础结果。

所列文件在项目实际 `formalization` 目录以 `lake env` 和 `lean -j2` 逐个编译。`NoWidth.Basic` 是公用的带定义，`BandDensity` 及其依赖由降秩证明提供。检查脚本只导入 `NoWidth.NonAffine` 及 `NoWidth.FamilyStep`。它没有把起点的环面构造、残余集和主定理入口注册成额外公理。

