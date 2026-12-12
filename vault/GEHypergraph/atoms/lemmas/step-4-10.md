---
id: ef465de47e8f
type: lemma
rigor: stated
---

# Lemma — P_s counts short crossing segments (4.10)

P_s counts short crossing segments.

## Statement

> [!lemma] P_s counts short crossing segments (4.10)
> Fix $0<s<\mathrm{inj}_g(M)/3$; let $P_s$ be the $\nu\otimes\nu$ mass of pairs of vectors whose forward length-$s$ segments cross transversely. Then
> $$
> P_s=s^2\,i\bigl(C_g(\nu),C_g(\nu)\bigr).\tag{4.10}
> $$


## Proof

> [!note]- Proof (click to expand)
> Two forward segments of length $s$ meet at most once transversely; otherwise they bound a short contractible bigon, contrary to uniqueness of a lifted geodesic between two points. Disintegrate the lifted measures into transverse line measures and arclength. For each ordered pair of crossing unoriented lines, each starting time that puts the crossing in the forward segment ranges over an interval of length $s$; the four choices of orientations each have weight $1/4$. The endpoint pairing counts exactly these crossings, even when several lines share endpoints: for alternating endpoint pairs every pair of representatives crosses once. Crossings at segment endpoints have product measure zero.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 9, (4.10).
> - Rests on: [[def-c-nu|From invariant measures to currents]], [[def-current|Currents and the intersection pairing]], [[step-lines|Lifted geodesics meet at most once]].
