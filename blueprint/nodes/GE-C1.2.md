---
id: GE-C1.2
kind: corollary
status: formalized
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · overleaf/sections/01-introduction.tex:48-58 · audit/CLOSING_LEMMA.md:39-87"
package: closing
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-T1.1, GE-S3-baire, GE-S1-directions, GE-S1-approx, GE-S1-jet, GE-S1-pullback, GE-D1-law, GE-D1-line, GE-D1-lines, GE-D1-orbit, GE-D1-projected]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.corollary12
lean_module: GrassmannianYangyang.Frozen.Paper.Corollary12
lean_fingerprint: n1:00000000495c6e5f
provider_target: GrassmannianYangyang.Provider.corollary12
provider_module: GrassmannianYangyang.Provider.Paper.Corollary12
layer: paper
---

# GE-C1.2: Corollary 1.2 · Smooth closing at the exact vector

## Statement

Let $M$ be a closed connected smooth surface, possibly nonorientable.
For every $g\in\mathrm{Met}^\infty(M)$ and every $(x,v)\in S_gM$, there exist
smooth Riemannian metrics $g_j$ on $M$ and times $T_j>0$ such that
$$
 g_j\xrightarrow{C^\infty}g,\qquad
 (g_j)_x(v,v)=1,\qquad
 \varphi^{g_j}_{T_j}(x,v)=(x,v).
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Fix $g$ and $z=(x,v)∈S_gM$ before choosing any metrics. Follow overleaf/sections/01-introduction.tex:48–58 and audit/CLOSING_LEMMA.md:39–87. Adapt the implication in GrassmannianEquidistribution.corollary12_of_main and the conclusion of ExternalInputs.closing_of_individual using the density clause of Theorem 1.1 directly. All subsequent marks are compared in the same tangent bundle.

### Step 1: Obtain a dense set of metrics with dense periodic vectors

Justification: By [GE-T1.1](GE-T1.1.md) the set $R$ of metrics $h$ admitting the stated sequence of marked orbits with both conclusions is residual. For $h∈R$ write $P_h$ for the vectors with a positive return. If $y=φ_t^h p$ with $p$ the point of the $j$th mark and $T$ its positive period, then $φ_T^h y=φ_t^h(φ_T^h p)=y$ by the additive flow law. Thus the dense union of projected orbits is contained in the image of $P_h$ under the line projection. Density passes to this superset, and [GE-S1-directions](GE-S1-directions.md) gives density of $P_h$. For any nonempty open metric set $U$, apply [GE-S3-baire](GE-S3-baire.md) to $U$ and the constant family $W_n=R$. The intersection witness belongs to $U$ and, at index zero, to $R$. Hence the metric locus required by the approximation lemma meets every such $U$.

### Step 2: Realize a tail of the approximating marks exactly

Justification: Apply [GE-S1-approx](GE-S1-approx.md) with Step 1 and $z$. Obtain $h_n→g$, marks $a_n∈S_{h_n}M$ with underlying tangent vectors tending to $z$, and positive return times $T_n$. Since $g_x(v,v)=1$, $v≠0$. Use [GE-S1-jet](GE-S1-jet.md) on the underlying total tangent vectors to obtain diffeomorphisms $F_n$ with the chartwise convergence and an index $N$ such that $TF_n(z)=a_n$ as total tangent vectors for every $n≥N$. Replace all four sequences simultaneously by their values at $N+j$. This index tends to infinity, so all limits, eventual chart inclusions and uniform derivative limits persist. Each new mark still belongs to the sphere of the corresponding new metric, and the tangent equality now holds for every index.

### Step 3: Pull back and assemble the witnesses

Justification: With these reindexed sequences define $k_j=F_j^*h_j$ using the smooth metric pullback by a diffeomorphism. Its bilinear form at $y$ evaluates $h_j$ at $F_j(y)$ on the two derivative images, exactly the pullback hypothesis of [GE-S1-pullback](GE-S1-pullback.md). Supply the chartwise limits, convergence of metrics and marks, exact tangent equality and positive returns from Step 2. The result gives $k_j→g$, the unit inner product at $(x,v)$ and a returning unit vector for $k_j$ with underlying vector exactly $z$ at each $j$. Pair these last two conclusions with $T_j>0$ from Step 2. This supplies both sequences and the required conjunction for every natural index, without a bound on return times.

## Lean correspondence

The provider uses the dense union of projected periodic orbits from `GrassmannianYangyang.theorem11`. Each point reached by flowing a marked vector returns after that mark's period. `GrassmannianYangyang.denseDirections` lifts density from projected lines to periodic vectors. Applying `GrassmannianYangyang.smoothBaire` to the constant sequence of residual metric loci shows that metrics with dense periodic vectors meet every nonempty open metric set.

`GrassmannianYangyang.approximatePeriodicMarks` produces convergent marks and metrics. `GrassmannianYangyang.realizeTangentJet` gives a family of diffeomorphisms and a tail on which each differential carries the prescribed vector to the corresponding mark. Composing all sequences with the same natural-number shift preserves their convergence and makes that identity hold at every index. `GrassmannianYangyang.pullbackPeriodicMarks` transports unit speed and the original positive return time to the pullback metric, with equality in the fixed tangent bundle specifying both the footpoint and velocity.

## Open issues

- [note] No reference-edition proof. Overleaf line 59 is an editorial placeholder. The audit gives the correction and the library normalizes by constant rescaling before taking closure.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-14 | reviewer: ctx_4df7713e1219 | scope: acceptance | verdict: pass | campaign/reviews/lead1-corollary12-acceptance-v1.md
