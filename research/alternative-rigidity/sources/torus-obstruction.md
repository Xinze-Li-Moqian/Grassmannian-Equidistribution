# 中心环面投影的几何障碍

这里给出独立的几何论证。设 \(M\) 为闭连通光滑 Riemann 曲面，\(\pi:S^gM\to M\)。令 \(\Theta=(\mathbb R/\mathbb Z)^2\)，\(m\) 为其 Haar 概率。设 \(F:\Theta\to S^gM\) 光滑，\(\varphi_t^g F(\theta)=F(\theta+a_t)\)。只要存在 \(\theta_0\) 满足 \(F(\theta_0)\in K_g\)，就有
\[
(\pi F)_\#m\not\le C\,\bar A_g\qquad(0\le C<\infty).
\]
此处 \(\bar A_g\) 为归一化面积。无需假设 \(F\) 整体单射、相位平移遍历或存在邻近环面。

## 第一步　两参数变分某时必降秩

取过某个共轭方向的可微族 \(H:(\mathbb R^2,0)\to S^gM\)。反设每个 \(D_0(\pi\circ\varphi_t^g\circ H)\) 均为单射。将 \(H\) 的局部胚提升到定向双覆盖。因覆盖是局部等距，提升后上述微分仍为单射，标量曲率沿提升轨道为原标量曲率的拉回。

在提升空间用角坐标，记 \(\mathcal V\) 为正向竖直单位向量场。由 \(t=0\) 时投影可逆，初始像平面为基底二维切空间上某个线性泛函的图像。因此存在唯一余法向量 \(\xi\)，满足 \(\xi\circ D_0H=0\) 和 \(\xi(\mathcal V)=1\)。沿流输运
\[
\xi_t=(D_{\varphi_t z}\varphi_{-t})^*\xi,\qquad
j(t)=\xi_t(\mathcal V_{\varphi_t z}),\qquad z=H(0).
\]
这里 \(H,g,\varphi\) 在本段指提升后的对象。由项目已核验的余切输运公式，
\(j''+\tfrac12\mathrm{Scal}_g(\pi\varphi_t z)\,j=0\) 且 \(j(0)=1\)。若 \(j(t)=0\)，则 \(\ker \xi_t\) 同时包含初始参数切平面经流推送的像以及竖直方向。该像的水平投影为满秩，故二者张成三维空间，矛盾。连续性给出 \(j>0\) 于整轴，沿楼下轨道亦满足同一方程。正 Jacobi 解蕴含无共轭点，与假设矛盾。

Lean 对应 TorusRank.lean 的 exists_singular_time。取 \(H(y)=F(\theta_0+[y])\)，交换两个相位平移，即知 \(\pi F\) 在某个 \(\theta_0+a_t\) 降秩，对应 singular_angle。该论证只用了共轭方向处一张参数图的可微性，没有微分一般可测轨道等式。

## 第二步　任意有限密度上界均有紧集反证

写 \(Q=\pi F\)，在一个临界角 \(\theta\) 处取相位的标准局部坐标 \(u\mapsto\theta+[u]\)，再取过 \(Q(\theta)\) 的底面坐标 \(\chi\)。在足够小的邻域中，
\(\bar A_g(S)\le K|\chi(S)|\) 适用于每个紧集，\(K<\infty\) 来自连续面积密度及坐标空间 Haar 常数。设
\(f(u)=\chi(Q(\theta+[u]))\)。则 \(\det D_0 f=0\)。给定 \(C\ge0\)，取 \(b=(1+CK)^{-1}\)。因 \(f\) 为 \(C^1\)，它在原点严格可微，故在足够小的正半径闭球 \(s\) 上有 \(|f(s)|\le b|s|\)。这里直接使用 Mathlib 的局部 Haar 像测度估计 addHaar_image_le_mul_of_det_lt，无需映射单射或分片选择。

可使 \(s\) 位于相位基本方形内部，且 \(S=Q(\theta+[s])\) 落在临界值的任意指定邻域。由相位坐标下 Haar 测度的标准表示，\(Q_\#m(S)\ge |s|\)。于是
\[
C\,\bar A_g(S) \le CK\, |f(s)| \le CKb\, |s| < |s| \le Q_\#m(S).
\]
即使降秩只发生在单个点，这个论证也成立。它只排除有界密度，不排除绝对连续。

Lean 对应 TorusDensity.lean 的 singular_shrink、chart_area_bound、critical_compact_witness。最终 BandDensity.lean 中 Grassmannian.NoWidth.Band.no_bounded_density 取输入结构的中心层，在每个角坐标中以 \(u\mapsto(u,0)\) 限制局部光滑性。该引理对 Band 条件成立，构造 Band 及推导仿射性属于独立步骤。上述三份文件均已单独编译，核心结论的 #print axioms 仅列出 propext、Classical.choice、Quot.sound。
