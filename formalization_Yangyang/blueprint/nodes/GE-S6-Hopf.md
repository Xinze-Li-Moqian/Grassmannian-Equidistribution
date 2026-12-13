---
id: GE-S6-Hopf
kind: step
status: scaffold
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/06-conclusion.tex:3-7 · audit/CLOSING_LEMMA.md:234-238"
package: conclusion
statement_inputs: [GE-D1-region, GE-D1-area, GE-D2-cover]
proof_inputs: [GE-S2-segment, GE-S2-liouville]
owner: unassigned
interface_version: 1
difficulty: research
variant: project
ml: []
---

# GE-S6-Hopf: Hopf inequality and equality case

## Statement

A compact surface without conjugate points has nonpositive total Gaussian curvature, with equality only for identically zero curvature. Use the segment index inequality on either orientation type.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-region](GE-D1-region.md), [GE-D1-area](GE-D1-area.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Use audit/CLOSING_LEMMA.md III.H lines 234–238. Along each lifted geodesic apply GE-S2-segment to $b(t)=\rho(t/T)f(\varphi_t z)$ with a nonzero smooth compactly supported cutoff. Integrate in $z$ by GE-S2-liouville. The cross term integrates to zero. Divide by $T\int\rho^2$ and let $T\to\infty$ to get $\int ((Xf)^2-Kf^2)\,dm_g\ge0$. Set $f=1$ for the sign. At equality use $1+sK$ for both signs of $s$ to obtain $\int K^2\,dm_g=0$, hence flatness by full support. Parallel normals on segments suffice on either orientation type.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [note] The audit proof replaces the citation to Hopf p. 47.

## Review log
