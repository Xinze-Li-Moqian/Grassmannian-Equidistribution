# 候选 Section 4 的独立审查

下文为编译前一轮审查，末尾六处文字调整均已纳入交付版。行号仅指审查时的快照。

审查对象为 research/alternative-rigidity/section4-alternative.tex 中含 Figure **Marked returns**、以 Li–Staffa Theorem 1.1 结束的版本。原始数学目标为正式稿 thm:rigidity，对应 formalization/Grassmannian/Paper/Definitions/Theorem_1_3.lean 中的 Target13。以下行号用于定位该版本。未修改论文或 Lean 源文件。

**结论。** 未发现需要改变定理、假设、归一化或证明实质的数学缺口。建议限定开头与截面备注的量词，显式写出参考丛、Jacobi 端点的符号以及从光滑底测试到连续底测试的过渡。当前证明的泛型输入仍是底面等分布序列的存在性。把该输入从论文中拿掉须提供独立的替代论证。

## 原目标核对

- 底面为紧、连通、无边界光滑二流形，可不可定向。Lean 在无共轭点度量的补子空间上用 residual 过滤子。与在 \(\mathcal C\) 上取相对剩余集相符。
- 目标是同一剩余集上同时有 \(\mathcal P_g=\{\bar\mu_g\}\) 和对任意给定标记闭轨列的条件蕴涵。正向、反向各半，先以单条周期归一化再按周期加权，正好恢复正文的累计弧长归一化。Lean 的 range (n+1) 对应正文前 \(n+1\) 项。未假设轨道互异、周期最短或周期有统一上界。
- 用于寻找周期向量的那一列只见证存在性。其一条弱极限 \(\rho\) 的唯一任务是提供支撑。之后的 \(\mu\) 任取，最后再回到任意一列。没有使用待证的 Theorem 1.3、由它得到的总等分布定理或 closing lemma。
- 正式稿 Introduction 的证明概要仍叙述旧的解析逼近、同宿与扭转工具。如将来替换正文，须同步修改概要和依赖旧标签的交叉引用。此项仅是合稿事项。

## 逐段数学检查

### §§4.1–4.2　支撑与稠密性

第 33–50 行成立。概率空间的弱序列紧性来自单位丛紧可度量。反向轨道在同一正周期后闭合，故全部累计测度集中于闭集 \(\overline{\operatorname{Per}(g)}\)。对该闭集用 Portmanteau，上极限为一，极限测度亦给它质量一。分布收敛在任意固定流时和反转下均可传递，因为这些映射连续。结合底投影即得可容许性。以 Section 3 的支撑命题应用于 \(\rho\)，再用 \(\mathcal K_g\) 开，得到 \(\operatorname{Per}(g)\cap\mathcal K_g\) 在 \(\mathcal K_g\) 中稠密。这里不能把“任意可容许测度有满底投影”单独当作周期稠密的依据。

### §4.3　正频光滑性

第 53–62 行的 \(u=(F-1)/2\) 与正式稿 eq:positive-modes 相符。零模由定义消失，第一模由反转对称消失。正、负模的共轭关系及 \(X\) 的相邻模式作用已经在 Section 3 处理。得到的是复值不变分布。第 64–68 行引用 [BLP, Corollary 4.2，第 19 页](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19) 作为定位。直接证明使用了更具体的系数有界性，独立于该外部定理。

第 76–85 行中，若把 \(h\) 作为相对 \(dx\) 的分布，则约定为
\[
 \langle u,\psi\rangle=
 \left\langle h,\ b(x)\int\psi(r,x)\,dr\right\rangle .
\]
这是由零 \(r\) 积分的测试恰为紧支撑原函数的 \(r\) 导数推出，并用 \(b\) 光滑正完成除法。因而后文出现 \(\widehat{\chi b h}\) 的密度因子正确。

第 86–130 行中，\((dx_z)^*\omega\) 非零且湮没流向。三个时间的严格正依赖与张成性迫使至少一个配对严格为负。只在单位圆上取最小值再用紧性，无须对所有大频率连续地选择时间。各像图须与给定取向相容，使 \(\partial_\theta=V\)。反向搬运 \(x_t=x\circ\varphi_{-t}\) 给出相位 \(k\theta-\xi\cdot x_t\)，符号正确。条件概率给出
\(a_k(y)=\int e^{-ik\vartheta}\,d\mu_y(\vartheta)\)，故 \(|a_k|\le1\)。角向分部积分永不作用于底变量，紧支撑消除图边界项，三个时间可取统一常数。求和后衰减幂损失一阶仍任意快。光滑代表上 \(Xu=0\) 逐点成立，因 \(\mathcal K_g\) 流不变，顺轨道积分给出所有时间的端点不变性。

### §4.4　返回时间、非退化性和截面稠密

第 133–177 行中，正时间 \(T\) 可以不是最短周期。横向盘处对定义函数求时间导数非零，局部隐函数的“唯一”只在 \(T\) 附近有效，文本已限定。导数的时间项 \(X(p)\,d\tau_p\) 投影到法商消失。不变式实线性微分作用于复值函数同样有效，\(D_p\Phi-I\) 可逆迫使 \(df_p=0\)，再加流向即得 \(dh_p=0\)。对非不变开集，仅有 \(Xh=0\) 不足以控制离开后重入的轨道。文本要求两个端点落在开集即有相等值，恰为所需条件。

第 179–186 行的截面备注需要明确继承 \(W\) 假设。一般流盒上结论为假，标准圆球的所有正返回均退化。若流盒在 \(W\) 内，沿轨道平移共轭法商导数，保持同一个标记周期，开片内任意向量的序列可沿流投影到盘上逼近所需点。图中蓝点的标记周期可以各不相同。图示与此解释相符。

### §4.5　单侧传播与双覆盖

第 256–286 行中，配对是双线性的，故旋转测试 \(\psi\circ R^V_{-t}\) 给 \(e^{ikt}\langle w,\psi_{-k}\rangle\)。光滑测试在各阶范数中衰减，加上分布连续性，保证标量 Fourier 级数绝对收敛。若第一项非零的频率是 \(n\ge0\)，平移后的有限乘积在 \(Nn\) 处只有各因子取最低频率这一种贡献。包括 \(n=0\) 在内皆矛盾。转动测试的方向与支撑变换一致。最后使用闭连通底面上两点间有连接测地线，无须 \(\mathcal K_g\) 连通。

第 288–324 行的分支分离是充分的。局部等距保 Jacobi 方程，等权提升仍满足全部可容许条件，定向双盖连通。若一点上两值相异，缩球使整球的两像不交。若无这样的点，两支在球上恒相同。两种情形都保证任意端点同在球内时第一分支取值相同，故能使用原曲面上的临界点引理。球上常值胚可在双盖传播，随后归一化 Liouville 概率向下推恰为基底单位丛的概率，未漏掉二倍因子。

负向测试为平坦 Klein 瓶上的单侧闭测地线。在平行法向标架中，商导数为
\(-\left(\begin{smallmatrix}1&T\\0&1\end{smallmatrix}\right)\)，该标记非退化，平方退化。因此从原曲面的单次非退化直接推出提升曲线的倍周期非退化会出错。候选正文已规避此问题。

### §4.6　单轨共形扰动与 Baire 论证

第 332–377 行中，紧浸入迹可用有限条嵌入紧弧覆盖。它们都是迹中的闭集，故至少一条在迹中有非空相对内部。因迹无孤立点，可避开这条弧的端点再选坐标。局部定义函数乘紧支撑截断并延拓为零，沿整个迹均消失。\(g_s=e^{2s a^2}g\) 沿迹保持一阶数据，连接、参数化、平行标架及速度不变。用 \(\Delta=\operatorname{div}\nabla\)，
\[
 K_{g_s}=e^{-2sa^2}\big(K_g-s\Delta a^2\big),\qquad
 \Delta a^2=2|da|_g^2+2a\Delta a .
\]
沿迹即得正文的减号和因子 \(2\)。不要求闭曲线简单或双侧。

法商的固定向量给出非零实法向 Jacobi 数据。若 \(N(T)=\sigma N(0)\) 则标量数据在 \(T\) 时等于初值乘 \(\sigma\in\{\pm1\}\)。因方程系数 \(T\) 周期，数据在 \(2T\) 时严格返回。此处只用退化蕴涵 \(2T\) 周期解，逆向蕴涵不成立也不需要。Wronskian 端点号与正文一致。因 \(b>0\) 于某区间，非零解不能在该区间恒为零，故每个 \(\sqrt b\,j_s\) 为非零的实 \(L^2\) 元。可分性排除不可数正交族，任意小参数区间都有非退化参数。该证明对非本原周期同样有效。

第 380–403 行中，径向识别后在固定盘上用 \(C^2\) 度量的 \(C^1\) 流依赖、横向击中及非退化零点持续性，得到 \(\mathcal U_B\) 开。共形扰动沿迹保留同一单位向量，故固定参考丛中的对应点也不变。排除可数个开集边界，剩余集中的每个 \(g\) 同时满足全部基开集的“闭包内即属于”性质。此处不对所有点或所有时间做不可数次剩余集取交。\(C^\infty\) 度量空间是光滑对称二张量 Fréchet 空间中的开锥，具有 Baire 性。

第 405–424 行中，[Li–Staffa, Theorem 1.1，v3 第 1–2 页](https://arxiv.org/pdf/2205.13694v3#page=1) 给出任意闭二流形上的光滑底函数测试极限。它不要求可定向性，且给出曲线而非三维定理中的平稳线网。紧底面上由一致逼近，光滑测试与连续测试的极限误差至多 \(2\|f-f_\epsilon\|_\infty\)。此处仅使用定理的测试版本，无须采用其后对于全部开集的表述。把两个剩余集取交再限制到开集 \(\mathcal C\)，得到相对剩余性。每个累计提升序列的全部聚点相同，在紧可度量概率空间中足以推出全序列收敛。

## 建议的最小文字调整

1. 第 13–16 行可写为 “On an oriented surface the positive Fourier part of every admissible probability is a smooth first integral on \(\mathcal K_g\). For a nonorientable surface we construct this integral on the orientation cover.”
2. 第 53 行改用 “Throughout this subsection suppose that \(M\) is oriented.” 第 98 行的 angular chart 可加 positively oriented。
3. 第 180 行改用 “Under the hypotheses of Lemma~\ref{lem:critical-returns}, take a transverse disk in a flow box contained in \(W\).”
4. 第 361–362 行补入 “In a parallel normal frame with \(N(T)=\sigma N(0)\), where \(\sigma=\pm1\), the scalar data at \(T\) equal \(\sigma\) times their initial values. Since the coefficients are \(T\)-periodic, the data return at \(2T\).”
5. 第 389 行用 \(\rho_g^{-1}(\mathcal D_g)\cap B\ne\varnothing\)。第 400 行用 “For each \(B\) containing \(\rho_g^{-1}(p)\)” 并说明沿迹度量相同，因此扰动不改变该参考点。
6. 第 408 行后补入 “The convergence for smooth test functions in their theorem extends to continuous tests by uniform approximation, since the measures are probabilities.”

第 76–85 行的密度配对约定可按篇幅酌加。上述建议中最值得保留的是第 1、3 项，分别防止非定向时在原单位丛上使用全局正频拆分，以及误把截面稠密性读成无条件结论。

