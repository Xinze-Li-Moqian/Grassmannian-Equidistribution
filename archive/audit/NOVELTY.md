# NOVELTY.md — literature and priority audit

Manuscript: *Grassmannian Equidistribution of Closed Geodesics for Generic Metrics on Surfaces*.
Search date: 2026-12-11.

## 1. Scope and limits of the search

- **What was done.** Web searches (general and "extended" mode) with the following term families, in English: Grassmannian equidistribution; phase-space / unit-tangent-bundle equidistribution of closed geodesics; periodic-orbit approximation of Liouville measure; generic geodesic flows; smooth ($C^\infty$) closing lemma for Riemannian geodesic flows; density of periodic directions / lifts of closed geodesics; invariant measures with uniform (normalized-area) projection; Liouville-measure rigidity; Katok–Knieper–Weiss conjecture; Flaminio invariant distributions. The arXiv records and full texts of the closest papers were then opened and read through a page-fetch tool (see DEPENDENCIES.md for the caveat on that tool).
- **What was not done.** No MathSciNet / zbMATH search; no systematic scan of arXiv listings (math.DG, math.DS) for November–December 2026; no search in languages other than English; no check of conference talks or announcements. A preprint posted in the last few weeks under different terminology could have been missed.
- **Consequence.** The statements below are of the form "not found in this search", never "does not exist". No claim of universal novelty is made.

## 2. The claims being assessed

| ID | Claim | Class of metrics | Conclusion |
|---|---|---|---|
| T1.1 | Theorem 1.1 | Baire-generic in $\mathrm{Met}^\infty(M)$, any closed surface (incl. nonorientable) | a sequence of closed geodesics, cumulatively equidistributed in $G_1(M)$ w.r.t. Liouville; in particular tangent lines of closed geodesics are dense in $G_1(M)$ |
| T1.2 | Theorem 1.2 | residual in $\mathcal C$ = metrics with conjugate points | $m_g$ is the only flow-invariant, flip-invariant probability with normalized-area projection |
| T1.3 | Theorem 1.3 | residual in $\mathcal O=\operatorname{Int}_{C^\infty}\{\text{no conjugate points}\}$, $\chi<0$ | individual symmetrized orbit measures $\eta_{\gamma_j}\rightharpoonup m_g$ |
| C6.1 | Corollary 6.1 | **every** smooth metric on $S^2$, $\mathbb{RP}^2$ | base-equidistributed ⇒ Grassmannian-equidistributed |

## 3. Bottom line

1. **Theorem 1.1 — not found in prior literature, and it would settle a problem that recent papers describe as open.** Contreras–Knieper–Mazzucchelli–Schulz (ETDS 2025, Introduction) state that equidistribution of closed orbits is not known for $C^\infty$-generic Riemannian metrics on closed surfaces and that even density of the lifts of closed geodesics in the unit tangent bundle is open; Contreras–Mazzucchelli (arXiv:2109.10704, Introduction) say the same about density for $C^2$-generic metrics and stress that Irie's base-density result is far from it; the Burns–Matveev problem list asks related density questions. Since a closed geodesic can be run in both directions, density of tangent lines in $G_1(M)$ is the same as density of closed orbits in $S_gM$. **A claim of this strength needs correspondingly strong verification; see AUDIT.md for what was and was not verified.**
2. **Theorem 1.2 — closest prior result is Han (arXiv:2611.18817, November 2026), which neither implies nor is implied by it.** Han proves uniqueness for *every* oriented finite-area surface whose Liouville measure is ergodic (no flip-invariance needed). Theorem 1.2 assumes no ergodicity but is only generic, needs conjugate points, and needs flip-invariance. The core device of §2.2 (symmetrize, take the positive fibre frequencies, obtain a fibrewise holomorphic invariant "Herglotz/Carathéodory" function) is the same device as in Han's proof; the manuscript acknowledges this in one sentence. What is new relative to Han is the use made of it: the support lemma (Lemma 3.1), the analytic wavefront/unique-continuation rigidity (Lemma 3.3, Prop. 3.4), and the Baire argument.
3. **Theorem 1.3 — not found.** For metrics known to be Anosov the conclusion is classical (specification); for nonpositive curvature it now follows from other recent work (item 6.3 below). The manuscript's point is the $C^\infty$-interior of the no-conjugate-point set, where ergodicity/Anosov is not known; I found no prior treatment.
4. **Corollary 6.1 — the rigidity input is known; the corollary itself was not found stated.** That even invariant distributions on $S(S^2)$ are determined by their projection goes back to Flaminio (1992, positive curvature) and is Lemma 5.2 of Bohr–Lefeuvre–Paternain, who remark that the injectivity step needs no curvature assumption. Combining this with a base-equidistribution theorem is immediate. The manuscript correctly presents the corollary as a "direct consequence". Note the consequence: together with Li–Staffa (or Liu–Liu), it already gives, for $C^\infty$-generic metrics on $S^2$, density of closed orbits in the unit tangent bundle — i.e. the $S^2$ case of the open problem in item 1 — by a ten-line argument from published results. I verified that argument independently (DEPENDENCIES.md, [2]). Because it is so short, the author should ask specialists whether it is folklore before advertising it.
5. **One attribution in §1.1 is unsupported** (Liu–Liu "even functions on the unit cotangent bundle"); details in §5.

## 4. Comparison with the closest results (hypotheses and conclusions)

| Work | Objects | Metric class | Genericity | Test functions / conclusion | Relation to manuscript |
|---|---|---|---|---|---|
| Li–Staffa, arXiv:2205.13694 (TAMS) | closed geodesics on closed 2-manifolds | Riemannian | $C^\infty$ Baire-generic | $C^\infty(M)$ (base only), cumulative | Input. T1.1 upgrades base → $G_1(M)$. |
| Liu–Liu, arXiv:2206.15152v3 | closed geodesics on closed surfaces | Finsler, symmetric Finsler, Riemannian | $C^\infty$-generic | $C^\infty(\Sigma)$ (base only), cumulative | Alternative input for the base statement. Does **not** contain a fibre-dependent statement in v3. |
| Irie, arXiv:1812.01869 (JSG 2021) | periodic Reeb orbits, closed contact 3-manifolds | contact forms with fixed contact structure | $C^\infty$-generic contact form | all 1-forms / all smooth functions on $Y$ (full phase space), cumulative | Full phase space, but genericity is among contact forms, not Riemannian metrics. Not comparable. |
| Irie 2015, arXiv:1508.07542 | closed geodesics | Riemannian surfaces | $C^\infty$-generic | density of closed geodesics **in the surface** | Base density only. |
| Marques–Neves–Song, arXiv:1712.06238 | minimal hypersurfaces, $3\le n+1\le7$ | Riemannian | $C^\infty$-generic | $C^\infty(M)$; Grassmannian case posed as a question | T1.1 is a 2-dimensional analogue of that question (with immersed geodesics). |
| De Rosa–Halavati, arXiv:2610.18599 (Oct–Nov 2026) | smooth embedded hypersurfaces stationary for anisotropic integrands $F_j\to1$, dimensions $3\le d\le6$ | **every fixed** Riemannian metric | none on the metric | all $h\in C^0(G_{d-1}(TM))$, cumulative | Same target (full Grassmannian), different objects (not area-minimal/geodesic), different dimensions (equidistribution theorem not stated for $d=2$; their Weyl law is stated for $d\ge2$). **Should be cited and compared**; it is the nearest "Grassmannian equidistribution" result. |
| Han, arXiv:2611.18817 (Nov 2026) | invariant probabilities with uniform projection | oriented, complete, finite area, **Liouville ergodic** | none | uniqueness = Liouville; also billiards, eigenfunctions | See item 3.2. Gives base ⇒ phase upgrade whenever Liouville is ergodic. |
| Rodriguez Hertz–Rodriguez Hertz–Wu, arXiv:2610.27697 (Oct–Nov 2026) | geodesic flow | closed surfaces, $\chi<0$, nonpositive curvature, $C^{3+\mathrm{Lip}}$ | none | Liouville ergodic | With Han: uniqueness for all nonpositively curved surfaces. Not cited by the manuscript. (Preprint; not verified by me.) |
| Flaminio 1992; Sutton, arXiv:math/0302072; Bohr–Lefeuvre–Paternain, arXiv:2301.07391 | invariant distributions | $S^2$ (positive curvature for Flaminio); round $S^n$ (Sutton: fails in higher dimension) | none | even invariant distributions determined by projection | Rigidity input of C6.1. |
| Katok–Knieper–Weiss 1991 | invariant measures with uniform projection | compact negatively curved | none | conjecture: Liouville is the only one | Background of T1.2; resolved in dimension 2 by Han. |
| Bowen, Margulis, Zelditch, Duke, … | closed geodesics | hyperbolic / arithmetic | fixed metric | phase-space equidistribution of length-ordered or arithmetic families | Different (fixed, special metrics). |
| Gelfert–Ruggiero, arXiv:1703.07455 | geodesic flow | no focal points, genus $\ge2$ | fixed metric | expansive model with periodic specification | The manuscript claims individual approximation of Liouville follows; that inference is not in the source. |

## 5. Accuracy of the manuscript's own account of the literature (§1.1)

| Statement in §1.1 | Finding |
|---|---|
| Li–Staffa [11, Thm 1.1] prove base equidistribution for generic smooth metrics on every closed surface | Accurate (closed 2-manifolds; $C^\infty$ test functions on $M$). |
| "see also Liu and Liu [12, Theorem 1.4]" | Accurate. |
| Irie [10, Thm 1.1, Cor. 1.4]: full phase-space equidistribution for generic contact forms adapted to a fixed contact structure | Accurate. |
| "Liu and Liu [12, the paragraph following Theorem 1.2] explicitly observe that their reversible Finsler result extends to all even functions on the unit cotangent bundle" | **Not supported by the cited text.** In v3 all theorems use test functions on $\Sigma$; the words "even"/"reversible"/"antipodal" do not occur; Theorem 1.2 of v3 is the Riemannian Reeb-current statement. Remove or re-source. |
| CKMS [4, Introduction] left open phase-space equidistribution for generic Riemannian metrics, including density of periodic directions | Accurate. |
| MNS [14, final paragraph of the Introduction] asked about equidistribution in the Grassmannian bundle | Accurate. |
| On $S^2$, [2, Lemma 5.2 and its proof] upgrades base to Grassmannian equidistribution | Accurate (and re-proved independently). Flaminio's priority for the positive-curvature case should be mentioned. |
| No-focal-points case via Gelfert–Ruggiero [7] | Cited items exist; the conclusion drawn is the manuscript's own unproved inference. Either prove it or soften to "one expects". The newer ergodicity result (arXiv:2610.27697) combined with Han gives a cleaner statement for nonpositive curvature. |
| Han [8, Thm 1.1]: oriented surfaces, Liouville ergodic | Accurate. The manuscript could add that Han does not need flip-invariance, and that the statement covers complete finite-area surfaces. |
| "The contribution is this unrestricted generic Riemannian conclusion" | Consistent with what the search found, subject to §1. |

## 6. Points the author should address before claiming priority

1. **Cite and compare De Rosa–Halavati (arXiv:2610.18599).** It is titled "…Grassmannian equidistribution", answers a variant of the Marques–Neves–Song question in dimensions 3–6 by a completely different mechanism (perturbing the integrand rather than the metric), and contains a Weyl law valid in dimension 2. A reader will ask why that method does or does not give the surface case.
2. **State the relationship to Han precisely.** (a) Shared construction (§2.2). (b) Han's theorem does not need flip-invariance; Theorem 1.2 does, and for a good reason (on surfaces of genus $\ge1$ the equation for the zeroth mode of $Xu$ only gives $\operatorname{Re}\eta_-\mu_1=0$). (c) Neither result implies the other.
3. **Mention arXiv:2610.27697** (ergodicity in nonpositive curvature) in the discussion of what was already known in higher genus.
4. **Credit Flaminio** for the $S^2$ rigidity in positive curvature, and consider stating the $S^2$ consequence for density of closed orbits explicitly, after checking with specialists that it is not folklore.
5. **Non-generic examples.** The manuscript's only example of non-uniqueness is the flat torus (Remark 6.2), which lies outside $\mathcal C$. During the audit I checked that on any torus of revolution (which lies in $\mathcal C$) the set $\mathcal P_g$ is infinite-dimensional: densities $1+\varepsilon\sigma(I)$ in the Clairaut integral $I$ with $\sigma$ arbitrary on the non-conjugate range $|I|<r_{\min}$ (subject to one linear condition) and then determined on the conjugate range by an Abel equation. A closed-form instance is the density $|I|/\sqrt{I^2-a^2}$ on $|I|>a$ (zero elsewhere), $0<a\le r_{\min}$. This shows that Theorem 1.2 cannot hold for every metric in $\mathcal C$ and is worth recording in the paper; it also shows that Han's ergodicity hypothesis cannot simply be dropped. Separately, without flip-invariance uniqueness fails on a nonempty open subset of $\mathcal C$ (take $(1+\mathbf 1_A-\mathbf 1_{RA})m_g$ for a KAM invariant set $A$ around an oriented elliptic twist geodesic, disjoint from its flip), which is why Theorem 1.2 must assume flip-invariance although Han's theorem does not.

## 7. Sources consulted for this report

arXiv:2611.18817 · arXiv:2610.18599 · arXiv:2610.27697 · arXiv:2205.13694 · arXiv:2206.15152v3 · arXiv:1812.01869v2 · arXiv:1508.07542 · arXiv:1712.06238v2 · arXiv:2204.11977 (ETDS 45 (2025)) · arXiv:2109.10704 · arXiv:2301.07391v3 · arXiv:math/0302072 · arXiv:1703.07455v2 · arXiv:1308.5417 (Burns–Matveev problem list) · arXiv:2205.14848v2.
