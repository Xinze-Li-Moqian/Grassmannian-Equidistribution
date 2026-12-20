# 英文抽查与校准复核

## 按节抽样

按正文顺序，从 [逐段总表](final/paragraphs.csv) 各节的有差异文本中抽取一对。两稿各为 136–649 个折叠空白后的字符，来源为单个原块，剔除含标题命令、环境起止、陈列、插图及列表命令的块，以便直接读连续英文。固定随机种子 20261218，方法见 [samples.py](samples.py)。各节分别有 9、0、2、7、6、1、8 对合格文本。§2 的改动多在定义、备注和证明环境中，另取定点例子。所列 TeX 来自两份实稿，首组只重排空白和行宽。

### §1　比较文献的范围

**原稿**　U002，213–219 行

~~~tex
De Rosa and Halavati \cite[Theorem~1.3]{DRH} proved an anisotropic version of the
joint equidistribution statement in dimensions three through six. They fix the
ambient metric and construct hypersurfaces stationary for integrands $F_j$
converging smoothly to the area integrand. Here we obtain joint equidistribution
of points and unoriented tangent lines for closed geodesics of a single generic
Riemannian metric.
~~~

**修订稿**　94–101 行

~~~tex
De Rosa and Halavati \cite[Theorem~1.3]{DRH} proved an anisotropic
equidistribution result in ambient dimensions three through six. With the metric
fixed, they obtain joint equidistribution of points and tangent hyperplanes by
averaging over hypersurfaces stationary for integrands $F_j$ converging smoothly
to the area integrand. Theorem~\ref{thm:main} gives joint equidistribution of
points and unoriented tangent lines for closed geodesics of a single generic
Riemannian metric.
~~~

两篇结果都谈位置和切向信息。定稿注明一边是平均超曲面上的切超平面、被积函数在变，另一边是同一泛型度量的无向切线，并回指本文主定理。

### §3　分布与测试的约定

**原稿**　U008，276–280 行

~~~tex
For the rest of this subsection suppose $M$ is oriented. We identify measures with
scalar distributions by pairing $\mu$ with the test density
$\psi\,\dd\LiouvilleProb{g}$ via $\int\psi\,\dd\mu$. In this convention
$\LiouvilleProb{g}$ is represented by $1$.
~~~

**修订稿**　69–73 行

~~~tex
For the rest of this subsection suppose $M$ is oriented. We use
$\dd\LiouvilleProb{g}$ to identify test densities with test functions. Thus a
measure $\mu$ acts as a scalar distribution by
$\langle\mu,\psi\rangle=\int\psi\,\dd\mu$, and $\LiouvilleProb{g}$ is represented
by $1$. We extend the pairing by complex bilinearity.
~~~

把“用什么测度识别测试密度”和“测度怎样作用”分开。末句的双线性约定解释了随后对偶图中为什么出现 −k，也排除误用复共轭。

### §4　两个不同的动力学输入

**原稿**　U015，902–907 行

~~~tex
Let $p:\widehat M\to M$ be the orientation double cover when $M$ is nonorientable
and the identity otherwise. In both cases $p^*g_0$ is Kupka--Smale, by
Lemma~\ref{lem:cover-ks} when the cover is nontrivial. A lift of $\Gamma$ is
hyperbolic and lies in $\mathcal K_{p^*g_0}$ since the normal Jacobi equation is
unchanged. By \cite[Theorem~A]{CO} it has a homoclinic point, necessarily
transverse.
~~~

**修订稿**　212–218 行

~~~tex
Let $p:\widehat M\to M$ be the orientation double cover when $M$ is nonorientable
and the identity otherwise. In either case $p^*g_0$ is Kupka--Smale, by
Lemma~\ref{lem:cover-ks} in the nontrivial case. A lift of $\Gamma$ is hyperbolic
and lies in $\mathcal K_{p^*g_0}$ since the normal Jacobi equation is unchanged.
Applying \cite[Theorem~A]{CO} to this lift gives a homoclinic point, transverse by
the Kupka--Smale condition.
~~~

最后一句明确把存在性定理用于所选提升，横截性来自该提升所在度量的 Kupka–Smale 条件。这样不必假定底面的同宿轨在覆盖上仍为同宿。

### §5　交点参数与面积

**原稿**　U019，288–292 行

~~~tex
Fix an orientation for each segment. Each linked pair forces a transverse
crossing. The starting parameters that place the crossing inside both segments
form an open rectangle of area $s^2$ in $(\R/\Len{h_n}(\gamma_n)\mathbb Z)^2$
(Figure~\ref{fig:crossings}(a,b)).
~~~

**修订稿**　36–42 行

~~~tex
Fix an orientation for each segment. Each linked pair forces a transverse
crossing. For either orientation, the starting times that place this crossing in
the interior of a segment form an interval of length $s$. The two starting times
thus range independently over an open rectangle of area $s^2$ in
$(\R/\Len{h_n}(\gamma_n)\mathbb Z)^2$ (Figure~\ref{fig:crossings}(a,b)).
~~~

添一句单个起时区间为何长 s。两个方向固定后，两个起时可独立选取，面积 s² 的来源就与后文切平面内的正弦因子区分开了。

### §6　过渡到共形变分

**原稿**　U020，3–7 行

~~~tex
For $\chi(M)<0$, once the weighted classes approximate $C_g$,
Proposition~\ref{prop:angular} reduces our task to making the projected measures
converge to area. To test against $f$ we differentiate marked lengths for
$e^{2sf}g$. We shall vary the metric to match finitely many integrals at once.
~~~

**修订稿**　1–7 行

~~~tex
For $g\in\mathcal O$ and $\chi(M)<0$, suppose the weighted classes approximate
$C_g$. By Proposition~\ref{prop:angular} it remains to arrange that the
corresponding weighted orbital measures project in the limit to $\dd\Ar{g}$.
Differentiating marked lengths along $e^{2sf}g$ gives the integral of $f$ along a
minimizing geodesic. We shall vary the metric to approximate finitely many area
integrals at once.
~~~

把对象写实。要逼近的是未归一的面积元，长度导数给沿最短代表的积分。用 approximate 保持误差趋零的含义，避免读成有限时精确相等。

### §7　只对给定目标证明唯一提升

**原稿**　U025，110–119 行

~~~tex
Second, $\chi_*\LiouvilleProb{g}$ has a unique lift. The set of points of $Y$ with
nonsingleton fibers is Borel, since the points with fibers of diameter at least
$1/n$ form a closed set for each $n$. By \cite[Lemma~3.7 and Corollary~3.8]{GR}
its preimage consists of parallel unit vectors tangent to countably many projected
periodic flat strips. For each strip these vectors form a two-dimensional set of
$\LiouvilleProb{g}$-measure zero. Thus $\chi_*\LiouvilleProb{g}$-almost every
fiber is a singleton, proving uniqueness by disintegration.
~~~

**修订稿**　45–53 行

~~~tex
For uniqueness over $\lambda$, consider the set $E$ of $y\in Y$ with nonsingleton
fibers. It is Borel, since the condition $\operatorname{diam}\chi^{-1}(y)\ge1/n$
is closed by compactness. By \cite[Lemma~3.7 and Corollary~3.8]{GR},
$\chi^{-1}(E)$ consists of parallel unit vectors tangent to countably many
projected periodic flat strips. For each strip these vectors form a
two-dimensional set of $\LiouvilleProb{g}$-measure zero. Thus $\lambda$-almost
every fiber is a singleton, so disintegration over $\lambda$ gives
$\LiouvilleProb{g}$ as its unique lift.
~~~

明确 E 在商空间而 χ⁻¹(E) 在单位切丛。紧性给闭的直径条件，零测结论给 λ 几乎处处单点纤维。这一步不对每个周期纤维主张唯一。

## 定点对照

以下三处按编辑目的选取。[小样记录](checks/calibration-notes.md) 保存正式轮之前的试改，以下采用定稿。§2 的首段仅略去标签。

### §2　压缩已知结论

**原稿**　U004，88 行

~~~tex
In the notation of \eqref{eq:averages}, Theorem~\ref{thm:main} asserts that for a
generic metric $g$ one can choose a sequence of closed $g$-geodesics such that
$\mu_N\rightharpoonup\LiouvilleProb{g}$. Projecting to $M$, we recover the
conclusion of Li--Staffa \cite[Theorem~1.1]{LiStaffa} and Liu--Liu
\cite[Theorem~1.4]{LiuLiu}, namely $\pi_*\mu_N\rightharpoonup\dd\Ar{g}/\Ar{g}$,
since $\pi_*\LiouvilleProb{g}=\dd\Ar{g}/\Ar{g}$ by \eqref{eq:liouville}.
~~~

**修订稿**　88–91 行

~~~tex
Since $\pi_*\LiouvilleProb{g}=\dd\Ar{g}/\Ar{g}$ by \eqref{eq:liouville},
projection in Theorem~\ref{thm:main} recovers the equidistribution result of
Li--Staffa \cite[Theorem~1.1]{LiStaffa} and Liu--Liu \cite[Theorem~1.4]{LiuLiu}.
~~~

式 (2.1) 刚定义过平均，定理 1.1 已陈述主结论。保留投影公式及两篇外部定理号，删去对存在性与两种收敛的再次转述，下段专谈投影遗失的方向信息。

### §5.3　从相交时刻到位移集合

**原稿**　U019，359–373 行

~~~tex
A meeting at times $sp,sq$ with $0\leq p,q\leq1$ implies
$\zeta=pv-qw+O(s)$ uniformly by Taylor expansion in normal
coordinates at $x$. Thus the possible starting positions in the
limit lie in the parallelogram spanned by $v$ and $-w$
(Figure~\ref{fig:crossings}(c)). Tensor
the preceding weak limit with $\mu_x$ in $v$. For fixed
$\varepsilon>0$, take the upper limit as $s\downarrow0$ using
the closed-set bound for
\[
    \Dist\bigl(\zeta,[0,1]v-[0,1]w\bigr)
    \leq\varepsilon
\]
and then let $\varepsilon\downarrow0$. The parallelogram lies in
$\overline B_2(0)$ and has area $|\sin\angle(v,w)|$, including
the degenerate case of parallel vectors.
~~~

**修订稿**　110–132 行

~~~tex
In normal coordinates at $x$, rescale distances by $s^{-1}$.
At times $sp$ and $sq$, $0\leq p,q\leq1$, the two positions are
\[
             pv \qquad\text{and}\qquad \zeta+qw+O(s),
\]
respectively. Indeed, before rescaling, the second point starts at
$s\zeta$ with coordinate velocity $w+O(s)$ by parallel transport.
The geodesic equation gives a uniform $O(s^2)$ remainder in
its linear approximation for $|\zeta|\leq2$.
Thus a meeting puts $\zeta$ within $O(s)$ of
$P(v,w)=[0,1]v-[0,1]w$ (Figure~\ref{fig:crossings}(c)).

Tensor the preceding weak limit with $\mu_x$ in the variable $v$.
For each $\varepsilon>0$, all meetings for sufficiently small $s$
lie in the fixed closed set
\[
 \{(v,\zeta,w):\Dist(\zeta,P(v,w))\leq\varepsilon\}.
\]
Apply the closed-set bound as $s\downarrow0$, then let
$\varepsilon\downarrow0$. For fixed $v,w$ the remaining
$\zeta$-section is the parallelogram $P(v,w)$, contained in
$\overline B_2(0)$ and of area $|\sin\angle(v,w)|$, including the degenerate case
of parallel vectors.
~~~

原文已有上极限和闭集控制。定稿交代缩放前速度与余项，在同一切平面并列两个位置。因此差集的负号、固定闭邻域的作用和退化时的零面积可分别核查。

### §6.2　共同参数的极大性

**原稿**　U022，142–149 行

~~~tex
To see that $t_n\to0$, pass to any subsequence along which
$t_n\to a$. Comparing lengths in $g_{t_n}$ and $g_a$ and taking
infima over $c_n$, we obtain
\[
 \left|\log\frac{\Len{g_{t_n}}(c_n)}{\Len{g_a}(c_n)}\right|\le\|(t_n-a)\cdot f\|_\infty .
\]
Hence $w_n\Len{g_{t_n}}(c_n)\to\Len{g_a}(C_g)$ along this subsequence.
Since $Q_n(t_n)\ge Q_n(0)\to0$, we have $0\le-|a|^2$.
~~~

**修订稿**　44–60 行

~~~tex
Suppose $t_n\to a\in B$ along a subsequence. We know the limit of
$w_n\Len{g_a}(c_n)$ since $a$ is fixed. The ratio of the line
elements for $g_{t_n}$ and $g_a$ is $e^{(t_n-a)\cdot f}$, so
taking infima over representatives of $c_n$ gives
\[
 \left|\log\frac{\Len{g_{t_n}}(c_n)}{\Len{g_a}(c_n)}\right|
 \leq\|(t_n-a)\cdot f\|_\infty .
\]
Thus $w_n\Len{g_{t_n}}(c_n)\to\Len{g_a}(C_g)$ along this subsequence.
Passing to the limit in $Q_n(0)\leq Q_n(t_n)$ gives
\[
 0\leq\Len{g_a}(C_g)-\int_M e^{a\cdot f}\,\dd\Ar{g}-|a|^2
 \leq -|a|^2.
\]
Thus every accumulation point is zero. By compactness of $B$,
$t_n\to0$. For large $n$ all $m$ partial derivatives of $Q_n$
vanish at the same interior point $t_n$ (Figure~\ref{fig:selection}).
~~~

原文的对数比和结论之间多写一步。先在不变的聚点 a 处调用逐点极限，再用同一同伦类的长度比转给 t_n。由 0 和 −∣a∣² 从两端夹住的正是带罚项的极限。紧接的 (6.2) 用同一个内点，未新增正则性或凹性条件。

## 克制的例子

[§4.3 第 150–156 行](final/source/sections/04-rigidity/30-local-rigidity.tex) 对平移后的函数作有限乘积。最低次数只能由所有因子的最低次项同时贡献，已经足够。正文保留这七行，没有插入单边 Fourier 级数的一般理论。

### 卷首与提纲

摘要明确同一向量在扰动后的度量下仍是单位向量。引言先由底面均布与支集得到一条周期轨道，再解释它如何用于刚性。末段把附近度量逼近和固定度量上的 Baire 论证分开。原有两处生成来源标识、相应色组和审读标志均保留。
