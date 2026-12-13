"""The repairs made after the audit (part 3 of the task).

A repair is a version beside the draft's text, never in its place: each block below is attached to a node and says which words of
the draft it would replace or where it would add to them. The mathematics of R2-R8 is the audit's (AUDIT.md §3, §7 and §8,
REPAIR_PLAN.md), put into the draft's words. The repair of gap G1 (R1) rests on the sources in READ, each of which was opened;
READ says what was read in each. Statuses after the re-audit are not typed here: build_data.py reads them from audit/REAUDIT.md.
"""

VERSIONS = []   # repair versions attached to nodes
NODES = []      # nodes the repair adds
READ = []       # the sources opened for the repair: what was read, where, and what it supplies


def version(node, repair, title, body, note=''):
    """`body` is the revised text; `note` says what was checked for it and where it comes from (shown in the reader, not given
    to the blind reviewers)."""
    VERSIONS.append(dict(node=node, repair=repair, title=title, body=body.strip(), note=note.strip()))


def node(id, kind, label, title, statement, uses=(), work=None, where='', proof='', note='', url=None):
    NODES.append(dict(id=id, kind=kind, label=label, title=title, where=where, statement=statement.strip(), proof=proof.strip(),
                      note=note.strip(), uses=list(uses), work=work, url=url))


def read(node, copy, pages, supplies, unread=''):
    READ.append(dict(node=node, copy=copy, pages=pages, supplies=supplies, unread=unread))


# ================================================================ R1: Proposition 3.5 in the smooth category (gap G1)
# ---------------------------------------------------------------- the sources opened
node('ref-contreras-2010', 'work', 'Contreras 2010', 'Geodesic flows with positive topological entropy, twist maps and hyperbolicity', r'''
G. Contreras, *Geodesic flows with positive topological entropy, twist maps and hyperbolicity*, Ann. of Math. (2) **172** (2010), no. 2, 761–808.''',
     url='https://annals.math.princeton.edu/2010/172-2/p01')
node('ref-le-calvez-1991', 'work', 'Le Calvez 1991', 'Propriétés dynamiques des difféomorphismes de l’anneau et du tore', r'''
P. Le Calvez, *Propriétés dynamiques des difféomorphismes de l’anneau et du tore*, Astérisque **204** (1991), 133 pp.''',
     url='https://www.numdam.org/item/AST_1991__204__1_0/')

read('ref-contreras-2010', 'the journal PDF from the Annals site (51 pages), text extracted and the decisive pages read as page images',
     r'''pp. 763–770: definitions of hyperbolic, elliptic, heteroclinic and homoclinic orbits (p. 763; an orbit from $\eta$ to $\gamma$ is called homoclinic when $\eta=\gamma$); $\mathcal R^k(M)$, the $C^k$ metrics with the $C^k$ topology (pp. 764, 767); **Theorem C** (p. 764): for all $4\le k\le\infty$ a set $\mathcal G_0$ contains a residual subset of $\mathcal R^k(M)$, and a metric of $\mathcal G_0$ with a nonhyperbolic closed orbit has a nontrivial hyperbolic basic set; Theorem 2.1 (p. 767), the Kupka–Smale theorem of Contreras–Paternain restated; the truncation remark (p. 768); 4-elementary orbits and the Birkhoff normal form (p. 768); the set $Q\subset J^3_s(n)$ (pp. 769–770); Theorem C restated with the definition of $\mathcal G_0$, and its proof (p. 770), with footnote 2.''',
     r'''The $C^\infty$ genericity of "Kupka–Smale with nonzero twist" (Theorem C(i) with $k=\infty$), and the statement used in the elliptic branch (proof of Theorem C, p. 770: arbitrarily near a nonhyperbolic periodic point of a metric in $\mathcal G_0$ there is a hyperbolic periodic orbit with a transversal homoclinic point).''',
     'Sections 4–10, apart from the first lines of Section 4.')
read('ref-contreras-paternain', 'the preprint PDF on the second author’s web page (39 pages; its page numbers, not the journal’s)',
     r'''§2, pp. 8–12: $\mathcal G^r$, the $C^r$ metrics with the $C^r$ topology, $r\ge2$; Theorem 2.1 (bumpy metrics, $2\le r\le\infty$); Corollary 2.2; Theorem 2.3 (Klingenberg–Takens); Theorem 2.4; **Theorem 2.5** and its proof, in which the sets $H^r(N)$ and $K^r(N)$ of metrics satisfying the conditions on closed geodesics of period $\le N$ and on pieces $W^s_N,W^u_N$ of invariant manifolds are shown to be open and dense in $\mathcal G^r$; Lemma 2.6. §3, pp. 13–14: Birkhoff normal form 3.1; Proposition 3.2 (Le Calvez); Proposition 3.3 and its proof. The introduction, pp. 1–7.''',
     r'''For every finite $r$, $C^r$-openness and $C^r$-density of the conditions on orbits of period $\le N$ and on compact pieces of invariant manifolds: the finite-regularity input of the standard argument in the repair lemma.''',
     'Appendix A (the proof of Lemma 2.6), §4 onward. The journal version (J. Differential Geom. 61 (2002), 1–49) was not compared page by page.')
read('ref-le-calvez-1991', 'the Numdam PDF (134 pages)',
     r'''"Présentation des résultats", pp. 31–35: the dynamics near an elliptic fixed point of a $C^\infty$ generic area-preserving diffeomorphism, whose normal form deviates the vertical and whose invariant graphs include the KAM curves, which have the fixed point as a point of density (p. 31); property (G): no periodic point of least period $q$ has $1$ as an eigenvalue of $DF^q$, and stable and unstable manifolds of hyperbolic periodic points meet transversally (p. 33); for an area-preserving exact map of $\mathbb T\times\mathbb R$ deviating the vertical, each rational rotation number has a well-ordered set made of a periodic orbit at the minimum of the action and one at a minimax, and under (G) the minimizing one is hyperbolic without reflection (p. 33); **Remarques, p. 34**: under the same hypotheses, for every rational $p/q$ there is a well-ordered orbit with homoclinic intersections; the theorem of p. 35 on regions of instability.''',
     r'''The twist-map theory behind the elliptic branch: minimizing Birkhoff orbits of a Kupka–Smale twist map are hyperbolic and have homoclinic intersections.''',
     'Everything outside pp. 1–35 (the detailed chapters were not read).')
read('w6', 'arXiv:2205.14848v2 (PDF, 51 pages; also its HTML version)',
     r'''p. 2: the definition of homoclinic and heteroclinic points, the definition of Kupka–Smale ((i) multipliers of every periodic orbit not roots of unity; (ii) heteroclinic intersections of hyperbolic orbits transversal), the genericity sentence for $C^r$, $r\ge2$, citing Contreras–Paternain Theorem 2.5, and **Theorem A** (for a Kupka–Smale Riemannian metric on a closed surface, every hyperbolic closed geodesic has homoclinic orbits in all components of $W^s\setminus\gamma$ and $W^u\setminus\gamma$); p. 4: the Birkhoff normal form at an elliptic orbit, twist residual for $C^r$, $r\ge5$, and Kupka–Smale twist maps having hyperbolic minimizing orbits with homoclinics for rational rotation numbers in an interval, accumulating on the fixed point (citing Le Calvez 1990, Zehnder 1973, Genecand 1993); p. 6: the reduction of Theorem A to orientable surfaces by a double cover; the reference list.''',
     r'''Theorem A, applied to a smooth metric only; the minimizing Birkhoff orbits of the elliptic branch.''',
     'The published version (not opened: the publisher’s page asks for a login); the three twist-map references the introduction cites.')
read('ref-contreras-mazzucchelli', 'arXiv:2110.07491v2 (PDF, 25 pages)',
     r'''p. 3: Kupka–Smale is generic for $C^r$ contact forms, $r\in\mathbb N\cup\{\infty\}$ (attributed to Peixoto and Robinson), and for geodesic flows of $C^r$ generic Riemannian metrics (attributed to Contreras–Paternain); Corollary 1.3, stated for $r\in\mathbb N\cup\{\infty\}$ on the space of smooth metrics with the $C^r$ topology; p. 14: the definition of Kupka–Smale for geodesic flows.''',
     r'''A second published assertion of the $C^\infty$ genericity of the Kupka–Smale property (without the twist condition), used only as corroboration.''',
     'Sections 2–5 apart from the definition on p. 14.')

# ---------------------------------------------------------------- what the repaired proof uses
node('r1-generic', 'step', 'Repair lemma', 'Smooth Kupka–Smale metrics with nonzero twist are residual', r'''
Let $\mathcal G$ be the set of smooth metrics $g$ on the closed surface $M$ such that

1. every closed orbit of $\varphi^g_t$, iterates included, is hyperbolic, or elliptic with multipliers that are not roots of unity and with nonzero Birkhoff twist coefficient;
2. every heteroclinic point of hyperbolic closed orbits is transversal, homoclinic points (the case $\gamma=\eta$) included.

Then $\mathcal G$ is residual in $\mathrm{Met}^\infty(M)$ with the $C^\infty$ topology. Every $g\in\mathcal G$ is Kupka–Smale in the sense of [6]: condition (i) there is part of item 1, condition (ii) is item 2.''',
     uses=['ref-contreras-2010', 'ref-contreras-paternain', 'std-baire'], where='Repair R1',
     proof=r'''
**From the source.** Contreras [[ref-contreras-2010|(Ann. of Math. 2010)]], Theorem C(i), p. 764, states: for all $4\le k\le\infty$, $\mathcal G_0$ contains a residual set in $\mathcal R^k(M)$, where $\mathcal R^k(M)$ is the set of $C^k$ metrics with the $C^k$ topology (p. 764). The statement includes $k=\infty$ explicitly. By p. 770, $\mathcal G_0$ is the set of $C^4$ metrics such that the jet of the Poincaré map of every closed geodesic and of its multiples belongs to the set $Q\subset J^3_s(n)$ of pp. 769–770, and all heteroclinic points of hyperbolic closed geodesics are transversal; by p. 763 a heteroclinic orbit from $\eta$ to $\gamma$ is homoclinic when $\eta=\gamma$, so homoclinic points are included. For a surface $n=1$, and $Q$ consists of the 3-jets whose linear part has two different eigenvalues, whose eigenvalue $\rho$ of modulus one, if any, satisfies $\rho^\nu\ne1$ for $1\le|\nu|\le4$ (the 4-elementary condition (3), p. 768), and whose Birkhoff normal form (4) has twist coefficient $\beta\ne0$. The first condition excludes the multipliers $\pm1$; applied to every multiple of a closed geodesic, the second excludes all roots of unity; the third is the nonzero twist. Hence $\mathcal G_0\cap\mathcal R^\infty(M)=\mathcal G$, and $\mathcal G$ is residual.

**The standard argument, written out.** The proof on p. 770 obtains Theorem C(i) from Theorem 2.1, a statement for finite regularity, and does not treat $k=\infty$ separately. The passage to $k=\infty$ is the following; it never infers the existence of a smooth metric from residuality in $C^r$.

For a finite $s\ge4$ and $N\in\mathbb N$ let $\mathcal K^s_N$ be the set of $C^s$ metrics such that

- (a) the 3-jet of the Poincaré map of every closed geodesic of period $\le N$, iterates included, lies in $Q$;
- (b) for any hyperbolic closed orbits $\gamma,\eta$ of period $\le N$, $\gamma=\eta$ allowed, the pieces $W^s_N(\gamma)$ and $W^u_N(\eta)$, made of the points at distance $<N$ from the orbit along the manifold, are transversal.

*Finite regularity* ([[ref-contreras-paternain|Contreras–Paternain]], proof of Theorem 2.5, pp. 10–12 of the preprint). For every finite $r\ge2$, every open, dense and invariant $Q'\subset J^{r-1}_s(n-1)$ and every $N$, the set $H^r(N)$ of $C^r$ metrics all of whose closed geodesics of period $\le N$ have $(r-1)$-jet in $Q'$ is open in $\mathcal G^r$ (after intersecting $Q'$ with the jets without eigenvalue $1$, which changes nothing here) and dense in $\mathcal G^r$ (by their Theorem 2.4); its subset $K^r(N)$ defined by the transversality of $W^s_N(\gamma)$ and $W^u_N(\eta)$ for hyperbolic orbits of period $\le N$ is open in $\mathcal G^r$; and their proof then shows that $K^r(N)$ is dense in $\mathcal G^r$. For a surface, $Q$ is open, dense and invariant in $J^3_s(1)$; p. 770 says "residual and invariant", so here is the reason. Conditions (i) and (ii) leave out the jets whose linear part has a double eigenvalue $\pm1$ or an eigenvalue $\rho$ of modulus one with $\rho^\nu=1$ for some $1\le|\nu|\le4$: a closed set with empty interior. On the open set where (i) and (ii) hold and the linear part is elliptic, the twist coefficient $\beta$ of (4) depends continuously on the 3-jet, so (iii) is open; and it is dense, since composing a jet in normal form with the time-one map of $\varepsilon(x^2+y^2)^2$ changes $\beta$ by a nonzero multiple of $\varepsilon$ and leaves the linear part unchanged. For hyperbolic linear parts (iii) is void. Eigenvalues and $\beta$ are invariant under symplectic conjugation. Take $r=s$ and for $Q'$ the preimage of $Q$ under truncation $J^{s-1}_s(1)\to J^3_s(1)$, the device Contreras uses on p. 768: it is open, dense and invariant because $Q$ is and truncation is continuous, open, surjective and compatible with conjugation. Its jets have no eigenvalue $1$. Then $K^s(N)=\mathcal K^s_N$, so

$(\ast)$ for every finite $s\ge4$ and every $N$, $\mathcal K^s_N$ is $C^s$-open and $C^s$-dense in the space of $C^s$ metrics.

*Passage to $C^\infty$.* Let $\mathcal K_N=\mathcal K^s_N\cap\mathrm{Met}^\infty(M)$. Conditions (a) and (b) concern only the geodesic flow, so $\mathcal K_N$ does not depend on $s$.

- $\mathcal K_N$ is open in $\mathrm{Met}^\infty(M)$: it is the preimage of the $C^4$-open set $\mathcal K^4_N$ under the continuous inclusion of $\mathrm{Met}^\infty(M)$ into the $C^4$ metrics.
- $\mathcal K_N$ is dense in $\mathrm{Met}^\infty(M)$. A neighbourhood of $g\in\mathrm{Met}^\infty(M)$ contains the smooth metrics $g'$ with $\|g'-g\|_{C^j}<\varepsilon$, for some finite $j$ and some $\varepsilon>0$. Take $s\ge\max(j,4)$. By $(\ast)$ there is a $C^s$ metric $g_1\in\mathcal K^s_N$ with $\|g_1-g\|_{C^s}<\varepsilon/2$, and there is $\delta\in(0,\varepsilon/2)$ such that every $C^s$ metric within $C^s$-distance $\delta$ of $g_1$ lies in $\mathcal K^s_N$. Smooth metrics are $C^s$-dense among $C^s$ metrics (mollify in charts); take a smooth $g'$ with $\|g'-g_1\|_{C^s}<\delta$. Then $g'\in\mathcal K_N$ and $\|g'-g\|_{C^j}\le\|g'-g\|_{C^s}<\varepsilon$.

$\mathrm{Met}^\infty(M)$ is an open subset of the Fréchet space of smooth symmetric 2-tensors, hence a Baire space, so $\bigcap_N\mathcal K_N$ is residual in it. Every closed orbit has period $\le N$ for some $N$, and every heteroclinic point lies in $W^s_N(\gamma)\cap W^u_N(\eta)$ for some $N$; hence $\bigcap_N\mathcal K_N=\mathcal G$, by the description of $Q$ above.

The smooth metric $g'$ is produced inside a $C^s$-open set: this, and not residuality in $C^s$, is what puts smooth metrics into each $\mathcal K_N$. The sources rest in turn on the bumpy metric theorem (Contreras–Paternain, Theorem 2.1, for $2\le r\le\infty$) and on Klingenberg–Takens (their Theorem 2.3); that is internal to them.''')

node('r1-elliptic', 'cited', 'Elliptic branch', 'Near an elliptic orbit: hyperbolic orbits with transverse homoclinics', r'''
Let $g$ be a metric in $\mathcal G_0$ (for a surface, every smooth metric of the set $\mathcal G$ of the [[r1-generic|repair lemma]] is one), and let $\theta\in S_gM$ be a nonhyperbolic periodic point. Arbitrarily near $\theta$ there is a hyperbolic periodic orbit with a transversal homoclinic point.''',
     work='ref-contreras-2010', uses=['ref-le-calvez-1991', 'w6'], where='Contreras 2010, proof of Theorem C, p. 770',
     proof=r'''
**Where it is stated.** In the proof of Theorem C ([[ref-contreras-2010|Contreras 2010]], p. 770): for $g\in\mathcal G_0$ with a nonhyperbolic periodic point $\theta$, the author proves that arbitrarily near $\theta$ there is a hyperbolic periodic orbit with a transversal homoclinic point. For a surface the nonhyperbolic periodic points of $g\in\mathcal G_0$ are 1-elliptic and the centre manifold is the whole section; the argument is then that the Poincaré map is a Kupka–Smale twist map, which has hyperbolic orbits with homoclinic points by [[ref-le-calvez-1991|Le Calvez, Remarques, p. 34]], and that a homoclinic point is transversal by the Kupka–Smale condition defining $\mathcal G_0$. Footnote 2 adds that for such twist maps all hyperbolic periodic orbits have homoclinic points (citing Mather and Franks–Le Calvez).

**The twist-map theory.** [[ref-le-calvez-1991|Le Calvez 1991]], p. 33: for an area-preserving exact diffeomorphism of $\mathbb T\times\mathbb R$ deviating the vertical, every rational rotation number has a well-ordered (Birkhoff) periodic orbit at the minimum of the action, and under the generic property (G) — periodic points nondegenerate, stable and unstable manifolds of hyperbolic periodic points transversal — this minimizing orbit is hyperbolic without reflection. P. 34, Remarques: for every rational $p/q$ there is such a well-ordered orbit with homoclinic intersections. For the Poincaré map at an elliptic closed geodesic, [6, Introduction, p. 4 of arXiv v2] states the consequence used here: by the nonzero twist the map is locally a twist map, Kupka–Smale twist maps have hyperbolic minimizing orbits with homoclinics for every rational rotation number in a one-sided interval at the rotation number of the fixed point, and these orbits accumulate on the fixed point.''', note=r'''
The passage from the local Poincaré map at the elliptic orbit to Le Calvez's setting of $\mathbb T\times\mathbb R$ is made in Contreras 2010 (and in Contreras–Paternain, §3), not in Le Calvez. The three twist-map references cited in [6] (Le Calvez 1990, Zehnder 1973, Genecand 1993) were not opened.''')

node('r1-homoclinic', 'cited', 'Theorem A, smooth', 'Hyperbolic closed geodesics of smooth Kupka–Smale metrics have transverse homoclinics', r'''
Let $g$ be a smooth Kupka–Smale metric on a closed surface. Every hyperbolic closed geodesic of $g$ has homoclinic orbits [6, Theorem A]. If, as for the metrics of the [[r1-generic|repair lemma]], every homoclinic intersection of a hyperbolic orbit with itself is transversal, these homoclinic orbits are transverse.''',
     work='w6', where='[6], arXiv v2, p. 2 (definitions, Theorem A) and p. 6 (nonorientable surfaces)',
     proof=r'''
Theorem A of [6] is stated for a Kupka–Smale Riemannian metric on a closed surface, without a regularity class; the metric here is smooth, which is the setting of its proof. Its conclusion is the existence of homoclinic orbits in every component of $W^s(\dot\gamma)\setminus\dot\gamma$ and $W^u(\dot\gamma)\setminus\dot\gamma$; transversality is not part of it. Transversality comes from condition (ii) taken with $\gamma=\eta$: the definition in [6] speaks of heteroclinic intersections of hyperbolic orbits $\gamma,\eta$, and the metrics of the repair lemma satisfy the condition for $\gamma=\eta$ by construction, so the question whether [6] includes that case does not arise. On p. 6, [6] reduces nonorientable surfaces to orientable ones by a double cover.''')

# ---------------------------------------------------------------- the repaired proof, beside the draft's
version('prop-3-5', 'R1', 'Proof, repaired (R1)', r'''
Let $\mathcal U\subset\mathcal C$ be a nonempty open set. Since $\mathcal C$ is open in $\mathrm{Met}^\infty(M)$ (§2.1), so is $\mathcal U$.

*Choice of $g_0$.* By the [[r1-generic|repair lemma]] the set $\mathcal G$ of smooth Kupka–Smale metrics with nonzero twist at every elliptic closed orbit is residual in $\mathrm{Met}^\infty(M)$; so is the Li–Staffa set of [11, Theorem 1.1]. Their intersection is residual, hence dense, and it meets $\mathcal U$. Choose $g_0\in\mathcal U\cap\mathcal G$ in the Li–Staffa set. The metric $g_0$ is smooth, and nothing below leaves the smooth category before the analytic approximation of the last step.

*A closed geodesic with a negative compact index variation.* Since $g_0\in\mathcal U\subset\mathcal C$ admits a base-equidistributed sequence of closed geodesics [11, Theorem 1.1], Corollary 3.2 gives a closed geodesic $\gamma$ of $g_0$ with conjugate points along its complete geodesic, so that $I_\gamma(b,b)<0$ in (2.2) for some $b\in C^\infty_c(\mathbb R)$. By §2.1 this strict inequality persists, with the same $b$ on the same compact time interval, for the geodesics whose initial vectors lie in a neighbourhood $V$ of $\dot\gamma(0)$, and under $C^2$-small changes of the metric.

If $M$ is nonorientable, pass at once to the orientation double cover $\pi:\widehat M\to M$, and replace $g_0$, $\gamma$, $b$ and $V$ by their lifts; the next two steps then take place on $\widehat M$. The lift $\hat g_0$ is smooth and belongs to $\mathcal G$ on $\widehat M$: a closed orbit of $\hat g_0$ projects to a closed orbit of $g_0$, and its return map is conjugate by $d\pi$ to the return map of the projected orbit or of its double, so its multipliers are those of a closed orbit of $g_0$, and its twist coefficient, if it is elliptic, is that of a closed orbit of $g_0$ or twice it; and $\pi$ maps stable and unstable manifolds of lifted orbits locally diffeomorphically onto those of the projected orbits, so transversality is preserved. The lifted variation is a negative compact index variation along the lift of $\gamma$.

*A hyperbolic closed orbit $\Gamma$ with a negative compact index variation.* By item 1 of $\mathcal G$, $\gamma$ is hyperbolic or elliptic. If it is hyperbolic, let $\Gamma=\gamma$. If it is elliptic, its multipliers are not roots of unity and its twist coefficient is nonzero, and arbitrarily near $\dot\gamma(0)$ there are hyperbolic closed orbits with transverse homoclinic orbits: the [[r1-elliptic|elliptic-branch statement]] ([[ref-contreras-2010|Contreras 2010]], proof of Theorem C, p. 770, from the theory of Kupka–Smale twist maps, [[ref-le-calvez-1991|Le Calvez 1991]], pp. 33–34). They can be taken among the minimizing Birkhoff orbits of the Poincaré map, which accumulate on the fixed point [6, Introduction, p. 4 of arXiv v2]. Let $\Gamma$ be one of them that meets $V$. In both cases $\Gamma$ has a negative compact index variation.

*A transverse homoclinic.* $\Gamma$ is a hyperbolic closed geodesic of the smooth Kupka–Smale metric $g_0$ (or $\hat g_0$) on a closed surface. By [6, Theorem A] it has homoclinic orbits, and by item 2 of $\mathcal G$, which is Kupka–Smale condition (ii) with $\gamma=\eta$, they are transverse ([[r1-homoclinic|Theorem A for smooth metrics]]). In the elliptic case the twist-map statement has already given a transverse homoclinic; either source suffices there. Theorem A is applied to a smooth metric only.

*Analytic approximation.* Since $\mathcal U$ is open, there are a finite $r\ge2$ and $\delta>0$ such that every smooth metric $g$ with $\|g-g_0\|_{C^r}<\delta$ lies in $\mathcal U$. Shrinking $\delta$, every such $g$ (or its lift) has a hyperbolic continuation of $\Gamma$, a continuation of the chosen transverse homoclinic orbit, and the strict index inequality: these persist under $C^1$-small changes of the geodesic vector field and $C^0$-small changes of the curvature, both controlled by $\|g-g_0\|_{C^2}$. Now proceed as the draft does, with $g_0$ in place of $g_1$. Choose the compatible real-analytic structure and embedding $\iota:M\hookrightarrow\mathbb R^N$ supplied by [16, Section 8, Theorem 1]; the smooth functions $a_{jk}(x)=g_0(P_xe_j,P_xe_k)$ satisfy $g_0=\sum_{j,k}a_{jk}\,d\iota_j\otimes d\iota_k$; approximate them in $C^r$ by symmetric analytic coefficients, using [16, Section 8, Theorem 2(a), (d)]. The resulting analytic tensor $g_2$ is a metric with $\|g_2-g_0\|_{C^r}<\delta$, so $g_2\in\mathcal U$, and $g_2$, or in the nonorientable case its lift (the approximation is made downstairs and pulled back), has a hyperbolic closed orbit with a negative compact index variation and a transverse homoclinic. Proposition 3.4 gives rigidity for $g_2$ or its orientation lift; in the latter case every measure in $\mathcal P_{g_2}$ has the equal-sheet probability lift used in Lemma 3.1, so rigidity descends. Thus $g_2\in\mathcal U$ has $\mathcal P_{g_2}=\{m_{g_2}\}$.
''', note=r'''
This proof does not use [1]: the nondegeneracy of all closed geodesics is part of $g_0\in\mathcal G$. It does not use a $C^r$ metric with $r<\infty$ anywhere before the analytic approximation, and it uses no statement of the form "residual in $C^r$, hence there is a smooth such metric".''')

# ---------------------------------------------------------------- §2.3, sentence by sentence
version('w1-bumpy', 'R1', 'Revised sentence of §2.3 (R1)', r'''
**Delete** the sentence on the bumpy metric theorem and [1]. The repaired proof of Proposition 3.5 does not use it: the nondegeneracy of every closed geodesic, iterates included, is part of Kupka–Smale condition (i), which the metrics of the [[r1-generic|repair lemma]] satisfy.''')
version('w6-thmA', 'R1', 'Revised sentence of §2.3 (R1)', r'''
**Replace** “We also use the following finite-regularity statements from [6, Theorem A and the discussion on p. 4 of arXiv version 2]. For every finite $r\ge5$, a residual set of $C^r$ surface metrics is Kupka–Smale and has nonzero Birkhoff twist coefficient at every elliptic periodic orbit.”
**by** “Smooth metrics that are Kupka–Smale and have nonzero Birkhoff twist coefficient at every elliptic closed orbit form a residual subset of $\mathrm{Met}^\infty(M)$ ([[ref-contreras-2010|Contreras 2010]], Theorem C(i) with $k=\infty$; see the [[r1-generic|repair lemma]] for the passage from finite regularity).”''')
version('w6-accum', 'R1', 'Revised sentence of §2.3 (R1)', r'''
**Replace** “For such Kupka–Smale metrics, hyperbolic periodic orbits accumulate on every elliptic twist orbit.”
**by** “For such a metric, arbitrarily near every elliptic closed orbit there are hyperbolic closed orbits with transverse homoclinic orbits ([[ref-contreras-2010|Contreras 2010]], proof of Theorem C, p. 770, from the theory of Kupka–Smale twist maps, [[ref-le-calvez-1991|Le Calvez 1991]], pp. 33–34); they can be taken among the minimizing Birkhoff orbits of the Poincaré map [6, Introduction, p. 4 of arXiv version 2].”''')
version('w6-homoclinic', 'R1', 'Revised sentence of §2.3 (R1)', r'''
**Replace** “Every hyperbolic closed geodesic of a Kupka–Smale surface metric has a transverse homoclinic.”
**by** “Every hyperbolic closed geodesic of a smooth Kupka–Smale metric on a closed surface has homoclinic orbits [6, Theorem A]; they are transverse when, as here, Kupka–Smale condition (ii) is imposed also for $\gamma=\eta$.”''')


# ================================================================ R2: Lemma 3.3 and Proposition 3.4
version('lem-3-3', 'R2', 'Revised passages (R2)', r'''
**Replace** “The analytic-wavefront criterion proves the claimed half-cone inclusion. The fixed base cutoff creates no problem, since only its $L^1$ bound against the bounded coefficients is used.”
**by** “The analytic-wavefront criterion [15, Proposition B.2] (Hörmander, ALPDO I, Definition 8.4.3) proves the claimed half-cone inclusion. The criterion asks only for a sequence bounded in $\mathcal E'$ and equal to $u$ near the point; the decay in the cone $\xi_\theta\le-c|\xi|$ comes from the angular cutoffs alone. Hence the fixed base cutoff $\chi$ need not be analytic: only its $L^1$ bound against the bounded coefficients is used.”

**Replace** “Analytic elliptic regularity for $X$ gives $\mathrm{WF}_A(u)\subset\{\xi(X)=0\}$. Since $Xu=0$, this wavefront set is invariant under cotangent transport.”
**by** “Analytic microlocal elliptic regularity for $X$ ([15, Appendix C]; Hörmander, ALPDO I, Theorem 8.6.1) gives $\mathrm{WF}_A(u)\subset\{\xi(X)=0\}$. Each $\varphi^g_t$ is an analytic diffeomorphism and $(\varphi^g_t)^*u=u$; since the analytic wavefront set is covariant under analytic diffeomorphisms [15, Appendix C], $\mathrm{WF}_A(u)$ is invariant under cotangent transport. No theorem on the propagation of singularities is needed.”

**Replace** “The projection of the analytic wavefront set is the analytic singular support, so $u$ is analytic near $z$.”
**by** “Where $\mathrm{WF}_A(u)$ has no covector over a neighbourhood of $z$, $u$ is analytic there ([15, Section 2.3]; Hörmander, ALPDO I, Theorem 8.4.5); only this direction is used. So $u$ is analytic near $z$. The smooth counterpart of (3.2) is [2, Corollary 4.3].”

**Add**, where the angular cutoffs are chosen: “Such cutoffs exist by Hörmander, ALPDO I, Theorem 1.4.2.”
''', note=r'''
Appendix C of [15] does not number its rules. The numbers in Hörmander's book are given as the audit gives them; the audit reached them through [15], not through the book, which neither the audit nor this repair opened.''')

version('prop-3-4', 'R2', 'Revised passages (R2)', r'''
**Replace** “Analyticity propagates along flow images, since $u$ is flow invariant and each flow map is analytic.”
**by** “Since $u$ is flow invariant and each flow map is analytic, $u$ is analytic on the flow saturation of a neighbourhood of $\Gamma$; there the invariance $u(q)=u(\varphi^g_tq)$ is a pointwise identity between analytic functions.”

**Replace** “Its local stable curve is analytic;”
**by** “Its local stable curve is analytic, by the analytic stable manifold theorem for hyperbolic fixed points of real-analytic maps;”

**Replace** “Invariance and convergence to $\Gamma$ imply $u=c$ on the local stable curve and on every global unstable arc meeting this analytic neighborhood.”
**by** “Invariance and convergence to $\Gamma$ imply $u=c$ on the local stable curve and at every point of a global unstable arc that lies in this analytic neighborhood.”

**Add** after the identity-theorem argument: “The argument is unchanged for negative multipliers, where the points $q_n$ may alternate between the two sides of the stable curve, and for complex-valued $u$.”

**Add**, as an alternative to the last step, which then needs neither (2.8) nor [15, Proposition D.2]: “Suppose $u=c$ on a product chart $U\times J$. For almost every $x\in U$ the fibre Herglotz function $F_x(w)=1+2\sum_{k\ge1}a_k(x)w^k$ has the constant boundary value $1+2c$ on the arc $J$, hence is constant, $F_x\equiv1+2c$. Since $F_x(0)=1$, $c=0$ and $a_k(x)=0$ for all $k$. So $u=0$ over $U$, hence on the flow saturation of $\pi^{-1}(U)$, which by Hopf–Rinow meets every fibre in a nonempty open set; the same argument then gives $a_k=0$ almost everywhere on $M$.”
''', note=r'''
Analyticity is still needed earlier, in the accumulation-of-zeros argument at the homoclinic. The alternative last step is blind review A's (AUDIT.md §8.3, item 4), checked by the audit.''')

# ================================================================ R3: §2.2 and Lemma 3.1
version('def-u', 'R3', 'Revised passage (R3)', r'''
**Replace** “the only endpoint equation is $\eta_-\mu_2=-\eta_+1=0$, and all other nonpositive modes of $Xu$ vanish.”
**by** “there are two endpoint equations. At mode $1$, $(Xu)_1=\eta_-\mu_2=-\eta_+\mu_0=-\eta_+1=0$, which uses that the zeroth mode is constant. At mode $0$, $(Xu)_0=\eta_-\mu_1=0$, which uses that the first mode vanishes, that is, reversal symmetry. All negative modes of $Xu$ vanish.”''')

version('def-modes', 'R3', 'Added sentence (R3)', r'''
**Add** after (2.5): “The $a_k$ are the expressions, in a local frame, of sections of $\Omega_k$: a change of frame multiplies $a_k$ by a phase $e^{ik\alpha(x)}$.”''')

version('lem-3-1', 'R3', 'Revised passage (R3)', r'''
**Replace** “On each smaller angular interval, the boundary value of the Herglotz kernel gives”
**by** “The Abel means $F_r(x,\theta)=\int\frac{1+re^{i(\theta-\phi)}}{1-re^{i(\theta-\phi)}}\,d\mu_x(\phi)$ converge to $F$ in $\mathcal D'$ as $r\uparrow1$. On $U\times J'$, for $J'\Subset J$, they converge boundedly and pointwise, for almost every $x$, to $i\int\cot\frac{\theta-\phi}2\,d\mu_x(\phi)$; by dominated convergence $F$ equals this function there. Thus on each smaller angular interval”''')

# ================================================================ R4: §4.1 and Lemma 4.1
version('step-lines', 'R4', 'Revised passage (R4)', r'''
**Replace** “In particular, distinct lifted $g$-geodesics meet at most once, and they cross precisely when their endpoints alternate.”
**by** “Since the geodesic between two points of $\widetilde M$ is unique, distinct lifted $g$-geodesics meet at most once. Lines whose endpoints alternate cross, by the Jordan curve theorem in the disc. Conversely, two lines that cross and share an endpoint would give two rays from the crossing point with the same endpoint, contrary to the divergence of rays ([13, Proposition A.1 in the published version]; Green (1954)); and two lines that cross with distinct endpoints that do not alternate would have to cross a second time. So distinct lifted geodesics cross precisely when their endpoints alternate.”''')

version('lem-4-1', 'R4', 'Added lemma (R4)', r'''
**Add** before the proof of Lemma 4.1:

“*Lemma.* For metrics $h$ near $g$ without conjugate points and $v\in S_h\widetilde M$, the endpoints $(v_h^-,v_h^+)$ depend jointly continuously on $(h,v)$.

*Proof.* By the uniform comparison of the metrics and global minimization, the lifted geodesics are uniform quasi-geodesics for the fixed hyperbolic metric. The Morse lemma gives uniform tracking, and hence continuity of the ideal endpoints under local uniform convergence of geodesics and metrics.”

The proof of Lemma 4.1 then uses this lemma where it says “continuous dependence of ideal endpoints”.''')

# ================================================================ R5: Proposition 4.3
version('prop-4-3', 'R5', 'Added remarks (R5)', r'''
**Add** at the start of the proof: “Here $i$ counts ordered pairs of crossing unoriented lines modulo deck transformations; this is Bonahon's convention, under which $i(c,c)$ is twice the number of self-crossings of a closed curve $c$.”

**Add** after (4.10): “The lifted crossing is unique: two segments of length $s<\mathrm{inj}_g(M)/3$ that crossed twice would bound a loop of length less than $2\,\mathrm{inj}_g(M)$, hence a contractible one, and would lift to two geodesics between two points of $\widetilde M$.”

**Add** where the limit is identified: “Note that $\int K_\varepsilon(x,y)\,dA(y)\to1$ uniformly in $x$; it is not exactly $1$. The local frames are taken on a finite cover with Lebesgue number larger than $\varepsilon$. The error $O(\varepsilon)$ from parallel transport is controlled because $\iint K_\varepsilon\,d\nu\,d\nu=\iint K_\varepsilon\,dA\,dA$ is bounded.”''')

# ================================================================ R6, R7, R8: §1.1
version('w12-finsler', 'R6', 'Revised passage of §1.1 (R6)', r'''
**Delete** “Liu and Liu [12, the paragraph following Theorem 1.2] explicitly observe that their reversible Finsler result extends to all even functions on the unit cotangent bundle.”
**and replace** “Neither statement supplies genericity within the subspace of Riemannian metrics.”
**by** “This statement does not supply genericity within the subspace of Riemannian metrics.”
''', note=r'''
The cited version of [12] states all its theorems for test functions on the surface; no passage on even functions on the unit cotangent bundle was found in it.''')

version('w8-thm11', 'R7', 'Added comparisons in §1.1 (R7)', r'''
**Add** to §1.1, after the paragraph on Han's theorem:

“Han's theorem does not assume reversal symmetry; Theorem 1.2 does, and must: without it, uniqueness fails on a nonempty open subset of $\mathcal C$. If $A$ is a KAM invariant set around the oriented orbit of an elliptic closed geodesic with nonzero twist, disjoint from its reversal $RA$, then $(1+\mathbf 1_A-\mathbf 1_{RA})\,m_g$ is an invariant probability measure with normalized area projection other than $m_g$. Neither result implies the other. The construction of §2.2 is the one of [8, Section 2.3]. Together with Han's theorem, the ergodicity of the geodesic flow of closed surfaces with $\chi<0$ and nonpositive curvature proved by Rodriguez Hertz, Rodriguez Hertz and Wu (arXiv:2610.27697) gives uniqueness for those surfaces. The question behind Han's theorem is a conjecture of Katok, Knieper and Weiss. The rigidity of even invariant distributions on $S^2$ used in Corollary 6.1 goes back to Flaminio (1992) in positive curvature. In higher dimensions, De Rosa and Halavati (arXiv:2610.18599) prove Grassmannian equidistribution in dimensions $3\le d\le6$ for hypersurfaces stationary for anisotropic integrands, for every fixed Riemannian metric, by perturbing the integrand rather than the metric.”''')

version('step-no-focal', 'R8', 'Revised passage of §1.1 (R8)', r'''
**Replace** “For any fixed higher-genus metric without focal points, individual periodic measures can already approximate Liouville measure:”
**by** “For a fixed higher-genus metric without focal points, one expects that individual periodic measures approximate Liouville measure:”

**and replace** “Periodic approximation downstairs therefore lifts to Liouville approximation upstairs. In particular, the negative-curvature and nonpositive-curvature cases are included among these existing consequences.”
**by** “Periodic approximation downstairs should then lift to Liouville approximation upstairs; we do not prove this and do not use it. For negative curvature the conclusion is classical.”
''', note=r'''
What a proof would need: density of periodic measures for flows with specification, the behaviour of the semi-conjugacy on measures, and the nullity of the strips.''')

# ================================================================ R9: bibliographic details
version('w6', 'R9', 'Revised entry (R9)', r'''
[6] G. Contreras and F. Oliveira, *Birkhoff program for geodesic flows of surfaces and applications: homoclinics*, J. Dynam. Differential Equations **37** (2025), no. 3, 2111–2155. doi:10.1007/s10884-024-10349-8. Preprint: arXiv:2205.14848v2, listed on arXiv as *Homoclinics for geodesic flows of surfaces*; the PDF of v2 is itself titled *Homoclinic orbits for geodesic flows of surfaces*.
''', note=r'''
Checked: the volume, issue and pages in the Crossref record of the DOI agree with the draft. The repair plan says the draft quotes the title of v1; in fact the draft quotes the title printed on the PDF of v2, and the arXiv listing gives the other title. The published article itself was not opened.''')
version('w11', 'R9', 'Revised entry (R9)', r'''
[11] X. Li and B. Staffa, *On the equidistribution of closed geodesics and geodesic nets*, Trans. Amer. Math. Soc. **376** (2023), no. 12, 8825–8855. doi:10.1090/tran/9028. arXiv:2205.13694v3.
''', note=r'''
Checked: the DOI (Crossref; published online 2023-09-29, with no volume or pages in the record); the DOI resolves to the address of volume 376, no. 12 (2023) on the AMS site, whose page refused automated access. The page range 8825–8855 is the draft's and could not be confirmed.''')
version('w13', 'R9', 'Added reference (R9)', r'''
**Add** to the references, and cite it next to [13] in §4.1: L. W. Green, *Surfaces without conjugate points*, Trans. Amer. Math. Soc. **76** (1954), no. 3, 529–546. doi:10.1090/S0002-9947-1954-0063097-3.
''', note=r'''
The draft already says that [13, Proposition A.1] is in the published version only. The data of Green's paper are those of its Crossref record.''')
version('w15', 'R9', 'Revised citation of §2.3 (R9)', r'''
**Replace** “the characterization of analytic singular support stated in [15, Section 2.3 and Appendix C]”
**by** “the characterization of analytic singular support stated in [15, Section 2.3 and Appendix C (whose statements are not numbered)]”.''')
version('w3', 'R9', 'Revised citation of §4 (R9)', r'''
**Replace** “We use Bonahon’s density theorem and intersection pairing [3, Propositions 2–3]:”
**by** “We use Bonahon’s density theorem and intersection pairing [3, Propositions 2–3] (in Bonahon's 1986 paper, density is Proposition 4.4 and continuity of the intersection form is Proposition 4.5):”
**and add** to the references: F. Bonahon, *Bouts des variétés hyperboliques de dimension 3*, Ann. of Math. (2) **124** (1986), no. 1, 71ff. doi:10.2307/1971388.
''', note=r'''
The numbers 4.4 and 4.5 are those the audit read in an English translation; that Propositions 2–3 of [3] are these statements remains for the author to confirm (Priority 4), so the draft's numbers are kept. The data of the 1986 paper are those of its Crossref record, which gives the first page only. Optionally (repair plan): Bonahon's continuity proof already passes to the oriented double cover, so the separate nonorientable reduction of §4 may be shortened to a remark.''')
