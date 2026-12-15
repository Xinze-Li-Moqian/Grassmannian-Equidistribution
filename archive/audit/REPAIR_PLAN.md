# REPAIR_PLAN.md — prioritized corrections

Manuscript: *Grassmannian Equidistribution of Closed Geodesics for Generic Metrics on Surfaces*. Audit date 2026-12-11.

**Reading guide.** Items are ordered by how much they matter for the main theorems. Each item is tagged:

- **LOCAL** — a repair inside one proof or one sentence; statements of Theorems 1.1–1.3 unchanged.
- **WEAKENS** — would force a weaker main theorem.
- **INVALIDATES** — would remove a main theorem.

**No WEAKENS or INVALIDATES item was found.** Every item below is LOCAL or bibliographic. The plan describes what to change; the manuscript itself was not edited.

---

## Priority 1 — needed before Theorem 1.2 (hence Theorem 1.1) can be called proved

### R1. Proposition 3.5: remove the finite-regularity detour (gap G1)  — LOCAL

**Problem.** The proof applies Contreras–Oliveira's Theorem A to a metric $g_1$ that is only $C^r$ ($r\ge5$ finite). The cited theorem states no regularity class; its proof passes through curve-shortening and the surfaces of section of Contreras–Knieper–Mazzucchelli–Schulz, written for smooth metrics. The source does assert the $C^r$-generic consequence in its introduction, so this is very likely harmless, but as written the hypothesis of the cited theorem is not verified. In addition "has a transverse homoclinic" is quoted as if it were the theorem; transversality comes from Kupka–Smale condition (ii) applied to $\gamma=\eta$.

**Scope.** Only the branch in which the continued closed geodesic is *hyperbolic* for $g_1$ needs Theorem A. If it is elliptic, the nearby hyperbolic orbit can be chosen among the minimizing Birkhoff orbits, whose homoclinics the introduction of [6] obtains from twist-map theory. The proof should make this distinction explicit in any case.

**Repair (recommended).** Never leave the smooth category until the analytic approximation:

1. Choose $g_0\in\mathcal U$ **smooth** in the intersection of three $C^\infty$-residual sets: the Li–Staffa set; the Kupka–Smale set; the set where every elliptic closed geodesic has nonzero Birkhoff twist coefficient.
2. Corollary 3.2 gives a closed $g_0$-geodesic with a negative compact index variation. By Kupka–Smale (i) it is hyperbolic or elliptic with multipliers that are not roots of unity; in the elliptic case take a nearby hyperbolic periodic orbit (accumulation at twist points), which inherits the strict index inequality on the fixed interval.
3. Apply Theorem A to the smooth Kupka–Smale metric $g_0$ (or its orientation lift) and say explicitly that the homoclinic is transverse by (ii).
4. Choose $r$ with a $C^r$-ball around $g_0$ inside $\mathcal U$ and approximate $g_0$ by an analytic $g_2$ in $C^r$ exactly as now.

**What must be supplied.** A reference for $C^\infty$-genericity of "Kupka–Smale + twist" for Riemannian metrics on closed surfaces. $C^r$-residuality for finite $r$ does **not** imply anything about smooth metrics (the smooth metrics form a meagre subset of the $C^r$ metrics), so a statement for $r=\infty$ is needed: check whether Contreras–Paternain, Thm 2.5, covers $r=\infty$; the $C^\infty$-genericity of the Kupka–Smale property for geodesic flows of surfaces is also asserted in Contreras–Mazzucchelli (*Existence of Birkhoff sections for Kupka–Smale Reeb flows…*). Alternatively give the standard argument: for each $T$ the conditions on orbits of period $\le T$ and on compact pieces of invariant manifolds are $C^s$-open and $C^s$-dense for every large finite $s$, hence open and dense in $C^\infty$.

**Side benefits.** Removes the dependence on the bumpy-metric reference [1] (Kupka–Smale (i) already gives nondegeneracy) and the sentence about "finite-regularity statements" in §2.3.

**Alternative repair.** Keep the present proof and add one sentence, confirmed with the authors of [6] or by inspection of their proof, that Theorem A holds for $C^r$ metrics, $r\ge5$.

---

## Priority 2 — rigor of exposition in the critical lemmas (no change of statements)

### R2. Lemma 3.3 / Proposition 3.4: cite the analytic microlocal facts at their source  — LOCAL

- Give Hörmander's numbering next to [15]: bounded-sequence definition (ALPDO I, Def. 8.4.3), cutoffs (Thm 1.4.2), analytic microlocal ellipticity (Thm 8.6.1), "empty $\mathrm{WF}_A$ ⇒ analytic" (Thm 8.4.5), normals of the support (Thm 8.5.6′). In [15] the rules of Appendix C carry no numbers and only the direction "empty $\mathrm{WF}_a$ ⇒ analytic" is stated; say so.
- State explicitly why $\mathrm{WF}_A(u)$ is flow-invariant: $\varphi_t$ is an analytic diffeomorphism and $\varphi_t^*u=u$. As written ("Since $Xu=0$, this wavefront set is invariant under cotangent transport") a reader may look for an analytic propagation-of-singularities theorem, which is not needed.
- Add the one-line reason why the fixed, non-analytic cutoff $\chi(x)$ is admissible: the criterion asks only for a bounded sequence in $\mathcal E'$ equal to $u$ near the point; the decay in the cone $\xi_\theta\le-c|\xi|$ is produced by the $\theta$-cutoffs alone.
- Mention that the smooth counterpart of (3.2) is [2, Cor. 4.3].
- Proposition 3.4: cite the analytic stable-manifold theorem; say that $u$ is analytic on the flow saturation of the neighbourhood of $\Gamma$, so the invariance $u(q)=u(\varphi_tq)$ is a pointwise identity between analytic functions; note that the argument is unchanged for negative multipliers and for complex-valued $u$.
- Optional simplification of the last step of Proposition 3.4 (found in the second pass): the passage from "$u=c$ on an open set" to "$u\equiv0$" does not need analytic unique continuation. On a product chart where $u=c$, for a.e. base point the fibre Herglotz function has constant boundary value on an arc, hence is constant, hence $c=0$ and all $a_k$ vanish there; flow-invariance and Hopf–Rinow spread this to every fibre. This holds for smooth metrics and removes the appeal to (2.8) and [15, Prop. D.2]. (Analyticity is still needed earlier, in the homoclinic accumulation-of-zeros argument.)

### R3. Lemma 3.1: make the Herglotz step explicit  — LOCAL

- Say that $a_k$ in (2.5) are local-frame expressions of sections of $\Omega_k$.
- Spell out the identification of the *distribution* $F$ with the *function* $i\int\cot\frac{\theta-\phi}2d\mu_x(\phi)$ on a support gap: Abel means converge to $F$ in $\mathcal D'$ and converge boundedly on $U\times J'$ for a.e. $x$.
- In §2.2, name both endpoint equations: mode $1$ uses $\mu_0\equiv1$; mode $0$ uses $\mu_1=0$ (flip-invariance). At present only the first is displayed.

### R4. Section 4.1 and Lemma 4.1: two missing sentences  — LOCAL

- Derive "cross iff endpoints alternate" in two lines from uniqueness of geodesics in $\tilde M$ and divergence of rays (cite Green 1954 alongside [13]).
- In Lemma 4.1 state the joint continuity of $(h,v)\mapsto(v_h^-,v_h^+)$ as a lemma (uniform quasi-geodesic constants + Morse lemma), since the whole continuity statement rests on it.

### R5. Proposition 4.3: bookkeeping remarks  — LOCAL

- State once that $i$ counts ordered pairs of crossing unoriented lines and that this is Bonahon's convention ($i(c,c)=2\times$ self-crossings).
- In (4.10) note that the lifted crossing is unique by the choice $s<\operatorname{inj}/3$.
- In the approximate-identity step note that $\int K_\varepsilon(x,y)\,dA(y)\to1$ uniformly (it is not exactly $1$), and that frames are chosen on a finite cover with Lebesgue number $>\varepsilon$.

---

## Priority 3 — literature and bibliography

### R6. Correct or remove the Liu–Liu attribution (error E1)  — LOCAL

§1.1 says that Liu–Liu "explicitly observe", in the paragraph after their Theorem 1.2, that the reversible Finsler result extends to all even functions on the unit cotangent bundle. No such passage exists in the cited version (v3); all their theorems use test functions on the surface. Delete the sentence, or replace it by a statement the source supports.

### R7. Add missing comparisons  — LOCAL

- De Rosa–Halavati, arXiv:2610.18599 (*The anisotropic Weyl law and Grassmannian equidistribution*): Grassmannian equidistribution in dimensions 3–6 for anisotropically stationary hypersurfaces with the metric fixed.
- Rodriguez Hertz–Rodriguez Hertz–Wu, arXiv:2610.27697 (ergodicity in nonpositive curvature), which with Han's theorem covers nonpositively curved surfaces.
- Flaminio (1992) for the $S^2$ rigidity in positive curvature; Katok–Knieper–Weiss for the conjecture behind Han's theorem.
- Say that Han's theorem does not assume flip-invariance and explain why Theorem 1.2 does.

### R8. Soften or prove the no-focal-points claim in §1.1  — LOCAL

The passage from Gelfert–Ruggiero's expansive quotient to "individual periodic measures approximate Liouville measure" is asserted in two sentences. Either supply the argument (density of periodic measures for flows with specification; behaviour of the semi-conjugacy on measures; nullity of strips) or state it as an expectation. Nothing in the proofs depends on it.

### R9. Bibliographic details  — LOCAL

- [6]: the preprint title quoted is that of v1; v2 is titled *Homoclinics for geodesic flows of surfaces*. Confirm volume and pages of the journal version.
- [11]: confirm volume and pages.
- [13]: the cited Proposition A.1 exists only in the published version (the manuscript already says so); consider adding Green's paper.
- [15]: Appendix C has no numbered statements.
- [3]: for continuity of the intersection form cite Bonahon's 1986 Annals paper (Prop. 4.5; density of multiples of closed geodesics is Prop. 4.4 there). Bonahon's continuity proof already passes to the oriented double cover, so the manuscript's separate nonorientable reduction in §4 can be shortened to a remark, or kept as is.

---

## Priority 4 — source-level confirmations the author should do personally

These are not defects of the manuscript; they are items this audit could not close (see DEPENDENCIES.md).

| Item | What to confirm |
|---|---|
| [3] Bonahon | that Propositions 2 and 3 of the 1988 paper are the density and continuity statements. (The facts themselves were confirmed in the 1986 paper, Props 4.4–4.5, read in English translation.) |
| [1] Anosov | section/theorem number (irrelevant if R1 is adopted) |
| [9] Hopf | the original paper (the statement, with equality case, was confirmed only through an exposition with proof) |
| [6] Thm A | regularity class; that condition (ii) includes homoclinic intersections |
| [11] Li–Staffa | that the theorem is intended for nonorientable closed surfaces as well (inputs: Weyl law, Chodosh–Mantoulidis) — the author of the theorem can settle this directly |
| [2] Thm 4.1 / Cor. 4.2 and [15] Prop. B.2, D.2 | re-read the statements in the PDFs; this audit read them through an automated page reader |

---

## Priority 5 — optional improvements

- **Record a non-generic example inside $\mathcal C$.** Remark 6.2 gives only the flat torus, which is not in $\mathcal C$. On any torus of revolution $\mathcal P_g$ is infinite-dimensional (densities $1+\varepsilon\sigma(I)$ in the Clairaut integral, $\sigma$ free on the non-conjugate range and determined by an Abel equation on the conjugate range). A closed-form instance: $\rho_a(I)=|I|/\sqrt{I^2-a^2}$ on $|I|>a$ and $0$ elsewhere, for $0<a\le r_{\min}$; its fibre mean is $1$ at every point, and the admissibility condition $a\le r_{\min}$ is exactly the conclusion of Lemma 3.1. This shows that "residual" in Theorem 1.2 cannot be replaced by "all", and it illustrates Lemma 3.1 and Lemma 3.3 concretely.
- **Say why flip-invariance is in the hypotheses of Theorem 1.2.** Without it uniqueness fails on a nonempty open subset of $\mathcal C$: if $A$ is a KAM invariant set around an oriented elliptic twist closed geodesic, disjoint from its flip $RA$, then $(1+\mathbf 1_A-\mathbf 1_{RA})\,m_g$ is invariant with normalized-area projection. One sentence in the paper would pre-empt the obvious question raised by Han's theorem, which needs no flip-invariance.
- **State the corollary on density of closed orbits in $S_gM$** and, for $S^2$, that it holds for every metric admitting a base-equidistributed sequence. Since this touches a problem described as open in recent papers, it deserves an explicit statement and a specialist's check.
- **Theorem 1.1:** say in the statement or right after it that on $\mathcal C$ the sequence may contain repetitions (it is the Li–Staffa sequence), whereas on $\mathcal O$ the geodesics are geometrically distinct.
- **Proposition 3.4** holds for every real-analytic metric satisfying its hypothesis; it may be worth stating as a theorem in its own right.

---

## What would change the verdict

- If Theorem A of [6] required more regularity than available **and** no $C^\infty$ Kupka–Smale-with-twist genericity statement could be cited, Proposition 3.5 would need a different source of transverse homoclinics; the statements would still be expected to hold. (I consider this unlikely.)
- If [11] did not cover nonorientable surfaces, Theorem 1.1 on $\mathcal C$ would be restricted to orientable $M$ and to nonorientable $M$ with $\chi<0$ only inside $\mathcal O$.
- A failure of [2, Thm 4.1] would affect Lemma 3.1 only through the citation; the audit re-derived the needed case independently.
