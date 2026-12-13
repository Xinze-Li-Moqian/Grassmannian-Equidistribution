---
id: GE-S6-null
kind: step
status: statement-specified
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:73-77"
package: special
statement_inputs: [GE-D1-liouville]
proof_inputs: [GE-S6-quotient]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S6-null: Singleton fibres almost everywhere

## Statement

Positive-diameter fibres form a Borel set by closed diameter thresholds. Its inverse image lies in countably many periodic strips whose parallel vectors have Liouville measure zero.

If q is this quotient, (q∗m_g){y : diam(q⁻¹(y))>0}=0.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:73–77).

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

- [doubt] GR Lemma 3.7 and Cor. 3.8 are unregistered.

## Review log
