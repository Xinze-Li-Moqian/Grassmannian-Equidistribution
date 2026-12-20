# 记号核对及版本对照

本次发布的直接比较对象是 [cbf6b03](base/source.zip)。[8296035](before/source.zip) 是较早的全篇符号修订起点，[ff02169](before/notation-source.zip) 是当时的定稿。下表区分此前已完成的统一和本次第四节的增量。符号原则保留在 [STYLE.md](STYLE.md)。

|对象|符号修订前的代表写法|4e4ae68 的约定|本次第四节中的核查|
|---|---|---|---|
|点微分|$D_zx$，$D_{\widehat z}\Pi$，$D_xF_j$|$\mathrm dx_z$，$\mathrm d\Pi_{\widehat z}$，$(\mathrm dF_j)_x$|源点写在微分的下标。固定截面与覆盖分别在自身的切空间工作。|
|余向量|$(D_zx)^*\omega$|$(\mathrm dx_z)^*\omega$|$\mathrm dx_z$ 满射，线性对偶单射，所得余向量消去流向。|
|内积与配对|$\alpha_z(\zeta)=g_x(v,\mathrm d\pi_z\zeta)$|$v^\flat=g_x(v,\cdot)$，$\alpha_z=(\mathrm d\pi_z)^*v^\flat$，再给显式求值|图中 $\flat_g$ 后接投影微分的对偶。逆向的 $\sharp_g$ 只记入规范。|
|流与返回的线性化|$D_p\Phi$，$D_z\varphi_t^g$|保留大写 $D$|固定时间先取空间导数。变时返回另加流向项。移至 §4.4.4 的商空间推导保留 $(\mathrm d\tau_q)_w$。|
|形式与度量的拉回|$\Phi^*(\mathrm d\alpha\vert_\Sigma)$，$p^*g$|$\omega_\Sigma=(\mathrm d\alpha)\vert_\Sigma$，$\Phi^*\omega_\Sigma=\omega_\Sigma\vert_U$，$p^*g$|变时一形式等式右边是 $+\mathrm d\tau$，再微分为零。$p^*g_j$ 在提升图册中解析。|
|概率、弧长及端点测度|$\pi_*\mu_N$，$R_*\mu$|$\pi_\#\mu_N$，$R_\#\mu$，$F_\#\mu$|§2 的集合原像定义及积分对偶保留。节首两道重复公式改为行文，定义 2.4 的三个条件不变。|
|逆径向映射与商流|$(\rho_g^{-1})_*\nu$ 等|$(\rho_g^{-1})_\#\nu$，$\chi_\#\bar\mu_g$，$(\psi_t)_\#\lambda$|弱极限用同一参考丛。商流只需连续，推前无可微性要求。|
|向量场、线性对偶、currents|$Y_t=(\varphi_t^g)^*V$，$\tau_*$|沿用拉回与对合的诱导作用，写成端点测度前推时标 $\#$|余切向前搬运使用流逆微分的对偶。分布转置测试取 $-k$ 模。|
|角增量|cbf6b03 的 (4.2) 写 $\Delta\theta$|单步 $\Delta\theta$，$q$ 步 $\Delta_q\theta$|截断模型中分别等于 $\beta+bI$、$q\beta+bs$，其中 $s=qI$。|
|角提升与周期|$\Phi_q$，$\Phi_q^q$|保留两种记号，明确前者是单次返回的提升，后者是其 $q$ 次复合|真实返回写 $\Phi$，导数 $D_w\Phi^q$。角度闭合后 $\Theta-\theta=2\pi p$，对角微分不变。|

[本轮两版逐行表](final/notation-delta.csv)含 173 与 180 条分类记录。直接基线的 38 处测度前推在新稿中出现 36 次，差别来自节首把投影与反演对称性改成短句。本轮新增的三个下标星号是两次参考度量 $g_*$ 和一次交点角参数 $\theta_*$。定稿 22 个下标星号包括 12 个参考度量、7 个角参数和 3 个覆盖对合在 currents 上的作用。测度前推误用下标星号为零。

[跨版本逐行表](final/notation.csv)对照 8296035 与 4e4ae68。原来 42 个下标星号中有 24 个是测度用法。[下标索引](final/subscripts.csv)与[本轮增减项](final/notation-moves.csv)记录具体位置。不同版本同一记号的出现次数可能随合并、展开或移动发生变化。本次没有改动宏、第二节、第三节及第五至七节正文。
