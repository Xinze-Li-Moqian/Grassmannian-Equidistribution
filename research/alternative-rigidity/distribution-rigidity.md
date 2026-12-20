# 两个低模、分布与投影

本页对应[英文附记第 6 节](local-first-integrals.tex)。第一部分只固定一个闭连通定向黎曼曲面。第二部分才使用泛型性。记 \(S=S^gM\)，\(\ell=\bar\mu_g\)，\(V\) 为正向纤维旋转的生成元。光滑密度均相对 \(\ell\) 表示。

## 为什么只检查两个低模

取复分布 \(w\)，设 \(Xw=0\) 且 \(w_0,w_1\) 光滑。无需实性、正性、偶性或单侧频谱。按双线性测试约定
\[
 w_k(\psi)=w(P_{-k}\psi),\qquad
 w^+=\sum_{k\ge1} w_k,\qquad w^-=w-w^+ .
\]
光滑测试的模在每个光滑半范数下快速衰减。这给出分布意义的和。令 \(X=\eta_++\eta_-\)，其中下标表示阶数的变化。由于
\((Xw)_j=\eta_+w_{j-1}+\eta_-w_{j+1}\)，截断后只有 \(j=0,1\) 两个方程发生变化。故
\[
 Xw^+=\eta_-w_1-\eta_+w_0,\qquad Xw^-=-Xw^+ .
\]
在 [SplitTransport](../../formalization/Grassmannian/Analysis/Fourier/SplitTransport.lean) 中，`smooth_defect` 写的是 \(w^+(X\psi)\)，即上式右端的负号乘以测试后的积分。这个符号来自分布导数。

## 从半锥到共轭方向的光滑性

1. 在角向坐标中固定紧支撑。对每个测试，所有 \(w_k\) 的值逐点有界，因为该级数绝对可和。一致有界原理给出与 \(k\) 无关的局部阶数 \(d\)。将局部 Fourier 变换中的角导数反复移到截断函数上。在 \(-2\pi\langle V,\xi\rangle>\delta|\xi|\) 内，\(k\ge0\) 时，每次可得分母 \(k-2\pi\langle V,\xi\rangle\)。用 \(N+d+2\) 次导数得界
   \[
   |\widehat{\chi w_k}(\xi)|\le C_{N,\chi,\delta}
                 (1+|\xi|)^{-N}(1+k)^{-2}.
   \]
   求和排除负竖直锥。复共轭给出另一半。因此正、负两部分的波前分别满足 \(\xi(V)\ge0\) 和 \(\xi(V)\le0\)。边界 \(\xi(V)=0\) 必须保留。
2. 若 \(Xv=q\) 光滑，则
   \[
   v(\psi\circ\varphi_t)-v(\psi)
   =-\int_S\psi(z)\int_0^t q(\varphi_{-s}z)\,ds\,d\ell(z).
   \]
   对每个固定 \(t\)，右边相对于 \(\psi\) 是光滑密度。两部分的波前均沿 \((z,\xi)\mapsto(\varphi_t z,((D_z\varphi_t)^{-1})^*\xi)\) 传播。这里无须令误差关于无限时间一致有界。
3. 若 \((z,\xi)\in\mathrm{WF}(w)\)，则 \(\xi\ne0\)、\(\xi(X)=0\)，并且该点至少属于一个半部的波前。沿流输运后的竖直分量是非零标量 Jacobi 解。若 \(z\in\mathcal K_g\)，由共轭点与 Wronskian 论证，此解必取正负两种符号，与任一半锥均矛盾。Lean 对**原分布**使用特征性，对**截断部分**只用带光滑误差的输运。这个区分避免假定截断仍满足齐次方程。
4. 奇异支撑由定义闭。原分布不变，光滑代表可搬到任一流平移开集，故奇异支撑流不变。上一步给出其与 \(\mathcal K_g\) 不交。

这证明了 [BLP 刊本 Corollary 4.2，第 19 页](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19) 在本文曲面上的结论。[Lean 主证明](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/LowModeRegularity.lean) 和[类型核对](verification/final/LowModeAudit.log)针对连通曲面。旧登记只要求非空。去掉连通性可逐分支作纸面推导，尚未写成统一的 Lean 实例。未处理 Theorem 4.1 的一般带势方程。附记 Lemma 5.2 给出的另一种直接分部积分证明也没有逐行翻译。

## 从实分布到任意底面边缘

在[双轨道论证](no-width-rigidity.md)选出的同一残余集上，任意不变、没有负模的复分布，在共轭区域光滑。局部首积分定理给出一个常值胚，单侧传播使之处处常值。不可定向时在连通双盖上取局部分支。若两支不同，在值域分离的小球内轨道端点只能保留分支。若两支处处相同，端点条件自动成立。这里没有要求盖上的分布本身具有换层对称性。

设两个实不变分布差为 \(h\)，且 \(h_0=h_1=0\)。截断公式给出 \(Xh^+=0\)。由上段 \(h^+\) 常值，而零模为零，所以 \(h^+=0\)。实性给出 \(h=h^++\overline{h^+}=0\)。[形式化实现](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/DistributionRigidity.lean)对 \(\ell+h\) 使用项目已有的正频完成，先使零模归一，再用实部重构。若分布还满足反向不变，第一模自动为零，零模只作用在测试的纤维平均上，故投影即能确定它。

特别地，对同一泛型度量，任给底面概率 \(\rho\)，流不变、反向不变且投影为 \(\rho\) 的概率**至多一个**。不可定向时等权提升两个待比较的概率，它们的投影是同一 \(\rho\) 的等权提升，可在盖上比较后推回。整个可逆不变概率空间弱紧，推前连续，目标 Hausdorff，故投影为到闭像的同胚。没有主张每个 \(\rho\) 都能实现。归一化面积已有 \(\ell\) 作原像。由此得到 [`theorem13_via_distributions`](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/NoWidth/Distributions.lean)。该推论与直接的 `theorem13_alternative` 共用动力学引理。两者都无需先假定存在底面等分布序列。

