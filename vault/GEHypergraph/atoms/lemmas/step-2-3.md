---
id: 974fa93ca91f
type: lemma
rigor: stated
---

# Lemma — No positive Jacobi solution along a conjugate geodesic (2.3)

No positive Jacobi solution along a conjugate geodesic.

## Statement

> [!lemma] No positive Jacobi solution along a conjugate geodesic (2.3)
> If $j>0$ solves $j''+Kj=0$ and $b$ has compact support, then
> $$
> \int\bigl((b')^2-Kb^2\bigr)dt=\int j^2\Bigl(\frac{d}{dt}\frac bj\Bigr)^2dt\ \ge0.\tag{2.3}
> $$
>
> Thus a geodesic with conjugate points admits no positive global normal Jacobi solution.


## Proof

> [!note]- Proof (click to expand)
> Write $b=j\,w$ with $w=b/j$. Then $b'=j'w+jw'$ and $(b')^2=j^2(w')^2+2jj'ww'+(j')^2w^2$. Integrating $2jj'ww'=jj'(w^2)r'$ by parts gives $-\int\bigl((j')^2+jj'r'\bigr)w^2$, so $\int(b')^2=\int j^2(w')^2-\int jj'r'w^2=\int j^2(w')^2+\int Kj^2w^2$, which is (2.3). If the geodesic had conjugate points, some $b$ would make the left side negative (previous step), which is impossible.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 3, (2.3).
> - Rests on: [[def-index|Normal index form along a complete geodesic (2.2)]], [[step-conj-open|Index characterization of conjugate points]].
