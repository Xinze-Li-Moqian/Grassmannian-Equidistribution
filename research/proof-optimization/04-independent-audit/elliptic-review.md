# 每个固定共形类中的椭圆开集和周期平均障碍

本记录复核 [原有椭圆机制](../../literature-review/elliptic-obstruction.md)，给出一个新的等温模型。模型的首返映射已经处于精确的作用量正规形。两条路线均能证明开集反例。第一条直接核对四阶非共振和第一 Birkhoff 系数，第二条只用一段固定作用量环带上的扭转，并进一步得到 Lipschitz 反例。

## 1. 精确结论

对每个闭连通光滑曲面 $M$ 及任意预先给定的光滑共形类 $\mathscr F$，有一个环境 $C^\infty$ 开集 $\mathcal U\subset\mathcal C$，与 $\mathscr F$ 相交，使以下现象对每个 $h\in\mathcal U$ 成立。若需要同一个开集适合所有共形类，可取各次构造所得环境开集之并。

1. 在 $\mathcal K_h$ 中有任意多个两两不交的非空开集，每个都同时在测地流及反向下不变。
2. 任何固定条数 $k$ 的有向或对称周期概率任意权重混合都不能逼近 $\bar\mu_h$。结合 [严格正性](fourier-review.md)，仅要求底投影趋向 $\alpha_h$ 仍不可能。若某一列有限组合的底投影趋于 $\alpha_h$，合并几何像相同的项后，其几何轨道数必须趋于无穷。
3. 存在非 Liouville 的流不变概率，底投影恰为 $\alpha_h$，密度可取为统一有正下界的 Lipschitz 函数。它们的反向对称化等于 $\bar\mu_h$。这些奇扰动不能自动满足 [闭第一矩条件](fourier-review.md)，事实上可直接验证下面的非负局部构造违反这一条件。
4. 与在每一类稠密 $G_\delta$ 的泛型结论合用，得到每个指定共形类内非空相对开集上的剩余例子。在这些度量上偶测度投影具有唯一性，周期向量稠密，仍需无界条数的平均，并且存在非偶的面积投影概率。

第 1 条和第 2 条的相空间部分不用谱定理和 Fourier 正则性。第 2 条关于底投影的加强依赖本文自身的支撑或正性。第 3 条的有界密度版本只需第一条路线，Lipschitz 版本使用第二条路线的正测度环面族。这里不声称每个有共轭点的度量均有椭圆轨道。

## 2. 任意共形类的精确模型

在 $g_0\in\mathscr F$ 的等温圆盘中取极坐标 $(\rho,\theta)$，在不含中心点的小圆环上令 $r=\log(\rho/\rho_0)$。则 $g_0=e^{2l}\rho^2(dr^2+d\theta^2)$。取 $\kappa=2$，在 $|r|$ 很小的环带内指定

$$
\tag{1}
g=(1-\kappa r^2)(dr^2+d\theta^2).
$$

由 $\tfrac12\log(1-\kappa r^2)-l-\log\rho$ 给出所需共形指数。在稍大但仍满足 $1-\kappa r^2>0$ 的环带内用光滑截止，把指数延拓成外部为零的光滑函数。于是 $g\in\mathscr F$，原曲面整体可不可定向。全过程只动实际共形因子。

中心圆 $r=0$ 的法一阶导数为零，故它是简单闭测地线，周期 $2\pi$。由 $K=-e^{-2u}\Delta u$、$u=\tfrac12\log(1-\kappa r^2)$ 可知沿中心圆 $K=\kappa$。法方程 $j''+\kappa j=0$ 给间距 $\pi/\sqrt\kappa$ 的共轭点。单位能量余球上的共轭动量满足

$$
p_r^2+p_\theta^2=1-\kappa r^2.
$$

选正向 $p_\theta>0$，以 $\theta$ 为时间，在截面上写 $p=p_r$。约化 Hamiltonian 为

$$
H=-p_\theta=-\sqrt{1-p^2-\kappa r^2}.
$$

可直接用隐函数求导验证。令 $\mathscr H_h=\tfrac12 |p|_h^2$，在能层 $\mathscr H_h=1/2$ 上解 $p_\theta=-H_h(\theta,r,p)$。$\partial_{p_\theta}\mathscr H_h>0$ 时，Hamilton 方程除以 $\dot\theta$ 后正是 $dr/d\theta=\partial_p H_h$、$dp/d\theta=-\partial_r H_h$。这对所有附近度量成立，且 $H_h$ 在一固定小管中光滑依赖度量的有限阶导数。截面形式 $dr\wedge dp$ 不随度量改变。

令 $x=\kappa^{1/4}r,\ y=\kappa^{-1/4}p$，这是辛缩放。令 $I=(x^2+y^2)/2$，$z=x+iy$。模型给

$$
\tag{2}
H(I)=-\sqrt{1-2\sqrt\kappa I},\qquad
H'(I)=\frac{\sqrt\kappa}{\sqrt{1-2\sqrt\kappa I}},
\qquad
H''(I)=\frac{\kappa}{(1-2\sqrt\kappa I)^{3/2}}.
$$

在约定 $x'=H_y,\ y'=-H_x$ 下，$z'=-iH'(I)z$，所以经过 $\theta$ 的一周后，首返映射恰为

$$
\tag{3}
P(z)=e^{-2\pi i H'(|z|^2/2)}z
=\exp\bigl(-2\pi i\sqrt\kappa-i\pi\kappa |z|^2+iO(|z|^4)\bigr)z .
$$

因此用 $\omega+\alpha|z|^2$ 的角度规范，$\alpha=-\pi\kappa$。若以 $I$ 为变量，角度一阶导数为 $-2\pi\kappa$。反向角坐标翻转符号，非零性不变。乘子是 $e^{\pm2\pi i\sqrt2}$，特别地 $j=1,2,3,4$ 时相应 $j$ 次幂都不等于一。此模型不用递推求正规形或选取另一个泛型度量。

## 3. 路线一，椭圆点周围的 Moser 不变圈

**外部输入。** B. Khesin, S. Kuksin, D. Peralta-Salas, *Global, Local and Dense Non-mixing of the 3D Euler Equation*, Arch. Ration. Mech. Anal. **238** (2020), 1087–1112. [刊本 Appendix C，(C.1)–(C.3) 及其后证明](https://link.springer.com/article/10.1007/s00205-020-01556-w#appendices) · [预印本 pp. 16–18](https://arxiv.org/pdf/1911.04363v1#page=16)。已逐项核对刊本的四阶非共振、$C^4$ 保面积和 $\alpha\ne0$ 条件。作者的 Appendix C 作为独立的二维局部论证，给出围绕原点且积到原点的不变圈。原文由缩放后高次迭代的不变圈得到原映射不变圈，这里只使用其结论。

测地流的同一应用见 G. Knieper, B. Schulz, *Geodesic Anosov flows, hyperbolic closed geodesics and stable ergodicity*, Proc. Amer. Math. Soc. **152** (2024), 4277–4283. [DOI](https://doi.org/10.1090/proc/16423) · [v1 §4，p. 6](https://arxiv.org/pdf/2202.05084v1#page=6)。该处明确写出任意小的绕数一不变简单闭曲线及其流悬挂。不要省去前一个来源的有限阶非共振条件。本轮没有用数论意义的 Diophantine 开性，也不把原始专著未经核定的编号作为证据。

**开性复核。** 附近度量 $h$ 的局部首返 $P_h$ 由上节的光滑周期 Hamiltonian $H_h$ 产生，故光滑保面积。若需把局部映射变成整圆盘上的自微分同胚，可在稍大截面盘内把 $H_h$ 乘一径向光滑截止，外圈取恒零。有限一次返回的中心邻域留在截止为一的区域，故映射的 germ 不变，扩张在大盘边界附近为恒等。$DP_g-I$ 可逆，故不动点连续延续。椭圆性在保持面积且迹在 $(-2,2)$ 内时为开条件。到四阶的非共振仍开。第一 Birkhoff 系数只依赖三阶 jet。可先在近原点的线性部分上连续选取辛标架使之为平面旋转，再用二、三阶同调方程消去非共振项。相应分母为有限个 $\lambda^j-1$ 的非零倍数，$1\le|j|\le4$。余下的 $z^2\bar z$ 角系数连续。由 (3) 非零，缩小环境邻域后仍非零。这只涉及有限次度量微分的控制，给出真正的光滑开集。

对每个这样的 $h$，可取一列套嵌的不变 Jordan 圈收缩到延续的不动点。每个内盘因中心固定而被保持。中心有向轨道和其反向轨道不交。若同一点处遇相反速度，测地线唯一性会在两时刻的中点给零速。中心轨道有共轭对的性质在附近度量和初值中由 Jacobi 单零点变号保持。用紧性选取两个不交的小管，包含在 $\mathcal K_h$ 内。缩小首返盘，确保一个返回周期内始终留在正管且 $p_\theta>0$、$\dot\theta>0$。对相邻两圈间开环带作流悬挂，得到彼此不交的非空开不变集 $B_i$。单调角坐标每过 $2\pi$ 回截面一次，故不同悬挂不会互相重叠。反向集 $RB_i$ 在负管内。于是 $U_i=B_i\cup RB_i$ 具有所需的两种不变性。

## 4. 路线二，固定环带及 Lipschitz 加强

**外部输入。** B. Khesin, S. Kuksin, D. Peralta-Salas, *KAM theory and the 3D Euler equation*, Adv. Math. **267** (2014), 498–522. [DOI](https://doi.org/10.1016/j.aim.2014.09.009) · [作者收录刊本 §3，Conditions 1–2、Theorem 3.2 及 Remarks 3.3–3.4，pp. 503–505](https://www.math.toronto.edu/khesin/papers/KAM_Euler_AdvMath.pdf#page=6) · [预印本 pp. 8–9](https://arxiv.org/pdf/1401.5516#page=8)。已对照刊本。

该定理在体积坐标 $\mathbb T^2\times(-\gamma,\gamma)$ 中取 $V=f(s)\partial_\varphi+g(s)\partial_\theta$，假设 $f^2+g^2>0$ 及 $|f'g-fg'|\ge\tau>0$ 遍及区间。对足够小的高阶 $C^k$ 扰动 $W$，要求 $\iota_W\Omega$ 为恰当二形式。则有接近恒等的 $C^1$ 坐标变换及正测度横参数集，其对应的二维环面在 $W$ 下不变。定理还给补参数集长度 $O(\sqrt\varepsilon)$ 的估计，$\varepsilon$ 为扰动大小，常数依赖固定模型。下文不需要最优可微阶或准周期流的定量性质，选择任一充分高的固定 $k$ 即可。

**逐项核对。** 在 (2) 的某个固定小作用量区间 $0<a<I<b$ 上工作，取其略大闭包仍在 $\mathcal K_g$ 的正向小管。$x+iy=\sqrt{2I}e^{-i\varphi}$ 时 $dr\wedge dp=d\varphi\wedge dI$。以 $\theta$ 作时间的轨道场为

$$
Y_h=\partial_\theta+(H_h)_p\partial_r-(H_h)_r\partial_p,\qquad
\Omega=d\theta\wedge dr\wedge dp .
$$

直接计算

$$
\iota_{Y_h}\Omega=dr\wedge dp-d\theta\wedge dH_h=d(r\,dp+H_h\,d\theta).
$$

故扰动自动满足恰当无散条件，避免了仅凭局部面积保持推断全局零通量。未扰动的 $Y_g=\partial_\theta+H'(I)\partial_\varphi$ 由 (2) 满足 $|H''|\ge\kappa>0$。平移 $I$ 的中点到零即合该定理设定。若按全局场的形式调用定理，把 $r\,dp+H_h\,d\theta$ 乘一个在此闭环带等于一、稍大环带外为零的截止，延拓到固定三环面并取外微分，再由标准体积反解向量场即可。延拓后在目标环带上不变，在整三环面上仍恰当无散。只在 $C^1$ 坐标变换前后都位于目标环带的较小中段取环面，完全避开延拓部分。$h\to g$ 光滑时这些场在所需固定 $C^k$ 范数中趋近。$Y_h$ 和原单位速测地场相差一个严格正因子，两者有相同不变集合和不变函数。

因此缩小一次环境邻域后，每个 $h$ 在一段固定小环带内都有 $C^1$ 坐标 $(\bar\varphi,\bar\theta,s)$ 和正长度紧集 $C$，使每个 $s\in C$ 对应的完整环面均流不变。选其内部较小区间保留正测度，再取紧子集，保证两个端点附近都可由同一坐标覆盖。任两不同参数的环面之间的开层彼此隔开，一条轨道不可能跨过不变环面。这样已经得到第 1 条，不需要先构造首返的 Birkhoff 正规形。该路线只用固定环带上的扭转，(1) 中甚至可取任意 $\kappa>0$。

**Lipschitz 奇扰动。** 令 $s_-,s_+$ 为 $C$ 的两个端点，$L=|C|>0$，定义

$$
A(s)=\int_{s_-}^{s}\mathbf 1_C(t)\,dt,\qquad
b(s)=A(s)\bigl(L-A(s)\bigr)
\quad (s_-\le s\le s_+).
$$

在环带外延为零。$b$ 是非负非零 Lipschitz 函数，端点处均为零，在 $C$ 的每个补区间上常值。$C^1$ 坐标变换在所选紧带上双 Lipschitz，故由横坐标定义的函数 $B$ 在整个单位丛仍 Lipschitz。$C$ 中各环面不变，补区间上的轨道无法穿过其不变边界，故 $B$ 流不变。正向小管和反向小管不交，故

$$
a=B-B\circ R,\qquad
d\sigma_\epsilon=(1+\epsilon a)d\bar\mu_h,\qquad
0<|\epsilon|<1/\|a\|_\infty
$$

给非零奇扰动和严格正的 Lipschitz 密度。底投影的奇项在每根角纤维上消失，所得概率流不变且不同于 $\bar\mu_h$。

其第一矩一形式 $\beta$ 支撑在底圆环内。取支撑于稍大底圆环并在投影支撑附近等于一的非负光滑截止 $\psi$。因正向管上 $h(v,\partial_\theta)=p_\theta>0$，有

$$
\langle\beta,\psi\partial_\theta\rangle_{\alpha_h}
=2\epsilon\int B\,\psi\,p_\theta\,d\bar\mu_h\ne0 .
$$

若 $d\beta=0$，不变性还给 $\operatorname{div}\beta^\sharp=0$，等温坐标中的复系数由分布 Cauchy–Riemann 方程而全纯。因在环带外一非空开集为零，唯一延拓将迫使 $\beta=0$，矛盾。非定向时在连通定向双盖施行同一论证。因而第 5 节的低阶判据所加闭性确有作用。

## 5. 为什么有界条数永远不够

固定正整数 $k$，在同一个 $h$ 下取第 1 条中 $k+1$ 个开集 $U_i$。每一遍历不变概率对每个 $U_i$ 取值为零或一，故只能占其中至多一个。单条有向周期概率是遍历的。对称化后仍只占原来的集合，因为 $U_i$ 反向不变。于是每个至多由 $k$ 个这样的成分构成的凸组合，至多给 $k$ 个 $U_i$ 承担正质量。

若这类组合弱收敛于 $\bar\mu_h$，每个 $U_i$ 都有正极限质量。开集 Portmanteau 不等式使充分靠后的组合对所有 $k+1$ 个 $U_i$ 的质量均为正，矛盾。若仅有底投影收敛到 $\alpha_h$，先作反向平均再取紧性子列。其弱极限 $\sigma$ 流不变、偶、投影为归一面积。[候选稿 Proposition 的正性论证](../07-optimized-manuscript/sections/03-rigidity.tex) 给 $\mathcal K_h\subset\operatorname{supp}\sigma$。每个 $U_i\subset\mathcal K_h$ 仍有正质量，同样矛盾。取任何有界条数子列都会矛盾，故所需条数确实趋向无穷。该论证只用固定 $h$ 下的开集弱收敛，没有假设支撑集 Hausdorff 收敛，也没有断言不变圈在所有扰动下能连续编号。

## 6. 与旧模型比较及发表建议

[前次环带模型](../../literature-review/elliptic-obstruction.md) 取 $dr^2+f(r)^2d\theta^2$，$f=1-\kappa r^2/2$。$H=-f\sqrt{1-p^2}$ 的四次项为 $p^4/8-\kappa r^2p^2/4$。作同一辛缩放，旋转平均给 $\kappa(3/16-1/8)I^2=\kappa I^2/16$，故对 $I$ 的回归角一阶系数绝对值为 $2\pi\kappa/8$，原先计算成立。(1) 是一个不同的共形模型，角导数绝对值 $2\pi\kappa$，两个值不可混用。

正文只需解释有界条数障碍和一般奇不变扰动时，推荐 (1)–(3) 配合第一条路线。一段 Hamiltonian 计算即给非零扭转，随后使用不变圈和支撑。若要强调光滑刚性与有限正则性反例的边界，可采用第二条路线，在每个共形类的相对开集上得到 Lipschitz 奇扰动。主稿无须同时引入两套 KAM 证明。两条路线均可独立于原稿的实解析同宿机制、Kupka–Smale 泛性和正熵理论。
