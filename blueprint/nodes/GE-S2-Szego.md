---
id: GE-S2-Szego
kind: step
status: statement-frozen
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:205-220 · paper/sections/02-preliminaries.tex:118-134"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-Fourier, GE-X-blpSmoothProjection, GE-X-blpExpansion, GE-X-liouville]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.szego
lean_module: GrassmannianYangyang.Frozen.Paper.Szego
lean_fingerprint: n1:000000008b40c4e6
---

# GE-S2-Szego: Reconstruction and invariant positive part

## Statement

A real invariant u with modes 1 and 0 in degrees 0 and 1 respectively admits F=1+2Σₖ₊uₖ with Re F=u, XF=0 and the same low modes. Use u₋₁=0 and the invariant constant term.

For any real invariant distribution w with w₀=1,w₁=0, the distribution F=1+2∑_{k≥1}w_k satisfies XF=0, Re F=w, F₀=1 and F₁=0.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Reference argument (paper/sections/02-preliminaries.tex:112–137).

~~~tex
The conditional measures are probabilities almost everywhere.
Regard $\mu$ as a scalar distribution relative to the invariant
density $m_g$. Thus $X\mu=0$ and its $k$th mode is locally
$\mu_k=a_k(x)e^{ik\theta}$. A change of frame changes the coefficient
by the phase compensating the change of angle. We have
$|a_k|\le1$, $\mu_0=1$, and $\mu_k=0$ for odd $k$ by reversal.
The positive modes of $\mu-m_g$ define the distribution
\begin{equation}\label{eq:positive-modes}
 u=\sum_{k\ge1}a_k(x)e^{ik\theta}
   =\sum_{j\ge1}a_{2j}(x)e^{2ij\theta},
\end{equation}
since the Fourier coefficients of a smooth test decay rapidly.
For modes $k\ge2$ the equations for $Xu$ are those for $X\mu$.
At the two endpoints they read
\[
 (Xu)_1=\eta_-\mu_2=-\eta_+\mu_0=-\eta_+1=0,
 \qquad (Xu)_0=\eta_-\mu_1=0 .
\]
All negative modes vanish as well. Thus $Xu=0$, and
\begin{equation}\label{eq:herglotz}
 F=1+2u
\end{equation}
is invariant. This positive-frequency construction also appears in
Han \cite[Section~2.3]{Han}. The Herglotz integral for $F$ will turn
a gap in the support of $\mu$ into a sign condition on the angular
derivative of $\operatorname{Im} F$.
~~~

Follow Overleaf §2 lines 210–219. Reality gives $u_{-1}=0$ and $2u=F+\bar F$. By GE-S2-Fourier the constant mode of $F$ differentiates to zero and $F_1=0$, so $XF$ has only strictly positive modes. Its conjugate has only strictly negative modes. Their sum is zero by invariance, hence both vanish by uniqueness of the expansion.

## Lean correspondence

The older proof uses the optional Szegő input. Reuse its reconstruction lemmas and supply the mode argument above for invariance.

The direct proof uses smooth projection, Fourier reconstruction and invariance of the background density.

- Import `GrassmannianEquidistribution.SmoothMetric.positive_modes` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Proof.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.negative_first_zero` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.IsSzego.reconstruct` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean:79` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_5dd555bf6c72 | scope: statement | verdict: pass | campaign/reviews/fourier-positive-statement-v1.md
