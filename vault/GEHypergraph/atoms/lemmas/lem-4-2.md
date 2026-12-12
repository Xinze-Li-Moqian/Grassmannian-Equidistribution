---
id: 7251e014afb1
type: lemma
rigor: stated
---

# Lemma 4.2 — Length of the Liouville current in another metric

Length of the Liouville current in another metric.

## Statement

> [!lemma] Lemma 4.2
> If $g$ and $h$ have no conjugate points, then
> $$
> \ell_h(C_g)\le\int_{S_gM}|v|_h\,dL_g(v).\tag{4.7}
> $$
>
> In particular, whenever $g$ and $e^{2f}g$ have no conjugate points,
> $$
> \ell_{e^{2f}g}(C_g)\le\int_Me^f\,dA_g.\tag{4.8}
> $$


## Proof

> [!note]- Proof (click to expand)
> Consider pairs of an actual lifted $g$-line and an actual lifted $h$-line. Alternating endpoints force at least one intersection. For a fixed $g$-line, the $h$-lines tangent to it form a Liouville-null family (in each flow box, the image of a one-dimensional smooth family in the two-dimensional transverse space); after discarding them, every linked pair contributes at least one transverse crossing. The local Crofton formula for $h$ along the $g$-line counts all crossings with density $2|v|_h/\pi$. Integrating against the transverse $g$-Liouville measure, using deck fundamental domains,
> $$
> i(C_g,C_h)\le\frac2\pi\int_{S_gM}|v|_h\,dL_g.
> $$
>
> Multiply by $\pi/2$ and use [[def-lg|(4.5)]] for $h$. For $h=e^{2f}g$, $|v|_h=e^f$ on $S_gM$ and $\int\frac{d\theta}{2\pi}=1$, giving (4.8).


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 9.
> - Rests on: [[def-lg|Unnormalized Liouville measure and current; length of a current (4.2)]], [[step-lines|Lifted geodesics meet at most once]], [[step-crofton|Local density of lines and the two Crofton formulas (4.3)–(4.4)]], [[std-conformal|Conformal curvature]].
