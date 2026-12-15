# DEPENDENCIES.md — external results used by the manuscript

Manuscript: *Grassmannian Equidistribution of Closed Geodesics for Generic Metrics on Surfaces* (14 pp., PDF created 2026-12-11, no author listed).
Audit date: 2026-12-11.

## How sources were checked (read this first)

- Sources were retrieved over the web on the audit date. The shell of the audit environment cannot reach arXiv or publishers, so every source was read through a page-fetch tool that returns a machine-made answer about the page text rather than the raw text. Statements below are therefore **paraphrases of what that tool reported from the full text**, cross-checked where possible by a second targeted query and by my own derivation. This is weaker than reading the PDF with my own eyes; anything decisive should be re-read by a human.
- "CHECKED" below means: the numbered statement exists at the cited location, and its hypotheses and conclusion (as reported) match what the manuscript uses. It does **not** mean the proof of the external theorem was audited.
- "NOT CHECKED" means the original could not be opened (paywall, scan without text layer, failed fetch). Secondary evidence is listed but does not upgrade the status.
- Reference numbers `[n]` are those of the manuscript's bibliography.

## Summary table

| Ref | Used in | Essential for | Source access | Status |
|---|---|---|---|---|
| [1] Anosov, bumpy metric theorem | §2.3, Prop. 3.5 | Thm 1.2, Thm 1.1 | not accessible | **NOT CHECKED** (locator); statement is standard |
| [2] Bohr–Lefeuvre–Paternain | §2.2, Lemma 3.1, Cor. 6.1 | Thm 1.2, Thm 1.1, Cor. 6.1 | arXiv:2301.07391v3 full text | **CHECKED** (+ independent derivation) |
| [3] Bonahon 1988 | §4, Prop. 5.3 | Thm 1.3, Thm 1.1 | 1988 paper: metadata only. Same statements read in an English translation of Bonahon's 1986 Annals paper | facts **CHECKED** (1986 paper, Props 4.4–4.5); locator "Props 2–3" of the 1988 paper **NOT CHECKED** |
| [4] Contreras–Knieper–Mazzucchelli–Schulz | §1.1 only | — (context) | arXiv:2204.11977 full text | **CHECKED** |
| [5] Constantine | §4.1 | Thm 1.3 (standard geometry) | arXiv:1507.04970 full text | **CHECKED** |
| [6] Contreras–Oliveira | §2.3, Prop. 3.5 | Thm 1.2, Thm 1.1 | arXiv:2205.14848v2 (first ~70%) | **CHECKED with two caveats** (regularity class; transversality) |
| [7] Gelfert–Ruggiero | §1.1 only | — (context) | arXiv:1703.07455v2 | items exist; manuscript's inference from them **NOT CHECKED** |
| [8] Han | §1.1, §2.2 remark | — (context / priority) | arXiv:2611.18817v1 full text | **CHECKED** |
| [9] Hopf 1948 | §6 | Thm 1.1 and vacuity of Thm 1.3 (cases $\chi\ge 0$) | original: fetch failed. Statement read in an exposition with proof (R. Howard's lecture note on Hopf–Green) | original **NOT CHECKED**; statement confirmed through the exposition |
| [10] Irie | §1.1 only | — (context) | arXiv:1812.01869v2 | **CHECKED** |
| [11] Li–Staffa | §1, Prop. 3.5, §6 | Thm 1.1, Thm 1.2 (via Prop. 3.5) | arXiv:2205.13694v3 (first ~96%) | **CHECKED** |
| [12] Liu–Liu | §1, §1.1 | — (context) | arXiv:2206.15152v3 full text | Thm 1.4 **CHECKED**; "even functions" remark **NOT FOUND — attribution appears wrong** |
| [13] Mamani–Ruggiero | §4.1 | Thm 1.3 (standard geometry) | Springer page (appendix visible) | **CHECKED** |
| [14] Marques–Neves–Song | §1.1 only | — (context) | arXiv:1712.06238v2 | **CHECKED** |
| [15] Strohmaier–Witten | §2.3, Lemma 3.3, Prop. 3.4 | Thm 1.2, Thm 1.1 | arXiv:2302.02709v2 full text | **CHECKED** |
| [16] Whitney 1936 | Prop. 3.5 | Thm 1.2, Thm 1.1 | OCR copy of the article | **CHECKED** |

Uncited but used (see the last section): Hörmander ALPDO I Ch. 8; analytic stable-manifold theorem; Aubry–Mather/Birkhoff periodic orbits near twist points; Green's divergence of rays; Morse lemma; Chodosh–Mantoulidis and Liokumovich–Marques–Neves (inside [11]); Contreras–Paternain (inside [6]).

---

## [1] D. V. Anosov, *On generic properties of closed geodesics*, Math. USSR-Izv. 21 (1983), 1–29

- **Manuscript locator:** "Section 2, Theorem 1" (bumpy metric theorem of Abraham, with Anosov's proof).
- **Statement needed:** there is a residual subset of $\mathrm{Met}^\infty(M)$ on which every closed geodesic, and every iterate, is nondegenerate (no periodic normal Jacobi field).
- **Where used:** Prop. 3.5, to choose $g_0\in\mathcal U$ bumpy so that the closed geodesic produced by Cor. 3.2 persists under $C^r$-small perturbation.
- **Access:** English translation is behind a paywall; not opened.
- **Applicability:** no issue with the statement as needed (it is the textbook form of the theorem; closed manifolds of any dimension, $C^r$ topology, $2\le r\le\infty$).
- **Secondary evidence:** the blind reviewer of §2–3 reports that the bumpy metric theorem is stated for $2\le r\le\infty$ in a preprint of Contreras–Paternain (not re-read by me).
- **Status:** NOT CHECKED (section/theorem number unverified). **Remark:** the dependency can be removed altogether — condition (i) of the Kupka–Smale property in [6] already implies bumpiness — see REPAIR_PLAN R1.

## [2] J. Bohr, T. Lefeuvre, G. P. Paternain, *Invariant distributions and the transport twistor space of closed surfaces*, J. Lond. Math. Soc. 109 (2024), e12894; arXiv:2301.07391v3

- **Setting (§2.1):** $(M,g)$ closed **oriented** Riemannian surface; $X$ geodesic vector field, $V$ vertical vector field, $H=[V,X]$; $[X,H]=KV$, $[H,V]=X$; $\eta_\pm=\tfrac12(X\mp iH):\Omega_k\to\Omega_{k\pm1}$; $\Omega_k=\ker(V-ik)$.
- **Theorem 4.1 (reported):** for $u\in\mathcal D'(SM)$ with $(X+\pi^*\phi)u\in C^\infty$, the following are equivalent: (i) $\mathrm{WF}(u)$ misses an open conic neighbourhood of $\mathbb H^*$; (ii) all Fourier modes $u_k$ are smooth; (iii) $u_0,u_1$ are smooth.
- **Corollary 4.2 (reported):** if $Xu=0$ and $u_0+u_1$ is smooth, then $\operatorname{sing\,supp}u$ is a closed invariant subset of $SM$ free of conjugate points.
  - *Manuscript's use (§2.2, Lemma 3.1):* applied to $F=1+2u$, $u=\sum_{k\ge1}a_ke^{ik\theta}$. Here $F_0\equiv1$, $F_1=0$, $XF=0$. Hypotheses match.
  - *Independent derivation (mine):* $\mathrm{WF}(F)\subset\{\xi(V)\ge0\}$ because $F$ has only nonnegative fibre frequencies with bounded coefficients; $\mathrm{WF}(F)\subset\{\xi(X)=0\}$ by ellipticity; $\mathrm{WF}(F)$ is invariant under the lifted flow because $\varphi_t^*F=F$; $j(t)=\xi_t(V)$ solves $j''+Kj=0$ (from $[X,[X,V]]=-KV$), is $\ge0$ and not identically $0$, hence $>0$, which excludes conjugate points by (2.3). So the corollary is confirmed independently for the distribution actually used.
- **Corollary 4.3 (reported):** for invariant $u$ with fibre modes bounded below, $\mathrm{WF}(u)\subset\{\xi(X)=0,\ \xi(V)>0\}$. This is the smooth counterpart of the manuscript's Lemma 3.3 (the manuscript does not cite it; it should).
- **Lemma 5.2 (reported):** on the sphere, $(X+\pi^*\phi)u=0$ and $u_0+u_1=0$ imply $u=0$; §5 has the standing assumption of positive curvature, but the text says this step does not use it (only injectivity of $\eta_-$ on $\Omega_k$, $k>0$, in genus $0$).
  - *Manuscript's use (Cor. 6.1):* $u=\mu-m_g$, $u_0=0$ (area projection), $u_{\pm1}=0$ (reversal). Hypotheses match.
  - *Independent derivation:* in isothermal coordinates $\ker\eta_-|_{\Omega_k}$ is the space of holomorphic $k$-differentials, which is $0$ on $S^2$ for $k\ge1$; induction on the mode equations $\eta_+u_{k-1}+\eta_-u_{k+1}=0$ gives $u=0$. Distributional solutions are covered by ellipticity of $\eta_\mp$.
- **Status:** CHECKED.

## [3] F. Bonahon, *The geometry of Teichmüller space via geodesic currents*, Invent. Math. 92 (1988), 139–162

- **Manuscript locator:** Propositions 2–3.
- **Statements needed:** (a) positive multiples of closed-curve currents are dense in the space of geodesic currents of a closed surface with $\chi<0$; (b) the geometric intersection number extends to a continuous, symmetric, bilinear form $i$ on currents.
- **Where used:** (5.4) and (5.5) in Prop. 5.3; continuity also in the equality case of Prop. 4.3 via Lemma 4.1.
- **Access to the cited 1988 paper:** only metadata on EuDML; the linked scan was not readable through the tool.
- **Same statements at another primary source (found by the blind reviewer of §4–6, then re-read by me):** an English translation (Irmer–Przytycki–Tapie) of chapters IV–VI of Bonahon's *Bouts des variétés hyperboliques de dimension 3* (Ann. of Math. 1986). Reported content of its §4, for a surface of finite type without boundary, $\chi<0$, with a hyperbolic metric without cusps:
  - **Prop. 4.4:** homotheties (positive multiples) of currents of closed geodesics are dense in the space of geodesic currents — the single-curve form the manuscript uses in (5.4).
  - **Prop. 4.5:** the intersection number of closed geodesics extends to a continuous, symmetric, bilinear map on currents. The proof begins by passing to the oriented double cover "which doubles the intersection number" — so nonorientable surfaces are within Bonahon's statement, and the factor 2 is the manuscript's (4.1).
- **Secondary evidence for the 1988 locator:** two later papers cite "[Bon88, Proposition 2]" for the density statement; continuity is usually cited as [Bon86, Prop. 4.5]. Whether the 1988 paper's "Proposition 3" is the continuity statement was not confirmed.
- **Applicability:** closed surfaces with $\chi<0$, orientable or not. The manuscript nevertheless gives its own reduction of the nonorientable case to the orientation cover (the map $J$, the identity $Jc_n=\hat c_n+\tau_*\hat c_n$, and (4.1)); that reduction was verified, including one-sided curves and multiplicities.
- **Convention check:** the manuscript's $i$ counts ordered pairs of crossing unoriented lines modulo deck transformations; with this convention $i(c,c)=2\#\{\text{self-crossings}\}$, which agrees with Bonahon's $i$. Constants (4.4) verified by direct computation.
- **Status:** the two facts are CHECKED at statement level (1986 paper, in translation). The locator "[3, Propositions 2–3]" is NOT CHECKED; the manuscript should cite the 1986 paper for continuity (REPAIR_PLAN R9).

## [4] G. Contreras, G. Knieper, M. Mazzucchelli, B. H. Schulz, *Surfaces of section for geodesic flows of closed surfaces*, Ergodic Theory Dynam. Systems 45 (2025), 1698–1733; arXiv:2204.11977

- **Manuscript's claim (§1.1):** the paper leaves open phase-space equidistribution for generic Riemannian metrics on closed surfaces, including density of periodic directions.
- **Reported content (Introduction, paragraph on Colin–Dehornoy–Hryniewicz–Rechtman):** equidistribution of closed orbits is not known for the geodesic vector field of a $C^\infty$-generic Riemannian metric on a closed surface, and even density of the lifts of closed geodesics in the unit tangent bundle is described as open.
- **Status:** CHECKED. The manuscript's description is accurate. Not used in any proof.

## [5] D. Constantine, *Marked length spectrum rigidity in nonpositive curvature with singularities*, Indiana Univ. Math. J. 67 (2018), 2337–2361; arXiv:1507.04970

- **Version read:** arXiv file dated 27 Aug 2018; the manuscript says its locators refer to "the author's manuscript, dated 25 April 2017". The numbering agreed for all five items.
- **Setting:** surfaces of genus $\ge2$ with metrics that are Riemannian away from finitely many cone points (cone angles $>2\pi$), with no conjugate points ($\mathcal M_{ncpc}$) or nonpositive curvature. A smooth metric without conjugate points is the case of no cone points.
- **Cor. 2.5 (reported):** no $\tilde g$-geodesic self-intersects and every $\tilde g$-geodesic is minimizing.
- **Prop. 2.6 and following (reported):** geodesics of two such metrics fellow-travel at bounded distance; geodesics have endpoints at infinity; geodesics with the same endpoints bound a (not necessarily flat) strip.
- **Prop. 4.1, Def. 4.2, Prop. 4.4 (reported):** construction of the Liouville current $L_g$ with local density $\tfrac12\sin\theta\,d\theta\,dt$, pushed forward by the endpoint map; $i(L_g,\langle\gamma\rangle)=\operatorname{length}_g(\gamma)$.
- **Correspondence with the manuscript:** the manuscript's $C_g$ has density $\tfrac1\pi\sin\theta\,d\theta\,ds$, i.e. $C_g=\tfrac2\pi L_g$, giving $i(c,C_g)=\tfrac2\pi\ell_g(c)$ — consistent. The manuscript also handles non-injectivity of the endpoint map by pushing forward (no inverse is chosen), as in Def. 4.2.
- **Status:** CHECKED. All facts used are also classical (Morse–Hedlund, Green) and were re-derived where the manuscript relies on them.

## [6] G. Contreras, F. Oliveira, *Birkhoff program for geodesic flows of surfaces and applications: homoclinics*, J. Dynam. Differential Equations (published online 2024; DOI 10.1007/s10884-024-10349-8); arXiv:2205.14848v2 (title of v2: *Homoclinics for geodesic flows of surfaces*)

- **Kupka–Smale (reported definition):** (i) Floquet multipliers of every periodic orbit are not roots of unity; (ii) heteroclinic intersections $W^s(\dot\gamma)\cap W^u(\dot\eta)$ are transversal.
- **Theorem A (reported):** for a closed Riemannian surface whose geodesic flow is Kupka–Smale, every hyperbolic closed geodesic has homoclinic orbits in all components of $W^s\setminus\dot\gamma$ and $W^u\setminus\dot\gamma$, and $\overline{W^s}=\overline{W^u}$. Nonorientable surfaces are handled by passing to a double cover.
- **Genericity (reported, Introduction):** the Kupka–Smale property is residual among $C^r$ metrics, $r\ge2$ (attributed to Contreras–Paternain, Thm 2.5); nonvanishing of the Birkhoff twist coefficient $\beta$ at all elliptic orbits is residual in $C^r$, $r\ge5$; for Kupka–Smale twist maps hyperbolic minimizing periodic orbits (with homoclinics) accumulate on the elliptic point; hence for $C^r$-generic metrics, $r\ge5$, every closed geodesic is accumulated by homoclinic orbits.
- **Manuscript's use (§2.3, Prop. 3.5):** exactly these four statements, applied to a $C^r$ metric $g_1$ ($r\ge5$ finite).
- **Caveat 1 — regularity class.** The tool reports that Theorem A states no regularity class for the metric. The proof goes through curve-shortening and the surfaces of section of [4], where the standing assumptions appear to be smooth metrics. The authors themselves state the $C^r$-generic consequence, so the manuscript's use mirrors the source, but the hypothesis is implicit. This is recorded as gap **G1** in the audit; a repair that avoids the question is available (REPAIR_PLAN R1). Only the branch of Prop. 3.5 in which the continued orbit is hyperbolic needs Theorem A: in the elliptic branch the homoclinics of the nearby minimizing hyperbolic orbits come from the twist-map statement above.
- **Caveat 2 — transversality.** Theorem A gives homoclinics; that they are *transverse* follows from condition (ii) with $\gamma=\eta$. The manuscript states "has a transverse homoclinic" as if it were part of the theorem. Harmless, but the sentence should say where transversality comes from.
- **Bibliographic note:** the manuscript gives "37 (2025), 2111–2155"; the publisher page seen shows only online publication in 2024 (volume/pages not displayed). The manuscript calls the preprint *Homoclinic orbits for geodesic flows of surfaces* (title of v1), but cites v2, whose title is *Homoclinics for geodesic flows of surfaces*.
- **Not reached by the tool:** §4 onward of the arXiv file (roughly the last 30%).
- **Status:** CHECKED at statement level with caveats 1–2.

## [7] K. Gelfert, R. O. Ruggiero, *Geodesic flows modelled by expansive flows*, Proc. Edinb. Math. Soc. 62 (2019), 61–95; arXiv:1703.07455v2

- **Manuscript's claim (§1.1 only):** for a fixed higher-genus metric without focal points, individual periodic-orbit measures approximate Liouville measure, by lifting periodic specification from the expansive quotient.
- **Reported content:** Theorem A (time-preserving semi-conjugacy to an expansive flow with local product structure), Theorem 5.1 (iv) (local product structure) and (vii) (topological mixing), Cor. 6.4 (expansive + mixing + local product structure ⇒ periodic specification), Lemma 3.7 (nontrivial strips are periodic), Cor. 3.8 (countably many nontrivial strips) all exist.
- **Gap between source and claim:** the source does not state that periodic-orbit measures of the geodesic flow are dense, nor that Liouville measure is approximated; the lifting step is the manuscript's own two-line argument. It is plausible but unproved in the manuscript.
- **Status:** cited items CHECKED; the derived claim NOT CHECKED. Not used in any proof.

## [8] X. Han, *Invariant measures with uniform projection on surfaces and billiards*, arXiv:2611.18817v1 (November 2026)

- **Exists:** yes (math.DS; single version).
- **Theorem 1.1 (reported):** $\mathbb M$ connected, complete, **oriented** Riemannian surface of finite area with geodesic flow ergodic for Liouville measure; then every flow-invariant probability measure on $S\mathbb M$ projecting to normalized area is Liouville measure. Invariance under $v\mapsto-v$ is **not** assumed (the proof symmetrizes and then uses extremality of the ergodic measure). The paper presents this as resolving a conjecture of Katok–Knieper–Weiss in dimension two.
- **Proof mechanism (reported):** symmetrize; form $1+2\sum_{k\ge1}\nu_{2k}$ (fibrewise holomorphic, invariant — uses uniform projection); lift to a holomorphic function $H$ on transport twistor space with $\operatorname{Re}H>0$; apply the Cayley transform $(H-1)/(H+1)$ and ergodicity.
- **Manuscript's statements about [8]:** "on oriented surfaces, uniqueness … under the assumption that the Liouville measure is ergodic" — accurate. "This positive-frequency and Herglotz construction also appears in [8, Section 2.3]" — consistent with the report.
- **Not in [8] (as far as the text shows):** no statement about closed geodesics, generic metrics, $S^2$, or metrics with conjugate points; Li–Staffa, Liu–Liu, Irie, Marques–Neves–Song are not in its bibliography.
- **Status:** CHECKED. Not used in any proof; decisive for the priority discussion (NOVELTY.md).

## [9] E. Hopf, *Closed surfaces without conjugate points*, Proc. Natl. Acad. Sci. USA 34 (1948), 47–51

- **Statement needed:** on a closed surface without conjugate points $\int K\,dA\le0$, with equality only if $K\equiv0$.
- **Access:** publisher page could not be fetched.
- **Secondary evidence:** R. Howard's lecture note *Riemannian manifolds without conjugate points: a lecture on a theorem of Hopf and Green* (reported): for a compact Riemannian $n$-manifold without conjugate points, $\int_M\mathrm{Scal}=-\frac{n}{\mathrm{Vol}(S^{n-1})}\int_{SM}\operatorname{tr}(U^2)\le0$, where $U$ is the limiting Riccati solution along each geodesic, and equality forces flatness; no orientability assumption; the $n=2$ case is attributed to Hopf. Several research papers state the surface case in the same form.
- **Proof mechanism (standard, recalled independently):** the bounded measurable solution $u$ of $u'+u^2+K=0$ along the flow integrates over $SM$ to $\int u^2\,dm=-\int K\,dm$.
- **Applicability:** used only to show $\mathcal N=\varnothing$ for $\chi>0$ and $\mathcal N=\{\text{flat}\}$ for $\chi=0$; nonorientable cases by lifting (correct; the exposition does not even need it).
- **Status:** original NOT CHECKED; statement confirmed through the exposition. Classical.

## [10] K. Irie, *Equidistributed periodic orbits of $C^\infty$-generic three-dimensional Reeb flows*, J. Symplectic Geom. 19 (2021), 531–566; arXiv:1812.01869v2

- **Theorem 1.1 / Cor. 1.4 (reported):** for a $C^\infty$-generic contact form $\lambda$ with a fixed contact structure on a closed 3-manifold, positive Reeb currents converge to $d\lambda$; normalized form: a sequence of embedded periodic orbits, repetitions allowed, with cumulative averages converging to $d\lambda/\mathrm{vol}$.
- **Manuscript's description:** accurate ("generic contact forms adapted to a fixed cooriented contact structure"; no genericity inside Riemannian metrics).
- **Status:** CHECKED. Context only.

## [11] X. Li, B. Staffa, *On the equidistribution of closed geodesics and geodesic nets*, Trans. Amer. Math. Soc. (arXiv comment: accepted); arXiv:2205.13694v3

- **Theorem 1.1 (reported):** $M$ closed 2-manifold; for a Baire-generic set of $C^\infty$ Riemannian metrics there is a sequence of closed geodesics $\gamma_i:S^1\to M$ with
  $$\frac{\sum_{i\le k}\int_{\gamma_i}f\,dL_g}{\sum_{i\le k}L_g(\gamma_i)}\longrightarrow\frac1{\mathrm{Vol}(M,g)}\int_Mf\,d\mathrm{Vol}_g\qquad(f\in C^\infty(M)).$$
- **Scope points relevant to the manuscript:**
  1. *Base only.* Test functions live on $M$. The manuscript imports nothing stronger. ✔
  2. *Repetitions.* The construction lists curves with multiplicities, so the sequence may repeat geodesics. Theorem 1.1 of the manuscript does not claim distinctness on $\mathcal C$. ✔
  3. *Orientability.* No orientability assumption appears. The inputs are the Weyl law of Liokumovich–Marques–Neves and Chodosh–Mantoulidis' theorem that $p$-widths of a closed Riemannian 2-manifold are realized by closed geodesics; the latter is stated for closed 2-manifolds and is used in the literature for $\mathbb{RP}^2$. I did not audit those proofs for nonorientable surfaces.
  4. *Continuous test functions.* Extension from $C^\infty$ to $C^0$ test functions is by density and bounded mass. ✔
- **Bibliographic note:** the manuscript's "376 (2023), 8825–8855" was not independently confirmed (arXiv records only "accepted").
- **Status:** CHECKED at statement level.

## [12] H. Liu, L. Liu, *Equidistributed closed geodesics on closed Finsler and Riemannian surfaces*, arXiv:2206.15152v3

- **Theorems 1.1–1.4 (reported):** equidistribution for generic Finsler, symmetric Finsler and Riemannian metrics/contact forms on closed surfaces, **always against test functions $f\in C^\infty(\Sigma)$ on the base surface**. Theorem 1.4 is the Riemannian closed-geodesic statement. Method: ECH spectral invariants and their volume property.
- **Manuscript's first use (§1):** "see also Liu and Liu [12, Theorem 1.4]" for base equidistribution — accurate.
- **Manuscript's second use (§1.1):** "[12, the paragraph following Theorem 1.2] explicitly observe that their reversible Finsler result extends to all even functions on the unit cotangent bundle."
  - Two separate passes over the whole v3 text found **no such sentence**: the words "even", "antipodal", "reversible" do not occur; in v3, Theorem 1.2 is the Riemannian Reeb-current statement, and the paragraph after it only relates lengths and deduces the geodesic theorems.
  - **Assessment:** the attribution appears to be wrong (possibly a remnant of another version, or invented). The mathematical content may well be true for symmetric Finsler metrics, but it is not what the cited source says.
- **Status:** Theorem 1.4 CHECKED; the "even functions" attribution is recorded as citation error **E1** in the audit. No proof depends on it.

## [13] E. Mamani, R. Ruggiero, *Density of expansivity for geodesic flows of compact higher genus surfaces without conjugate points*, Bull. Braz. Math. Soc. (N.S.) 56 (2025), article 39; arXiv:2409.15768

- **Manuscript locator:** Proposition A.1 "in the published version".
- **Reported:** the arXiv version has no Appendix A. The published article has an appendix ("The continuity of horospherical foliations") whose Proposition A.1 states that, for a compact surface without conjugate points of genus $>1$, geodesic rays diverge uniformly in the universal covering.
- **Manuscript's use (§4.1):** to conclude that two distinct lifted geodesics through a common point have four distinct endpoints, hence "cross iff endpoints alternate". Only non-uniform divergence (Green, 1954) is needed for this.
- **Status:** CHECKED (published version).

## [14] F. C. Marques, A. Neves, A. Song, *Equidistribution of minimal hypersurfaces for generic metrics*, Invent. Math. 216 (2019), 421–443; arXiv:1712.06238v2

- **Reported:** main theorem for $3\le n+1\le7$ with test functions on $M$; the last paragraph of the Introduction lists as a question whether equidistribution holds in the Grassmannian bundle.
- **Manuscript's description:** accurate.
- **Status:** CHECKED. Context only.

## [15] A. Strohmaier, E. Witten, *Analytic states in quantum field theory on curved spacetimes*, Ann. Henri Poincaré 25 (2024), 4543–4590; arXiv:2302.02709v2

- **§2.3 (reported):** definition of $\mathrm{WF}_a$; conic; transforms as a subset of the cotangent bundle under analytic coordinate changes; if $\mathrm{WF}_a(u)$ is empty over a neighbourhood then $u$ is real-analytic there.
- **Prop. B.2 (reported):** $(x_0,\xi_0)\notin\mathrm{WF}_a(u)$ iff there are a neighbourhood $O$, an open cone $\Gamma\ni\xi_0$ and a bounded sequence $u_n\in\mathcal E'$ equal to $u$ on $O$ with $|\xi|^n|\hat u_n(\xi)|\le C(C(n+1))^n$ on $\Gamma$ (Hörmander's definition); one may take $u_n=\chi_nu$ with Ehrenpreis-type cutoffs.
  - *Match with (3.3):* the manuscript proves $|\hat u_N(\xi)|\le C'(C'N)^N(1+|\xi|)^{-N}$ on $\{\xi_\theta\le-c|\xi|\}$ for the bounded sequence $u_N=\chi\psi_Nu$. Same criterion. ✔ (The criterion only requires boundedness in $\mathcal E'$ and equality with $u$ near the point; a fixed non-analytic factor $\chi(x)$ is admissible.)
- **Appendix C (reported; unnumbered rules attributed to Hörmander §§8–9):** pull-back under real-analytic maps; $\mathrm{WF}_a(u)\subset\mathrm{WF}_a(Pu)\cup\operatorname{char}P$ for differential operators with analytic coefficients.
- **Prop. D.2 (reported):** unique continuation across any hypersurface for $u\in\mathcal D'(M)$ with $\mathrm{WF}_a(u)\cap(-\mathrm{WF}_a(u))=\varnothing$; in particular on connected $M$ vanishing on a nonempty open set forces $u\equiv0$; derived from Hörmander Thm 8.5.6′.
  - *Match with (2.8):* identical. ✔
- **Independent check of D.2:** Hörmander's theorem gives $N(\operatorname{supp}u)\subset\mathrm{WF}_A(u)$, where the normal set $N$ is symmetric under $\xi\mapsto-\xi$; if $\operatorname{supp}u$ is a proper nonempty closed subset of a connected manifold its boundary carries an exterior normal, so both $\pm\xi$ would lie in $\mathrm{WF}_A(u)$.
- **Minor locator remarks:** the manuscript attributes "the characterization of analytic singular support" to "[15, Section 2.3 and Appendix C]"; only the direction "empty $\mathrm{WF}_a$ ⇒ analytic" is stated (in §2.3), which is the direction used. Appendix C statements carry no numbers.
- **Status:** CHECKED.

## [16] H. Whitney, *Differentiable manifolds*, Ann. of Math. 37 (1936), 645–680

- **§8 "The fundamental theorems" (reported from an OCR copy):** Theorem 1 — every $C^r$ $m$-manifold ($r\ge1$) is $C^r$-homeomorphic to an analytic manifold in $E^{2m+1}$. Theorem 2 — for analytic manifolds $M,N$ in Euclidean spaces and a $C^r$ map $f:M\to N$ there is a map $F$ with (a) $F$ approximating $f$ to order $r$ within a prescribed positive continuous error, … (d) $F$ analytic.
- **Manuscript's use (Prop. 3.5):** analytic structure and embedding $\iota$ (Thm 1); $C^r$-approximation of the coefficient functions $a_{jk}$ by analytic functions (Thm 2 (a),(d) with $N=\mathbb R$). The identity $g_1=\sum a_{jk}\,d\iota_j\otimes d\iota_k$ with $a_{jk}(x)=g_1(P_xe_j,P_xe_k)$ was verified directly.
- **Status:** CHECKED.

---

## Uncited results on which proofs rely

| Result | Where needed | Comment |
|---|---|---|
| Hörmander, ALPDO I: Def. 8.4.3 (bounded-sequence definition), Thm 8.6.1 (analytic microlocal ellipticity), Thm 8.4.5 / §2.3 of [15] (empty $\mathrm{WF}_A$ ⇒ analytic), Thm 8.5.6′ (normals of the support) | Lemma 3.3, Prop. 3.4 | Reached only through [15]; book not opened. Standard. |
| Existence of Ehrenpreis–Hörmander cutoffs with $\|\psi_N^{(N+2)}\|_\infty\le C(CN)^N$ and bounded low derivatives (Hörmander Thm 1.4.2) | Lemma 3.3 | Construction is sketched in the manuscript; correct. |
| Analyticity of the local stable manifold of a hyperbolic fixed point of an analytic map | Prop. 3.4 | No citation in the manuscript. Standard. |
| Hyperbolic (minimizing) Birkhoff periodic orbits near an elliptic twist fixed point | Prop. 3.5 | Covered by the statement quoted from [6]; primary sources not opened. |
| Flow of an analytic vector field on a compact analytic manifold consists of analytic diffeomorphisms; $\mathrm{WF}_A$ covariance ⇒ flow-invariance of $\mathrm{WF}_A(u)$ when $Xu=0$ | Lemma 3.3 | Elementary; avoids any propagation theorem. |
| L. W. Green (1954): divergence of geodesic rays on surfaces without conjugate points; Morse lemma for quasi-geodesics | §4.1, Lemma 4.1 | Classical; [13] Prop. A.1 covers the first. |
| Chodosh–Mantoulidis ($p$-widths of surfaces realized by closed geodesics); Liokumovich–Marques–Neves Weyl law | inside [11] | Not audited. Relevant only to whether [11] covers nonorientable surfaces. |
| Contreras–Paternain, Thm 2.5 (Kupka–Smale + jets of Poincaré maps, $C^r$) | inside [6] | Not opened. Needed in its $r=\infty$ form for repair R1. |
| Lebesgue differentiation theorem, Fatou's lemma, Arzelà–Ascoli, envelope (Danskin) differentiation | Prop. 4.3, Prop. 5.3 | Used correctly. |
