# AUDIT.md — 数学审稿报告（对抗式验证）

**稿件**：*Grassmannian Equidistribution of Closed Geodesics for Generic Metrics on Surfaces*（14 页，PDF 生成于 2026-12-11，未署名）
**审计日期**：2026-12-11
**配套文件**：`CLAIM_LEDGER.md`（逐条记录）、`DEPENDENCIES.md`（外部结果）、`NOVELTY.md`（文献与优先权）、`REPAIR_PLAN.md`（修订清单）。原稿未作任何改动。

---

## 0. 方法、标准与局限

**流程。** 架构重建 → 逐条独立重建证明 → 反例搜索 → 外部定理回到出处核对 → 稿件专项审查（协议 A–J）→ 新颖性检索 → 第二轮复核（两名未被告知首轮结论的独立审阅者分别盲审 §2–3 与 §4–6，外加对自己标为 VERIFIED 的条目做反驳）。

**判定标准。** `VERIFIED` 仅在以下两条同时成立时给出：(a) 我从稿件陈述的假设出发重建了完整论证；(b) 所用每个必要外部结果的陈述与假设已在其出处核对。外部定理自身的证明不在本次审计范围内。

**三点局限（使用结论前请留意）。**

1. 外部文献通过网页读取工具取得；该工具给出的是对全文的机器转述而非原文。对结论起决定作用的几条陈述——[2] 的 Theorem 4.1 / Corollary 4.2、[6] 的 Theorem A、[15] 的 Proposition B.2 / D.2——建议人工对照 PDF 再读一遍。
2. Bonahon 1988、Anosov 1983、Hopf 1948 与 Hörmander 的专著未能打开。Bonahon 的两条事实改在其 1986 年论文的英译本中核对；Hopf 定理的陈述改由一份带证明的讲义确认；Hörmander 的几条定理经 [15] 的转述核对；Anosov 的定位未核对。凡属此类，报告中都逐条写明了实际读到的是什么。
3. 数值实验（核对脚本见压缩包中的 `scripts/`）只作旁证，未用于任何证明。

---

## 1. 结论摘要

### 1.1 主定理判定

| 结论 | 判定 | 阻止 `VERIFIED` 的最小未决集合 |
|---|---|---|
| **Theorem 1.1**（generic 度量下闭测地线在 $G_1(M)$ 中累积等分布） | **NOT YET ESTABLISHED** | Theorem 1.2 的未决项（G1）；环面与 Klein 瓶还用到 [9]（原文未打开） |
| 　其中 $M=S^2,\ \mathbb{RP}^2$ 的情形 | **VERIFIED** | 无（由 Corollary 6.1 与 [11] 直接得到，不经过 Prop. 3.5） |
| 　其中 $\chi(M)<0$、$g$ 属于 $\mathcal O$ 的剩余子集的部分 | **VERIFIED** | 无（即 Theorem 1.3） |
| **Theorem 1.2**（$\mathcal C$ 上 generic 唯一性） | **NOT YET ESTABLISHED** | 缺口 **G1**（Prop. 3.5 在有限正则度下引用 [6, Thm A]）；[1] 的定位未核对 |
| **Theorem 1.3**（$\mathcal O$ 上单条周期轨道测度逼近 Liouville） | **VERIFIED**（$\chi(M)<0$，唯一非空真的情形） | 无数学未决项。$\chi(M)\ge0$ 时命题空真，依据是 Hopf 定理 [9]：原文未打开，陈述经带证明的讲义确认 |
| Corollary 6.1（$S^2,\mathbb{RP}^2$，任意度量） | **VERIFIED** | — |

没有任何一条主定理被判为 FALSE AS STATED。

### 1.2 一段话的结论

**我没有找到数学错误。** 稿件自身的每一步论证（Lemma 3.1、Lemma 3.3、Prop. 3.4、Lemma 4.1–4.2、Prop. 4.3、Lemma 5.1–5.2、Prop. 5.3、Baire 论证与 §6 的拼装）都被独立重建并通过了对抗性检验；两名未被告知首轮结论的独立审阅者得到同样的结论，并独立找到同一处缺口（§8）。发现的问题是：

- **一处局部缺口 G1**：Prop. 3.5 把 Contreras–Oliveira 的 Theorem A 用在只有 $C^r$（$r\ge5$ 有限）的度量 $g_1$ 上，而该定理的正则性假设在出处中没有写明。有不改变任何定理陈述的修法（`REPAIR_PLAN.md` R1）。
- **一处引用错误 E1**：§1.1 称 Liu–Liu 在其 Theorem 1.2 之后"明确指出"可逆 Finsler 情形可推广到单位余切丛上的偶函数；在所引的 v3 全文中找不到这句话。不影响任何证明。
- **若干省略的标准论证**（见 §7 的 M1–M11），均已在本报告中补全，不构成缺口。
- **几项经典结果未能在稿件所引的原始出处核对**：[1]（bumpy 度量定理）、[9]（Hopf）、Hörmander 的专著，以及 [3] 的具体编号。其中 Bonahon 的两条事实（加权闭曲线稠密、相交数连续）已在他 1986 年 Annals 论文的英译本中读到（Prop. 4.4、4.5）；Hopf 定理的陈述经一份带证明的讲义确认。

因此：Theorem 1.3 与 Corollary 6.1 已验证；Theorem 1.2（从而 Theorem 1.1 在 $\chi(M)\le0$ 的 $\mathcal C$ 部分）按协议的严格口径"尚未确立"，唯一的数学障碍是 G1 这一处局部修补，而不是结构性问题。

### 1.3 需要格外谨慎的理由

Theorem 1.1 蕴含：对 $C^\infty$-generic 的 Riemann 度量，闭测地线的提升在单位切丛中稠密。Contreras–Knieper–Mazzucchelli–Schulz（ETDS 2025）与 Contreras–Mazzucchelli 在引言中都把这一点称为公开问题。一个解决公开问题的 14 页论文，其正确性不应仅凭本次审计认定；建议至少请一位熟悉 [2]（传输扭量空间／不变分布）和一位熟悉 [6]（Kupka–Smale 测地流）的专家过目 Lemma 3.3、Prop. 3.4 与 Prop. 3.5。

值得注意的一个强自洽性检验：$S^2$ 的情形（Corollary 6.1 + Li–Staffa）只需十行，且每一步我都独立验证过（§3.J）；它已经给出 generic 球面度量下闭轨道在单位切丛中稠密。

---

## 2. 数学架构（Phase I）

### 2.1 约定

$M$ 为闭连通光滑曲面；$\mathrm{Met}^\infty(M)$ 取 $C^\infty$ 拓扑；$G_1(M)$ 为无定向切线丛；$m_g$ 为 $S_gM$ 上的归一化 Liouville 测度，$\Lambda_g$ 为其在 $G_1(M)$ 上的推前；$\varphi^g_t$ 为测地流，$R(x,v)=(x,-v)$。

$$\mathcal N=\{g:\ g\ \text{无共轭点}\},\qquad \mathcal C=\mathrm{Met}^\infty(M)\setminus\mathcal N,\qquad \mathcal O=\operatorname{Int}_{C^\infty}\mathcal N .$$

$$\mathcal P_g=\Big\{\mu\in\mathrm{Prob}(S_gM):\ (\varphi^g_t)_*\mu=\mu,\ R_*\mu=\mu,\ \pi_*\mu=A_g^{-1}dA_g\Big\}.$$

对长度 $\ell$ 的闭测地线 $\gamma$：$\nu_\gamma(\phi)=\tfrac12\int_0^\ell[\phi(\gamma,\dot\gamma)+\phi(\gamma,-\dot\gamma)]\,ds$，$\eta_\gamma=\ell^{-1}\nu_\gamma$。

### 2.2 主定理（含全部量词）

- **Theorem 1.1.** 对任意闭连通光滑曲面 $M$（可不可定向），存在剩余集 $\mathcal R\subset\mathrm{Met}^\infty(M)$，使得对每个 $g\in\mathcal R$ 存在非常值闭 $g$-测地线序列 $\{\gamma_j\}$ 满足：对所有 $H\in C(G_1(M))$，
  $$\lim_{N\to\infty}\frac{\sum_{j\le N}\int_0^{\ell_g(\gamma_j)}H(\gamma_j(s),[\dot\gamma_j(s)])\,ds}{\sum_{j\le N}\ell_g(\gamma_j)}=\int_{G_1(M)}H\,d\Lambda_g .$$
  这是**累积**等分布；序列不要求两两不同，也不要求嵌入。
- **Theorem 1.2.** 存在 $\mathcal C$ 的剩余子集，其中每个 $g$ 满足 $\mathcal P_g=\{m_g\}$；从而对这样的 $g$，任何底空间等分布的闭测地线序列都满足上式。
- **Theorem 1.3.** 存在 $\mathcal O$ 的剩余子集，其中每个 $g$ 有几何上两两不同的闭测地线 $\gamma_j$ 使 $\eta_{\gamma_j}\rightharpoonup m_g$（**单条**轨道测度的逼近，强于累积）。

### 2.3 依赖图

```
[2] Cor 4.2 ─► L3.1 ─► C3.2 ─┐
[11] Li–Staffa ──────────────┼─► P3.5 ─► T1.2 ─┐
[1] bumpy, [6] C–O, [16] ────┤                 │
[15]/Hörmander ─► L3.3 ─► P3.4┘                 ├─► T1.1
[3] Bonahon ─► §4 ─┐                            │
无共轭点几何 ──────┼─► L4.1, L4.2, P4.3 ─┐      │
L5.1 ─► L5.2 ─► (5.3) ──────────────────┴─► P5.3 ─► T1.3 ─┤
[9] Hopf ─► §6 (χ≥0) ; [11] ────────────────────────────────┘
[2] Lemma 5.2 ─► C6.1
```

未发现循环依赖。Theorem 1.2 与 1.3 互相独立。

### 2.4 论断的分类

| 类别 | 条目 |
|---|---|
| 稿件内证明 | L3.1, C3.2, L3.3, P3.4, P3.5, T1.2 的 Baire 论证；§4 的非定向化约、L4.1, L4.2, P4.3；L5.1, L5.2, P5.3, T1.3；§6 拼装；C6.1 |
| 外部已发表结果 | [2] Thm 4.1/Cor 4.2/Lemma 5.2；[11] Thm 1.1；[6] Thm A 及引言中的 genericity 陈述；[1]；[3]；[9]；[16]；[15]（转述 Hörmander） |
| 证明明确可行的标准事实（稿件未给出处） | 解析稳定流形定理；扭转椭圆点附近的双曲 Birkhoff 轨道；Green 的射线发散；Morse 引理；Ehrenpreis–Hörmander 截断函数 |
| 隐含假设 | [6, Thm A] 对 $C^r$ 度量成立（G1）；[11] 对不可定向曲面成立 |
| 仅断言未证明 | §1.1 关于无焦点度量的结论（I-g）；§1.1 对 Liu–Liu 的转述（E1） |

---

## 3. 逐项审查（Phase II 与 V）

### A. 不变测度与底空间等分布

**Li–Staffa 的确切范围。** [11, Thm 1.1]：$M$ 为闭 2-流形，对 Baire-generic 的 $C^\infty$ 度量存在闭测地线序列，使对所有 $f\in C^\infty(M)$
$$\frac{\sum_{i\le k}\int_{\gamma_i}f\,dL_g}{\sum_{i\le k}L_g(\gamma_i)}\to\frac{1}{\mathrm{Vol}(M,g)}\int_Mf\,d\mathrm{Vol}_g .$$
检验函数只在底空间上；序列允许重复；没有可定向性假设（其输入 Chodosh–Mantoulidis 的定理对闭 Riemann 2-流形陈述）。稿件没有从中引入任何相空间结论。✔

**从累积轨道测度到 $\mathcal P_g$。** 累积对称化测度 $\mu_N=\sum\ell(\gamma_j)\eta_{\gamma_j}/\sum\ell(\gamma_j)$ 是不变、$R$-不变的概率测度；$\mathrm{Prob}(Y)$ 紧；底空间等分布由 $C^\infty$ 延拓到 $C^0$（稠密性 + 质量有界），故任一弱极限属于 $\mathcal P_g$。径向等同 $S_gM\cong Y=S_{g_*}M$ 下，$X_{g_j}\phi\to X_g\phi$ 一致收敛给出闭图性质 (2.1)。✔

**判定：** `VERIFIED`。

### B. Fourier 分解与不变分布

**模方程。** 等温坐标 $e^{2\lambda}|dz|^2$ 下
$$\eta_-(he^{ik\theta})=e^{-(1+k)\lambda}\,\bar\partial(he^{k\lambda})\,e^{i(k-1)\theta},\qquad \eta_+(he^{ik\theta})=e^{(k-1)\lambda}\,\partial(he^{-k\lambda})\,e^{i(k+1)\theta},$$
故 $Xu=0\iff\eta_+u_{k-1}+\eta_-u_{k+1}=0\ (\forall k)$，对分布同样成立。

**正频投影是良定义的分布。** 纤维方向的 Szegő 投影在 $C^\infty(SM)$ 上连续，由对偶定义在 $\mathcal D'(SM)$ 上。

**端点方程。** 记 $u=\sum_{k\ge1}\mu_k$。则
$$(Xu)_k=\begin{cases}(X\mu)_k=0,&k\ge2,\\ \eta_-\mu_2=-\eta_+\mu_0=-\eta_+1=0,&k=1\quad(\text{用到 }\mu_0\equiv1),\\ \eta_-\mu_1=0,&k=0\quad(\text{用到 }\mu_1=0,\ \text{即 }R\text{-不变}),\\ 0,&k<0.\end{cases}$$
所以 $Xu=0$，$F=1+2u$ 不变。**零阶模为常数与奇数模为零两条假设都被用到**；稿件只显式写出了 $k=1$ 的端点方程（M1）。

**奇异条件测度的 Herglotz 表示。** $F_r(x,\theta)=\int\frac{1+re^{i(\theta-\phi)}}{1-re^{i(\theta-\phi)}}\,d\mu_x(\phi)\to F$（$\mathcal D'$ 意义）；在支集间隙上有界点态收敛到 $i\int\cot\frac{\theta-\phi}{2}\,d\mu_x(\phi)$，对任意（含奇异）概率测度 $\mu_x$ 成立。数值核对通过。

**判定：** `VERIFIED`。

### C. Lemma 3.1（支集刚性）

**所用正则性。** [2, Cor. 4.2]：$Xu=0$ 且 $u_0+u_1$ 光滑 ⟹ $\operatorname{sing\,supp}u$ 是不含共轭点的闭不变集。对 $F$：$F_0=1$，$F_1=0$，假设吻合。我另外独立推导了所需情形：
$$\mathrm{WF}(F)\subset\{\xi(V)\ge0\}\cap\{\xi(X)=0\},\qquad \mathrm{WF}(F)\ \text{在提升流下不变},$$
而 $W(t)=D\varphi_{-t}V(\varphi_tz)$ 满足 $W'=\varphi_t^*[X,V]$，$W''=\varphi_t^*[X,[X,V]]=-K(\gamma_z(t))W$（由 $[V,X]=H$、$[X,H]=KV$），故 $j(t)=\xi_t(V)=\xi(W(t))$ 满足 $j''+Kj=0$，$j\ge0$ 且不恒为零（否则 $\xi$ 零化 $X,V,[X,V]$），于是 $j>0$，与共轭点矛盾（见下）。

**从支集间隙到角向导数不等式。** 设共轭方向 $z\notin\operatorname{supp}\mu$。取与支集不交的乘积图 $U\times J$；a.e. $x$ 有 $\mu_x(J)=0$；在 $J'\Subset J$ 上
$$F=i\!\int\cot\tfrac{\theta-\phi}{2}\,d\mu_x(\phi),\qquad V\operatorname{Im}F=-\tfrac12\!\int\csc^2\tfrac{\theta-\phi}{2}\,d\mu_x(\phi)\le-\tfrac12 ,$$
因 $\csc^2\ge1$ 且 $\mu_x$ 为概率测度；$F$ 在该处光滑，不等式由 a.e. 推到处处。

**Jacobi 方程与整体正性。** $h=\operatorname{Im}F$ 光滑、不变，$dh_{\varphi_tz}=dh_z\circ D\varphi_{-t}$，于是 $j(t)=-dh_{\varphi_tz}(V)=-dh_z(W(t))$ 解 Jacobi 方程且 $j\ge\tfrac12$。

**与负指标变分矛盾。** 若 $j>0$ 解 Jacobi 方程、$b=j\phi$ 紧支，则 $\int(b'^2-Kb^2)=\int j^2\phi'^2\ge0$（(2.3)，已手算核对）。

**不可定向情形。** 等权提升到定向二重覆盖，$\hat\mu\in\mathcal P_{\hat g}$，支集与共轭方向同时提升。✔

**判定：** `VERIFIED`。Corollary 3.2 随之 `VERIFIED`。

### D. Lemma 3.3（解析波前集）——关键义务

全部在**解析**范畴内重建，没有用光滑波前集代替。

1. **半锥包含 $\mathrm{WF}_A(u)\subset\{\xi(V)\ge0\}$。** 取 $u_N=\chi(x)\psi_N(\theta)u$。它在固定邻域上等于 $u$；在 $\mathcal E'$ 中有界（对 $\theta$ 分部积分两次：$|\langle u_N,\phi\rangle|\le C\|\phi\|_{C^2}\sum_kk^{-2}$，与 $N$ 无关，因为 $\psi_N$ 在 $C^2$ 中有界）。又
   $$\hat u_N(\xi_x,\xi_\theta)=\sum_{k\ge1}\widehat{\chi a_k}(\xi_x)\,\hat\psi_N(\xi_\theta-k),\qquad |\widehat{\chi a_k}|\le\|\chi\|_{L^1}\sup_k\|a_k\|_{L^\infty},\qquad |\hat\psi_N(\tau)|\le C(CN)^N|\tau|^{-N-2}.$$
   在锥 $\xi_\theta\le-c|\xi|$ 内 $|\xi_\theta-k|=|\xi_\theta|+k\ge c|\xi|+k$，于是
   $$|\hat u_N(\xi)|\le C(CN)^N(c|\xi|)^{-N}\sum_kk^{-2}\le C'(C'N/|\xi|)^N .$$
   这正是 Hörmander 的有界序列判据（[15, Prop. B.2]）。
2. **截断序列的可容许性。** Ehrenpreis–Hörmander 截断：$|D^{\alpha+\beta}\psi_N|\le C_\alpha(CN)^{|\beta|}$（$|\beta|\le N$），取 $|\alpha|=2$ 即得稿件要求的两条性质。
3. **固定的非解析底空间截断 $\chi$。** 判据只要求 $\mathcal E'$ 中有界、且在该点附近等于 $u$ 的序列；锥内的衰减完全来自 $\theta$ 方向。因此 $\chi$ 不必解析。✔
4. **特征集。** 解析微局部椭圆正则性给出 $\mathrm{WF}_A(u)\subset\{\xi(X)=0\}$。
5. **流不变性。** $\varphi_t$ 是解析微分同胚且 $\varphi_t^*u=u$，由 $\mathrm{WF}_A$ 的协变性即得；不需要解析奇性传播定理（稿件此处表述过简，M3）。
6. **排除 $\xi(V)=0$。** $j(t)=\xi_t(V)\ge0$ 解 Jacobi 方程；若 $j(t_0)=0$ 则 $j'(t_0)=0$，$\xi_{t_0}$ 零化 $X,V,[V,X]$，矛盾。故 $j>0$，即 (3.2)。
7. **共轭方向附近解析。** 正 Jacobi 解与负指标变分矛盾 ⟹ 该处无解析波前 ⟹ $u$ 解析。

**判定：** `VERIFIED`。

### E. Proposition 3.4（解析刚性）

- **解析截面与稳定流形。** 解析流的 Poincaré 映射解析；解析双曲不动点的局部稳定曲线解析（标准，稿件未引，M4）。
- **同宿论证。** $u$ 在 $\Gamma$ 的邻域及其流饱和上解析，故 $u(q)=u(\varphi_tq)$ 是解析函数间的点态恒等式；由此 $u=c:=u(p)$ 在 $W^s_{loc}$ 上，以及在落入解析区域的 $W^u(\Gamma)$ 的每一点上成立。
- **解析分解与零点聚集。** 若 $H=u|_\Sigma-c\not\equiv0$，则 $H=y^mB$，$B(\cdot,0)\not\equiv0$。过同宿点 $q_n=(x_n,0)\to p$ 的不稳定弧与 $\{y=0\}$ 横截且其上 $H=0$，取极限得 $B(x_n,0)=0$，$x_n\to0$，$x_n\ne0$，与单变量解析恒等定理矛盾。负乘子（反双曲）与复值 $u$ 的情形论证不变。
- **唯一延拓。** 所需定理：连通解析流形上，若 $\mathrm{WF}_A(w)\cap(-\mathrm{WF}_A(w))=\varnothing$ 且 $w$ 在非空开集上为零，则 $w=0$（[15, Prop. D.2]，源于 Hörmander Thm 8.5.6′：$N(\operatorname{supp}w)\subset\mathrm{WF}_A(w)$，而法集关于 $\xi\mapsto-\xi$ 对称）。
- **单侧波前条件是否足够？** 足够。$\mathrm{WF}_A(u-c)\subset\{\xi(V)>0\}$ 与其相反集不交；若 $\operatorname{supp}(u-c)$ 是真非空闭子集，其边界上存在外法向 $\xi$，则 $\pm\xi$ 同属 $\mathrm{WF}_A$，矛盾。
- **不经过解析波前集的另一条路（盲审 A 提出，我已核对；对光滑度量也成立）。** 设 $u=c$ 在乘积图 $U\times J$ 上成立。对 a.e. $x\in U$，$F_x(w)=1+2\sum_{k\ge1}a_k(x)w^k$ 是 $\mu_x$ 的 Herglotz 函数，其在弧 $J$ 上的分布边界值为常数 $1+2c$，故 $F_x$ 可解析延拓过 $J$ 并在 $J$ 上为常数，于是 $F_x\equiv1+2c$；由 $F_x(0)=1$ 得 $c=0$ 且 $a_k(x)=0$。所以 $u$ 在 $\pi^{-1}(U)$ 上为零；由流不变性，$u$ 在其流饱和上为零，而由 Hopf–Rinow，流饱和与每条纤维 $S_yM$ 的交都是非空开集；再用一次同样的论证得 $a_k=0$ a.e. 于 $M$。这说明 Prop. 3.4 的最后一步并不依赖 Hörmander Thm 8.5.6′。
- **结论。** $u\equiv c$，$u_0=0\Rightarrow c=0$，$\mu$ 为实测度且奇数模、零阶模已定，故 $\mu=m_g$。
- **未能做的检验。** 所有能显式计算的例子（旋转环面、Liouville 环面）都是可积的，不满足本命题的假设；因此 Prop. 3.4 只经过了证明层面的检查，没有例子层面的检验。

**判定：** `VERIFIED`。

### F. Proposition 3.5（genericity）

逐步核对：

| 步骤 | 结论 |
|---|---|
| $g_0\in\mathcal U$ 取为 bumpy 且属于 Li–Staffa 剩余集；Cor. 3.2 给出带负指标变分的非退化闭测地线 | ✔ |
| $C^\infty$ 邻域含某个有限 $r$ 的 $C^r$ 球；轨道与严格指标不等式在 $C^r$ 小扰动下保持 | ✔ |
| Kupka–Smale + 非零扭转在 $C^r$（$r\ge5$）中剩余（[6] 引言） | ✔（出处如此陈述） |
| 延拓轨道为双曲或椭圆；椭圆时取附近的双曲周期轨道，继承固定时间区间上的负指标 | ✔ |
| **[6, Thm A] 给出同宿轨道；横截性来自 Kupka–Smale 条件 (ii)** | **缺口 G1：Thm A 的正则性假设未写明，而 $g_1$ 仅 $C^r$。** 只影响延拓轨道为双曲的分支；椭圆分支中所取的极小双曲 Birkhoff 轨道的同宿来自扭转映射理论（[6] 引言），不经过 Thm A |
| 不可定向时提升：提升度量仍为 Kupka–Smale（提升轨道的回归映射为下方回归映射或其平方，条件 (i) 排除单位根） | ✔ |
| Whitney：$g_1=\sum a_{jk}\,d\iota_j\otimes d\iota_k$，$a_{jk}=g_1(P_xe_j,P_xe_k)$；解析逼近 | ✔（[16, §8, Thm 1, Thm 2(a)(d)] 已核对） |
| 双曲性、所选横截同宿、指标不等式在 $C^r$ 小扰动下保持；$g_2\in\mathcal U$ | ✔ |
| Prop. 3.4 用于 $g_2$ 或其定向提升；等权提升给出下降 | ✔ |
| Baire：$B_n$ 闭，唯一性集为 $G_\delta$，在开集 $\mathcal C$ 中稠密 | ✔ |

**判定：** `GAP`（G1）。除此之外未发现缺陷。

### G. Geodesic currents

- **定义与归一化。** $L_g=dA_g\,d\theta/2\pi$；流盒中 $dA=\sin\theta\,ds\,dt$，两个定向相加得无定向直线的横截密度 $\tfrac1\pi\sin\theta\,d\theta\,ds$，即 $C_g=\tfrac2\pi\times$ 通常的 Liouville current（[5, Def. 4.2] 的密度为 $\tfrac12\sin\theta$）。
- **Crofton 恒等式。** $i(c,C_g)=\int_0^\pi\tfrac1\pi\sin\theta\,d\theta\cdot\ell_g(c)=\tfrac2\pi\ell_g(c)$；对在 $x$ 处相交的有序直线对 $dp_1\,dp_2=|\sin(\theta_1-\theta_2)|\,dA$，故
  $$i(C_g,C_g)=\frac{A_g}{\pi^2}\int_0^\pi\!\!\int_0^\pi|\sin(\theta_1-\theta_2)|\,d\theta_1d\theta_2=\frac{2}{\pi}A_g .$$
- **相交数约定。** 计有序的无定向直线对（模甲板变换），自交点计两次；与 Bonahon 的 $i$ 一致。
- **局部有限性、端点映射。** 端点落在紧集内的直线都与某固定紧球相交；端点映射连续；只做推前，不取逆，故同端点的条带不造成问题。
- **不可定向曲面与重数。** $Jc_n=\hat c_n+\tau_*\hat c_n$ 对双侧曲线（轴的 $\pi_1(M)$-轨道分裂为两个 $\pi_1(\hat M)$-轨道）与单侧曲线 $\sigma$ 的闭提升（两轨道重合，因子 2 即遍历重数）都成立；$i_{\hat M}(J\alpha,J\beta)=2i_M(\alpha,\beta)$。
- **"无共轭点"是否足够？** 足够：万有覆盖上两点间测地线唯一 ⟹ 整体极小、嵌入、至多相交一次；与双曲度量双 Lipschitz + Morse 引理 ⟹ 一致拟测地线与端点；"相交当且仅当端点交错"还需同一点出发的两条射线端点不同，这由射线发散（Green；[13, Prop. A.1]）给出。没有偷用非正曲率或无焦点假设。

**对 Bonahon 的依赖。** 稿件引 [3]（1988）的 Proposition 2–3，原文未能打开。同样的两条陈述已在 Bonahon 1986 年 Annals 论文的英译本中读到：Prop. 4.4（闭测地线 current 的正倍数稠密，正是 (5.4) 所需的单曲线形式）与 Prop. 4.5（$i$ 延拓为连续、对称、双线性映射；其证明第一步就是过渡到定向二重覆盖并指出相交数加倍，所以不可定向曲面本就在 Bonahon 的陈述之内，因子 2 即稿件的 (4.1)）。

**判定：** `VERIFIED`（事实层面）；稿件给出的编号"[3, Propositions 2–3]"未能确认，建议连续性改引 1986 年论文。

### H. Proposition 4.3（尖锐角度不等式）——关键义务

1. **至多一个交点。** $s<\operatorname{inj}/3$：两条长 $s$ 的线段若相交两次则围成长度 $<2\operatorname{inj}$ 的可缩圈，提升后得到两点间两条不同测地线，矛盾。
2. **线段相交概率与相交数的精确关系。** 提升 $\tilde\nu=\tau\otimes dt$；$R$-对称给出 $\tau=\tfrac12C(\nu)$（每个定向）。对一对相交的有序无定向直线，四种定向选择各贡献 $\tfrac12\cdot\tfrac12\cdot s\cdot s$，合计 $s^2$。所以
   $$P_s=s^2\,i(C_g(\nu),C_g(\nu)).$$
   "实际直线相交 ⇔ 端点交错"保证即使多条直线共端点，按端点对计数与按实际直线计数相同。
3. **近似恒等。** 在内部横截交点处位移映射 $(t,a)\mapsto$ 的 Jacobi 行列式为 $|\sin\alpha|$，故 $\liminf_{\varepsilon\to0}I_\varepsilon\ge\mathbf 1_{\text{相交}}$；Fatou 引理与 $\nu$ 在两个因子上各自的流不变性给出
   $$P_s\le s^2\liminf_{\varepsilon\to0}\iint K_\varepsilon(x,y)\,|\sin\angle(v,P_{y\to x}w)|\,d\nu\,d\nu .$$
4. **奇异条件测度的极限。** 局部标架下平行移动使角度差改变 $O(\varepsilon)$；由
   $$|\sin t|=\frac2\pi-\frac4\pi\sum_{n\ge1}\frac{\cos 2nt}{4n^2-1}$$
   化为有界可测函数 $a_{2n}$ 的球平均；Lebesgue 微分定理 + 控制收敛 + 级数绝对可和给出极限
   $$\int_M\Big[\frac2\pi-\frac4\pi\sum_{n\ge1}\frac{|a_{2n}(x)|^2}{4n^2-1}\Big]dA_g=\int_M\!\iint|\sin(\theta-\phi)|\,d\nu_xd\nu_x\,dA_g\le\frac2\pi A_g .$$
   （数值核对：级数恒等式与含原子的 $\nu_x$ 情形均成立。）
5. **等号情形。** $C_g(\nu)=C_g\Rightarrow i=\tfrac2\pi A_g\Rightarrow a_{2n}=0$ a.e.（$n\ge1$）；奇数系数由 $R$-对称为零；故 $\nu_x=d\theta/2\pi$，$\nu=L_g$。**等号确实唯一确定 Liouville 测度。**
6. **方向自检。** 对光滑 $\nu$ 第一个不等式是等式；右端关于 $\nu$ 弱上半连续，左端关于 current 连续，与"$\le$"一致。

**判定：** `VERIFIED`。

### I. Proposition 5.3（共形选择）

- **$\mathcal O$ 中闭测地线的唯一性与非退化性（Lemma 5.2）。** 唯一性：两条迹不同的代表等长（Lemma 5.1）；在只属于其中一条的点附近用 $e^{-2\varepsilon f}$ 缩小度量（仍在开集 $\mathcal O$ 中），另一条仍是长度不变的闭测地线却不再极小，矛盾。非退化性：在嵌入弧的 Fermi 坐标下取 $f=-r^2\chi(s)/2$，迹上 $f=df=0$，$\Delta_gf=-\chi$，$K_{e^{2\varepsilon f}g}=K_g+\varepsilon\chi$；非零周期法 Jacobi 场 $J$ 有 $I_g(J,J)=0$（单侧测地线的反周期情形边界项同样抵消），于是 $I_{g_\varepsilon}(J,J)=-\varepsilon\int\chi|J|^2<0$，与极小性矛盾。
- **标记长度可微。** 唯一 + 非退化 ⟹ 光滑延拓；$\partial_{t_i}\ell_{g_t}(c)=\int_{\gamma_c(g_t)}f_i\,ds_{g_t}$（包络公式）。
- **一致收敛。** $F_n(h)=w_n\ell_h(c_n)=\tfrac\pi2i(\alpha_n,C_h)\to\ell_h(C_g)$ 点态；由自由同伦类极小性与共形度量的点态比较，$|\log F_n(g_t)-\log F_n(g_a)|\le\|\sum(t_i-a_i)f_i\|_\infty$，等度连续 ⟹ 一致收敛。
- **极大化。** $Q(t)=\ell_{g_t}(C_g)-S(t)-|t|^2\le-|t|^2$（Lemma 4.2），$Q(0)=0$；$Q_n$ 的极大点 $t_n\to0$ 且在内部；一阶条件给出
  $$\int_Mf_i\,d(\pi_*\nu_n)=\int_Mf_ie^{\sum_j(t_n)_jf_j}dA_g+2(t_n)_i\to\int_Mf_i\,dA_g .$$
- **对角线选择。** 对可数一致稠密的检验函数族（常函数在首位）逐级取前 $m$ 个，得 $h_m\to g$（$C^\infty$），$\pi_*\nu_m\rightharpoonup dA_g$，质量 $\to A_g$，$C_{h_m}(\nu_m)=\alpha_{n(m)}\to C_g$。
- **极限 current 与底空间投影共同确定测度。** 弱极限 $\nu$ 对 $g$ 不变、$R$-对称、$\pi_*\nu=dA_g$，且 $C_g(\nu)=C_g$（Lemma 4.1）；Prop. 4.3 给出 $\nu=L_g$。归一化消去权重。

**判定：** `VERIFIED`。

### J. 主定理的拼装

- **Theorem 1.2** = Prop. 3.5 + Baire 论证。受 G1 影响。
- **Theorem 1.3**（$\chi<0$）= Prop. 5.3 + Lemma 5.2：$E_k$ 开（非退化延拓）且稠密；由 $m_g$ 不是周期轨道测度得两两不同。$\chi\ge0$ 时 $\mathcal O=\varnothing$，命题空真。
- **Theorem 1.1。** $\mathcal C$ 上：Theorem 1.2 的剩余集 ∩ Li–Staffa 剩余集。$\mathcal O$ 上：Theorem 1.3，由单条收敛加长度下界推出累积收敛（加权 Cesàro）。$\partial\mathcal N$ 无处稠密；开子空间中的贫集在全空间中仍是贫集。
- **拓扑情形是否齐全。** $S^2,\mathbb{RP}^2$（$\mathcal N=\varnothing$）；$T^2$、Klein 瓶（$\mathcal N$ 为平坦度量，内部为空）；$\chi<0$ 可定向与不可定向（经定向覆盖）。全部覆盖。
- **累积等分布与单条逼近的区分。** 稿件在陈述中区分清楚：$\mathcal C$ 上只有累积（且序列可重复），$\mathcal O$ 上是单条。建议在 Theorem 1.1 后注明这一点。
- **$S^2,\mathbb{RP}^2$。** 对任意度量 $\mathcal P_g=\{m_g\}$：$u=\mu-m_g$ 满足 $Xu=0$、$u_0=0$、$u_{\pm1}=0$；亏格 0 上没有全纯 $k$-微分（$k\ge1$），故 $\eta_-|_{\Omega_k}$ 单，对模方程归纳得 $u=0$。因此这两个曲面上 Theorem 1.1 直接由 [11] 得到，不依赖 Prop. 3.5。

---

## 4. 对抗性反例搜索（Phase III）

| 检验对象 | 例子 | 结果 |
|---|---|---|
| C6.1、L3.1、L3.3 | 圆球面 | 一致：唯一性即 Funk 变换在偶函数上的单性；纤维全纯不变分布只有常数 |
| C6.1 | 旋转球面 | 一致：Abel 方程 $\tfrac2\pi\int_0^r\rho(c)(r^2-c^2)^{-1/2}dc=1$ 在 $(0,r_{\max}]$ 上只有解 $\rho\equiv1$ |
| T1.2、P4.3 | 平环面 | 不唯一（不在 $\mathcal C$ 内，与 Remark 6.2 一致）；(4.9) 第一个不等式对有限个方向的测度取等号 |
| **L3.1、C2.2b、L3.3、P3.4、T1.2** | **旋转环面（属于 $\mathcal C$，可取解析）** | 见下 |
| T1.2 型唯一性、P4.3 | 双曲曲面 | 与 Han 的定理一致 |
| (4.13) | 纤维测度含原子 | 恒等式成立 |
| P3.4、L5.2、§4 | 反双曲轨道、单侧测地线、迭代 | 论证不变 |

**旋转环面的检验（最有信息量的一个）。** 度量 $ds^2+r(s)^2d\varphi^2$，Clairaut 积分 $I=r\cos\alpha$。形如 $\rho(I)\,m_g$（$\rho$ 偶）的不变测度的底空间密度为 $\tfrac2\pi\int_0^r\rho(c)(r^2-c^2)^{-1/2}dc$。

- Killing 场给出法 Jacobi 场 $-r\sin\alpha$：$|I|<r_{\min}$ 时无零点（无共轭点），$r_{\min}<|I|<r_{\max}$ 时在转向点为零（有共轭点）。
- 在 $[0,r_{\min}/2]$ 上任取有界 $\sigma$（可以不连续），只需满足一个线性条件；再由 Abel 方程在 $[r_{\min},r_{\max}]$ 上解出 $\sigma$，它有界且在内部解析。于是 $(1+\varepsilon\sigma(I))m_g\in\mathcal P_g\setminus\{m_g\}$。数值验证纤维平均为零（误差 $10^{-6}$）。

由此：(i) $\mathcal P_g$ 是无穷维的，Theorem 1.2 不可能对 $\mathcal C$ 中**所有**度量成立——与稿件只断言 generic 相符，也说明 Han 定理中的遍历性假设不能简单去掉；(ii) 密度在非共轭方向上自由、在共轭方向上被迫解析——正是 [2, Cor. 4.2] 与 Lemma 3.3 的预言；(iii) 非负密度不可能在共轭区的一段 $I$ 上为零（因为 $r\mapsto\int_0^{c_1}\rho(c)(r^2-c^2)^{-1/2}dc$ 严格递减）——正是 Lemma 3.1 的机制；(iv) 流可积、无横截同宿——Prop. 3.4 的假设不可去掉。**没有与任何论断矛盾。**

**显式例子（盲审 A 给出，我已手算核对）。** 在旋转环面上取 $\rho_a(I)=\dfrac{|I|}{\sqrt{I^2-a^2}}\,\mathbf 1_{|I|>a}$，$0<a\le r_{\min}$。由
$$\frac2\pi\int_a^r\frac{c}{\sqrt{c^2-a^2}}\,\frac{dc}{\sqrt{r^2-c^2}}=\frac2\pi\cdot\frac\pi2=1\qquad(r\ge a)$$
知 $\rho_a\,m_g\in\mathcal P_g\setminus\{m_g\}$。可容许条件 $a\le r_{\min}$ 恰好等价于"支集 $\{|I|\ge a\}$ 包含全部共轭方向 $\{|I|>r_{\min}\}$"：Lemma 3.1 在这个例子里是精确的（sharp），没有被违反。盲审 A 还报告了 Liouville 环面 $(f(x)+h(y))(dx^2+dy^2)$ 上的同类显式例子（我未重算）。

**假设去除试验。**

- 去掉"零阶模为常数"：$Xu=0$ 在 $k=1$ 处失败；相应地，底空间密度非常数时偶密度可以在共轭区的一段上为零，Lemma 3.1 的结论不成立。
- 去掉 $R$-不变性：$k=0$ 处只剩 $\operatorname{Re}\eta_-\mu_1=0$。并且唯一性在 $\mathcal C$ 的一个**非空开子集**上失败（盲审 A 的例子，已核对）：取椭圆扭转闭测地线的定向轨道周围的 KAM 不变集 $A$（$A\cap RA=\varnothing$），则 $(1+\mathbf 1_A-\mathbf 1_{RA})\,m_g$ 是不变概率测度，底空间投影仍为归一化面积（$R$ 保持每条纤维及其测度），却不是 $m_g$。所以 Theorem 1.2 中的对称性假设不可去；这也说明 Han 的定理（不要求对称性）必须依赖遍历性。
- 去掉解析性：Prop. 3.4 的同宿论证失效（这正是需要 Baire 论证的原因）。
- 去掉横截同宿：旋转环面。
- 去掉"$\Gamma$ 有共轭点"：$u$ 在 $\Gamma$ 附近未必解析。

未找到反例并不构成正确性的证明。

---

## 5. 外部依赖核对（Phase IV，详见 DEPENDENCIES.md）

| 依赖 | 状态 |
|---|---|
| [2] Thm 4.1、Cor. 4.2、Lemma 5.2 | 已核对；所需情形另有独立推导 |
| [11] Thm 1.1 | 已核对（闭 2-流形、$C^\infty$ generic、底空间检验函数） |
| [6] Thm A 与引言 | 已核对；两点保留：正则性类未写明（G1）；横截性来自条件 (ii) |
| [15] §2.3、Prop. B.2、App. C、Prop. D.2 | 已核对 |
| [16] §8 Thm 1、Thm 2(a)(d) | 已核对 |
| [5] Cor. 2.5、Prop. 2.6、4.1、Def. 4.2、Prop. 4.4；[13] Prop. A.1（正式发表版） | 已核对 |
| [4]、[8]、[10]、[14]、[12, Thm 1.4]、[7] 的编号条目 | 已核对（仅用于引言） |
| [3]（Bonahon 1988） | 原文未能打开；所需两条事实已在 Bonahon 1986（英译本，Prop. 4.4、4.5）中核对；编号"Prop. 2–3"未确认 |
| [9]（Hopf） | 原文未能打开（`NOT CHECKED`）；陈述经带证明的讲义（Howard）确认 |
| [1]（bumpy）、Hörmander 原书 | **未能打开，`NOT CHECKED`**；标准结果（Hörmander 的几条经 [15] 转述核对） |
| [12] "偶函数"之说 | **在所引版本中不存在（E1）** |

---

## 6. 新颖性与优先权（Phase VI，详见 NOVELTY.md）

- 未检索到与 Theorem 1.1 相同或更强的已有结果；该定理蕴含一个近年文献明确称为公开的问题的解决。
- 最接近的先行工作：Han（arXiv:2611.18817，2026 年 11 月）在 Liouville 测度遍历的假设下证明唯一性；§2.2 的构造与之相同（稿件已说明），两者互不蕴含。
- 应补充引用：De Rosa–Halavati（arXiv:2610.18599，维数 3–6 的 Grassmannian 等分布）；Rodriguez Hertz–Rodriguez Hertz–Wu（arXiv:2610.27697，非正曲率曲面的遍历性）；Flaminio 1992（正曲率 $S^2$ 的刚性）。
- 检索范围有限（无 MathSciNet/zbMATH；未系统扫描近几周的 arXiv），不作普遍新颖性断言。

---

## 7. 问题清单

### G1 — 缺口（局部，可修补）

- **位置：** Prop. 3.5 的证明，第 6 页第 2–3 段；§2.3 第 4 页对 [6] 的转述。
- **原断言：** "Choose a $C^r$ metric $g_1$ in the ball which is Kupka–Smale … If $M$ is oriented, Contreras–Oliveira supplies a transverse homoclinic to this hyperbolic orbit."
- **最早失效的推理：** 把 [6, Theorem A] 应用于仅 $C^r$（$r\ge5$ 有限）的度量 $g_1$。出处中 Theorem A 没有写明度量的正则性类；其证明经由曲线缩短流与 [4] 的截面构造，后者按光滑度量书写。另外"横截"并非定理结论的一部分，而是来自 Kupka–Smale 条件 (ii) 取 $\gamma=\eta$。
- **数学说明：** 这不是一个已知的错误——[6] 自己在引言中陈述了 $C^r$-generic（$r\ge5$）的推论——而是被引用定理的假设没有被核实。注意不能用"$C^r$ 中剩余"推出"存在光滑的 Kupka–Smale 度量"：光滑度量在 $C^r$ 度量空间中是贫集。
- **范围（盲审 A 的细化，已采纳）：** 只涉及延拓轨道在 $g_1$ 下为**双曲**的分支。若延拓轨道为椭圆，所取的附近双曲轨道可取为极小 Birkhoff 轨道，其同宿轨道由扭转映射理论给出（[6] 引言如此陈述），不需要 Theorem A。
- **反例：** 无。
- **修补：** 见 `REPAIR_PLAN.md` R1：把 $g_0$ 直接取为光滑的、同时属于 Li–Staffa 集、Kupka–Smale 集与扭转条件集的度量，在光滑范畴内应用 Theorem A，最后才做解析逼近；需要引用 Kupka–Smale + 扭转的 $C^\infty$-genericity。该修法顺带去掉对 [1] 的依赖。
- **下游后果：** Theorem 1.2；Theorem 1.1 在 $\mathcal C$ 上且 $\chi(M)\le0$ 的部分。Theorem 1.3、Corollary 6.1 以及 $S^2,\mathbb{RP}^2$ 上的 Theorem 1.1 不受影响。

### E1 — 引用错误（不影响证明）

- **位置：** §1.1，第 2 页第一段。
- **原断言：** "Liu and Liu [12, the paragraph following Theorem 1.2] explicitly observe that their reversible Finsler result extends to all even functions on the unit cotangent bundle."
- **最早失效之处：** 该转述本身。在 arXiv:2206.15152v3 全文中（分两次、覆盖全文检索），所有定理的检验函数都取在曲面 $\Sigma$ 上；"even""reversible""antipodal"等词不出现；v3 的 Theorem 1.2 是 Riemann 情形的 Reeb current 陈述，其后一段只是比较长度并推出测地线定理。
- **修补：** 删去或改为出处支持的说法。
- **下游后果：** 仅影响"与已有结果的关系"一节的准确性。

### 省略的标准论证（已在本报告补全，不构成缺口）

| 编号 | 位置 | 内容 |
|---|---|---|
| M1 | §2.2 | 只写出 $k=1$ 的端点方程；$k=0$ 的方程 $\eta_-\mu_1=0$ 用到 $R$-不变性，应明示 |
| M2 | Lemma 3.1 | 分布 $F$ 与间隙上 Herglotz 边界函数的等同（Abel 平均 + 控制收敛）；$a_k$ 的标架依赖 |
| M3 | Lemma 3.3 | $\mathrm{WF}_A$ 的流不变性应说明来自解析流映射的协变性；固定截断 $\chi$ 为何可容许 |
| M4 | Prop. 3.4 | 解析稳定流形定理未引；$u$ 在流饱和上解析故不变性为点态恒等式 |
| M5 | §4.1 | "相交 ⇔ 端点交错"的两行推导 |
| M6 | Lemma 4.1 | 端点映射关于 $(h,v)$ 的联合连续性 |
| M7 | Prop. 4.3 | $\int K_\varepsilon\,dA\to1$（非恒等于 1）；提升交点的唯一性；$i$ 的约定 |
| M8 | §1.1 | 由 Gelfert–Ruggiero 推出"单条周期测度逼近 Liouville"的两句话论证未给出（I-g，`NOT CHECKED`，不用于证明） |
| M9 | Lemma 5.2 | 唯一性论证需先重新标号，使第一条的迹不含于第二条的迹（盲审 B） |
| M10 | (5.3)、Prop. 5.3 | (5.3) 在闭球上使用，需 $g_t\in\mathcal O$ 在球的一个开邻域上成立（显然可安排）；(2.1) 按概率测度陈述，却用于质量有界的有限测度（盲审 B） |
| M11 | Prop. 3.5 | "transverse homoclinic"的横截性应注明来自 Kupka–Smale 条件 (ii)；[6] 本身已通过二重覆盖化约到可定向情形，稿件的提升论证是多余但正确的（盲审 A） |

---

## 8. 第二轮复核（协议 §9）

### 8.1 做法

- **两名独立审阅者**（各自只拿到原稿与审查规则，未被告知首轮的任何结论）：A 审 §2–3 与 Corollary 6.1，B 审 §4–6。两者都通读全文、从假设出发重建证明、做反例搜索并查阅来源。
- **自我反驳**：对首轮标为 `VERIFIED` 的条目逐条检查我的重建是否引入了稿件没有的假设。

AI 审阅者之间的一致不是数学证据。下面的一致性只说明三次相互独立的重建都没有找到错误。

### 8.2 一致之处

- 两份盲审都没有发现错误。
- A 独立找到的唯一缺口就是 **G1**（位置、最早失效的推理、修法都与首轮相同）。A 对 Theorem 1.2 的判定：严格意义下 NOT YET ESTABLISHED，非假，内部无缺口。
- B 的判定：Theorem 1.3 成立；由 Theorem 1.2、1.3 与 Li–Staffa 推出 Theorem 1.1 的拼装成立；$\chi>0$ 时对 Theorem 1.2 的依赖可经 Corollary 6.1 去掉（与首轮的观察相同）。
- 关键常数与恒等式——(4.3)、(4.4)、(4.10)、(4.12)、(4.13)、Herglotz 公式 (3.1)、余切传输下的 Jacobi 方程、Lemma 5.2 的 Fermi 坐标计算——三方独立推导并各自做了数值或符号核对，结果一致。
- 三方不约而同地选用了旋转环面作检验对象，结论相同。

### 8.3 分歧与补充（逐条记录）

| # | 事项 | 首轮 | 盲审 | 处理 |
|---|---|---|---|---|
| 1 | Theorem 1.3 的判定 | `NOT CHECKED`（因 [3] 原文打不开） | B：`VERIFIED`（以标准外部定理为条件），并指出同样的陈述见 Bonahon 1986 的 Prop. 4.4、4.5 | 我读了该文英译本并确认两条陈述；改判 `VERIFIED`（$\chi<0$） |
| 2 | [13, Prop. A.1] 的定位 | 在出版社页面确认正式发表版有此附录命题 | B：未能确认（arXiv 版无附录） | 以出版社页面为准；事实本身是 Green 1954 的经典结果 |
| 3 | G1 的范围 | 未区分分支 | A：只影响双曲分支；椭圆分支的同宿来自扭转映射理论 | 采纳，已写入 §3.F 与 §7 |
| 4 | Prop. 3.4 的唯一延拓 | 依赖 [15, Prop. D.2]／Hörmander Thm 8.5.6′ | A：给出初等替代论证（纤维上的 Herglotz 函数在一段弧上为常数 ⟹ 恒为常数；再用流饱和与 Hopf–Rinow） | 我核对了该论证（§3.E）；该步不再依赖解析波前集的唯一延拓定理 |
| 5 | 去掉 $R$-不变性 | 只指出 $k=0$ 端点方程失效 | A：给出 KAM 集的例子，唯一性在 $\mathcal C$ 的非空开子集上失败 | 核对成立（§4） |
| 6 | 显式例子 | 用 Abel 方程构造（需数值求解） | A：闭式 $\rho_a$；Liouville 环面 | $\rho_a$ 已手算核对（§4）；Liouville 环面的例子我未重算 |
| 7 | Prop. 3.4 的可检验性 | 未提 | A：没有可算例子满足其假设，只有证明层面的检查 | 同意，已记为审计局限（§3.E） |
| 8 | Whitney、Anosov 的定位 | Whitney 已在 OCR 副本中核对；Anosov 未核对 | A：两者都未核对；另经 Contreras–Paternain 的预印本确认 bumpy 定理对 $2\le r\le\infty$ 陈述 | Whitney 以首轮为准；bumpy 定理的陈述有了一个二手确认，Anosov 的编号仍未核对 |
| 9 | 省略的标准论证 | M1–M8 | A、B 另补 M9–M11 | 已并入 §7 |
| 10 | 非退化性的作用 | 视为 Prop. 5.3 的输入 | B：Prop. 5.3 只需唯一性（Danskin 包络定理），非退化性只用于 $E_k$ 的开性 | 同意；不影响结论 |

没有任何一条分歧涉及"某个数学论断是否成立"；分歧都在外部出处能否确认、缺口范围的粗细，以及补充论证上。

### 8.4 自我反驳的结果

- **Lemma 3.1：** 重建只用到 $F\in\mathcal D'(SM)$、$XF=0$、$F_0\equiv1$、$F_1=0$，均为稿件所有。无新增假设。
- **Lemma 3.3：** 复查了 $|\xi|$ 较小时的估计（由 $\mathcal E'$ 中的有界性吸收进常数）、常数对 $N$ 的一致性、以及 $\xi(V)$ 与坐标 $\xi_\theta$ 的对应。无新增假设。
- **Prop. 3.4：** 我的重建用到两条稿件未写出的事实——解析稳定流形定理、$u$ 在流饱和上解析——都是标准事实而非新假设。
- **Prop. 4.3：** 复查了 (4.10) 中提升交点的唯一性与"端点交错 ⇔ 实际相交"；无新增假设。
- **Prop. 5.3：** 复查了量词顺序（先固定 $\alpha_n$，对每个 $m$ 取 $\mathbb R^m$ 中的球，再取 $n(m)$）；无新增假设。

### 8.5 仍然建议的人工复核

1. Lemma 3.3 与 Prop. 3.4：请熟悉解析微局部分析或 [2] 的专家过目。
2. Prop. 3.5：向 [6] 的作者确认 Theorem A 的正则性类，或按 R1 改写。
3. [2] 的 Theorem 4.1／Corollary 4.2 与 [11] 的 Theorem 1.1：对照 PDF 重读陈述（[11] 的作者即本稿读者，可直接确认其对不可定向曲面的适用范围）。

---

## 9. 最终判定与审计范围

### 9.1 判定

| 主定理 | 判定 |
|---|---|
| Theorem 1.1 | **NOT YET ESTABLISHED**（已验证的部分：$M=S^2,\mathbb{RP}^2$；以及 $\chi(M)<0$ 时 $\mathcal O$ 的剩余子集） |
| Theorem 1.2 | **NOT YET ESTABLISHED** |
| Theorem 1.3 | **VERIFIED**（$\chi(M)<0$；$\chi(M)\ge0$ 时空真，依据 Hopf 定理，原文未打开） |

### 9.2 阻止验证的最小未决集合

1. **G1**：[6, Thm A] 在 $C^r$ 度量上的适用性（或按 R1 改写 Prop. 3.5，并给出 Kupka–Smale + 扭转的 $C^\infty$-genericity 出处）。——影响 Theorem 1.2，以及 Theorem 1.1 在 $\chi(M)\le0$ 的 $\mathcal C$ 部分。
2. **[1]** 的原始出处（若采用 R1 则不再需要）。——影响 Theorem 1.2。
3. **[9]** 的原文。——只影响 $\chi(M)=0$ 时 $\mathcal N$ 的刻画（陈述已间接确认）。

第 2、3 项是经典结果，预期只是手续；第 1 项是唯一需要动笔的地方。

### 9.3 实际审计范围

- **完整重建的部分：** §2、§3、§4、§5、§6 的全部编号命题与证明中的必要未编号论断（清单见 `CLAIM_LEDGER.md`）。
- **只核对陈述、未审证明的外部结果：** [2]、[4]、[5]、[6]、[7]、[8]、[10]、[11]、[12]、[13]、[14]、[15]、[16]。
- **未能核对的：** [1]、[3]（1988）、[9] 的原文；Hörmander 专著；[6] arXiv 版的后约 30%；[11] 所依赖的 Weyl 律与 Chodosh–Mantoulidis 定理对不可定向曲面的适用性；Contreras–Paternain 的 Thm 2.5；期刊卷期页码（[6]、[11]）。
- **未做的事：** 没有形式化验证；没有人工通读外部 PDF；没有咨询领域专家。

没有强行给出肯定结论，也没有强行给出否定结论。
