---
id: b4650a59bb83
type: lemma
rigor: stated
---

# Lemma 4.1 — Continuity of the current map

Continuity of the current map.

## Statement

> [!lemma] Lemma 4.1
> Suppose $g_j\to g$ smoothly, all these metrics have no conjugate points, and invariant reversal-symmetric finite measures $\nu_j$ converge weakly to $\nu$ after radial identification. Then $C_{g_j}(\nu_j)\to C_g(\nu)$. In particular $C_{g_j}\to C_g$.


## Proof

> [!note]- Proof (click to expand)
> Uniform metric comparison and global minimization make all lifted geodesics uniform quasi-geodesics for the fixed hyperbolic metric; the [[std-morse-lemma|Morse lemma]] gives uniform tracking and continuous dependence of ideal endpoints under local convergence of geodesics and metrics.
>
> Let $\psi$ be continuous with compact support on endpoint pairs. The corresponding hyperbolic lines meet a fixed compact ball; by tracking, all corresponding actual $g_j$-lines and $g$-lines meet a common larger ball. Choose $\chi$ equal to $1$ on a still larger ball and use (4.6). The integrand is continuous, supported over a common compact base set, and converges uniformly as $h\to g$; the lifted measures converge weakly on compact sets (finitely many covering charts). Hence $\int\psi\,dC_{g_j}(\nu_j)\to\int\psi\,dC_g(\nu)$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 8–9.
> - Rests on: [[def-c-nu|From invariant measures to currents]], [[step-lines|Lifted geodesics meet at most once]], [[std-morse-lemma|Morse lemma]], [[step-4-6|Currents tested by a compactly supported ψ (4.6)]], [[def-y|Identifying all unit tangent bundles]], [[def-lg|Unnormalized Liouville measure and current; length of a current (4.2)]].
