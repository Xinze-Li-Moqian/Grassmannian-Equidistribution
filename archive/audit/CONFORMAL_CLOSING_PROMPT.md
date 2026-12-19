# Exact conformal closing for a prescribed initial vector

**Research question.** Can the conformal part of Theorem 1.2 be extended from a residual set of initial rays to every initial ray?

**To start a run**, open a checkout of this repository and give the research agent the following instruction.

> Read archive/audit/CONFORMAL_CLOSING_PROMPT.md and carry out the investigation. Start with the gap in Section 7. Give a proof, a counterexample, or a precise partial result with the remaining gap. Keep the manuscript and existing proofs intact.

## Target

Let $M$ be a closed connected smooth surface, possibly nonorientable. For **every** smooth Riemannian metric $g$ and **every** $(x,v)\in S^gM$, do there exist smooth real functions $u_j$ and times $T_j>0$ such that

$$
u_j\longrightarrow 0\quad\text{in }C^\infty(M),\qquad u_j(x)=0,
\qquad \varphi^{e^{2u_j}g}_{T_j}(x,v)=(x,v)?
$$

Here $\varphi^h$ is the geodesic flow of $h$. Fix both the base point and the original tangent vector. There is no prescribed period, bound on the period, shadowing requirement or restriction on the support of the perturbation. The question concerns existence of *some* closing orbit. Start with surfaces of genus at least two and the Klein bottle.

## Read first

Use the [26-page manuscript](../../overleaf/main.pdf) at commit `d54bed04` as the baseline. Check the hypotheses of each input you use.

1. [Introduction](../../overleaf/sections/01-introduction.tex) for Theorems 1.1 and 1.2 and the quantifiers.
2. [Section 7](../../overleaf/sections/07-closing.tex) for the endpoint lemma, the proof of smooth closing and the corollary on transverse surfaces.
3. [Section 2](../../overleaf/sections/02-selection.tex) for the conformal variation of widths and perturbations preserving a marked geodesic.
4. [Earlier closing audit](CLOSING_LEMMA.md) for the unrestricted pullback argument. Its numbering refers to an older manuscript.

These files are in the repository. No private notes or previous chat are needed.

## Isolate the gap

Work on the fixed positive ray bundle $D=(TM\setminus 0)/\mathbb R_{>0}$. For a prescribed conformal class $\mathscr F$ and each nonempty relatively open $W\subset\mathscr F$, put

$$
U_W=\bigcup_{h\in W}\operatorname{Per}(h)\subset D,
$$

where $\operatorname{Per}(h)$ consists of rays periodic for $h$. Section 7 obtains openness and density of $U_W$. A countable basis gives a common residual set of rays that can be closed at every metric in the class. **The target is equivalent to $U_W=D$ for every such $W$ in every class.** To pass from a ray to the original unit vector, rescale a witnessing metric $h$ by the constant $1/h_x(v,v)$. Check that the rescaled metrics still converge to $g$.

The manuscript handles all initial vectors on the sphere, real projective plane and torus. On a general surface, unrestricted pullback can move a nearby periodic vector onto the prescribed vector, but may change the conformal class. Residuality on every embedded two-dimensional section does not settle an arbitrary ray in a one-dimensional fiber.

## Investigate the following routes

Treat the leads below as hypotheses to verify. Choose the most promising route after a short comparison. If it stalls, test an independent approach.

1. **Endpoint control.** At a primitive periodic ray of period $T$, two conformal parameters and time give three independent endpoint variations. Reproduce the forced normal Jacobi equation $j''+Kj=\rho$ on an isolated subarc. For a sequence of nearby periodic rays $d_j\to d$, estimate the right inverse, the nonlinear remainder and the cost in each fixed $C^k$ norm. Compare the resulting controllable radius with the actual error $\operatorname{dist}(d_j,d)$. A shrinking tube of radius $r$ can cost $r^{1-k}$ in transverse derivatives. If the orbit reenters the tube, account for every passage through the same base perturbation. Try deforming the closed curves as normal graphs, including a uniform periodic Jacobi inverse in the Anosov case and a diagonal argument for limits in the same class.
2. **Selection by min-max.** Can one select a better approximating sequence using conformal variations, constrained widths or a marked variational problem? Specify the estimate needed before invoking a Weyl law. Qualitative equidistribution supplies no rate relative to the periods. It may suffice to obtain the required rates along different sequences for increasing finite orders of differentiability.
3. **Local conformality.** Test whether the projected approximating orbits avoid a common open disk. If so, try meromorphic vector fields with poles in that disk, interpolate a first jet at the marked point and cut off the poles away from the orbit. Check conformality near the entire pulled-back curve. If the disk shrinks, quantify the cost. One candidate sufficient condition to investigate is $\operatorname{dist}(d_j,d)(1+L_j)^m\to0$ for each positive integer $m$, where $L_j$ is the period. Also examine the weaker condition of matching only the normal acceleration along the curve.
4. **Dynamics and descent.** Examine recurrence, multistage corrections and alternative choices of closing orbit. For the Klein bottle, first test separable metrics. On the orientation cover, require the perturbation to descend. Averaging a successful conformal factor over the deck involution can destroy the orbit.
5. **Obstructions.** To disprove the target, exhibit a class, a nonempty relatively open $W$ and a ray outside $U_W$. Failure to correct one chosen sequence of curves only rules out that construction. Test whether the obstruction survives changing both the curve and the period.

## Verification and deliverables

Check primary sources for any new input, starting with Rifford's [Closing geodesics in C¹ topology](https://math.univ-cotedazur.fr/u/rifford/Papiers_en_ligne/GEODESIC_revised.pdf), Theorem 3 and Corollary 4. Track which statements preserve the conformal class, the exact initial vector and smooth convergence. Record theorem numbers and hypotheses. Check for circular use of a closing theorem.

Write a concise English mathematical note with the strongest justified statement, a complete argument for each new claim, and a separate list of unresolved steps. Include an independent attempt to break the argument, especially at long periods and on nonorientable surfaces. If a proof stalls, identify the narrowest missing estimate and what it would imply. If useful, formalize a self-contained new lemma in a separate Lean file and state which hypotheses remain external.

Work in a separate local draft. Leave the manuscript, existing Lean files and archive unchanged. Do not commit, push or sync to Overleaf during the investigation.
