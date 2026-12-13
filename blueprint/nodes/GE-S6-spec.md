---
id: GE-S6-spec
kind: step
status: statement-specified
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:79-98"
package: special
statement_inputs: [GE-D1-liouville]
proof_inputs: [GE-S6-quotient, GE-S6-lift, GE-S2-liouville, GE-S6-convex]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S6-spec: Periodic specification approximates the quotient law

## Statement

For finitely many tests approximate the mean of time averages by equal weights with repetitions and at least three blocks. Periodic specification gives error bounded by the modulus at δ plus O((T+δ)/L) times the test norm independently of block count.

For every finite family of continuous real quotient tests and ε>0 there exists a single periodic probability whose integrals differ from those of q∗m_g by less than ε simultaneously.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:79–98).

~~~tex
By \cite[Section~6.1, Corollary~6.4]{GR} the quotient has periodic
specification. We explain why this gives approximation of the image
of $m_g$ by single periodic probabilities. Fix finitely many
continuous tests, a shadowing tolerance $\delta$ and a corresponding
transition time $T>\delta$. By invariance the desired integrals
are the mean of the vectors of time averages over intervals of
length $L$, with initial point distributed according to the image
of $m_g$. Approximate this mean by an equally weighted average of
$k\ge3$ such vectors, using compactness and rational approximation
of finite convex weights, with repetitions allowed.

Apply specification with $k$ blocks of length $L+T$ starting at zero.
The shadowing intervals have length $L$, successive gaps are
$T\pm\delta$, and the period differs from $k(L+T)$ by at most
$k\delta$. The final endpoint can therefore differ from the period
by at most $T+2k\delta$. For each test, the error in replacing the
finite average by the periodic average is bounded by its modulus of
continuity at $\delta$ plus $O((T+\delta)/L)$ times its uniform
norm, independently of $k$. Taking $\delta$ small and then $L$ large
gives the claimed weak approximation.
~~~

Use [GE-S6-quotient](GE-S6-quotient.md), [GE-S6-lift](GE-S6-lift.md), [GE-S2-liouville](GE-S2-liouville.md), [GE-S6-convex](GE-S6-convex.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:79-98.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [doubt] GR §6.1 Cor. 6.4 is unregistered. Check the closing interval and period errors uniformly in the number of blocks.

## Review log
