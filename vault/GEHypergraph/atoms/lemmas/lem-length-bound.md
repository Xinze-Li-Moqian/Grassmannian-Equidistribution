---
id: 3a5694ebdf37
type: lemma
---

# Lemma 4.2

## Statement

> [!lemma] Lemma 4.2
> If $g$ and $h$ have no conjugate points, then
>
> $$
> \ell_h(C_g)\le\int_{S_gM}|v|_h\,dL_g(v). \tag{4.7}
> $$
>
> In particular, whenever $g$ and $e^{2f}g$ have no conjugate points,
>
> $$
> \ell_{e^{2f}g}(C_g)\le\int_M e^f\,dA_g . \tag{4.8}
> $$

## Proof

> [!note]- Proof (click to expand)
> Consider an actual lifted $g$-line and an actual lifted $h$-line. Linked endpoints force a meeting, although there can now be several. For a fixed $g$-line the tangent $h$-lines have transverse Liouville measure zero. In the two-dimensional space of $h$-lines these are the image of the smooth one-parameter family of tangent initial data, using countably many flow boxes. Thus almost every linked pair contributes at least one transverse crossing.
>
> Count all transverse crossings modulo deck transformations, retaining the crossing point as part of the data. Forgetting that point on linked pairs counts each pair at least once. Equivalently, one may first fix a fundamental domain on linked pairs and sum over all their crossings, then use the crossing point to choose a fundamental domain and include also crossings of unlinked pairs. Tonelli’s theorem and [[liouville-current|(4.3)]] for $h$ along a $g$-line give a density $2|v|_h/\pi$ per unit of $g$-arclength. Integrating against the transverse $g$-Liouville measure therefore gives
>
> $$
> i(C_g,C_h)\le\frac{2}{\pi}\int_{S_gM}|v|_h\,dL_g(v).
> $$
>
> Now use [[liouville-current|(4.5)]] and, for $h=e^{2f}g$, the equality $|v|_h=e^f$ on $S_gM$.
