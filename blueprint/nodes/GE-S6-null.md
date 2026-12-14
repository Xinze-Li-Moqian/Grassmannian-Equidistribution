---
id: GE-S6-null
kind: step
status: statement-frozen
source: "paper/sections/06-conclusion.tex:73-77"
package: special
statement_inputs: [GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D4-chi]
proof_inputs: [GE-S6-quotient, GE-X-GR-countable, GE-X-GR-strip]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.nullFibres
lean_module: GrassmannianYangyang.Frozen.Paper.NullFibres
lean_fingerprint: n1:00000000f734e81c
---

# GE-S6-null: Singleton fibres almost everywhere

## Statement

Positive-diameter fibres form a Borel set by closed diameter thresholds. Its inverse image lies in countably many periodic strips whose parallel vectors have Liouville measure zero.

If q is this quotient, (q∗m_g){y : diam(q⁻¹(y))>0}=0.

## Conventions

GR arXiv 1703.07455v2, SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`. Use only maximal strips of positive width, with the quotient of GE-S6-quotient.

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. For a fixed diameter threshold project the compact set of pairs in the same fibre separated by at least that threshold. For each strip exhaust its parameter domain by compact rectangles. Parallel unit vectors of either sign on each rectangle project by smooth maps from dimension two into dimension three, hence have zero smooth volume. Take the countable union.

Reference argument (paper/sections/06-conclusion.tex:73–77).

~~~tex
The set of quotient points whose fibers have positive diameter is
Borel, since those with diameter at least $1/n$ form a closed set
for each $n$. By \cite[Lemma~3.7 and Corollary~3.8]{GR} its preimage
lies in countably many periodic flat strips. The parallel vectors
of each strip form a two-dimensional set of $m_g$-measure zero.
~~~

Use [GE-S6-quotient](GE-S6-quotient.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:73-77.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

Propose external GE-X-GR-countable for GR Lemma 3.7 and Cor. 3.8 p. 10, that nontrivial maximal strips in the universal cover are periodic and form an at most countable family under the hypotheses of GE-S6-quotient. Only countability is used for nullity.

## Review log
- 2026-12-14 | reviewer: ctx_3995c7dc4255 | scope: statement | verdict: pass | campaign/reviews/special-fibres-statement-v1.md
