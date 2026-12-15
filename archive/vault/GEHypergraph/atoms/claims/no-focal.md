---
id: 4e335b5ba880
type: claim
references:
  - "[[ref-gr|Theorem A and Theorem 5.1(i),(iv),(vii)]]"
  - "[[ref-gr|Theorem 3.2, Lemmas 3.4–3.5 and Definition 4.1]]"
  - "[[ref-gr|Lemma 3.7 and Corollary 3.8]]"
  - "[[ref-gr|Section 6.1, Corollary 6.4]]"
---

# Claim — Individual approximation without focal points

## Statement

> [!claim] Individual approximation without focal points
> For each fixed metric without focal points on a closed surface of negative Euler characteristic, individual periodic orbit probabilities approximate $m_g$, even before symmetrization. This includes all nonpositively curved metrics on such a surface.

## Proof

> [!note]- Proof (click to expand)
> We justify the assertion in Section 1.1 for a fixed metric without focal points on a closed surface with $\chi(M)<0$. Assume first that $M$ is oriented, so its genus is greater than one. Gelfert and Ruggiero [⁠[[ref-gr|10]], Theorem A and Theorem 5.1(i),(iv),(vii)] construct a time-preserving quotient of the geodesic flow which is expansive and topologically mixing and has local product structure on a compact metric space.
>
> The fibers of the quotient are singletons or compact intervals. Indeed, by [⁠[[ref-gr|10]], Theorem 3.2, Lemmas 3.4–3.5 and Definition 4.1] a nontrivial fiber is the projection of a transverse interval of parallel vectors cut out by a horosphere in a maximal flat strip. This projection is injective. A deck transformation identifying two of the vectors would preserve the strip and its longitudinal direction. Since the vectors are on the same transverse interval, its longitudinal shift would be zero. Its action on that interval would then have a fixed point, impossible for a nonidentity deck transformation. If a point of the quotient has period $T>0$, the time-$T$ map preserves its fiber and has a fixed point there by the interval fixed point theorem. In particular the quotient flow has no stationary points, since one would give arbitrarily short positive periods upstairs.
>
> The set of quotient points whose fibers have positive diameter is Borel, since those with diameter at least $1/n$ form a closed set for each $n$. By [⁠[[ref-gr|10]], Lemma 3.7 and Corollary 3.8] its preimage lies in countably many periodic flat strips. The parallel vectors of each strip form a two-dimensional set of $m_g$-measure zero.
>
> By [⁠[[ref-gr|10]], Section 6.1, Corollary 6.4] the quotient has periodic specification. We explain why this gives approximation of the image of $m_g$ by single periodic probabilities. Fix finitely many continuous tests, a shadowing tolerance $\delta$ and a corresponding transition time $T>\delta$. By invariance the desired integrals are the mean of the vectors of time averages over intervals of length $L$, with initial point distributed according to the image of $m_g$. Approximate this mean by an equally weighted average of $k\ge3$ such vectors, using compactness and rational approximation of finite convex weights, with repetitions allowed.
>
> Apply specification with $k$ blocks of length $L+T$ starting at zero. The shadowing intervals have length $L$, successive gaps are $T\pm\delta$, and the period differs from $k(L+T)$ by at most $k\delta$. The final endpoint can therefore differ from the period by at most $T+2k\delta$. For each test, the error in replacing the finite average by the periodic average is bounded by its modulus of continuity at $\delta$ plus $O((T+\delta)/L)$ times its uniform norm, independently of $k$. Taking $\delta$ small and then $L$ large gives the claimed weak approximation.
>
> Lift the periodic probabilities by the periodic points just obtained. Time preservation ensures that their projections are the prescribed probabilities. Every weak limit of the lifts projects to the image of $m_g$ and hence equals $m_g$ by disintegration, since almost every fiber for this image measure is a singleton. On a nonorientable surface apply the argument to the orientation cover and project its periodic orbits. In either case symmetrization preserves the limit.

## Notes

> [!note]- Notes (click to expand)
> Stated in the running text of Section 1.1; proved in Section 6 under the italic heading that titles this card. Not numbered in the paper.
