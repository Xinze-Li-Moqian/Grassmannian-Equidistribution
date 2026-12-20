# Theorem 1.3 的原始文献、适用条件与两项进一步约化

本文按当前稿件 `thm:rigidity` 及既有 `Target13` 核查。页码优先采用正式刊本。若只查到预印本正文，则另标版本和 PDF 页码。下文的数学推导与项目的 Lean 验收分开，文献本身不能消除 `sorryAx`。

## 最终核查与初审的区别

本文件保留对候选证明的初步文献核查及几种补充推导。实际验收采用更弱的依赖。底面序列分支仅保留 Li–Staffa 曲面测地线等分布定理，非退化近似和光滑性已在项目内独立处理。请连同 `source-interface-review.md` 阅读。该文另列 Liu–Liu 预印本的度量拓扑、参数端点和长度截断等问题。本文引用该预印本时均按通常的光滑拓扑理解，两条主路线都不使用它。

## 候选证明的初审结论

在闭连通光滑曲面上，替代证明在数学上成立。建议以 [Li–Staffa, Theorem 1.1](https://arxiv.org/pdf/2205.13694v3#page=1)、[Anosov, §2, Theorem 1](https://www.mathnet.ru/eng/im1639) 和 [Bohr–Lefeuvre–Paternain, Corollary 4.2](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19) 作为最易逐一核对的三个外部输入。三者分别给出底面等分布、各正周期非退化和正频部分在 \(\mathcal K_g\) 上光滑。Anosov 此处是作者姓名，全篇不需要 Anosov 型流。

还可表述一个更弱的固定度量判据。若 \(\mathcal K_g\) 的某个非空开片中，**有某个非退化正周期的向量**稠密，即可推出唯一性。即使底面不可定向，也不必对这些周期的二次返回再作假设。第 4 节给出两种双盖证明。由此 [Liu–Liu, Theorem 1.2](https://arxiv.org/pdf/2206.15152v3#page=3) 的带权非退化有限和可同时提供前两项的实际用途。第 6 节给出独立于波前集的光滑证明，可代替 BLP 在此的应用。两项约化各自成立。若采用两项且保留正式稿 §3 的分布论证，列出的三个深层输入在纸面上可减至Liu–Liu 的一个预印本定理。若 Lean 仍通过既有的支撑定理或泛型 jet 定理取得数据，实际公理闭包依然包含相应的外部陈述。

## 1. 先把三条等分布断言分清

### 1.1 Li–Staffa

X. Li 与 B. Staffa 的论文发表于 [Trans. Amer. Math. Soc. 376 (2023), 8825–8855](https://doi.org/10.1090/tran/9028)。原文核对采用 [arXiv:2205.13694v3，第 1–2 页](https://arxiv.org/pdf/2205.13694v3#page=1)，[版本记录](https://arxiv.org/abs/2205.13694) 标明已接收。这里未将预印本的页码套用到期刊 PDF。

Theorem 1.1 是闭二流形的 \(C^\infty\) Baire 泛型度量结论，不限可定向性或曲率符号。**同一序列**适用于每个光滑实底函数。第 \(N\) 项平均为前 \(N\) 条曲线的积分总和除以长度总和，恰是本文 \(\pi_\#\mu_N\) 的测试值。概率的总质量为一，用一致逼近从光滑测试扩至连续测试时，对测试误差的总估计为 \(2\|f-f_\epsilon\|_\infty\)。该定理的陈述未附带所有返回的非退化性。

[同页 Remark 1.3](https://arxiv.org/pdf/2205.13694v3#page=2) 所称每个开集都有精确极限，不能按字面用。可取一个包含序列全部曲线像且面积小于曲面总面积一半的开集，因为可数条光滑曲线的并是面积零集。每个前缀在该开集中的长度占比却都是 1。对边界零测的集合才有一般的等式。本论证只需要 Portmanteau 的开集下界。

项目 `External/LiStaffa.lean` 的 `externalLiStaffa` 与光滑实测试版本吻合，标记周期可取多重走行。`Paper/Preliminaries/GenericBase.lean` 的 `genericBase` 调用 `extendTests` 处理连续测试。外部声明允许非连通非空曲面。若将文献的曲面约定读成连通，可逐分支应用后用长度配比的有限块交错。紧流形的分支开且仅有限个，度量空间分解为各分支度量空间的有限乘积，每个分支上残余集的逆像仍残余。各块先按分支面积比例匹配总长，再重复整块以控制不完整前缀，具体做法见下文。`Target13` 明确假设连通。

### 1.2 Liu–Liu 的有限正和

H. Liu 与 L. Liu 的 [arXiv:2206.15152v3](https://arxiv.org/abs/2206.15152v3) 修订于 2025 年 7 月 6 日。这里核对的是该版。未确认独立的正式刊本。[第 3 页 Theorem 1.2](https://arxiv.org/pdf/2206.15152v3#page=3) 在所有闭曲面上对 \(C^\infty\) 泛型黎曼度量断言存在非退化黎曼 1-currents \(C_N\)，满足底函数测试的收敛。此处 current 指**带参数闭测地线的有限正实线性组合**，与本文 §5 的无向端点对测度属于不同空间。原文相应定义和证明如下。

| 定位 | 核查结果 |
|---|---|
| [第 3 页定理前后](https://arxiv.org/pdf/2206.15152v3#page=3) | 底面只要求闭曲面，原文在定理后明说覆盖所有闭曲面。指标 \(N\) 表示一组有限和，同一组序列对全部 \(f\in C^\infty(M,\mathbb R)\) 有效。 |
| [第 5 页 §2.1](https://arxiv.org/pdf/2206.15152v3#page=5) | 接触三流形 \(Y\) 定向，\(P_\gamma=D\varphi_T{\rvert}_{\ker\lambda}\)，\(T\) 为给定的 Reeb 周期。 |
| [第 7 页式 (2.6)](https://arxiv.org/pdf/2206.15152v3#page=7) | 作用在单位余切丛上的 1-形式时，用相应 Reeb 轨道积分，再按正权相加。 |
| [第 9–10 页 Proposition 2.5(3)–(8)](https://arxiv.org/pdf/2206.15152v3#page=9) | Legendre 变换共轭测地流与 Reeb 流，周期等于长度，\((f\circ\pi)\lambda_g\) 的轨道积分为 \(\int_\gamma f\,ds_g\)，接触体积推至底面为 \(2\pi\,d\mathrm A_g\)。 |
| [第 10 页式 (2.13) 前后](https://arxiv.org/pdf/2206.15152v3#page=10) | 一条轨道非退化的含义为其 \(P_\gamma\) 无特征值 1。一组有限和非退化要求其中每条轨道如此。所有闭测地线均非退化的度量另称 bumpy。 |
| [第 23–25 页 Lemma 4.2 末与 §4.2](https://arxiv.org/pdf/2206.15152v3#page=23) | 对有限测试先取得非退化有限和，再用开稠密集交和测试稠密性。选稠密测试族时可将常数 1 放在首项，这保证一致质量界。 |

**不可定向情形。** 定向的是 \(Y=S_g^*M\)。其全局接触形式 \(\lambda_g\) 使 \(\lambda_g\wedge d\lambda_g\) 处处非零，给出定向。底面面积应读成密度。原文[第 8 页式 (2.11)](https://arxiv.org/pdf/2206.15152v3#page=8) 的底面“体积形式”写法在不可定向底面上须如此理解。可在局部正交余标架中写 \(\lambda_g=\cos\theta\,e^1+\sin\theta\,e^2\)。作为正密度，接触体积正好是 \(d\mathrm A_g\,|d\theta|\)。反向换架同时改变底坐标和角坐标的取向。用单位分解逐片积分得到上述 \(2\pi\) 因子。原文扰动用的横向标架在一小段上选取，见[第 12–13 页](https://arxiv.org/pdf/2206.15152v3#page=12)。沿闭 Reeb 轨道的接触平面是辛向量丛，在圆周上可平凡化，不需底面上存在周期法向量场。此处核实的是定理适用条件及相应归一化，未独立重证 ECH 体积定理和全部参数横截性定理。

**非退化的准确含义。** Reeb 流保持接触形式，故接触平面不变并投影同构至 \(T_zS^gM/\mathbb RX(z)\)。变时回归的导数多出的 \(X\,d\tau\) 在商上消失。这给出刘刘所用的 \(P_\gamma\) 与局部横截盘线性化的共轭。改变起点将矩阵共轭，反向则与逆矩阵共轭，二者均保持无乘子 1 的条件。一个标记若非本原，其给定周期非退化便推出相应本原周期非退化，逆推不成立。测试只含底函数，可以把同一几何轨道的逆向、重数和多次出现合并到本原轨道的正权中。此处理也可避免在对若干几何像取互不相交的扰动小段时误将同一轨道的反向视为另一条几何像，参见[第 15 页 Lemma 3.2 的证明](https://arxiv.org/pdf/2206.15152v3#page=15)。

**转换到本稿。** 写 \(C_N=\sum_j a_{Nj}\gamma_{Nj}\)，其中 \(a_{Nj}>0\)。令 \(\nu_\gamma\) 为本稿的对称轨道测度，质量是整个标记周期。设
\[
 m_N=\sum_j a_{Nj}\mathrm L_g(\gamma_{Nj})=C_N(\lambda_g),
 \qquad \rho_N=m_N^{-1}\sum_j a_{Nj}\nu_{\gamma_{Nj}}.
\]
常数测试得 \(m_N\to 2\pi\mathrm A_g>0\)。另一底函数测试给出
\[
 \int f\,d(\pi_\#\rho_N)=\frac{C_N((f\circ\pi)\lambda_g)}{C_N(\lambda_g)}
 \longrightarrow \frac{1}{\mathrm A_g}\int_M f\,d\mathrm A_g .
\]
这已足以取弱极限。所需的第二个定理结论是对任意满足条件的序列作推论，故中间并无需由这些有限和再次构造逐前缀等分布序列。

### 1.3 Liu–Liu 的逐前缀结论及读法

[第 4 页 Theorem 1.4 和 Remark 1.1](https://arxiv.org/pdf/2206.15152v3#page=4) 给出非退化闭测地线的前缀序列。专项笔记将该定理定位到第 3 页，应校至第 4 页。第 3 页是 Theorem 1.2。

审查[第 25 页 Claim 1](https://arxiv.org/pdf/2206.15152v3#page=25)与[第 26 页 §4.4 末段](https://arxiv.org/pdf/2206.15152v3#page=26)时有两处应补足。整块末端的收敛单独不能控制任意前缀。把权重放到一次更长的迭代中也不能由原周期非退化推出该迭代非退化。第 1.2 小节直接使用有限和，可完全避开这两点。若需要 Theorem 1.4 的形式，可以补如下标准论证。

将每个归一化有限和的正系数作有理逼近，使相应底面概率在全变差范数中的误差小于 \(1/n\)。有限多个长度都正，分子分母同时连续，故可做到。通分给出第 \(n\) 个有限块，重复列出原给定周期的曲线若干次，保留每一项的非退化性。记一块总长度为 \(L_n>0\)。预先知道所有 \(L_n\) 后，递归选择第 \(n\) 块的整块重复次数，使其末端累计长度 \(T_n\ge n(1+L_{n+1})\)。按完整块结束的任一前缀是已收敛块概率的长度加权平均，固定早期块的占比趋零。在第 \(n+1\) 组中，最多剩余一个不完整块，对测试 \(f\) 造成的误差不超过 \(2\|f\|_\infty L_{n+1}/T_n\to0\)。这一步只用 Theorem 1.2。

## 2. Bumpy 度量的原始结论与所需的线性代数

**原始出处。** R. Abraham, *Bumpy metrics*, Proc. Sympos. Pure Math. XIV (1970), 1–3，是早期预告。这里只核实了 [Anosov 的文献说明和历史评述](https://www.mathnet.ru/eng/im1639)，未取得 Abraham 原文的可靠公开扫描，不以该预告承担完整证明。直接可核的是 D. V. Anosov, *On generic properties of closed geodesics*，[俄文原本 §2 Theorem 1，第 678 页](https://www.mathnet.ru/eng/im1639)，[英译 Math. USSR-Izv. 21 (1983), 1–29，第 4 页](https://www.mathnet.ru/eng/im1639)，[正式 DOI](https://doi.org/10.1070/IM1983v021n01ABEH001637)。若 Math-Net 临时链接失效，可从[原文索引](https://www.mathnet.ru/eng/im1639)点英文或俄文 PDF。

在闭光滑流形上的 \(C^r\) 黎曼度量空间，\(2\le r\le\infty\)，bumpy 度量形成稠密 \(G_\delta\)。定理紧前说明所有倍数均在量词之中。作者的 \(SM\) 是正射线丛，按 \(g\) 取单位代表与 \(S^gM\) 光滑共轭。注意在全 \(TM\) 上说“特征值 1 的代数重数为一”会错，必须在单位能量层上说。原文无可定向性要求。该定理直接包括 \(C^\infty\) 拓扑，无需把 \(C^r\) 残余集强行限制到光滑子空间。

**另一可核证明。** L. Biliotti、M. A. Javaloyes、P. Piccione, [On the semi-Riemannian bumpy metric theorem](https://doi.org/10.1112/jlms/jdq099)。这里按 [arXiv:0907.4022，第 1、3 页](https://arxiv.org/pdf/0907.4022#page=1)、[Theorem 3.14，第 12 页](https://arxiv.org/pdf/0907.4022#page=12) 及 [Appendix B，第 15–16 页](https://arxiv.org/pdf/0907.4022#page=15) 核实。取 index \(i=0\) 得黎曼情形。有限正则性结论在 Theorem 3.14，光滑拓扑另经 Appendix B 的能量截断论证。其非退化性等价于周期 Jacobi 场只有速度的常数倍。切向分量仿射且周期，故为常数。法向 Jacobi 场及其协变导数构成横截变分初值，周期边界条件正是线性化回归固定该初值。单侧轨道的比较在首末同一实际切空间进行，平行标架末端的反号不能略去。

**线性条件。** 令 \(Y=S^gM\)，\(\varphi_T^g z=z\)，\(T>0\)，\(L=D_z\varphi_T^g\)。在 \(T_zY=\mathbb RX(z)\oplus T_z\Sigma\) 中 \(LX=X\)。商算子 \(\overline L\) 作用于 \(T_zY/\mathbb RX(z)\)。若 \(\Phi\) 表示在时间 \(T\) 附近击中 \(\Sigma\) 的回归芽，链式法则给
\[
 D_z\Phi(\xi)=L\xi+X(z)\,d\tau_z(\xi).
\]
横截性给隐函数定理所需的非零时间导数。可缩小起始盘保证终点在同一截面坐标内，\(T\) 可以是任一正周期。故 \(D_z\Phi\) 与 \(\overline L\) 共轭。以下四项等价。
\[
 \begin{aligned}
 &1\text{ 是 }L\text{ 的代数单特征值}\\
 &\iff 1\notin\operatorname{spec}(\overline L)
 \iff D_z\Phi-I\text{ 可逆}\\
 &\iff (L-I)T_zY+\mathbb RX(z)=T_zY.
 \end{aligned}
\]
第一步由分块上三角矩阵的特征多项式，最后一步由商映射的满射性得出。[英译 §4(a)，第 10 页，式 (8) 后](https://www.mathnet.ru/eng/im1639) 将最后一式写成 \((w,t)\mapsto(w,\varphi_t w)\) 对对角线的横截性，明确允许非最小周期。

在此可直接对 \(u\circ\varphi_T^g=u\) 取微分，得
\[
 du_z\circ(L-I)=0,\qquad du_z(X)=0.
\]
由末一条件即得 \(du_z=0\)。这是研究稿的横截盘计算的等价表述，复值函数一律取实微分。只说 \(L\) 的不动向量是流方向在一般流中不够，这遗漏了广义特征向量。对测地流可另用不变的接触平面作补空间。

## 3. 稠密性输入的最弱读法

取 \(\mathscr D\) 为所选标记周期的向量、它们的全部流移和反向。假设有一列概率 \(\rho_N\) 由这些标记周期的对称轨道测度正加权再归一化，且 \(\pi_\#\rho_N\) 趋于归一化面积。它既包括 Li–Staffa 的前缀概率，也包括 §1.2 的有限和。每项在流与反向下均不变。取一个弱聚点 \(\rho\)，由当前 Lemma 2.5 的固定度量部分，\(\rho\in\mathcal P_g\)。Proposition 3.1 给 \(\mathcal K_g\subset\operatorname{supp}\rho\)，而各 \(\rho_N\) 支撑在同一闭集 \(\overline{\mathscr D}\)，故
\[
 \mathcal K_g\subset\operatorname{supp}\rho\subset\overline{\mathscr D}.
\]
等价地，每个相交开片在该收敛子列上最终具有正质量。此处无需知道 \(\rho=\bar\mu_g\)。此后任取 \(\mu\in\mathcal P_g\)，无需将它实现为序列聚点。未调用本稿 1.1、1.2 或 1.3。专项笔记 `shortcut-orbits.md` 针对无共轭点或无焦点情形，未用在这条链上。

若在固定横截盘上取稠密性，必须先在流盒内作投影。对横截盘内任意开片 \(B\)，饱和为短流管 \(\bigcup_{|s|<\epsilon}\varphi_sB\) 是开集，遇到 \(\mathscr D\) 后沿短时间移回 \(B\)。被移的点保留同一标记周期，商导数由时间平移共轭。不能将环境稠密集合与余维一盘直接相交。原 `research/lean/PeriodicRigidity.lean` 的 `periodic_dense` 仅保留正周期的存在，`local_constancy` 通过 `RegularReturns` 要求截面附近每个周期点至少有一次非退化返回。若要只用刘刘的序列，须让稠密集合本身携带标记非退化周期，或用此集合代替该处所有周期点的谓词。

## 4. 定向双盖与必要的周期条件

记 \(\Pi:\widehat Y\to Y\) 为定向双盖诱导的单位切丛覆盖。局部等距保持完整测地线上的 Jacobi 初值问题，故 \(\widehat K=\mathcal K_{\hat g}=\Pi^{-1}(\mathcal K_g)\)。两层的流和反向都把每个二点原像双射到相应原像。按当前 Lemma 3.5 等权提升概率，归一化面积和 Liouville 概率的分母同时加倍，下降时 \(\Pi_\#\widehat\mu=\mu\)、\(\Pi_\#\bar\mu_{\hat g}=\bar\mu_g\)。不可假定上层度量在上层任意泛型集中。

### 4.1 通过所有迭代提升

若楼下所有正周期均非退化，取标记周期 \(T\)。时间 \(T\) 在二点原像中或固定或交换，所以 \(2T\) 保证闭合，但不一定最小。局部微分同胚将楼上的 \(2T\) 时间导数和楼下的 \(2T\) 时间导数共轭，流方向也对应。于是上层标记非退化。开片投影是开片，楼下周期向量稠密给楼上稠密。不必先证明每条提升的整序列仍等分布。

若仅知 \(T\) 非退化，不能自动断言其二次返回也非退化。实际反例如下。取窄 Möbius 带
\[
 g=dx^2+\cos^2 x\,dy^2,\qquad (x,y+2\pi)\sim(-x,y).
\]
在核心附近保留这个度量，用单位分解把它延到含该带的闭不可定向曲面。核心 \(x=0\) 为长度 \(2\pi\) 的单侧闭测地线。曲率为 1，法向 Jacobi 方程 \(w''+w=0\) 的基解矩阵经过 \(2\pi\) 为 \(I\)，粘合把法向初值和导数同时变号，楼下横向回归为 \(-I\)。其二次返回、也是上层最小周期 \(4\pi\) 的回归，线性化为 \(I\)。沿线在 \(0,\pi\) 有共轭对，故此反例就在 \(\mathcal K_g\) 内。它排除从单点单周期直接传非退化的推理，不排除下面的稠密性论证。

### 4.2 双层对称多项式

以下是独立的约化，仅需楼下非退化标记向量在某非空开片 \(U\subset\mathcal K_g\) 稠密。任取楼上 \(\widehat K\) 的复值 \(C^1\) 流不变量 \(u\)。例如对任一楼上的 admissible measure 用正频部分即可。对 \(y\in\mathcal K_g\) 记 \(\Pi^{-1}(y)=\{z_1,z_2\}\)，设
\[
 A(y)=u(z_1)+u(z_2),\qquad B(y)=u(z_1)u(z_2).
\]
二者在覆盖图上 \(C^1\)，换层不改变值，故是楼下全 \(\mathcal K_g\) 上的函数。流把原像双射到原像，因而保持 \(A,B\)。即使轨道中途离开 \(U\)，这两个函数在整条 \(\mathcal K_g\) 轨道上仍有定义。由 §2 对**楼下标记周期**运算，\(dA=dB=0\) 在 \(U\) 的稠密子集上成立，于是处处成立。取小而连通且均匀覆盖的开片 \(U_0\subset U\)，在其上 \(A,B\) 都常值。在每个提升片上 \(u\) 只能取常系数多项式
\[
 w^2-Aw+B
\]
的至多两个根。连续函数将连通片映到有限集，因而常值。根重合也无妨。此处先用光滑代表才作乘积，从未相乘两个任意分布。只要一个开片上的常值即可使用单侧 Fourier 延拓。此论证也适用于任意有限覆盖，将 \(A,B\) 换成全部初等对称函数。

### 4.3 不用乘积的换层论证

令 \(\tau\) 为换层对合，\(v=u-u\circ\tau\)。平方 \(v^2\) 与和 \(u+u\circ\tau\) 都可下降。若希望连平方也不用，可将 §3 中稠密的**标记对** \((y,T)\) 按时间 \(T\) 在两层上固定或交换分类。两类投影可重叠，不要求给每个 \(y\) 选唯一的周期。

- 若固定型在 \(U\) 稠密，提升后的向量在 \(\Pi^{-1}U\) 稠密且同一时间非退化。故 \(du=0\) 在 \(\Pi^{-1}U\) 上成立。
- 否则在固定型闭包的补中取非空小开片 \(U_0\subset U\)。交换型在 \(U_0\) 稠密，\(u(\tau z)=u(\widehat\varphi_T z)=u(z)\) 在对应原像上成立。连续性给 \(v=0\) 于 \(\Pi^{-1}U_0\)。此时 \(u=A\circ\Pi/2\) 在该片上成立。全局定义的和 \(A\) 由楼下计算为局部常值，故 \(u\) 亦然。

对某个给定的可能换层周期，不曾将楼上返回的导数误认成楼下的一次返回。两种证明均不需证明 \(u\circ\tau=\bar u\)，因此也适用于上层任意可容许测度。

## 5. BLP 正则性的逐项核验

J. Bohr、T. Lefeuvre、G. P. Paternain, [*Invariant distributions and the transport twistor space of closed surfaces*, J. London Math. Soc. (2) 109 (2024), e12894](https://doi.org/10.1112/jlms.12894)。[正式版第 18 页 Theorem 4.1](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=18) 的一般形式有衰减项。这里取衰减项为零。[正式版第 19 页 Corollary 4.2](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19) 对应 [arXiv:2301.07391v3 第 17 页](https://arxiv.org/pdf/2301.07391v3#page=17)。

| 原条件或结论 | 对本文的核对 |
|---|---|
| 闭定向黎曼曲面 | 度量光滑即可。不可定向时先转到定向双盖。无需 Liouville 遍历性、解析性、无共轭点假设或曲率符号。 |
| 分布、垂直旋转与模式 | [刊本 §§2.1.1–2.1.2，第 8–9 页](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=8) 取 \(H=[V,X]\)、\(\eta_\pm=(X\mp iH)/2\) 与 \(\Omega_k=\ker(V-ik)\)。原文按复正交投影配对，测试写 \(k\) 模。本文取复双线性配对，利用 \(\overline{P_k\bar\psi}=P_{-k}\psi\) 改为负指标。 |
| \(Xw=0\) | 先用稿件 §3.3 得 \(XF=0\) 和 \(Xu=0\)，\(F=1+2u\)。测度相对归一化 Liouville 正密度识别为标量分布。常数倍归一化不影响光滑性或弱输运。 |
| \(w_0,w_1\) 光滑 | 推前给 \(\mu_0=1\)，反向使所有奇模式消失。取 \(w=F\) 时为 \(1,0\)，取 \(w=u\) 时为 \(0,0\)。这在整丛成立。若分别用于实部和虚部，\(u_{-1}=0\) 也成立，故二者低模都光滑。对任意复分布，拆实虚不能只凭 \(w_1\) 光滑。 |
| 奇异支撑的描述 | 若 \(z\) 在奇异支撑，则由它决定的完整测地线无共轭对。原文证明用沿完整线从不为零的法向 Jacobi 解。所排除的共轭对不要求一端时刻为零。这与 `Geometry/Jacobi/ConjugatePoints.lean` 完全一致。 |

因此 \(u\) 在整个开集 \(\mathcal K_g\) 上有唯一光滑代表。局部代表在交叠处相同，由光滑正密度的满支撑和测试唯一性可知。弱方程在那里给出光滑函数 \(Xu\) 对全部紧支光滑测试为零，故它逐点为零。沿整条留在开集内的流轨积分即得逐点不变性，随后才限制到截面。

### 5.1 原证明中一个可独立修正的核公式

[刊本第 18 页式 (4.2)](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=18) 把纤维 Szegő 投影的核波前集写在整个 \(SM\) 的对角线上。按通常的 Schwartz 核理解，此式遗漏同底点、不同角度的水平方向。[所引 Guillarmou, Lemma 3.10，预印本第 25 页](https://arxiv.org/pdf/1408.4732#page=25) 的证明中可看到相应局部卷积核。以非负模为例，略去光滑非零密度因子，该核为
\[
 \delta(x-x')\frac{1}{2\pi}\sum_{k\ge0}e^{ik(\theta-\theta')}.
\]
当 \(\theta\ne\theta'\) 时，角向因子是光滑非零的 \([2\pi(1-e^{i(\theta-\theta')})]^{-1}\)，底点的 delta 仍保留波前
\[
 (x,\theta;\xi,0\,;\ x,\theta';-\xi,0),\quad \xi\ne0.
\]
这些方向的输出垂直分量都为零。对角上的输出垂直分量非负。因此实际需要的 (4.3) 包含关系保持成立。以下独立证明直接推出所用推论，不需要式 (4.2) 的对角等式。这是对引用中间写法的核查，不构成对 Corollary 4.2 的反例。

### 5.2 既有 Lean 论证的数据流

- `Analysis/Fourier/Tests/Functional.lean` 以光滑测试上的复线性与按图各阶一致趋零的序列连续性定义 `IsDistribution`。在紧流形的 Fréchet 测试空间，此即连续线性分布。`Tests/Transport.lean` 的 `HasMode` 通过 `dualMode` 测负指标，`WeakFirstIntegral` 为 \(w(X\psi)=0\)，`singularSupport` 是没有相对所给密度的光滑代表的点集。
- `External/SingularSupport.lean` 的 `externalSingularSupport` 要求上述分布与弱不变性，两个光滑函数分别代表第 0、1 模，结论为奇异支撑闭、流不变、其中每点的完整线无共轭对。声明允许任意复分布，原样对应刊本推论。原文件有未证占位。
- `Paper/Theorem_1_3/Lemma_3_1/Regularity.lean` 的 `regular` 第 207–232 行用 `positiveModes` 得到的局部变量 `u` 对应论文的 \(F\)，低模式 \(1,0\)。它只取外部结论的 `.2.2`。继而取 \(W=\mathcal K_g\setminus\operatorname{supp}\mu\)，拼接代表，推出弱方程的逐点版本。此定理另有缺口假设 \(z\notin\operatorname{supp}\mu\)，不能直接用它替代新证明中全 \(\mathcal K_g\) 的正则性。
- 原 `Lemma_3_1/Proof.lean` 的 `supportInclusion` 经 `regular`、`positiveJacobi` 和 `positiveJacobiSolutions` 使用这项外部输入。当前正式稿 Proposition 3.1 已改用直接对测试函数的三时刻论证。要从实际 Lean 闭包消去 BLP，既要在新证明中取得光滑性，还要确保所用的支撑证明也绕过或证明这项输入。以同一内部光滑引理服务两处即可。若只在新证明的光滑步骤移除旧调用，原支撑定理仍会将它带回。

## 6. 用光滑 Fourier 估计独立证明所需正则性

以下推导适用于任意有限阶的单侧分布。它比仅用 \(|a_k|\le1\) 的测度版略广，还能恢复上述 BLP 推论。

**双侧变单侧。** 对 \(Xw=0\)、\(w_0,w_1\) 光滑的任意复分布，令
\[
 w^+=\sum_{k\ge1}w_k,\qquad w^-=w-w^+ .
\]
稿件 Lemma 3.7 的移频公式直接给
\[
 Xw^+=\eta_-w_1-\eta_+w_0,\qquad Xw^-=-Xw^+ .
\]
左式右边第一项在第 0 模，第二项在第 1 模。故两部分的输运导数均光滑。对 \(w^-\) 取复共轭即可也变成非负模。因而只要处理 \(h\) 为非负模且 \(Xh\) 光滑的情形。这个约化从头至尾只需第 0、1 模，不用对 \(w_{-1}\) 作额外假设。

**光滑波前集证明。** 单侧性给 \(\mathrm{WF}(h)\subseteq\{\xi(V)\ge0\}\)。这是角向分部积分的直接推论，见下段。有限时间内 \((\varphi_t)^*h-h=\int_0^t(\varphi_s)^*(Xh)\,ds\) 光滑，故波前集按余切提升双向不变。流盒里从 \(h\) 减去 \(Xh\) 的局部光滑原函数后，剩下的分布与流时间无关，故波前满足 \(\xi(X)=0\)。若 \(z\in\mathcal K_g\) 上有非零波前方向，稿件 Lemmas 3.3–3.4 给出某时刻 \(t\) 满足
\[
 \xi\big((D_z\varphi_t)^{-1}V(\varphi_tz)\big)<0.
\]
搬运后的波前方向便违背单侧性。因此 \(h\) 在 \(\mathcal K_g\) 光滑。这个证明需要通常的光滑波前集在微分同胚下的变换律和与奇异支撑的关系，不用解析波前集或一般传播奇性定理。

**完全不用波前集的版本。** 设 \(z\in\mathcal K_g\)，在 \(z\) 处取固定流盒 \(q=(r,x)\)，\(X=\partial_r\)，横坐标 \(x\in\mathbb R^2\)。在盒内减去 \(Xh\) 的一个光滑时间原函数 \(b\) 后，\(h-b=f(x)\) 在分布意义下成立。归一化 Liouville 密度可写成 \(a(x)\,dr\,dx\)，\(a>0\) 光滑。取 \(\int\alpha=1\) 的紧支光滑时间截断和在 \(x(z)\) 附近为一的紧支光滑 \(\chi\)。令
\[
 \psi_\xi=\alpha(r)\chi(x)e^{-i\langle\xi,x\rangle},\qquad B(r,x)=\alpha(r)\chi(x).
\]
则 \(\widehat{\chi af}(\xi)=\langle h,\psi_\xi\rangle+O_N((1+|\xi|)^{-N})\)，误差来自局部光滑项。又可把 \(\psi_\xi\) 换为 \(\psi_\xi\circ\varphi_{-t}\) 而仅产生同样迅速衰减的误差，因为时间平移改变 \(h\) 的量光滑。只使用固定的三个时间，故误差可一致控制。

对每个单位横向协向量 \(\omega\)，\((dx_z)^*\omega\) 非零且灭流方向。由三时刻关系在三个 \(t\) 中选一个使 \(\langle\omega,\partial_\theta x_t\rangle\) 严格负，其中 \((r_t,x_t)=q\circ\varphi_{-t}\)。在单位圆上先取三个数的最小值再取最大值，得统一上界 \(-2c<0\)。同时缩小原盒，使每个时间搬运后的支撑紧含于一个角矩形，且对应方向满足该矩形内上界 \(-c\)。固定 \(\xi\ne0\) 时按 \(\omega=\xi/|\xi|\) 选择 \(t\)，不再依赖角模 \(k\)。

由单侧性和双线性配对，
\[
 \langle h,\psi_\xi\circ\varphi_{-t}\rangle
 =\sum_{k\ge0}\langle h,P_{-k}(\psi_\xi\circ\varphi_{-t})\rangle.
\]
在搬运后的局部底坐标 \(y\) 和输出角 \(\vartheta\) 中，测试的 \(-k\) 模为
\[
 e^{-ik\vartheta}\int B(r_t(y,\theta),x_t(y,\theta))\,
 e^{i(k\theta-\langle\xi,x_t(y,\theta)\rangle)}\,\frac{d\theta}{2\pi}.
\]
设 \(\lambda=k+|\xi|\)，\(|\xi|\ge1\)。相位除以 \(\lambda\) 后对 \(\theta\) 的导数至少是 \(\min(1,c)\)，各固定阶导数统一有界。先对 \(y,\vartheta\) 求总计至多 \(m\) 阶导数，产生的代价至多 \(C_m\lambda^m\)。再按 \(\theta\) 分部积分 \(N\) 次，每次得到 \(\lambda^{-1}\)，无边界项。所得模在输出角上覆盖整个纤维，但底支撑仍紧含在原底图。用有限图换坐标即得
\[
 \|P_{-k}(\psi_\xi\circ\varphi_{-t})\|_{C^m}\le C_{N,m}(k+|\xi|)^{m-N}.
\]
同样估计直接给上文单侧波前断言，只需在 \(\xi(V)<0\) 的角坐标锥内取 \(t=0\)，用全三维 Fourier 相位代替横向相位。

取 \(m\) 为紧流形上 \(h\) 的分布阶数。只要 \(N>m+1\)，上式求和得 \(O_{N,m}((1+|\xi|)^{m+1-N})\)。可任取 \(N\)，故 \(\chi af\) 的 Fourier 变换迅速衰减。由反演得 \(f\) 在所选小片光滑。这样直接证明整个 Corollary 4.2 中共轭方向的光滑性。奇异支撑闭由定义可知，流不变由分布不变和流是微分同胚可知。

## 7. Contreras 的原文与项目 `externalGenericJets`

G. Contreras, [*Geodesic flows with positive topological entropy, twist maps and hyperbolicity*, Ann. of Math. (2) 172 (2010), 761–808](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf)。本条需合读三处，单引最初的 Theorem C(i) 不足以看出 \(G_0\) 的具体条件。

1. [第 763–764 页，PDF 第 4–5 页](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=4) 说明文中的轨道退化约定包含所有单位根，异宿一词涵盖两端相同的情形。Theorem C(i) 指定 \(4\le k\le\infty\) 的 \(C^k\) 度量空间内残余性。这里的 (ii) 与新证明无关。
2. [第 767–768 页，PDF 第 8–9 页](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=8) 的 Theorem 2.1 及其后说明处理不变开稠密 jet 条件及横截性，允许用可数交和高阶到低阶截断。式 (3)、(4) 给出四阶非共振、中心辛坐标和三阶正规形。
3. [第 769–770 页，PDF 第 10–11 页](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=10) 的 \(Q\) 是三阶 jet 条件，要求互异乘子、单位圆部分满足式 (3)、扭转矩阵行列式非零。重述的 Theorem C 明确把全部重复走行纳入 \(G_0\)。原文将较高阶 jet 写成属于 \(Q\) 的地方，应由前述截断读成其三阶部分属于 \(Q\)。无底流形定向要求。

### 7.1 各字段的责任范围

| `External/GenericJets.lean` | 原文支撑及需补的翻译 |
|---|---|
| 第 30–48、97–108 行 | \(n>0,\dim M=n+1,4\le r\le\infty\)。坐标系数的有限阶紧集一致邻域给出通常度量拓扑，紧流形可由有限图覆盖。在非连通情形逐个有限分支取乘积即可。`SelectGenericJets.lean` 的第 42–164 行处理项目实际采用的光滑拓扑。 |
| 第 49–59 行 | `sectionReturn` 要求以完整单位速测地线族描述截面和指定周期的返回，把流盒视为 \(E\times E\) 中秩 \(2n+1\) 的参数化。标准流盒、横截击中时间和测地线初值唯一性给出对应的函数芽。紧性给完整性。`eigen` 是复特征向量分实虚部的实矩阵方程。 |
| 第 60–77 行 | `centerForm` 的右端为 \(\sum dy_i\wedge dx_i\)，与原式 (4) 前的符号相符。`jetQ` 指定 \(2n\) 个不同复特征值，非共振指数满足 \(1\le\sum\lvert\nu_i\rvert\le4\)。矩阵 \(\beta\) 采用以圈数为单位的角度，指数含 \(2\pi i\)。若保持复方向，论文写成弧度与 \(I=\lvert z\rvert^2/2\) 则 \(b=4\pi\beta_{11}\)。为将 \(dy\wedge dx\) 改成 \(dx\wedge dy\) 而反射一轴时相应角度、系数变号，不改变非零性。双曲情形 \(q=0\)，空行列式为 1。 |
| 第 73–77 行 | `FlatJetThree` 只要求到三阶的导数相合。`F ∘ j` 与 `j ∘ G` 无须在整个邻域相等。`centerForm` 却要求邻域上精确的辛参数化。对于 \(n=1\) 的光滑椭圆返回，整个横截盘都是中心维数，Darboux 坐标和三阶正规形直接给出。 |
| 第 78–96 行 | `weak` 表示趋于整条紧轨道。`tangentBranch` 把一个切向量写成沿弱流形的曲线导数，还要求对所有正或负半时间统一接近参考轨道。原文直接断言两切平面的和。要转成该表示，可将交点沿流送入局部稳定片，在相位和收缩方向上取一条给定切向量的局部曲线，再沿固定有限时间运回。收缩方向在之后的半轨上一致衰减，微小相位改变的误差由紧集上有界的流速度控制，剩余的有界时间段由连续依赖处理。不稳定片用倒流。不能仅从逐点趋于周期轨道推出整条半轨一致接近。 |

**范围判断。** 引用中的 jet、横截性与所有迭代条件本身有出处。该 Lean 陈述还把流盒构造、坐标拓扑、弱流形局部参数化打包在一起，故将它称为逐字翻译并不准确。没有发现项目实际使用的光滑曲面特化存在数学矛盾。最低 \(r=4\) 时，度量产生 \(C^3\) 返回，不能从中未经证明再索取四阶导数。一般维数含部分中心方向时，直接取一个 \(C^3\) 中心流形、拉回二形式后再假设 Darboux 坐标 \(C^3\) 存在会遇到正则性损失的核查问题。可在局部单位余切能量面上用 \(x_0=0\) 截面解出 \(p_0\)，得到精确标准形式 \(\sum_{i\ge1}dp_i\wedge dx_i\)。在此选择有相同三阶 jet 的光滑辛映射作代表，对该代表取足够高的有限正则中心片和 Darboux 参数化。返回原 \(C^3\) 映射后仅保留三阶相合。若需证明光滑辛代表的存在，可先约去辛线性项。最低阶非线性齐次项 \(P_j\) 的辛条件给出 \(\iota_{P_j}\omega\) 闭，因而来自齐次 Hamiltonian。依次用 \(j=2,3\) 的局部 Hamiltonian 时间一映射消去该阶，逆向复合即得光滑代表。这些额外翻译仍须单独形式化。

### 7.2 新路线究竟需要什么

`Paper/Theorem_1_3/Proposition_4_4/GenericMetrics/SelectGenericJets.lean` 第 1018–1049 行调用参数 \(n=1,r=\infty\)。其中 `GenericJets g` 第一分量给全部标记的简单谱。在面积保持的二维截面上有乘子 1 就有重复乘子 1，因此仅利用第一分量已足以得到每个标记的 `g.NondegenerateReturn`。旧 `genericKupkaSmale` 还取得横截性、无单位根和动力学分类。新证明只需要上述非退化返回。**从大声明取投影不会在已编译证明的传递依赖中切除大声明。** 若入口仍经 `selectGenericJets`，应如实保留 `externalGenericJets`。换成明确列作条件的 Anosov 定理，或获得独立的不依赖旧声明的证明，才是对输入本身的缩减。

## 8. 一侧传播与最终逻辑检查

在定向丛上已知 \(u=c\) 于非空开片后，令 \(W\) 为 \(u-c\) 在分布意义下局部为零的开集。由不变性，\(W\) 流不变。对任意紧支在 \(W\) 的光滑测试 \(\psi\)，\(h(t)=\langle u-c,\psi\circ\exp(-tV)\rangle\) 在零附近开弧上消失，只含非负模。测试快速衰减和分布有限阶保证其 Fourier 级数绝对收敛。有限平移的零弧覆盖圆周，平移函数的乘积恒零。若最小非零模式为 \(k\)，有 \(m\) 个因子，则乘积第 \(mk\) 模只有一种贡献，是非零相位乘该系数的 \(m\) 次幂，矛盾。故所有旋转配对都为零，旋转后的测试穷尽相应开片的紧支光滑测试，于是 \(W\) 旋转不变。任意两底点可由测地线连接，前后各一次旋转给出整丛上的可达性。由零模决定 \(c=0\)，故 \(\mu=\bar\mu_g\)。从头到尾只要求一个小连通片，不假定 \(\mathcal K_g\) 连通。

最后，两个全度量空间的残余集相交后限制到开集 \(\mathcal C\)，仍为相对残余。用刘刘有限和路线时一个残余集即可。每个选中度量都直接有唯一性。任意另一条底面等分布序列的每个弱聚点也在 \(\mathcal P_g\) 中，紧性与唯一性给整列收敛。结论与当前 `Target13` 的同一残余集上两个量词相符。这里不再需要把稠密性通过随度量变化的闭图提升为泛型性。
