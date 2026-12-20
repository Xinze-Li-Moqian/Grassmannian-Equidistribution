# 无理环面带上的共形变分、慢时间平均与共轭点障碍

## 结论与适用条件

令 \(S=S^gM\)，\(\pi:S\to M\)，\(\alpha_z(\zeta)=g_x(v,d\pi_z\zeta)\)，\(X\) 是 \(\alpha\) 的 Reeb 场。在 \(\mathbb T^2=\mathbb R^2/\mathbb Z^2\) 上用归一化 Haar 测度 \(d\theta\)。假设有一张光滑坐标
\[
 F:\mathbb T^2\times(a,b)\longrightarrow S
\]
微分同胚到开像，满足
\[
 F^{-1}\varphi_t^g F(\theta,I)=(\theta+t\omega,I),\qquad
 k\cdot\omega\ne0\quad(0\ne k\in\mathbb Z^2).
\]
只要求连续时间流无理。即使某个非零 \(k\) 满足 \(k\cdot\omega\in\mathbb Z\)，只要它不为零，以下积分平均仍然有效。再假设
\[
 F^*\alpha=\beta(I)\cdot d\theta+C(I)\,dI,\qquad
 \beta(I)=\beta_0+I\beta_1,\qquad
 \beta_0\omega=1,\quad\beta_1\omega=0.
\]
这里 \(\beta_0,\beta_1\) 是行协向量，\(\omega\) 是列向量，下文在坐标中省略 \(F^*\)。

固定 \(S\) 上的辅助光滑黎曼距离 \(d\)。取非空小开盒 \(B\subset F(\mathbb T^2\times(a,b))\)，假设存在 \(C_*>0\) 和 \(g\) 的一个度量邻域，使其中每个光滑度量 \(h\) 的径向识别流
\[
 j_h(x,v)=(x,v/|v|_h),\qquad
 \Psi_t^h=j_h^{-1}\varphi_t^h j_h
\]
满足
\[
 d(\Psi_t^h z,\Psi_t^h z')\le C_* d(z,z')\qquad(z,z'\in B,\ t\ge0). \tag{1}
\]
限制只加在初值，允许末点离开 \(B\)。若已知的是 \(D\Psi_t^h\) 在 \(B\) 上的共同上界，取内缩坐标凸盒，连接初值并估计像曲线长度即可。沿一条固定共形射线，小参数范围内变动的自然光滑距离与这个固定距离一致双 Lipschitz，故也可以使用这类界。

**结论。** 存在一个非空开区间 \(J\Subset(a,b)\)，对每个 \(f\in C^\infty(M,\mathbb R)\)，下式在 \(J\) 上是仿射函数：
\[
 A_f(I)=\int_{\mathbb T^2} f(\pi F(\theta,I))\,d\theta.
\]
而且 \(F(\mathbb T^2\times J)\) 中的每条测地线都无共轭点。因此若整个带位于 \(\mathcal K_g\) 内，假设 (1) 不可能成立。实际上只需沿每条共形射线有对小正参数和正时间共同的界，常数可依赖 \(f\)。

## 1. 坐标的接触条件

由 \(d\alpha=dI\wedge(\beta_1\cdot d\theta)\) 及 \(\alpha\wedge d\alpha\ne0\)，\(\beta_0,\beta_1\) 线性无关。这保证下文两个角方向投影能唯一确定漂移。\(C(I)\) 可能不为零，平均前须保留。

若只给出光滑线性化到固定无理速度，所示形式可经局部重参数得到。Reeb 流保持 \(\alpha\)，平移的导数为恒等，故拉回的三个系数沿每条稠密轨道恒定。写成 \(\beta(I)\cdot d\theta+C(I)dI\)，由 \(\beta(I)\omega=1\) 可知 \(\beta(I)\) 落在一条仿射直线上。接触条件保证 \(\beta'(I)\ne0\)。取这条直线的仿射参数作为新 \(I\) 即可。仿射均值结论针对这一参数，一般的非线性换参不保留仿射性。

## 2. 径向拉回与变分符号

固定 \(f\)，记 \(q=f\circ\pi\)，\(h_s=e^{2sf}g\)。在环面带内也用 \(q\) 表示 \(q\circ F\)。此时 \(j_s(x,v)=(x,e^{-sf(x)}v)\)。因 \(\pi j_s=\pi\)，
\[
 (j_s^*\alpha_{h_s})_z(\zeta)
 =e^{2sf(x)}g_x(e^{-sf(x)}v,d\pi_z\zeta)
 =e^{sq(z)}\alpha_z(\zeta).
\]
令 \(Y\) 由
\[
 \alpha(Y)=0,\qquad \iota_Yd\alpha=dq-(Xq)\alpha
\]
给出。右端消去 \(X\)，而 \(d\alpha\) 在接触平面非退化，故 \(Y\) 唯一存在。代入 \(Y\) 得 \(Yq=0\)。拉回流 \(\Psi^{h_s}\) 的生成场有精确公式
\[
 X_s=e^{-sq}(X+sY).
\]
确实，\(e^{sq}\alpha(X_s)=1\)，并且
\[
 \iota_{X_s}d(e^{sq}\alpha)
 =s\bigl(dq-(Xq)\alpha\bigr)
   +s\bigl((Xq+sYq)\alpha-dq\bigr)=0.
\]
特别地，在任何紧子带上一致地
\[
 X_s=X+sZ+O_f(s^2),\qquad Z=Y-qX,\qquad
 \alpha(Z)=-q,\qquad \iota_Zd\alpha=dq-(Xq)\alpha . \tag{2}
\]
常函数 \(f\equiv c\) 给出 \(X_s=e^{-sc}X\)，可校验角速度变分的负号。

取 \(Z=(U,R)\)，其中 \(U\in\mathbb R^2\) 为角速度变分，\(R\in\mathbb R\) 为径向分量。由
\(\iota_Zd\alpha=R\beta_1\cdot d\theta-(\beta_1U)dI\)
可逐分量写成
\[
 \begin{aligned}
 \beta(I)U+C(I)R&=-q,\\
 R\beta_1&=\partial_\theta q-(\omega\cdot\partial_\theta q)\beta(I),\\
 \beta_1 U&=-\partial_Iq+C(I)(\omega\cdot\partial_\theta q).
 \end{aligned} \tag{3}
\]
把各式对整张环面取平均。角导数平均为零，第二式及 \(\beta_1\ne0\) 给出 \(\bar R=0\)。令 \(A=A_f\)，\(H(I)=\int U(\theta,I)d\theta\)，得到
\[
 \boxed{\ \bar R=0,\qquad
       \beta(I)H(I)=-A(I),\qquad
       \beta_1H(I)=-A'(I).\ } \tag{4}
\]
若 \(\beta_0 v=0,\ \beta_1v=1\)，则 \(H=(-A+IA')\omega-A'v\)。这也说明常数 \(f=c\) 给 \(H=-c\omega\)。

## 3. 转动坐标与停止时间

按 \(B\) 选一个角盒 \(Q\) 和一个非空开区间 \(J\)，使
\(F(\overline Q\times\overline J)\subset B\)。取两个闭区间
\[
 \overline J\subset\operatorname{int}J_0,\qquad
 J_0\subset\operatorname{int}J_1,\qquad J_1\Subset(a,b).
\]
初值允许落在**整张** \(\mathbb T^2\times J_0\)，公用 Lipschitz 假设只在最后比较 \(Q\times J\) 上的两点时使用。估计 (2) 及以下冻结误差在整个 \(\mathbb T^2\times J_1\) 上取界。不能用只在 \(Q\) 上成立的展开控制长时间。

固定任意有限 \(L>0\)，先取 \(s>0\)。记扰动轨道坐标为 \((\theta_s(t),I_s(t))\)，在第一次离开外带内部前，把 \(\theta_s\) 沿轨道提升到 \(\mathbb R^2\)。定义
\[
 \tau=st,\qquad y_s(\tau)=\widetilde\theta_s(\tau/s)-(\tau/s)\omega,\qquad
 r_s(\tau)=I_s(\tau/s),\qquad z_s=(y_s,r_s).
\]
令 \(\sigma_s\) 为 \(L\) 与 \(r_s\) 首次达到 \(\partial J_1\) 的慢时间之较小者。由于整张环面没有角边界，轨道离开紧子带只能从这些径向边界离开。紧子带包含在坐标域内部，故估计可以延至首次到边界的时刻。

把 \(Z\) 对角变量作周期延拓。由 (2)，在 \([0,\sigma_s]\) 上
\[
 z_s'(\tau)= Z(y_s(\tau)+(\tau/s)\omega,r_s(\tau))+sE_s(\tau),
 \qquad |E_s|\le C,\qquad |z_s'|\le M. \tag{5}
\]
常数在所选紧带上与初值、角提升和 \(s\) 无关。无须跟踪扰动轨道在每个快时间是否再次进入 \(Q\)。

## 4. 一致平均和误差

定义
\[
 \bar Z(I)=(H(I),0),\qquad
 \rho(T)=\sup_{\theta\in\mathbb T^2,\,I\in J_1}
 \left|\frac1T\int_0^T Z(\theta+t\omega,I)\,dt-\bar Z(I)\right|.
\]
则 \(\rho(T)\to0\)。事实上 \(Z\) 在这个紧积上可由有限和
\(\sum_k a_k(I)e^{2\pi i k\cdot\theta}\) 一致逼近，\(a_k\) 连续。对每个非零模，时间平均的绝对值至多
\(\|a_k\|_\infty/(\pi T|k\cdot\omega|)\)。先固定有限和，再令 \(T\to\infty\)，最后令一致逼近误差趋于零。这是带参数的一致唯一遍历，无须 Diophantine 条件或收敛速度。

令 \(m\) 同时为 \(Z,\bar Z\) 在紧带上的连续模，\(m(u)\to0\)。对任意 \(0\le\tau\le\sigma_s\)，按慢时间长度 \(\delta=\sqrt s\) 把 \([0,\tau]\) 分成整块和最后一段不足 \(\delta\) 的余块。在每个整块 \([u,u+\delta]\) 中，固定 \(y_s(u),r_s(u)\)，保留快相位 \(v\omega/s\)。由 (5)，冻结 \(Z\) 和 \(\bar Z\) 的总误差至多 \(2\delta m(M\delta)\)。冻结后的差积分至多 \(\delta\rho(\delta/s)\)，因为快时间长度为 \(\delta/s\)，初始相位任意。余块直接用有界性。于是
\[
 \sup_{\tau\le\sigma_s}
 \left|z_s(\tau)-z_s(0)-\int_0^\tau\bar Z(r_s(v))\,dv\right|
 \le E_L(s)
\]
其中可取
\[
 E_L(s)=CLs+2Lm(M\sqrt s)+L\rho(1/\sqrt s)
               +2\|Z\|_\infty\sqrt s\longrightarrow0. \tag{6}
\]
\(L\) 在此极限中固定。径向平均等于零，所以
\[
 \sup_{\tau\le\sigma_s}|r_s(\tau)-I_0|\le E_L(s).
\]
一旦 \(E_L(s)<\operatorname{dist}(J_0,\partial J_1)\)，所有这些初值都不会在慢时间 \(L\) 之前或恰在 \(L\) 达到外带边界。此时 \(\sigma_s=L\)。再用 \(H\) 的连续模，
\[
 \sup_{0\le\tau\le L}
 |y_s(\tau)-\widetilde\theta_0-\tau H(I_0)|
 \le E_L(s)+L m(E_L(s))\longrightarrow0 .
\]
故对于 \(\mathcal T_a(\theta,I)=(\theta+a,I)\)，有
\[
 \mathcal T_{-L\omega/s}\,F^{-1}\Psi_{L/s}^{h_s}F(\theta,I)
 \ \longrightarrow\ G_L(\theta,I)=(\theta+L H(I),I) \tag{7}
\]
在 \(\mathbb T^2\times J_0\) 上一致成立，角坐标最终取模。若需要 \(L<0\) 且 (1) 对负时间成立，可把流反向，\(\omega,Z,H\) 同时换号后对 \(|L|\) 使用上述证明。排除剪切只需正 \(L\)。

## 5. 从小盒共同界得到仿射性

在柱体上用平坦乘积距离 \(d_0\)。\(F\) 在内缩小盒上有界 Lipschitz。\(F^{-1}\) 在 \(F(\mathbb T^2\times J_1)\) 上关于 **环境距离** \(d\) 也有界 Lipschitz。理由是它在这个紧集的开邻域内光滑，足够近的点可由留在该邻域的最短短弧连接，距离分开的点则用目标紧集直径估计。因此无需假设外带的像是测地凸的。所有 \(\mathcal T_a\) 都是 \(d_0\) 等距变换。

由 (1) 和第 4 节的留带结论，给定 \(L\) 后，(7) 左侧在 \(Q\times J\) 上对所有足够小的 \(s>0\) 具有共同常数
\[
 D=\operatorname{Lip}(F^{-1}|_{F(\mathbb T^2\times J_1)})\,
     C_*\,\operatorname{Lip}(F|_{Q\times J}).
\]
关键是 \(D\) 与 \(L\) 无关，虽然可取的 \(s\) 范围依赖 \(L\)。先固定 \(L\) 令 \(s\downarrow0\)，再由 \(L\) 的任意性得到
\[
 d_{\mathbb T^2}(L(H(I)-H(I')),0)\le D|I-I'|
 \qquad(I,I'\in J,\ L>0), \tag{8}
\]
这里比较的是初始角相同的一对点。不存在同时取 \(s\downarrow0,L\to\infty\) 的环节。

若 \(D|I-I'|<1/4\) 而 \(H(I)\ne H(I')\)，取
\(L=(4|H(I)-H(I')|)^{-1}\)。左侧等于 \(1/4\)，因为这个向量尚在平坦环面的单射半径以内。与 (8) 矛盾，故 \(H\) 局部常值，在连通区间 \(J\) 上恒定。该论证避免了直接将模格距离当作欧氏距离，也未交换极限与求导。由 (4)
\[
 A_f(I)=-\beta_0 H-I\beta_1 H,\qquad I\in J .
\]
区间 \(J\) 在选择 \(f\) 以前由初始小盒确定。

## 6. 仿射性排除共轭点

记 \(P_I=\pi\circ F(\cdot,I)\)，\(\nu_I=(P_I)_\#d\theta\)。固定 \(I_*\in J\)，取支撑紧含于 \(J\)、关于 \(I_*\) 对称且积分为 1 的非负光滑函数 \(\chi\)。对所有光滑实 \(f\)，仿射性给
\[
 \int f\,d\nu_{I_*}
 =\int\chi(I)A_f(I)\,dI
 =\int f\,d\bigl(\pi_\#F_\#(\chi\,d\theta\,dI)\bigr).
\]
光滑测试分离有限测度，故两概率相同。\(F_\#(\chi\,d\theta\,dI)\) 是球丛上光滑紧支密度，越出坐标域延零无边界项。除以正 Liouville 密度后在紧集有界，且 \(\pi_\#\bar\mu_g=d\mathrm A_g/\mathrm A_g\)。所以 \(\nu_{I_*}\le C\,d\mathrm A_g\)。这一步不需要先对环面族逐张使用余面积公式。

若 \(dP_{I_*}\) 在 \(\theta_*\) 处秩小于二，局部坐标中
\[
 P_{I_*}(\theta_*+h)=P_{I_*}(\theta_*)+Lh+o(|h|),\qquad \operatorname{rank}L\le1.
\]
半径 \(r\) 的闭圆盘像包含在长 \(O(r)\)、宽 \(o(r)\) 的矩形内，面积 \(o(r^2)\)。然而其推前质量至少为该圆盘的 Haar 质量 \(c r^2\)，矛盾。因而 \(P_{I_*}\) 处处为局部微分同胚。

取任意 \(\theta_0\) 及与 \(\omega\) 线性无关的 \(v\in\mathbb R^2\)。族
\[
 \gamma_u(t)=P_{I_*}(\theta_0+uv+t\omega)
\]
由完整的单位速 \(g\)-测地线组成。其变分 Jacobi 场
\(J(t)=dP_{I_*}|_{\theta_0+t\omega}v\)
处处与速度 \(dP_{I_*}|_{\theta_0+t\omega}\omega\) 线性无关。沿实参数线取平行单位法向 \(N\)，即使底面不可定向也可如此。于是
\(j(t)=\langle J(t),N(t)\rangle\) 永不为零，满足 \(j''+K_g(\gamma_0(t))j=0\)。任意另一标量解 \(w\) 满足 \((w/j)'=\mathrm{const}/j^2\)，所以有两个不同零点只能恒为零。切向 Jacobi 分量是仿射函数，也不可能有两个不同零点而非零。这排除了任何共轭对。\(I_*\) 任意，结论成立。

## 7. 适用边界

1. 只对原度量 \(g\) 有共同时间界不够。估计 (8) 同时用到了所有足够小的 \(s\) 及 \(t=L/s\)。若公用常数随 \(s\to0\) 发散，结论不再由此推出。
2. 若假设只控制始终留在初始小盒的轨段，则快速无理平移很快离盒，不能用 (1)。本证明只要求初值在小盒，输出可以走遍整个紧子带。实际上，对每个固定 \(f\)，小盒上按 \(s,t\) 一致的等度连续性也够用，在 (8) 右侧改用趋于零的共同连续模即可。
3. 这些论证依赖覆盖整张环面的坐标，可把内盒以外的快相位全部纳入紧估计。仅有局部流盒或抽象的拓扑共轭，不能直接使用拉回微分和紧带一致估计。
4. 若 \(F\) 只有 \(C^1\) 正则但仍是 \(C^1\) 微分同胚，且已知所给接触正规形，证明仍适用。拉回与外微分交换可在小坐标矩形上用 \(C^1\) 逼近和 Stokes 公式验证，\(C(I)dI\) 有 \(C^1\) 原函数。系数 \(Z\) 连续，(6) 只用连续模。第 6 节只需推前密度有界。Jacobi 场由光滑测地流对初始点的导数给出，不要求 \(F\) 二次可微。
