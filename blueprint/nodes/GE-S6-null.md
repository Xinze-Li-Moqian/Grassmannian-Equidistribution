---
id: GE-S6-null
kind: step
status: accepted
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
provider_target: GrassmannianYangyang.Provider.nullFibres
provider_module: GrassmannianYangyang.Provider.Paper.NullFibres
layer: paper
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

Outline. Detect nonsingleton fibres by compact sets of separated pairs, then cover their preimage by countably many null families of parallel vectors (paper/sections/06-conclusion.tex:73–77).

### Step 1: Compare the supplied quotient with the geometric one

Justification: Apply [GE-S6-quotient](GE-S6-quotient.md) to the given covering and surface hypotheses. Denote the resulting map by $q_0$. For any $v,w$, the two fibre equivalences give $qv=qw$ exactly when $q_0v=q_0w$, since both use the same $d$ and lift relation. The induced bijection $qv↦q_0v$ is a homeomorphism by compactness and the Hausdorff quotient property. In particular the geometric fibre description applies to the supplied map without changing any vector.

Choose a compatible metric on the compact second countable unit bundle $S$. For $n≥1$ the pairs in $S×S$ with equal $q$-images and distance at least $1/n$ form a closed subset of a compact space. Their common images form a compact, hence closed, subset of $X$. The union over $n$ is exactly $N$, since distinct points have positive distance. This gives the first conjunct.

### Step 2: Index the exceptional families by sets of lines

Justification: If $v∈q^{-1}N$, use the final clause of Step 1's geometric description to write $v=v_s$ in a positive-width family $c_s$. Take $r≠s$ in the same interval. The two lines have synchronous distance $|r-s|$ and disjoint ranges by the full two-time formula. Thus the set of ranges of lifts at uniformly bounded synchronous distance from $c_s$ is nonsingleton, and contains the range of $c_s$ itself. By [GE-X-GR-countable](GE-X-GR-countable.md), GR Corollary 3.8, p. 10, there are only countably many such sets. Choose one witnessing lift $c$ for each set.

Equip the disk with the pulled-back covering charts and metric. Its distance is $d$ because the projected length is the lifted length and paths on the interval extend constantly. The simply connected cover is complete by lifting geodesics, and its exponential at each point is a diffeomorphism. Indeed the normal radial Jacobi scalar with initial data $(0,1)$ stays positive by the no-focal inequality, so the exponential is nonsingular. The pullback metric on the tangent plane is complete by the radial length bound and compactness of closed radial disks. The local isometry thus covers by lifting radial paths in small normal balls, and simple connectivity gives injectivity. In particular lifted unit geodesics are minimizing lines.

### Step 3: Sweep a Borel family for each representative

Justification: For the chosen $c$, each range in its set has a unit parametrization $b$ synchronously bounded from $c$. The function $B_c(x)=\lim_{T→∞}(d(x,c(T))-T)$ exists by monotonicity and the reverse triangle inequality. It is 1-Lipschitz, with $B_c(c(t))=-t$. Therefore $B_c(b(t))+t$ is bounded on the entire real line, so continuity gives some $s$ with $B_c(b(s))=0$. Translating $b$ by $s$ preserves a uniform synchronous bound, increasing it by at most $|s|$. The translated lift belongs to sectionLines of [GE-X-GR-strip](GE-X-GR-strip.md). Hence every such range occurs among its $a_r$ for $0≤r≤L$.

Take all projected unit velocities of $a_r(t)$ and their reverses, for these $r$ and all $t$. This includes $v$ whenever its lifted range is one of the family, since two unit parametrizations of the same minimizing line differ by translation and possibly reversal. The family is Borel as a countable union of compact images obtained by restricting $|t|≤n$. Indeed the strip distance formula gives continuous evaluations at $t$ and $t+1$. Recover the velocity by inverse exponential and project by the covering differential. This also works at the edges of the strip.

### Step 4: Integrate over the base

Justification: Above a fixed base point the lifts form a countable discrete set in the second countable disk. Each lift occurs for at most one parameter pair $(r,t)$ in this strip by the distance formula, yielding at most two directions there. The entire countable union thus meets every unit circle in a countable set of angular measure zero. Integrate the Borel indicator against the angular probabilities and then normalized area, using the mixture formula underlying GrassmannianEquidistribution.SmoothMetric.integral_liouville (extend from continuous tests by equality of finite Borel measures). This gives mass zero. By the inclusion of Steps 2–3, $m_g(q^{-1}N)=0$, and the measurable pushforward identity gives the second conjunct.

## Lean correspondence

The provider exhibits the exceptional quotient set as a countable union of compact images of separated pairs. It transfers the nontrivial fibre description of `stripQuotient` to the given quotient by equality of their fibre relations.

The projected piecewise-smooth path length agrees with distance on the Riemannian universal cover. The proof uses `GrassmannianEquidistribution.lift_edist_le_length` for the lower bound and projects smooth cover paths for the upper bound. The selected lifted lines are isometric by the two-time distance formulas of `stripQuotient` and `externalGRStrip`.

Each countable range family is swept by the strip supplied by `externalGRStrip` after choosing a zero of the forward Busemann function. Compact time windows and the closed graph of the projected geodesics give Borel sets of unit directions. Each point of a covering fibre determines at most one strip parameter pair and at most two unit vectors, one for each time direction.

The Liouville argument adapts `GrassmannianEquidistribution.SmoothMetric.integral_liouville` in `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:77`. It evaluates the underlying mixture on the Borel swept sets and uses the atomless normalized angular law on each countable fibre section.

## Open issues

- [filled] The countability step uses the frozen GR Corollary 3.8 interface in [GE-X-GR-countable](GE-X-GR-countable.md). The horosphere parametrization uses [GE-X-GR-strip](GE-X-GR-strip.md).

## Review log
- 2026-12-14 | reviewer: ctx_3995c7dc4255 | scope: statement | verdict: pass | campaign/reviews/special-fibres-statement-v1.md
- 2026-12-14 | reviewer: ctx_dcfa206c2c1a | scope: acceptance | verdict: pass | campaign/reviews/special-null-acceptance-v1.md
