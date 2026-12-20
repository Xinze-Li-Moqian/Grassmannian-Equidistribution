# 从 Proposition 3.5 到其他证明的八处试写

对应 Overleaf `9bfccd2` 的本地 34 页稿。下列英文片段保留正文宏和交叉引用，仅供比较。各段是局部替换建议。没有改动论文。见[四页排版预览](preview.pdf)。

优先看第 4、1、6 处。第 4 处能省去乘积展开，第 1 处让两项误差各自可见，第 6 处把自交数与方向分布之间的关系写成非负亏量。改写时先把要比较的量放在左端。若条件只在某个度量、某条子列或某个光滑区域成立，先写清楚范围。

## 1. §7.3 · Cutting off a test near the prescribed set

[原文位置](../../../overleaf/sections/approximation.tex#L224)  
保留减去最小值和选择截断函数的理由。取实际实现不等式的附近度量 $h$，让截断误差和单测试误差各出现一次。无需控制闭测地线在截断区域停留的时间。

```latex
After subtracting the minimum of $f$, we may assume that $f\geq0$.
Choose a smooth function $0\leq\chi\leq1$ vanishing near $P$ such
that $\int_M(1-\chi)f\,\AreaProbElement g<\epsilon/3$.
This inequality persists for metrics near $g$. Applying the width
argument to $\chi f$ with error $\epsilon/3$ gives a nearby metric
$h$ in the prescribed family and a closed $h$-geodesic $\gamma$.
Since $\chi f\leq f$, we have
\[
\begin{aligned}
 \int_M f\,\AreaProbElement h-\int_\gamma f\,\LengthProbElement h
 &\leq \int_M(1-\chi)f\,\AreaProbElement h\\
 &\quad+\int_M\chi f\,\AreaProbElement h
          -\int_\gamma\chi f\,\LengthProbElement h\\
 &<\frac{\epsilon}{3}+\frac{\epsilon}{3}<\epsilon .
\end{aligned}
\]
```

## 2. Lemma 2.10 · Passing invariance to a weak limit

[原文位置](../../../overleaf/sections/preliminaries/measures.tex#L95)  
把度量变化与测度变化分开。固定时间，在正射线空间中比较两个流。保留原文关于反向、投影和 Liouville 测度的其余论证。

```latex
Fix $t\in\R$ and identify the unit bundles with $\Rays$ as in
Notation~\ref{not:rays}. The time maps $\geoflow{g_j}t$ converge
uniformly to $\geoflow gt$ by smooth dependence of the geodesic
equation on the metric. If $m_j$ is invariant, then for every
$f\in C(\Rays,\R)$,
\[
\begin{aligned}
 \left|\int f\circ\geoflow gt\,\dd m-\int f\,\dd m\right|
 &\leq\left|\int (f\circ\geoflow gt-f)\,\dd(m-m_j)\right|\\
 &\quad+\norm{f\circ\geoflow gt-f\circ\geoflow{g_j}t}_\infty
 \longrightarrow0 .
\end{aligned}
\]
The first term tends to zero by weak convergence and the second
by uniform continuity of $f$. Thus $m$ is invariant.
```

## 3. Lemma 3.4 · Selecting a single geodesic

[原文位置](../../../overleaf/sections/selection/base-test.tex#L89)  
替换 (3.3) 后关于加权平均的几句话。第一步用正权重，第二步用导数符号，最后一步说明严格余量从何而来。

```latex
Apply Lemma~\ref{lem:first} to the prescribed realizations.
At the selected one, $\partial_tG(t,x)\geq0$. Hence
\[
\begin{aligned}
 \max_i\int_{\gamma_i} f\,\LengthProbElement{g_t}
 &\geq
 \frac{\sum_i m_i\int_{\gamma_i} f\,\LengthElement{g_t}}
      {\sum_i m_i\Len{g_t}(\gamma_i)}\\
 &\geq\int_M f\,\AreaProbElement{g_t}-\frac{\epsilon}{2}\\
 &>\int_M f\,\AreaProbElement{g_t}-\epsilon .
\end{aligned}
\]
Any maximizing curve satisfies \eqref{eq:witness} at $h=g_t$.
```

## 4. Proposition 7.1 · Comparing the two changes of length

[原文位置](../../../overleaf/sections/approximation.tex#L47)  
最推荐。保留 (7.1) 和 $b_t\to1$ 的论证。用同一个差商连接两个积分，不必将两个上界相乘，也不必对随参数变化的测度求导。

```latex
The bounds in \eqref{eq:two} give
$e^{-t\norm f_\infty}\leq b_t\leq e^{t\norm f_\infty}$,
so $b_t\to1$. Pass to a subsequence along which $p_t\weak p$.
Then $p\in Q$ by Lemma~\ref{lem:J}. Since $m_t$ and $p_t$ have mass one and $t>0$,
the two inequalities in \eqref{eq:two} give
\[
 \int_M\frac{1-e^{-tf}}{t}\,\dd(\pi\push m_t)
 \leq\frac{1-b_t}{t}
 \leq b_t\int_M\frac{e^{tf}-1}{t}\,\dd(\pi\push p_t).
\]
Both integrands converge uniformly to $f$. Passing to the limit
in the two outer terms gives
\[
 \int_M f\,\dd(\pi\push m)\leq\int_M f\,\dd(\pi\push p).
\]
```

## 5. Proposition 4.3 · The antipodal average

[原文位置](../../../overleaf/sections/rigidity.tex#L167)  
只展开核的下界和零点处的符号。中间原有的局部光滑性及径向导数收敛论证要保留，不能把奇异测度当作逐点密度。

```latex
Since $\sigma_x$ is an even probability, for $0<r<1$ we have
\[
\begin{aligned}
 (P_r*\sigma_x)(\theta)
 &=\int\frac{P_r(\theta-\phi)+P_r(\theta-\phi+\pi)}2
               \,\dd\sigma_x(\phi)\\
 &=\int P_{r^2}\bigl(2(\theta-\phi)\bigr)\,\dd\sigma_x(\phi)\\
 &\geq \min_\alpha P_{r^2}(\alpha)=\frac{1-r^2}{1+r^2}.
\end{aligned}
\]
%Retain the intervening argument on local convergence.
At a zero of the smooth density in $\Kset_g$, it follows that
\[
 -Vq(x,\theta)=\lim_{r\uparrow1}\frac{(P_r*\sigma_x)(\theta)}{1-r}
 \geq\lim_{r\uparrow1}\frac{1+r}{1+r^2}=1.
\]
```

## 6. Corollary 5.3 · The deficit in the crossing rate

[原文位置](../../../overleaf/sections/intersections.tex#L220)  
在已经抽取收敛子列、证明交数收敛之后写这一行。左边是实际自交率的亏量，右边直接显示它检测的角频率。保留有序参数对的计数约定。

```latex
Since $\pi\push\rho=\AreaProbElement g$, we have
$a_0=1/\Ar g$ and $\norm{a_0}_2^2=1/\Ar g$. Along this subsequence,
\[
\begin{aligned}
 \lim_{n\to\infty}
 \left(\frac{2}{\pi\Ar g}-\frac{D(\gamma_n,\gamma_n)}{L_n^2}\right)
 &=\frac{2}{\pi\Ar g}-I(\rho,\rho)\\
 &=\frac4\pi\sum_{k\geq1}\frac{\norm{a_{2k}}_2^2}{4k^2-1}
 \geq0 .
\end{aligned}
\]
Since $\rho$ is even, the sum vanishes precisely when
$\rho=\LiouvilleProb g$. Applying this argument to every
convergent subsequence proves both assertions by compactness.
```

## 7. Lemma 6.10 · A shorter competitor

[原文位置](../../../overleaf/sections/currents.tex#L324)  
从两条同类测地线的等长性写到扰动后的严格不等式。最后一句保留最短性成立的几何理由。第二条曲线在新度量下只须是竞争曲线。

```latex
Suppose that two representatives $\gamma_1,\gamma_2$ have
different images. Choose a smooth $f\geq0$ supported away from
$\gamma_1$ and positive somewhere on $\gamma_2$. For small
$\epsilon>0$, the metric $h=e^{-2\epsilon f}g$ has no conjugate
points. Since $h=g$ near $\gamma_1$, this curve remains an
$h$-geodesic. But
\[
\begin{aligned}
 \Len h(\gamma_2)
 &=\int_{\gamma_2}e^{-\epsilon f}\,\LengthElement g\\
 &<\Len g(\gamma_2)=\Len g(\gamma_1)=\Len h(\gamma_1),
\end{aligned}
\]
contrary to the minimality of $\gamma_1$ in its free homotopy
class for $h$.
```

## 8. §8.3 · The angular average on the torus

[原文位置](../../../overleaf/sections/closing.tex#L198)  
原式从一重积分直接跳到 $\chi(y)$。补一行交换积分次序和内层 Beta 积分，让读者核查归一化常数。

```latex
For $y>0$, the substitution $s=y\sin^2\phi$ and the definition
of $B$ give
\[
\begin{aligned}
 \int_0^{2\pi}B(y\sin^2\phi)\,\frac{\dd\phi}{2\pi}
 &=\frac1\pi\int_0^y\frac{B(s)}{\sqrt{s(y-s)}}\,\dd s\\
 &=\frac1\pi\int_0^y\chi'(u)
   \left(\int_u^y\frac{\dd s}{\sqrt{(s-u)(y-s)}}\right)\dd u\\
 &=\int_0^y\chi'(u)\,\dd u=\chi(y).
\end{aligned}
\]
Indeed, the inner integral is $\pi$ for $u<y$, so the same
calculation with $|\chi'|$ gives absolute integrability.
Here $\chi(0)=0$ since $\chi$ is supported in $(0,1)$.
```

