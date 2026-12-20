# 正模、光滑波前与单侧延拓交叉核查

本次核查只涉及正模构造、角向锥、旋转延拓和常值恢复。下游的流传播、共轭几何和整个球丛上的拼接须分别检查。核查脚本 `FourierAudit.lean` 直接用 admissible 的输入实例化两个波前定理及旋转常值定理，`FourierAudit.log` 中各入口和三个组合测试仅依赖 `propext`、`Classical.choice`、`Quot.sound`。

1. **密度约定**。记 \(m_0(\psi)=\int\psi\,d\bar\mu_g\)。正文的 \(1\) 在 Lean 中是 \(m_0\)，\(F=m_0+2u\)，\(u(\psi)=(F(\psi)-m_0(\psi))/2\)。`positivePart_smooth` 由现有 `positiveModes` 和 Liouville 不变性推出 \(Xu=0\)、所有 \(k\le1\) 分量消失，以及 \(\mu(\psi)=m_0(\psi)+u(\psi)+\overline{u(\bar\psi)}\)。不能对复测试直接写成 \(2\operatorname{Re}(u(\psi))\)。
2. **局部化与连续性**。角坐标中把紧支撑测试延零，支撑的逆像是紧集并包含在坐标域中，故边界无额外分布项。`chartDist` 先在实测试上构造复值连续泛函，再由 `chartDist_lawOn` 恢复复双线性配对。序列判据只用于每个固定紧支撑上的可度量测试空间，整个测试空间用 `TestFunction.continuous_iff_continuous_comp` 处理。不存在预设局部分布存在的空条件。这里推送的是分布密度，转回函数代表时需计入局部 Liouville 密度。
3. **符号与锥**。转置投影 \(Q_k\psi(z)=\int e^{ik\theta}\psi(R_\theta z)\,d\theta/(2\pi)\) 满足 \(Q_k(V\psi)=-ikQ_k\psi\)，含 \(k=0\)。局部 Fourier 因子是 \(e^{-2\pi i\langle y,\eta\rangle}\)，于是相位差为 \(k-2\pi\langle V,\eta\rangle\)。在 \(-2\pi\langle V,\eta\rangle>\delta\|\eta\|\) 上，\(k\ge0\) 给出下界 \(k+\delta\|\eta\|\)。`AngularFrame.bound_dualMode_negative` 取 \(N+2\) 次导数得到 \(C(1+\|\eta\|)^{-N}(1+k)^{-2}\)，对角频率可和且对球丛点一致。`smoothCone` 与 `smoothCone_completion` 分别处理 \(u,F\)。锥是闭半空间 \(\xi(V)\ge0\)，不能推出严格正性或在整个球丛上光滑。
4. **单侧延拓**。`IsDistribution.hasSum_nonnegative_turn` 确认 \(w(\psi\circ R_{-t})=\sum_{k\ge0}e^{ikt}w(Q_k\psi)\)。符号来自双线性转置和负转角。对固定测试，标量级数在有限维复数中无条件收敛，故绝对可和。`oneSided_eq_zero_of_eventuallyEq` 将首个非零频率移到零，有限个平移的零弧覆盖圆周，而乘积的常数系数为非零常数系数的乘积，产生矛盾。整个论证不取分布的单纤维限制。若 \(\operatorname{supp}\psi\subset R_tU\)，紧性给出依赖 \(\psi\) 的 \(-t\) 邻域，在其上标量函数为零。延拓后取参数 \(0\)，得到 \(w(\psi)=0\)。`rotated_constant_of_nonnegative` 对 \(w=F-cm_0\) 应用此论证。
5. **恢复**。`probability_of_constant` 使用 \(Q_0 1=1\) 和 \(m_0(1)=1\) 先得 \(c=1\)，再由实部恒等式和光滑测试的分离性证明概率相等。不存在仅凭实部丢掉虚常数的缺口。

所查模块中未发现额外数学假设、符号翻转、常数因子遗漏或对实解析正则性的依赖。
