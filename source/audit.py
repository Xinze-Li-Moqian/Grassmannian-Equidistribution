"""The audit of 2026-12-11 (audit/AUDIT.md, CLAIM_LEDGER.md, DEPENDENCIES.md, NOVELTY.md, REPAIR_PLAN.md), as it enters the network.

Everything in this file is the audit's, in English: which ledger entry each node carries, the findings (G1, E1, M1-M11), the nodes
the audit adds (sub-cases, examples, references it read or recommends), and the arguments it supplies where the draft omits them.
Statuses and the text of ledger entries, repair items and source checks are NOT typed here: build_data.py reads them out of the
audit's own files, so they are verbatim. AUDIT.md is in Chinese; what is taken from it is translated without adding mathematics.
"""

LEDGER = {}     # ledger id -> which nodes carry the entry, which it names as inputs
NODES = []      # nodes the audit adds
BLOCKS = []     # arguments the audit supplies on nodes of the draft or of the extraction
REFS = []       # (node, work, at): where the audit read a statement, when not where the draft cites it


def entry(id, carriers, inputs=(), note=''):
    """Ledger entry `id`. carriers: (node, role, share) with role claim | proof | step; inputs: (node, what the entry says about it).
    A node may also carry one of the sub-cases an entry lists ("Sub-cases with no open item"): `case=[entry, index]` on the node.
    The status, the claim, what stands between the entry and VERIFIED, and where an inherited status comes from are read from
    CLAIM_LEDGER.md by build_data.py."""
    LEDGER[id] = dict(carriers=[tuple(c) for c in carriers], inputs=[tuple(i) for i in inputs], note=note)


def node(id, kind, label, title, statement, about=(), uses=(), where='', **more):
    NODES.append(dict(id=id, kind=kind, label=label, title=title, where=where, statement=statement.strip(),
                      about=list(about), uses=list(uses), **more))


def supplies(target, title, body, finding=None):
    """An argument the audit writes out on node `target`; `finding` is the M-item it answers."""
    BLOCKS.append(dict(node=target, title=title, body=body.strip(), finding=finding))


def read_at(target, work, at):
    REFS.append(dict(node=target, work=work, at=at))


# ================================================================ the ledger: which node carries which entry
# Section 1 of the ledger
entry('T1.1', [('thm-1-1', 'claim', '')])
entry('T1.2', [('thm-1-2', 'claim', '')])
entry('T1.3', [('thm-1-3', 'claim', '')],
      note=r'For $\chi(M)\ge0$ the statement is vacuous by C6a. Bibliographic: the manuscript cites "[3, Propositions 2–3]" (1988 paper), which the audit could not open; cite the 1986 paper for continuity.')
entry('I-a', [('w11-thm11', 'claim', '[11, Theorem 1.1]'), ('w12-thm14', 'claim', '[12, Theorem 1.4]')])
entry('I-b', [('w10-thm', 'claim', '')])
entry('I-c', [('w12-finsler', 'claim', '')])
entry('I-d', [('w4-question', 'claim', '')])
entry('I-e', [('w14-question', 'claim', '')])
entry('I-f', [('cor-6-1', 'claim', 'the ledger writes "= C6.1"')], [('w2-lem52', '[2, Lemma 5.2]')])
entry('I-g', [('step-no-focal', 'claim', '')], [('w7-spec', '"cited items exist"')])
entry('I-h', [('w8-thm11', 'claim', '')])

# Section 2
entry('C2.1a', [('step-co-dense', 'claim', r'$\mathcal C\cup\mathcal O$ open and dense, $\partial\mathcal N$ nowhere dense'),
                ('step-conj-open', 'claim', r'fragment: $\mathcal C$ open, $\mathcal N$ closed')])
entry('C2.1b', [('step-2-1', 'claim', 'closed-graph property (2.1)'), ('def-p', 'claim', r'fragment: $\mathcal P_g$ is compact')],
      [('def-y', 'the radial identification with $Y$')])
entry('C2.1c', [('step-conj-open', 'claim', 'index characterization; openness and invariance'),
                ('def-index', 'claim', 'fragment: a parallel unit normal exists regardless of orientability')],
      [('std-morse-index', '"conversely Morse index theorem"')])
entry('C2.1d', [('step-2-3', 'claim', '')])
entry('C2.2a', [('def-fourier', 'claim', '(2.4)')], [('w2-fourier', '"Matches [2, §2]"')])
entry('C2.2b', [('w2-cor42', 'claim', '')])
entry('C2.2c', [('def-modes', 'claim', 'the properties stated with (2.5)')])
entry('C2.2d', [('def-u', 'claim', '')])
entry('C2.3a', [('w1-bumpy', 'claim', '')])
entry('C2.3b', [('w6-thmA', 'claim', '')])
entry('C2.3c', [('w6-accum', 'claim', '')])
entry('C2.3d', [('w6-homoclinic', 'claim', '')])
entry('C2.3e', [('w15-b2', 'claim', 'bounded-sequence criterion'),
                ('w15-wf', 'claim', r'covariance, microlocal ellipticity, empty $\mathrm{WF}_A$ ⇒ analytic')])
entry('C2.3f', [('w15-d2', 'claim', '')])

# Section 3
entry('L3.1', [('lem-3-1', 'claim', ''), ('step-3-1', 'step', 'reconstruction step 2: (3.1)'),
               ('step-double-cover', 'step', 'reconstruction step 4: the nonorientable case')],
      [('std-herglotz', 'step 2: Abel means'), ('std-structure', 'step 3: $[X,[X,V]]=-KV$')])
entry('C3.2', [('cor-3-2', 'claim', ''), ('step-weak-limit', 'step', r'"any weak limit lies in $\mathcal P_g$"')],
      [('def-cumul', '"symmetrized cumulative measures"')])
entry('L3.3', [('lem-3-3', 'claim', ''), ('step-3-3', 'step', 'reconstruction steps 1–2: (3.3) and the cutoffs')],
      [('std-structure', 'step 5'), ('std-sturm', 'step 5')])
entry('P3.4', [('prop-3-4', 'claim', '')],
      [('std-stable', '"analytic stable-manifold theorem — uncited but standard"'), ('std-identity', 'accumulating zeros')])
entry('P3.5', [('prop-3-5', 'claim', '')],
      [('w11-thm11', 'Dep. [11]'), ('w16-thm1', 'Dep. [16]'), ('w16-thm2', 'Dep. [16]'),
       ('step-double-cover', 'the nonorientable bullet, marked ✔'), ('std-ift', 'persistence bullets, marked ✔')])
entry('T1.2-proof', [('thm-1-2', 'proof', ''), ('step-bn-closed', 'claim', 'fragment: $B_n$ is closed'),
                     ('step-weak-limit', 'step', r'"weak limits of the cumulative symmetrized measures (3.4) lie in $\mathcal P_g$"')],
      [('std-prokhorov', r'"compactness of $\mathrm{Prob}(Y)$"'), ('def-y', r'"weak continuity of $g\mapsto m_g$"'), ('def-cumul', '(3.4)')])

# Section 4
entry('C4a', [('w3-currents', 'claim', '')], [('def-current', 'restates the continuity of $i$')],
      note='The locator "[3, Propositions 2–3]" itself is unconfirmed.')
entry('C4b', [('step-4-1', 'claim', '')])
entry('C4.1a', [('step-lines', 'claim', '')],
      [('w5-cor25', '"Sources. [5, Cor. 2.5, Prop. 2.6], [13, Prop. A.1] confirmed"'), ('w5-prop26', 'same sentence'),
       ('w13-a1', 'same sentence'), ('std-morse-lemma', '"+ Morse lemma"')])
entry('C4.1b', [('def-c-nu', 'claim', '')])
entry('C4.1c', [('def-lg', 'claim', r'(4.2), (4.5), $C_g=\tfrac2\pi\times$ customary'), ('step-crofton', 'claim', '(4.3), (4.4)'),
                ('def-c-nu', 'claim', r'fragment: $C_g(\nu_\gamma)=c$')],
      [('w5-liouville', '"Consistent with … [5, Def. 4.2, Prop. 4.4]"')])
entry('L4.1', [('lem-4-1', 'claim', ''), ('step-4-6', 'step', 'formula (4.6)')])
entry('L4.2', [('lem-4-2', 'claim', '')])
entry('P4.3', [('prop-4-3', 'claim', ''), ('step-4-10', 'step', 'reconstruction steps 1–2: (4.10)'),
               ('step-4-11', 'step', 'steps 3–4: (4.11) and its limit'), ('step-4-13', 'step', 'step 5: (4.13)'),
               ('std-sin', 'step', 'step 5: (4.12)')],
      [('def-current', '"$i$ on currents is the mass of linked pairs modulo the group — definition"'),
       ('std-measure', 'Fatou; Lebesgue differentiation')])

# Section 5
entry('L5.1', [('lem-5-1', 'claim', '')])
entry('L5.2', [('lem-5-2', 'claim', '')])
entry('C5a', [('step-5-3', 'claim', '')], [('std-variation', '"envelope formula"')])
entry('P5.3', [('prop-5-3', 'claim', ''), ('step-5-4', 'step', '(5.4)–(5.5)'), ('step-5-6', 'step', '(5.6)'),
               ('step-5-7', 'step', '(5.7)'), ('step-5-8', 'step', '(5.8)'), ('step-5-9', 'step', '(5.9)')])
entry('T1.3-proof', [('thm-1-3', 'proof', '')], [('def-ek', 'the sets $E_k$'), ('std-ift', '"nondegenerate continuation"')])

# Section 6
entry('C6a', [('w9-hopf', 'claim', "Hopf's theorem"), ('step-hopf-empty', 'claim', r'the deductions for $\chi>0$ and $\chi=0$')],
      [('std-conformal', r'"$K_{e^{2u}g}=-e^{-2u}\Delta u$"')],
      note='The ledger calls the deductions correct; the status is NOT CHECKED because the original of [9] was not opened.')
entry('C6b', [('thm-1-1', 'proof', ''), ('step-indiv-cum', 'claim', 'fragment: individual ⇒ cumulative')],
      [('step-co-dense', r'"$\partial\mathcal N$ is nowhere dense"'), ('std-baire', r'"the Baire space $\mathrm{Met}^\infty(M)$"'),
       ('def-liouville', r'"Full support of $\Lambda_g$"'), ('w11-thm11', '"Li–Staffa residual set"')])
entry('C6.1', [('cor-6-1', 'claim', ''), ('step-double-cover', 'step', r'"$\mathbb{RP}^2$ by equal-weight lift"')],
      [('w2-lem52', '"Source [2, Lemma 5.2] confirmed"')])
entry('R6.2', [('rem-6-2', 'claim', '')])

# The entry about a node's own statement decides its status where it carries two entries with different statuses.
PRIMARY = {'thm-1-1': 'T1.1', 'thm-1-2': 'T1.2'}

# ================================================================ nodes the audit adds
# ---------------------------------------------------------------- the claim of §1.1 that no node carried (I-g)
node('step-no-focal', 'step', '§1.1: metrics without focal points', 'Individual periodic measures and metrics without focal points',
     r'''
§1.1 of the draft asserts that, for any fixed higher-genus metric without focal points, individual periodic measures can already approximate Liouville measure: the time-preserving quotient of Gelfert–Ruggiero has periodic specification, its nontrivial fibres lie in countably many periodic flat strips, these strips have Liouville measure zero, and periodic approximation downstairs therefore lifts to Liouville approximation upstairs. The draft uses this nowhere in its proofs.''',
     uses=['w7-spec'], where='p. 2, §1.1', part='§1 Introduction', said='audit')

# ---------------------------------------------------------------- sub-cases of Theorem 1.1 with no open item (ledger, entry T1.1)
node('t11-sphere', 'step', r'Theorem 1.1 on $S^2$ and $\mathbb{RP}^2$', r'The case $M=S^2$, $\mathbb{RP}^2$ of Theorem 1.1',
     r'''
For $M=S^2$ and $M=\mathbb{RP}^2$, Theorem 1.1 follows from Corollary 6.1 and [11] alone: no use of Proposition 3.5, of Theorem 1.3, or of [9]. For $\mathbb{RP}^2$ this presupposes that [11] covers nonorientable surfaces, as its statement for "closed 2-manifolds" says.

For every metric on these two surfaces $\mathcal P_g=\{m_g\}$: $u=\mu-m_g$ satisfies $Xu=0$, $u_0=0$, $u_{\pm1}=0$; in genus $0$ there are no holomorphic $k$-differentials for $k\ge1$, so $\eta_-$ is injective on $\Omega_k$, and induction on the mode equations gives $u=0$. So on these two surfaces Theorem 1.1 follows directly from [11] and does not depend on Proposition 3.5.''',
     about=['thm-1-1'], uses=['cor-6-1', 'w11-thm11'], case=['T1.1', 0], said='audit')
node('t11-interior', 'step', r'Theorem 1.1 on $\mathcal O$ for $\chi(M)<0$', r'The case of Theorem 1.1 given by Theorem 1.3',
     r'''
For $\chi(M)<0$ and metrics in the residual subset of $\mathcal O$, Theorem 1.1 holds by Theorem 1.3: individual convergence together with the lower bound on lengths gives cumulative convergence.''',
     about=['thm-1-1'], uses=['thm-1-3', 'step-indiv-cum'], case=['T1.1', 1], said='audit')

# ---------------------------------------------------------------- findings (AUDIT.md §7)
node('G1', 'finding', 'G1', 'Theorem A of [6] is applied to a metric of finite regularity', r'''
The proof of Proposition 3.5 applies Theorem A of Contreras–Oliveira [6] to a metric $g_1$ that is only $C^r$, with $r\ge5$ finite. The source does not state the regularity class of the metric in Theorem A. A local gap, with a repair that changes no statement.

**Location.** The proof of Proposition 3.5, p. 6, paragraphs 2–3; the paraphrase of [6] in §2.3, p. 4.

**The claim.** "Choose a $C^r$ metric $g_1$ in the ball which is Kupka–Smale … If $M$ is oriented, Contreras–Oliveira supplies a transverse homoclinic to this hyperbolic orbit."

**The earliest inference that fails.** Applying [6, Theorem A] to the metric $g_1$, which is only $C^r$ ($r\ge5$ finite). In the source, Theorem A does not state the regularity class of the metric; its proof goes through the curve-shortening flow and the construction of sections of [4], and the latter is written for smooth metrics. Moreover "transverse" is not part of the conclusion of the theorem: it comes from Kupka–Smale condition (ii) with $\gamma=\eta$.

**Mathematical remark.** This is not a known error — [6] itself states the $C^r$-generic consequence ($r\ge5$) in its introduction — but the hypothesis of the cited theorem has not been verified. Note that "residual in $C^r$" does not yield "there is a smooth Kupka–Smale metric": the smooth metrics form a meagre subset of the space of $C^r$ metrics.

**Scope** (refinement of blind review A, adopted). Only the branch in which the continued orbit is **hyperbolic** for $g_1$ is concerned. If the continued orbit is elliptic, the nearby hyperbolic orbit can be taken to be a minimizing Birkhoff orbit, whose homoclinic orbits are given by twist-map theory (the introduction of [6] says so); Theorem A is not needed.

**Counterexample.** None.

**Repair.** R1: take $g_0$ smooth and at once in the Li–Staffa set, the Kupka–Smale set and the set where the twist condition holds; apply Theorem A in the smooth category; approximate by an analytic metric only at the end. This needs a reference for the $C^\infty$-genericity of Kupka–Smale with twist. The repair also removes the dependence on [1].

**Downstream.** Theorem 1.2; Theorem 1.1 on the part of $\mathcal C$ with $\chi(M)\le0$. Theorem 1.3, Corollary 6.1 and Theorem 1.1 on $S^2$ and $\mathbb{RP}^2$ are not affected.''',
     about=['prop-3-5', 'w6-homoclinic'], cls='gap', where='Proof of Proposition 3.5, p. 6; §2.3, p. 4', repair='R1', said='audit')

node('E1', 'finding', 'E1', 'The attribution to Liu–Liu of a statement on even functions', r'''
§1.1 says that Liu and Liu "explicitly observe", after their Theorem 1.2, that the reversible Finsler result extends to all even functions on the unit cotangent bundle. No such sentence is found in the cited version (v3). A citation error; no proof depends on it.

**Location.** §1.1, p. 2, first paragraph.

**The claim.** "Liu and Liu [12, the paragraph following Theorem 1.2] explicitly observe that their reversible Finsler result extends to all even functions on the unit cotangent bundle."

**Where it fails.** The attribution itself. In the full text of arXiv:2206.15152v3 (searched in two passes covering the whole text) the test functions of all theorems are taken on the surface $\Sigma$; the words "even", "reversible", "antipodal" do not occur; Theorem 1.2 of v3 is the Riemannian statement on Reeb currents, and the paragraph after it only compares lengths and deduces the theorems on geodesics.

**Repair.** R6: delete the sentence or replace it by a statement the source supports.

**Downstream.** Only the accuracy of the section on the relation with previous results.''',
     about=['w12-finsler'], cls='error', where='§1.1, p. 2, first paragraph', repair='R6', said='audit')

node('M1', 'finding', 'M1', 'The endpoint equation at $k=0$ is not written', r'''
§2.2 writes out only the endpoint equation for $k=1$; the equation for $k=0$, $\eta_-\mu_1=0$, uses $R$-invariance and should be made explicit.''',
     about=['def-u'], cls='omission', where='§2.2', repair='R3', said='audit')
node('M2', 'finding', 'M2', 'The Herglotz boundary function on a gap; frame dependence of $a_k$', r'''
Lemma 3.1 does not spell out the identification of the distribution $F$ with the Herglotz boundary function on a gap of the support (Abel means and dominated convergence), nor the dependence of the $a_k$ on the frame.''',
     about=['lem-3-1', 'step-3-1', 'def-modes'], cls='omission', where='Lemma 3.1', repair='R3', said='audit')
node('M3', 'finding', 'M3', r'Why $\mathrm{WF}_A$ is flow-invariant; why the fixed cutoff is admissible', r'''
In Lemma 3.3, the flow-invariance of $\mathrm{WF}_A$ should be said to come from covariance under the analytic flow maps, and it should be said why the fixed cutoff $\chi$ is admissible.''',
     about=['lem-3-3', 'step-3-3'], cls='omission', where='Lemma 3.3', repair='R2', said='audit')
node('M4', 'finding', 'M4', 'The analytic stable-manifold theorem; invariance as a pointwise identity', r'''
In Proposition 3.4 the analytic stable-manifold theorem is not cited, and it is not said that $u$ is analytic on the flow saturation, so that the invariance is a pointwise identity.''',
     about=['prop-3-4', 'std-stable'], cls='omission', where='Proposition 3.4', repair='R2', said='audit')
node('M5', 'finding', 'M5', '"Cross if and only if endpoints alternate"', r'''
§4.1 does not give the two-line derivation of "cross ⇔ endpoints alternate".''',
     about=['step-lines'], cls='omission', where='§4.1', repair='R4', said='audit')
node('M6', 'finding', 'M6', 'Joint continuity of the endpoint map', r'''
Lemma 4.1 uses, without stating it, the joint continuity of the endpoint map in $(h,v)$.''',
     about=['lem-4-1'], cls='omission', where='Lemma 4.1', repair='R4', said='audit')
node('M7', 'finding', 'M7', 'Three bookkeeping points in Proposition 4.3', r'''
In Proposition 4.3: $\int K_\varepsilon\,dA\to1$ (it is not identically $1$); the uniqueness of the lifted crossing; the convention for $i$.''',
     about=['prop-4-3', 'step-4-10', 'step-4-11', 'def-current'], cls='omission', where='Proposition 4.3', repair='R5', said='audit')
node('M8', 'finding', 'M8', 'From Gelfert–Ruggiero to approximation by individual periodic measures', r'''
§1.1 does not give the two-sentence argument that leads from Gelfert–Ruggiero to "individual periodic measures approximate Liouville measure". The claim is I-g of the ledger, `NOT CHECKED`; it is not used in any proof. The audit does not supply the argument; the repair plan names what it would need: density of periodic measures for flows with specification, the behaviour of the semi-conjugacy on measures, and nullity of the strips.''',
     about=['step-no-focal', 'w7-spec'], cls='omission', where='§1.1', repair='R8', said='audit')
node('M9', 'finding', 'M9', 'A relabelling in the uniqueness argument of Lemma 5.2', r'''
The uniqueness argument of Lemma 5.2 must first relabel the two representatives so that the trace of the first is not contained in the trace of the second (blind review B).''',
     about=['lem-5-2'], cls='omission', where='Lemma 5.2', said='audit')
node('M10', 'finding', 'M10', '(5.3) on a closed ball; (2.1) for finite measures', r'''
(5.3) is used on a closed ball, which needs $g_t\in\mathcal O$ on an open neighbourhood of the ball (this can clearly be arranged); (2.1) is stated for probability measures but is used for finite measures of bounded mass (blind review B).''',
     about=['step-5-3', 'step-5-6', 'prop-5-3', 'step-2-1'], cls='omission', where='(5.3), Proposition 5.3', said='audit')
node('M11', 'finding', 'M11', 'Where the transversality of the homoclinic comes from', r'''
In Proposition 3.5 the transversality of the "transverse homoclinic" should be attributed to Kupka–Smale condition (ii); and [6] itself already reduces to the orientable case by a double cover, so the lifting argument of the manuscript is redundant, but correct (blind review A).''',
     about=['prop-3-5', 'w6-homoclinic', 'step-double-cover'], cls='omission', where='Proposition 3.5', repair='R1', said='audit')

# ---------------------------------------------------------------- repairs (REPAIR_PLAN.md; titles and text are read from that file)
REPAIRS = {  # id -> what it concerns: its findings first, then the nodes it touches
    'R1': ['G1', 'M11', 'prop-3-5', 'w6-thmA', 'w6-accum', 'w6-homoclinic', 'w1-bumpy'],
    'R2': ['M3', 'M4', 'lem-3-3', 'step-3-3', 'prop-3-4', 'w15-wf', 'w15-b2', 'w15-d2', 'std-stable'],
    'R3': ['M1', 'M2', 'lem-3-1', 'step-3-1', 'def-modes', 'def-u'],
    'R4': ['M5', 'M6', 'step-lines', 'lem-4-1', 'w13-a1'],
    'R5': ['M7', 'prop-4-3', 'step-4-10', 'step-4-11', 'def-current'],
    'R6': ['E1', 'w12-finsler'],
    'R7': ['w8-thm11'],
    'R8': ['M8', 'step-no-focal', 'w7-spec'],
    'R9': ['w6', 'w11', 'w13', 'w15', 'w3', 'w3-currents', 'step-4-1'],
}

# ---------------------------------------------------------------- examples (ledger, "Counterexample tests carried out"; AUDIT.md §4)
# `row` is the first cell of the ledger table, which build_data.py uses to quote the row verbatim.
node('ex-round-sphere', 'example', 'Round sphere', r'The round $S^2$', r'''
On the round sphere, uniqueness in $\mathcal P_g$ is the injectivity of the Funk transform on even functions, and the fibrewise holomorphic invariant distributions are the constants. Consistent with Corollary 6.1, Lemma 3.1 and Lemma 3.3.''',
     about=['cor-6-1', 'lem-3-1', 'lem-3-3'], row='Round $S^2$', said='audit')
node('ex-sphere-of-revolution', 'example', 'Sphere of revolution', 'A sphere of revolution', r'''
On a sphere of revolution the Abel equation
$$\frac2\pi\int_0^r\rho(c)\,(r^2-c^2)^{-1/2}\,dc=1\qquad\text{on }(0,r_{\max}]$$
has the unique solution $\rho\equiv1$. Consistent with Corollary 6.1.''',
     about=['cor-6-1'], row='Sphere of revolution', said='audit')
node('ex-flat-torus', 'example', 'Flat torus', 'The flat torus', r'''
On a flat torus $\mathcal P_g\ne\{m_g\}$; the torus is not in $\mathcal C$, in agreement with Remark 6.2. The first inequality of (4.9) is an equality for $\nu=dA\otimes{}$(a finite combination of antipodal pairs of directions).''',
     about=['thm-1-2', 'prop-4-3', 'rem-6-2'], row='Flat torus', scripts=['blind-review-B/check_torus.py'], said='audit')
node('ex-torus-of-revolution', 'example', 'Torus of revolution', r'A torus of revolution: $\mathcal P_g$ is infinite-dimensional inside $\mathcal C$', r'''
The most informative test. The metric is $ds^2+r(s)^2d\varphi^2$, with Clairaut integral $I=r\cos\alpha$; it lies in $\mathcal C$ and can be taken analytic. An invariant measure of the form $\rho(I)\,m_g$ with $\rho$ even has base density
$$\frac2\pi\int_0^r\rho(c)\,(r^2-c^2)^{-1/2}\,dc .$$

- The Killing field gives the normal Jacobi field $-r\sin\alpha$: it has no zeros for $|I|<r_{\min}$ (no conjugate points) and vanishes at the turning points for $r_{\min}<|I|<r_{\max}$ (conjugate points).
- Take any bounded $\sigma$ on $[0,r_{\min}/2]$ (it may be discontinuous), subject to one linear condition; then solve for $\sigma$ on $[r_{\min},r_{\max}]$ by the Abel equation: it is bounded there and analytic in the interior. Then $(1+\varepsilon\sigma(I))\,m_g\in\mathcal P_g\setminus\{m_g\}$. Numerically the fibre means vanish to $10^{-6}$.

Consequences. (i) $\mathcal P_g$ is infinite-dimensional, so Theorem 1.2 cannot hold for *all* metrics in $\mathcal C$ — the manuscript asserts it only generically — and the ergodicity hypothesis of Han's theorem cannot simply be dropped. (ii) The density is free on the non-conjugate directions and forced to be analytic on the conjugate directions, as [2, Cor. 4.2] and Lemma 3.3 predict. (iii) A nonnegative density cannot vanish on an interval of $I$ inside the conjugate range, because $r\mapsto\int_0^{c_1}\rho(c)(r^2-c^2)^{-1/2}dc$ is strictly decreasing: the mechanism of Lemma 3.1. (iv) The flow is integrable and has no transverse homoclinic: the hypothesis of Proposition 3.4 cannot be dropped. No claim is contradicted.''',
     about=['lem-3-1', 'w2-cor42', 'lem-3-3', 'prop-3-4', 'thm-1-2'], row='**Torus of revolution** (in $\\mathcal C$, analytic)',
     scripts=['first-pass/torus_rev.py'], said='audit')
node('ex-torus-closed-form', 'example', r'Closed form $\rho_a$', r'A closed-form element of $\mathcal P_g\setminus\{m_g\}$: Lemma 3.1 is sharp', r'''
On a torus of revolution take
$$\rho_a(I)=\frac{|I|}{\sqrt{I^2-a^2}}\,\mathbf 1_{|I|>a},\qquad 0<a\le r_{\min}.$$
Since
$$\frac2\pi\int_a^r\frac{c}{\sqrt{c^2-a^2}}\,\frac{dc}{\sqrt{r^2-c^2}}=\frac2\pi\cdot\frac\pi2=1\qquad(r\ge a),$$
$\rho_a\,m_g\in\mathcal P_g\setminus\{m_g\}$. The admissibility condition $a\le r_{\min}$ is exactly the statement that the support $\{|I|\ge a\}$ contains all conjugate directions $\{|I|>r_{\min}\}$: in this example Lemma 3.1 is sharp, and is not violated. The example is due to blind review A and was checked by hand by the auditor.''',
     about=['lem-3-1', 'thm-1-2'], row='Torus of revolution, closed form (blind review A; re-derived by me)',
     scripts=['blind-review-A/s2_torus_rev.py'], said='audit')
node('ex-liouville-tori', 'example', 'Liouville tori', 'Liouville tori (reported, not recomputed)', r'''
Blind review A reports explicit non-Liouville elements of $\mathcal P_g$ of the same kind on Liouville tori $(f(x)+h(y))(dx^2+dy^2)$, for analytic metrics in $\mathcal C$. The auditor did not recompute them.''',
     about=['thm-1-2'], row='Liouville tori (blind review A; not re-derived by me)', scripts=['blind-review-A/s2_torus_rev.py'], said='audit')
node('ex-drop-flip', 'example', 'KAM set', r'Without $R$-invariance uniqueness fails on an open subset of $\mathcal C$', r'''
Drop the $R$-invariance of the measure. At $k=0$ only $\operatorname{Re}\eta_-\mu_1=0$ remains. Moreover uniqueness fails on a **nonempty open subset** of $\mathcal C$ (an example of blind review A, checked by the auditor): let $A$ be a KAM invariant set around the oriented orbit of an elliptic twist closed geodesic, with $A\cap RA=\varnothing$. Then
$$(1+\mathbf 1_A-\mathbf 1_{RA})\,m_g$$
is an invariant probability measure whose base projection is still the normalized area ($R$ preserves each fibre and its measure), and it is not $m_g$. So the symmetry hypothesis of Theorem 1.2 cannot be removed; this also shows that Han's theorem, which requires no symmetry, must rely on ergodicity. Odd densities $1+\kappa(I)$ on a torus of revolution show that Lemma 3.1 also fails without the hypothesis.''',
     about=['thm-1-2', 'lem-3-1', 'def-u'], row='Drop flip-invariance (blind review A; checked)', said='audit')
node('ex-drop-base-density', 'example', 'Nonconstant base density', 'Without a constant zeroth mode Lemma 3.1 fails', r'''
Drop "the zeroth mode is constant". Then $Xu=0$ fails at $k=1$; correspondingly, when the base density is not constant, an even density $\rho(I)\ge0$ can vanish on part of the conjugate range: it is invariant with smooth nonconstant projection, and its support misses conjugate directions. The hypothesis is needed.''',
     about=['lem-3-1', 'def-u'], row='Drop constancy of the base density (blind review A)', said='audit')
node('ex-hyperbolic', 'example', 'Hyperbolic surfaces', 'Hyperbolic surfaces', r'''
Consistent with Han's theorem; the endpoint map is injective and the equality case of Proposition 4.3 is trivial.''',
     about=['prop-4-3', 'w8-thm11'], row='Hyperbolic surfaces', said='audit')
node('ex-atomic-fibres', 'example', 'Atomic fibre measures', 'Fibre measures with atoms', r'''
The identity (4.13) holds for fibre measures with atoms (numerical check).''',
     about=['step-4-13'], row='Atomic fibre measures', scripts=['first-pass/sanity.py', 'blind-review-B/check_fourier.py'], said='audit')
node('ex-degenerate', 'example', 'Degenerate cases', 'Inverse-hyperbolic orbits, one-sided geodesics, iterates', r'''
For an inverse-hyperbolic orbit (Proposition 3.4), for one-sided geodesics and for iterates (Lemma 5.2, the transfer (4.1) to nonorientable surfaces) the arguments go through unchanged.''',
     about=['prop-3-4', 'lem-5-2', 'step-4-1'], row='Inverse-hyperbolic orbit; one-sided geodesics; iterates', said='audit')
node('ex-prop-3-4-hypotheses', 'example', 'Hypotheses of Proposition 3.4', 'The hypotheses of Proposition 3.4 cannot be dropped', r'''
- Without analyticity the homoclinic argument of Proposition 3.4 fails; this is why the Baire argument is needed.
- Without the transverse homoclinic: the torus of revolution.
- Without "$\Gamma$ has conjugate points": $u$ need not be analytic near $\Gamma$.

All explicitly computable examples (tori of revolution, Liouville tori) are integrable and do not satisfy the hypotheses of the proposition; it was therefore checked at the level of its proof only, with no test on an example.''',
     about=['prop-3-4', 'ex-torus-of-revolution'], said='audit')
node('ex-constants', 'example', 'Constants and identities', 'The key constants and identities, checked independently', r'''
The key constants and identities — (4.3), (4.4), (4.10), (4.12), (4.13), the Herglotz formula (3.1), the Jacobi equation under cotangent transport, and the Fermi-coordinate computation of Lemma 5.2 — were derived independently by the first pass and by each of the two blind reviews, each with its own numerical or symbolic check; the results agree. All three chose the torus of revolution as a test, with the same conclusions.''',
     about=['step-crofton', 'step-4-10', 'std-sin', 'step-4-13', 'step-3-1', 'std-structure', 'lem-5-2', 'lem-4-2', 'step-4-11', 'def-fourier'],
     scripts=['first-pass/sanity.py', 'blind-review-A/s1_structure.py', 'blind-review-A/s3_herglotz_atoms.py', 'blind-review-B/check_crofton.py',
              'blind-review-B/check_crofton_curve.py', 'blind-review-B/check_fermi.py', 'blind-review-B/check_fourier.py', 'blind-review-B/check_kernel.py'],
     said='audit')

# ---------------------------------------------------------------- works the audit read in place of a cited source, or recommends citing
# Only the bibliographic data the reports give.
def reference(id, label, title, statement, url=None):
    node(id, 'work', label, title, statement, said='audit', url=url)

reference('ref-bonahon-1986', 'Bonahon 1986', 'Bouts des variétés hyperboliques de dimension 3', r'''
F. Bonahon, *Bouts des variétés hyperboliques de dimension 3*, Ann. of Math. (1986). Read by the audit in an English translation (Irmer–Przytycki–Tapie) of chapters IV–VI. Its §4, for a surface of finite type without boundary, $\chi<0$, with a hyperbolic metric without cusps, contains Proposition 4.4 (positive multiples of currents of closed geodesics are dense in the space of geodesic currents) and Proposition 4.5 (the intersection number of closed geodesics extends to a continuous, symmetric, bilinear map on currents; the proof begins by passing to the oriented double cover, "which doubles the intersection number").''')
reference('ref-green-1954', 'Green 1954', 'Divergence of geodesic rays on surfaces without conjugate points', r'''
L. W. Green (1954): divergence of geodesic rays on surfaces without conjugate points. The audit names it as the classical source of the fact the draft takes from [13, Proposition A.1].''')
reference('ref-hormander', 'Hörmander', 'ALPDO I', r'''
L. Hörmander, ALPDO I, chapter 8: Definition 8.4.3 (bounded-sequence definition of the analytic wavefront set), Theorem 1.4.2 (cutoffs), Theorem 8.6.1 (analytic microlocal ellipticity), Theorem 8.4.5 (empty $\mathrm{WF}_A$ ⇒ analytic), Theorem 8.5.6′ (normals of the support). The audit did not open the book; it reached these statements only through the account of them in [15].''')
reference('ref-contreras-paternain', 'Contreras–Paternain', 'Theorem 2.5: Kupka–Smale and jets of Poincaré maps', r'''
Contreras–Paternain, Theorem 2.5 (Kupka–Smale and jets of Poincaré maps, $C^r$): the reference to which the introduction of [6] attributes the genericity of the Kupka–Smale property among $C^r$ metrics, $r\ge2$. Not opened by the audit; needed in its $r=\infty$ form for repair R1.''')
reference('ref-contreras-mazzucchelli', 'Contreras–Mazzucchelli 2022', 'Existence of Birkhoff sections for Kupka–Smale Reeb flows of closed contact 3-manifolds', r'''
G. Contreras and M. Mazzucchelli, *Existence of Birkhoff sections for Kupka–Smale Reeb flows of closed contact 3-manifolds*, arXiv:2110.07491; Geom. Funct. Anal. **32** (2022), no. 5, 951–979 (journal data from the arXiv record). The repair plan names it as asserting the $C^\infty$-genericity of the Kupka–Smale property for geodesic flows of surfaces.''',
          url='https://arxiv.org/abs/2110.07491')
reference('ref-contreras-mazzucchelli-c2', 'Contreras–Mazzucchelli 2024', 'Proof of the C²-stability conjecture for geodesic flows of closed surfaces', r'''
G. Contreras and M. Mazzucchelli, *Proof of the $C^2$-stability conjecture for geodesic flows of closed surfaces*, arXiv:2109.10704; Duke Math. J. **173** (2024), no. 2, 347–390 (journal data from the arXiv record). `NOVELTY.md` cites its introduction: density of closed orbits for $C^2$-generic metrics is open, and Irie's density of closed geodesics in the surface is far from it.''',
          url='https://arxiv.org/abs/2109.10704')
reference('ref-howard', 'Howard', 'Riemannian manifolds without conjugate points: a lecture on a theorem of Hopf and Green', r'''
R. Howard, *Riemannian manifolds without conjugate points: a lecture on a theorem of Hopf and Green* (lecture note). The exposition with proof in which the audit read Hopf's theorem: for a compact Riemannian $n$-manifold without conjugate points, $\int_M\mathrm{Scal}=-\frac{n}{\mathrm{Vol}(S^{n-1})}\int_{SM}\operatorname{tr}(U^2)\le0$, where $U$ is the limiting Riccati solution along each geodesic, and equality forces flatness; no orientability assumption; the case $n=2$ is attributed to Hopf.''')
reference('ref-de-rosa-halavati', 'De Rosa–Halavati', 'The anisotropic Weyl law and Grassmannian equidistribution', r'''
De Rosa–Halavati, *The anisotropic Weyl law and Grassmannian equidistribution*, arXiv:2610.18599 (October–November 2026). Grassmannian equidistribution in dimensions $3\le d\le6$ for smooth embedded hypersurfaces stationary for anisotropic integrands $F_j\to1$, for every fixed Riemannian metric and all $h\in C^0(G_{d-1}(TM))$. The audit recommends citing and comparing it: it is the nearest "Grassmannian equidistribution" result.''',
          url='https://arxiv.org/abs/2610.18599')
reference('ref-rhrhw', 'Rodriguez Hertz–Rodriguez Hertz–Wu', 'Ergodicity of the geodesic flow in nonpositive curvature', r'''
Rodriguez Hertz–Rodriguez Hertz–Wu, arXiv:2610.27697 (October–November 2026): the geodesic flow of a closed surface with $\chi<0$ and nonpositive curvature, $C^{3+\mathrm{Lip}}$, is ergodic for Liouville measure. With Han's theorem it gives uniqueness for all nonpositively curved surfaces. A preprint; not verified by the audit, which recommends mentioning it.''',
          url='https://arxiv.org/abs/2610.27697')
reference('ref-flaminio-1992', 'Flaminio 1992', r'Invariant distributions on $S^2$ in positive curvature', r'''
Flaminio (1992): on $S^2$ with positive curvature, even invariant distributions are determined by their projection. The audit asks that Flaminio be credited for the $S^2$ rigidity in positive curvature, which is the rigidity input of Corollary 6.1.''')
reference('ref-kkw-1991', 'Katok–Knieper–Weiss 1991', 'A conjecture on invariant measures with uniform projection', r'''
Katok–Knieper–Weiss (1991): the conjecture that, on a compact negatively curved manifold, Liouville measure is the only invariant measure with uniform projection. The background of Theorem 1.2; resolved in dimension 2 by Han [8].''')

# where the audit read a statement that the draft cites from somewhere else, or to which it points
read_at('w3-currents', 'ref-bonahon-1986', 'Propositions 4.4, 4.5 (English translation)')
read_at('w9-hopf', 'ref-howard', 'the statement, with equality case')
read_at('w13-a1', 'ref-green-1954', 'divergence of rays')
read_at('step-lines', 'ref-green-1954', 'divergence of rays')
read_at('w15-wf', 'ref-hormander', 'Theorems 8.6.1, 8.4.5')
read_at('w15-b2', 'ref-hormander', 'Definition 8.4.3')
read_at('w15-d2', 'ref-hormander', 'Theorem 8.5.6′')
read_at('step-3-3', 'ref-hormander', 'Theorem 1.4.2')
read_at('w6-thmA', 'ref-contreras-paternain', 'Theorem 2.5')
read_at('w8-thm11', 'ref-kkw-1991', 'the conjecture')
read_at('cor-6-1', 'ref-flaminio-1992', 'positive curvature')

# ================================================================ arguments the audit supplies (AUDIT.md §3 and §7; the ledger)
supplies('def-u', 'The endpoint equations', r'''
Write $u=\sum_{k\ge1}\mu_k$. Then
$$(Xu)_k=\begin{cases}(X\mu)_k=0,&k\ge2,\\[2pt] \eta_-\mu_2=-\eta_+\mu_0=-\eta_+1=0,&k=1\quad(\text{uses }\mu_0\equiv1),\\[2pt] \eta_-\mu_1=0,&k=0\quad(\text{uses }\mu_1=0,\ \text{i.e. }R\text{-invariance}),\\[2pt] 0,&k<0.\end{cases}$$
So $Xu=0$ and $F=1+2u$ is invariant. Both hypotheses are used: that the zeroth mode is constant and that the odd modes vanish. The manuscript writes out only the endpoint equation for $k=1$; the one for $k=0$ is covered by "odd modes vanish".

The positive-frequency projection is a well-defined distribution: the fibrewise Szegő projection is continuous on $C^\infty(SM)$, hence defined on $\mathcal D'(SM)$ by duality.''', finding='M1')

supplies('lem-3-1', r'The identification of $F$ on a gap of the support', r'''
Let $U\times J$ be a product chart disjoint from the support; then $\mu_x(J)=0$ for a.e. $x$. The Abel means
$$F_r(x,\theta)=\int\frac{1+re^{i(\theta-\phi)}}{1-re^{i(\theta-\phi)}}\,d\mu_x(\phi)$$
converge to $F$ in $\mathcal D'$ and, on $U\times J'$ with $J'\Subset J$, boundedly and pointwise to $i\int\cot\frac{\theta-\phi}2\,d\mu_x(\phi)$; so $F$ equals that function there. This holds for an arbitrary probability measure $\mu_x$, singular ones included. Hence
$$V\operatorname{Im}F=-\tfrac12\int\csc^2\frac{\theta-\phi}2\,d\mu_x(\phi)\le-\tfrac12$$
almost everywhere, because $\csc^2\ge1$ and $\mu_x$ is a probability measure; and everywhere, because $F$ is smooth there.''', finding='M2')
supplies('def-modes', 'The $a_k$ depend on the frame', r'''
The $a_k$ depend on the local frame by a phase $e^{ik\alpha(x)}$: they are the local-frame expressions of sections of $\Omega_k$. The manuscript leaves this implicit.''', finding='M2')

supplies('lem-3-3', r'Invariance of $\mathrm{WF}_A(u)$ and the fixed cutoff', r'''
*Flow-invariance.* The maps $\varphi_t$ are analytic diffeomorphisms and $\varphi_t^*u=u$; the covariance of $\mathrm{WF}_A$ gives the invariance at once. No analytic theorem on propagation of singularities is needed; the manuscript's wording at this point is too brief.

*The fixed, non-analytic base cutoff $\chi$.* The criterion asks only for a sequence that is bounded in $\mathcal E'$ and equal to $u$ near the point; the decay inside the cone comes entirely from the $\theta$ direction. Hence $\chi$ need not be analytic.''', finding='M3')

supplies('prop-3-4', 'The analytic stable curve; invariance as a pointwise identity', r'''
The Poincaré map of an analytic flow is analytic, and the local stable curve of an analytic hyperbolic fixed point is analytic (standard; not cited in the manuscript). $u$ is analytic on a neighbourhood of $\Gamma$ and on its flow saturation, so $u(q)=u(\varphi_tq)$ is a pointwise identity between analytic functions; from it, $u=c:=u(p)$ on $W^s_{\mathrm{loc}}$ and at every point of $W^u(\Gamma)$ that falls in the analytic region. The argument is unchanged for negative multipliers (the inverse-hyperbolic case) and for complex-valued $u$.''', finding='M4')

supplies('step-lines', '"Cross if and only if endpoints alternate"', r'''
Between two points of the universal cover there is a unique geodesic; hence lifted geodesics are globally minimizing, embedded, and meet at most once. Bi-Lipschitz comparison with the hyperbolic metric and the Morse lemma give uniform quasi-geodesics, with endpoints. Linked endpoints force an intersection (Jordan). Conversely, a crossing with a shared endpoint would give two rays from one point with the same endpoint, contradicting the divergence of rays (Green; [13, Prop. A.1]); and a crossing with unlinked distinct endpoints would force a second intersection. Neither nonpositive curvature nor the absence of focal points is used.''', finding='M5')

supplies('lem-4-1', 'Joint continuity of the endpoint map', r'''
The endpoints $(v_h^-,v_h^+)$ depend continuously on $(h,v)$ jointly, by uniform quasi-geodesicity: uniform quasi-geodesic constants and the Morse lemma. The whole continuity statement of the lemma rests on this.''', finding='M6')

supplies('prop-4-3', 'Three bookkeeping points', r'''
*The convention for $i$.* $i$ counts ordered pairs of crossing unoriented lines, modulo deck transformations; a self-crossing therefore counts twice. This is Bonahon's convention: $i(c,c)=2\times{}$the number of self-crossings.

*Uniqueness of the lifted crossing in (4.10).* For $s<\operatorname{inj}/3$, two segments of length $s$ that cross twice bound a loop of length $<2\operatorname{inj}$, hence contractible; lifting gives two geodesics between two points of $\widetilde M$, which is impossible. So the lifted crossing is unique.

*The approximate identity.* $\int K_\varepsilon(x,y)\,dA(y)\to1$ uniformly; it is not exactly $1$. Frames are chosen on a finite cover with Lebesgue number $>\varepsilon$. The $O(\varepsilon)$ error is controlled because $\iint K_\varepsilon\,d\nu\,d\nu=\iint K_\varepsilon\,dA\,dA$ is bounded.''', finding='M7')

supplies('lem-5-2', 'The relabelling in the uniqueness argument', r'''
Two representatives with different traces have equal length (Lemma 5.1). Relabel them so that the trace of the first is not contained in the trace of the second, and pick a point of the first trace off the second. Shrinking the metric conformally near that point by $e^{-2\varepsilon f}$ stays in the open set $\mathcal O$; the untouched curve is still a closed geodesic of unchanged length, but it is no longer minimizing — a contradiction. Representatives with the same trace in the same class are the same parametrized curve up to a shift: a deck transformation cannot conjugate a hyperbolic element to its inverse, since it would fix a point of the axis.''', finding='M9')

supplies('prop-5-3', 'The closed ball; (2.1) for finite measures', r'''
(5.3) is used on the closed ball $B_r$. This needs $g_t\in\mathcal O$ on an open neighbourhood of the ball, which can clearly be arranged.

(2.1) is stated for probability measures and is used here for finite measures of bounded mass; the argument for (2.1) works verbatim for these.''', finding='M10')

supplies('prop-3-5', 'Transversality; the lift to the orientation cover', r'''
Theorem A of [6] gives homoclinic orbits in every branch. That the homoclinic is transverse is Kupka–Smale condition (ii), applied with $\gamma=\eta$, and should be attributed to it.

[6] itself reduces to the orientable case by a double cover, so the lifting argument of the manuscript is redundant; it is correct: the lift of a Kupka–Smale metric is Kupka–Smale (the multipliers of lifted orbits are those downstairs or their squares, and roots of unity are excluded by (i)), and hyperbolicity and the index inequality lift.''', finding='M11')

# ================================================================ comments of DEPENDENCIES.md on results the draft uses without citing them
UNCITED = {  # node -> the row of the table "Uncited results on which proofs rely" (its first words) that concerns it
    'std-stable': 'Analyticity of the local stable manifold',
    'std-morse-lemma': 'L. W. Green (1954)',
    'std-measure': 'Lebesgue differentiation theorem',
    'std-variation': 'Lebesgue differentiation theorem',
    'step-3-3': 'Existence of Ehrenpreis–Hörmander cutoffs',
    'w6-accum': 'Hyperbolic (minimizing) Birkhoff periodic orbits',
    'lem-3-3': 'Flow of an analytic vector field',
}

# ================================================================ corrections of the extraction's text, made against the audit
CORRECTIONS = []   # applied by build_data.py to the extraction's words; each one is shown on the node and listed in the report


def corrected(target, field, old, new, why):
    """Replace `old` by `new` in field `field` (statement | expansion | label | title | where) of node `target`; `why` cites the audit."""
    CORRECTIONS.append(dict(node=target, field=field, old=old, new=new, why=why))


# ================================================================ runs of audit/scripts for this network (2026-12-12)
# Each script was run once, unchanged, with Python 3.12, numpy 2.5.5, scipy 1.18.1, sympy 1.14.0, mpmath 1.3.0. Summaries of the output.
SCRIPT_RUNS = {
    'first-pass/sanity.py': r'''Ran in 2 s. (a) Series (4.12) with $20\,000$ terms: $\max|\,|\sin t|-\text{series}\,|=1.59\cdot10^{-5}$. (b) (4.13) for a measure with 7 atoms: left side $0.56458498$, right side $0.56458527$. (c) Crofton constants: unoriented $0.63661974$, oriented $0.63661964$, against $2/\pi=0.63661977$. (d) Abel limit $F=5.7\cdot10^{-7}+0.195983\,i$ against $i\int\cot=0.195983\,i$; $V\operatorname{Im}F=-0.5737\le-\tfrac12$. (e) The Jacobi equation $j''+Kj=0$ from $[X,[X,V]]=-KV$ (a printed note, no computation).''',
    'first-pass/torus_rev.py': r'''Ran in 30 s, on a torus of revolution with $r\in[1,3]$. The constructed $\sigma$ has fibre means of order $10^{-6}$ (largest $|{\rm mean}|=4.97\cdot10^{-6}$ at $r=1.3$) while the fibre means of $|\sigma|$ are $0.065$–$0.198$; $\sup|\sigma|$ on $[r_{\min},r_{\max}]$ is $0.00514$ (bounded). The truncated projection on the gap is strictly decreasing ($0.9267,\,0.7654,\dots,0.54$).''',
    'blind-review-A/s1_structure.py': r'''Ran in 1 s (symbolic, isothermal coordinates). Residuals of the structure equations $[X_\perp,V]+X$ and $[X,X_\perp]+KV$: $0$; the formulas for $\eta_\pm$: residual $0$; an invariant vector field $aX+bX_\perp+cV$ gives $b''+Kb=0$; a transported covector gives $\gamma=\xi_t(V)$ with $\gamma''+K\gamma=0$, $\gamma'=\xi_t(X_\perp)$.''',
    'blind-review-A/s2_torus_rev.py': r'''Ran in 15 s, on a torus of revolution with $r_{\min}=1$, $r_{\max}=3$. (i) The fibre averages of $\rho_a$ equal $1$ to about $10^{-9}$ for $a=0.3,\,0.7,\,1.0$; for $a=1.2>r_{\min}$ the fibres over $r<a$ are empty (not admissible). (ii) The Fourier coefficients agree with the Taylor coefficients of the Herglotz function to about $10^{-9}$. (iii) On the gap $|c|<a$: $\operatorname{Re}F\approx10^{-12}$, $\operatorname{Im}F$ agrees with the closed form and with the cotangent formula, and $V\operatorname{Im}F\le-\tfrac12$ at all five test angles (values $-2.33$ to $-5.45$). (iv) Jacobi fields along geodesics with Clairaut constant $c$: no zeros on $[0,400]$ for $c=0,\,0.5,\,0.9,\,0.99$; 37 to 72 zeros for $c=1.01,\,1.2,\,2.0,\,2.9$; the Killing Jacobi field has residual $3.5\cdot10^{-6}$. (v) Liouville tori: fibre averages $1$ to at most $5\cdot10^{-8}$ for five parameter choices.''',
    'blind-review-A/s3_herglotz_atoms.py': r'''Ran in under 1 s, for a measure with atoms and an absolutely continuous part. $a_0=1$, odd coefficients below $3.1\cdot10^{-13}$; series and kernel agree to $4\cdot10^{-10}$; on the gap the Abel means equal $i\int\cot\frac{\theta-\phi}2\,d\mu$ and $\partial_\theta\operatorname{Im}F=-\tfrac12\int\csc^2$ at all five test angles, each $\le-\tfrac12$.''',
    'blind-review-B/check_crofton.py': r'''Ran in 3 s. Liouville measure of the vectors whose forward $s$-segment crosses a fixed $s$-segment, $s=0.5$: hyperbolic plane $0.159425\pm0.00044$ (Monte Carlo), Euclidean plane $0.159206$, against $2s^2/\pi=0.159155$.''',
    'blind-review-B/check_crofton_curve.py': r'''Ran in 3 s. Crofton formula along a hyperbolic circle of radius $0.7$: Monte Carlo $1.21243\pm0.00103$ against $4s\sinh R=1.21373$.''',
    'blind-review-B/check_fermi.py': r'''Ran in 1 s (symbolic, Fermi coordinates). On the geodesic: $K_g=K_0(s)$, $K_{g_\varepsilon}=K_0(s)+\varepsilon\chi(s)$, $\Delta f=-\chi(s)$, $\Gamma^r_{ss}=0$ for $g_\varepsilon$.''',
    'blind-review-B/check_fourier.py': r'''Ran in 2 s. Series (4.12): largest error $1.59\cdot10^{-5}$; $\sum_n(4n^2-1)^{-1}=0.49999875$ (truncated; the limit is $\tfrac12$). (4.13) for five random atomic measures: the two sides differ by $2$–$3\cdot10^{-5}$ (truncation of the series). Uniform measure: $2/\pi$.''',
    'blind-review-B/check_kernel.py': r'''Ran in 36 s. The mollified count $I_\varepsilon$ for two great-circle segments crossing at angle $\alpha$: for $\alpha=1.571,\,1.0,\,0.4$ and $\varepsilon=0.02,\,0.01,\,0.005$ it lies between $0.9985$ and $1.0008$; for $\alpha=0.15$ it is $0.9523$ at $\varepsilon=0.02$ and $1.0002$, $1.0003$ at $\varepsilon=0.01,\,0.005$.''',
    'blind-review-B/check_torus.py': r'''Ran in 7 s, on a flat torus with atomic fibre measures, $s=0.1$. Pair count $P_s$ by Monte Carlo against $s^2\iint|\sin|$: $0.004712$ / $0.004753$, $0.001527$ / $0.001531$, $0.003962$ / $0.003908$, $0.003199$ / $0.003203$, all below $\tfrac2\pi s^2=0.006366$.''',
}

# ================================================================ the Audit part of the reader
SECTIONS = []


def section(id, title, *items):
    SECTIONS.append(dict(id=id, title=title, items=list(items)))


def h(text): return ('heading', text)
def cards(*ids): return ('cards', list(ids))
def text(md): return ('text', md.strip())
def plan(heading): return ('plan', heading)        # a part of REPAIR_PLAN.md, verbatim
def sources_table(): return ('sources-table',)     # the summary table of DEPENDENCIES.md, verbatim


section('audit', 'Audit: verdicts and findings',
    text(r'''
An adversarial verification of the draft, dated 2026-12-11, in five files: `AUDIT.md` (the report), `CLAIM_LEDGER.md` (claim by claim), `DEPENDENCIES.md` (external results), `NOVELTY.md` (literature and priority) and `REPAIR_PLAN.md` (corrections). The manuscript itself was not changed. Everything in this part is the audit's; what comes from `AUDIT.md`, which is written in Chinese, is translated without additions.

Each statement of the network carries an **audit badge**: the status that the ledger gives to the claim it states, copied without change. `VERIFIED` is given only when both hold: (a) the auditor reconstructed a complete argument from the hypotheses stated in the manuscript; (b) the statement and hypotheses of every essential external result used were checked at its source. A claim whose own argument was reconstructed but which rests on an external statement the auditor could not open is `NOT CHECKED`. The proofs of external theorems are outside the scope of the audit. A node that no ledger entry is about carries the neutral badge *no ledger entry*; for a cited work or a quoted statement, the check of `DEPENDENCIES.md` is shown separately, in its own words.'''),
    h('Verdicts on the main statements'),
    text(r'''
| Statement | Verdict | Minimal open set blocking `VERIFIED` |
|---|---|---|
| Theorem 1.1 (for generic metrics, closed geodesics are cumulatively equidistributed in $G_1(M)$) | **NOT YET ESTABLISHED** | the open item of Theorem 1.2 (G1); for tori and Klein bottles also [9] (original not opened) |
| — the case $M=S^2,\ \mathbb{RP}^2$ | **VERIFIED** | none (directly from Corollary 6.1 and [11], not through Proposition 3.5) |
| — the part $\chi(M)<0$, $g$ in the residual subset of $\mathcal O$ | **VERIFIED** | none (this is Theorem 1.3) |
| Theorem 1.2 (generic uniqueness on $\mathcal C$) | **NOT YET ESTABLISHED** | gap G1 (Proposition 3.5 cites [6, Thm A] at finite regularity); the locator of [1] not checked |
| Theorem 1.3 (on $\mathcal O$, individual periodic orbit measures approximate Liouville) | **VERIFIED** ($\chi(M)<0$, the only non-vacuous case) | no mathematical open item; for $\chi(M)\ge0$ the statement is vacuous by Hopf's theorem [9]: original not opened, statement confirmed through a lecture note with proof |
| Corollary 6.1 ($S^2$, $\mathbb{RP}^2$, every metric) | **VERIFIED** | — |

No main theorem was judged FALSE AS STATED. The two sub-cases of Theorem 1.1 that are `VERIFIED` are nodes of their own:'''),
    cards('t11-sphere', 't11-interior'),
    h('The gap and the citation error'),
    cards('G1', 'E1'),
    h('Omitted standard arguments'),
    text(r'''
The audit lists eleven places where the draft omits a standard argument (M1–M11). It supplies each of them; they are not gaps. Each finding is attached to the nodes it concerns, and the argument the audit writes out appears on those nodes as a block of its own, after the draft's proof.'''),
    cards('M1', 'M2', 'M3', 'M4', 'M5', 'M6', 'M7', 'M8', 'M9', 'M10', 'M11'),
    h('Why particular caution is needed'),
    text(r'''
Theorem 1.1 implies that, for $C^\infty$-generic Riemannian metrics, the lifts of closed geodesics are dense in the unit tangent bundle. Contreras–Knieper–Mazzucchelli–Schulz (ETDS 2025) and Contreras–Mazzucchelli both call this an open problem in their introductions. The correctness of a 14-page paper that settles an open problem should not rest on this audit alone: at least one expert familiar with [2] (transport twistor space, invariant distributions) and one familiar with [6] (Kupka–Smale geodesic flows) should look over Lemma 3.3, Proposition 3.4 and Proposition 3.5.

A strong consistency check is worth noting: the case of $S^2$ (Corollary 6.1 and Li–Staffa) takes ten lines, each verified independently by the auditor; it already gives density of closed orbits in the unit tangent bundle for generic metrics on the sphere.'''),
    h('Recommended checks by a person'),
    text(r'''
1. Lemma 3.3 and Proposition 3.4: to be looked over by an expert in analytic microlocal analysis or in [2].
2. Proposition 3.5: confirm the regularity class of Theorem A with the authors of [6], or rewrite according to R1.
3. Theorem 4.1 and Corollary 4.2 of [2], and Theorem 1.1 of [11]: re-read the statements against the PDFs. The author of [11] is the reader of this draft and can confirm directly whether it covers nonorientable surfaces.

The source-level confirmations that the repair plan leaves to the author (its Priority 4) are listed with the repairs.'''),
    h('Minimal open set'),
    text(r'''
1. **G1**: whether [6, Thm A] applies to $C^r$ metrics (or rewrite Proposition 3.5 according to R1, citing the $C^\infty$-genericity of Kupka–Smale with twist). Affects Theorem 1.2, and Theorem 1.1 on the part of $\mathcal C$ with $\chi(M)\le0$.
2. **[1]**: the original source (not needed if R1 is adopted). Affects Theorem 1.2.
3. **[9]**: the original paper. Affects only the description of $\mathcal N$ when $\chi(M)=0$ (the statement is confirmed indirectly).

Items 2 and 3 are classical results and are expected to be formalities; item 1 is the only place where something has to be written.'''),
    h('Method'),
    text(r'''
Reconstruction of the architecture → independent reconstruction of the proofs, claim by claim → search for counterexamples → external theorems checked at their sources → review of the points specific to this manuscript (protocols A–J) → search of the literature for novelty → second pass: two independent reviewers, not told the first pass's conclusions, blind-reviewed §2–3 and §4–6 respectively, and the auditor tried to refute the items marked `VERIFIED` in the first pass. Agreement between AI reviewers is not mathematical evidence; it shows only that three independent reconstructions found no error.'''),
    h('Limitations'),
    text(r'''
1. The external literature was obtained through a web page-reading tool, which returns a machine paraphrase of the full text rather than the original. The few statements decisive for the conclusions — Theorem 4.1 and Corollary 4.2 of [2], Theorem A of [6], Propositions B.2 and D.2 of [15] — should be re-read by a person against the PDFs.
2. Bonahon 1988, Anosov 1983, Hopf 1948 and Hörmander's monograph could not be opened. Bonahon's two facts were checked instead in an English translation of Bonahon's 1986 paper; the statement of Hopf's theorem was confirmed through a lecture note with proof; Hörmander's theorems were checked through [15]'s account of them; Anosov's locator was not checked. In each case the report says what was actually read.
3. The numerical experiments (the scripts in `audit/scripts/`) are corroboration only and are used in no proof.'''),
    h('Scope actually audited'),
    text(r'''
- **Reconstructed in full:** all numbered statements and proofs of §2–§6 and the necessary unnumbered claims in the proofs (the list is `CLAIM_LEDGER.md`).
- **External results whose statements were checked, proofs not audited:** [2], [4], [5], [6], [7], [8], [10], [11], [12], [13], [14], [15], [16].
- **Could not be checked:** the originals of [1], [3] (1988) and [9]; Hörmander's monograph; the last 30 % or so of the arXiv version of [6]; whether the Weyl law and the Chodosh–Mantoulidis theorem on which [11] relies apply to nonorientable surfaces; Theorem 2.5 of Contreras–Paternain; journal volume and pages of [6] and [11].
- **Not done:** no formal verification; no reading of the external PDFs by a person; no consultation of experts.

No positive conclusion was forced, and no negative one.'''),
    h('The second pass'),
    text(r'''
Disagreements and additions, item by item:

| # | Item | First pass | Blind review | Resolution |
|---|---|---|---|---|
| 1 | Verdict on Theorem 1.3 | `NOT CHECKED` (the original of [3] could not be opened) | B: `VERIFIED` (conditional on standard external theorems); points out that the same statements are Propositions 4.4 and 4.5 of Bonahon 1986 | the auditor read the English translation and confirmed both statements; changed to `VERIFIED` ($\chi<0$) |
| 2 | Locator of [13, Prop. A.1] | confirmed on the publisher's page that the published version has this appendix proposition | B: could not confirm (the arXiv version has no appendix) | the publisher's page prevails; the fact itself is a classical result of Green (1954) |
| 3 | Scope of G1 | branches not distinguished | A: only the hyperbolic branch is affected; in the elliptic branch the homoclinics come from twist-map theory | adopted (G1) |
| 4 | Unique continuation in Proposition 3.4 | relies on [15, Prop. D.2], that is Hörmander's Theorem 8.5.6′ | A: an elementary alternative (a fibre Herglotz function constant on an arc is constant; then the flow saturation and Hopf–Rinow) | checked by the auditor; this step no longer depends on unique continuation for analytic wavefront sets |
| 5 | Dropping $R$-invariance | only noted that the endpoint equation at $k=0$ fails | A: the KAM-set example; uniqueness fails on a nonempty open subset of $\mathcal C$ | checked, holds |
| 6 | Explicit examples | built with the Abel equation (needs numerical solution) | A: the closed form $\rho_a$; Liouville tori | $\rho_a$ checked by hand; the Liouville-torus example not recomputed by the auditor |
| 7 | Testability of Proposition 3.4 | not mentioned | A: no computable example satisfies its hypotheses; only checks at the level of the proof | agreed; recorded as a limitation |
| 8 | Locators of Whitney and Anosov | Whitney checked in an OCR copy; Anosov not checked | A: neither checked; a second-hand confirmation, through a preprint of Contreras–Paternain, that the bumpy theorem is stated for $2\le r\le\infty$ | Whitney as in the first pass; one second-hand confirmation of the statement of the bumpy theorem; Anosov's numbering still not checked |
| 9 | Omitted standard arguments | M1–M8 | A and B add M9–M11 | merged |
| 10 | Role of nondegeneracy | treated as an input of Proposition 5.3 | B: Proposition 5.3 needs only uniqueness (Danskin's envelope theorem); nondegeneracy is used only for the openness of $E_k$ | agreed; no effect on the conclusion |

None of the disagreements concerns whether a mathematical assertion holds; they concern whether external sources could be confirmed, how finely the scope of the gap is drawn, and supplementary arguments.

The attempt to refute the first pass's own `VERIFIED` items found no added hypothesis: the reconstruction of Lemma 3.1 uses only $F\in\mathcal D'(SM)$, $XF=0$, $F_0\equiv1$, $F_1=0$; for Lemma 3.3 the estimate for small $|\xi|$, the uniformity of the constants in $N$ and the correspondence between $\xi(V)$ and $\xi_\theta$ were re-checked; Proposition 3.4 uses two facts the manuscript does not write — the analytic stable-manifold theorem and the analyticity of $u$ on the flow saturation — both standard; for Proposition 4.3 the uniqueness of the lifted crossing in (4.10) and "endpoints alternate ⇔ actual crossing" were re-checked; for Proposition 5.3 the order of the quantifiers was re-checked.'''),
)

section('audit-repairs', 'Audit: repair plan',
    text(r'''
The repair plan orders its items by how much they matter for the main theorems. Each is tagged LOCAL (a repair inside one proof or one sentence; the statements of Theorems 1.1–1.3 unchanged), WEAKENS (would force a weaker main theorem) or INVALIDATES (would remove a main theorem). No WEAKENS or INVALIDATES item was found. The plan describes what to change; the manuscript itself was not edited. The text of each item below is the plan's own.'''),
    h('Priority 1 — needed before Theorem 1.2, hence Theorem 1.1, can be called proved'),
    cards('R1'),
    h('Priority 2 — rigour of exposition in the critical lemmas'),
    cards('R2', 'R3', 'R4', 'R5'),
    h('Priority 3 — literature and bibliography'),
    cards('R6', 'R7', 'R8', 'R9'),
    h('Priority 4 — source-level confirmations the author should do personally'),
    plan('Priority 4'),
    h('Priority 5 — optional improvements'),
    plan('Priority 5'),
    h('What would change the verdict'),
    plan('What would change the verdict'),
)

section('audit-examples', 'Audit: examples and counterexample tests',
    text(r'''
The audit tested the claims on explicit examples and by removing hypotheses one at a time. Each test is a node attached to the claims it tests, and says which script, if any, checked it numerically. The scripts were run once more for this network; the summary of each run is on the example it belongs to. Numerical experiments were sanity checks only; none is used as a proof. Not finding a counterexample does not prove correctness.'''),
    h('Explicit examples'),
    cards('ex-torus-of-revolution', 'ex-torus-closed-form', 'ex-liouville-tori', 'ex-flat-torus', 'ex-round-sphere', 'ex-sphere-of-revolution', 'ex-hyperbolic', 'ex-atomic-fibres'),
    h('Removing hypotheses'),
    cards('ex-drop-flip', 'ex-drop-base-density', 'ex-prop-3-4-hypotheses', 'ex-degenerate'),
    h('Constants and identities'),
    cards('ex-constants'),
)

section('audit-sources', 'Audit: sources',
    text(r'''
What `DEPENDENCIES.md` found for each work the draft cites; the same verdict is on the work's entry in the References and on each statement quoted from it. "CHECKED" there means that the numbered statement exists at the cited location and that its hypotheses and conclusion are as reported; it does not mean that the proof of the external theorem was audited. "NOT CHECKED" means the original could not be opened; secondary evidence does not upgrade the status.'''),
    sources_table(),
    h('Where the audit read in place of the cited source'),
    cards('ref-bonahon-1986', 'ref-howard', 'ref-hormander', 'ref-green-1954'),
    h('Sources named for repair R1'),
    cards('ref-contreras-paternain', 'ref-contreras-mazzucchelli'),
    h('Cited by the audit on the open problem'),
    cards('ref-contreras-mazzucchelli-c2'),
    h('Works the audit recommends citing'),
    cards('ref-de-rosa-halavati', 'ref-rhrhw', 'ref-flaminio-1992', 'ref-kkw-1991'),
)

# ---------------------------------------------------------------- the corrections (comparison of 2026-12-12, judged; see the report)
corrected('step-2-3', 'expansion', r"jj'(w^2)r'", r"jj'(w^2)'",
          "Garbled prime: $2jj'ww'=jj'(w^2)'$ (ledger C2.1d: one integration by parts using $j''+Kj=0$).")
corrected('step-2-3', 'expansion', r"\bigl((j')^2+jj'r'\bigr)", r"\bigl((j')^2+jj''\bigr)",
          "Garbled prime: the integration by parts gives $-\\int\\bigl((j')^2+jj''\\bigr)w^2$ (ledger C2.1d).")
corrected('step-2-3', 'expansion', r"\int jj'r'w^2", r"\int jj''w^2",
          "Garbled prime: $\\int(b')^2=\\int j^2(w')^2-\\int jj''w^2$, then $j''=-Kj$ (ledger C2.1d).")
corrected('def-p', 'statement', 'It is a compact convex set.', 'It is a compact set.',
          'The draft (p. 3) calls $\\mathcal P_g$ "the compact set"; convexity is in neither the draft nor the audit (ledger C2.1b: compactness).')
corrected('def-p', 'where', 'p. 2, (1.4)', 'p. 2, (1.4); p. 3',
          'The name $\\mathcal P_g$ and its compactness first appear on p. 3, §2.1.')
corrected('lem-3-3', 'expansion', r"$j'r'+K_g(\gamma_z(t))j=0$", r"$j''+K_g(\gamma_z(t))j=0$",
          "Garbled prime: the draft's proof of Lemma 3.3 (p. 5) has $j''+K_g(\\gamma_z(t))j=0$.")
corrected('prop-3-5', 'expansion', 'elliptic orbit [6, Thm A]', 'elliptic orbit [6, Introduction]',
          'The genericity of Kupka–Smale with twist is in the Introduction of [6], attributed there to Contreras–Paternain, not in its Theorem A (ledger C2.3b; DEPENDENCIES.md [6]).')
corrected('prop-3-5', 'expansion', '(both persist on a fixed compact time interval)',
          '(the orbit by nondegeneracy; the strict index inequality on a fixed compact time interval)',
          'The orbit continues because it is nondegenerate; only the strict index inequality persists because it lives on a fixed compact time interval (draft p. 3; ledger P3.5).')
corrected('prop-3-4', 'expansion', 'take the limit: $u=c$ on every such arc.', 'take the limit: $u=c$ at every point of such an arc lying in the analytic region.',
          'Outside the analytic region $u$ is only a distribution; the ledger (P3.4) limits the conclusion to the points of $W^u(\\Gamma)$ in the analytic region.')
corrected('step-double-cover', 'where', 'p. 5, p. 6–7, p. 7', 'p. 5, pp. 6–7, pp. 12–13',
          'The reduction to the orientation cover is made in the proofs of Lemma 3.1 (p. 5) and Proposition 3.5 (pp. 6–7), for Hopf’s theorem (p. 12) and in the proof of Corollary 6.1 (p. 13).')
corrected('step-3-1', 'where', 'p. 4–5, (3.1)', 'p. 4, (3.1)',
          'Everything in this node is on p. 4 of the draft.')
corrected('step-4-1', 'expansion', 'one downstairs domain is covered by two upstairs', 'one upstairs fundamental domain is two copies of a downstairs one',
          'The covering was the wrong way round: $\\pi_1(\\widehat M)$ has index 2, so a fundamental domain upstairs is two copies of one downstairs (ledger C4b).')
corrected('step-lines', 'expansion',
          'Two distinct minimizing lines meeting twice would give two minimizing segments between the same points, which, with uniform divergence of distinct rays from a point [13, Prop. A.1], is impossible.',
          r'Two distinct lines meeting twice would give two geodesics between the same two points of $\widetilde M$, which is impossible because the geodesic between two points of $\widetilde M$ is unique.',
          '"Meet at most once" follows from the uniqueness of the geodesic between two points of $\\widetilde M$; divergence of rays [13, Prop. A.1] is used only for a crossing with a shared endpoint (ledger C4.1a).')
corrected('step-lines', 'expansion', 'lines whose endpoints do not alternate and met once would have to meet a second time.',
          'conversely, a crossing of lines with a shared endpoint would give two rays from one point with the same endpoint, contradicting the divergence of rays [13, Prop. A.1], and a crossing of lines with unlinked distinct endpoints would force a second intersection.',
          'The converse missed the case of a shared endpoint, the one that needs [13] (ledger C4.1a).')
corrected('lem-5-2', 'expansion', 'and reversal is identified for unoriented classes.',
          'and it fixes the orientation, since a deck transformation cannot conjugate a hyperbolic element to its inverse (it would fix a point of the axis); reversal is identified only for unoriented classes.',
          'For an oriented class the ledger (L5.2) excludes reversal and gives the reason.')
corrected('lem-5-2', 'expansion', r'on the trace $f=df=0$ and $\Delta_gf=-\chi$', r'on the trace $f=df=0$, and $\Delta_gf=-\chi$ on the arc',
          'The draft (p. 11): "On the entire trace $f=df=0$, and $\\Delta_g f=-\\chi$ on the chosen arc" (also ledger L5.2).')
corrected('step-5-4', 'expansion', '(and its nonorientable form (4.1))', r'(and its nonorientable form $(w_n/2)c_n\to C$ via the orientation cover)',
          '(4.1) is the identity $i_{\\widehat M}(J\\alpha,J\\beta)=2i_M(\\alpha,\\beta)$; the nonorientable density statement is $(w_n/2)c_n\\to C$ (draft p. 7).')
corrected('step-hopf-empty', 'where', 'p. 12–13', 'p. 12',
          'The whole paragraph is on p. 12 of the draft.')
corrected('w12-finsler', 'statement',
          'The reversible Finsler result of [12] extends to all even functions on the unit cotangent bundle; this is genericity among Finsler metrics, not within Riemannian metrics.',
          'The draft attributes to [12, the paragraph following Theorem 1.2] the explicit observation that the reversible Finsler result of [12] extends to all even functions on the unit cotangent bundle, and adds that this supplies no genericity within Riemannian metrics.',
          'The node stated as a fact of [12] what is the draft’s attribution (p. 2); the audit did not find the passage in the cited version (finding E1).')
corrected('w6-thmA', 'label', '[6] Theorem A', 'Kupka–Smale and twist generic',
          'The statement is the genericity statement of the Introduction of [6], attributed there to Contreras–Paternain; Theorem A of [6] is the homoclinic statement (ledger C2.3b, C2.3d; DEPENDENCIES.md [6]).')
corrected('w6-thmA', 'statement', ' (all closed orbits hyperbolic or elliptic and nondegenerate, all stable and unstable manifolds of hyperbolic orbits transverse)', '',
          'The parenthesis was a definition of Kupka–Smale that the draft does not give (p. 3: "is Kupka–Smale"), and weaker than the one [6] uses (DEPENDENCIES.md [6]: multipliers of every periodic orbit not roots of unity).')
corrected('w6-homoclinic', 'statement', 'Kupka–Smale metric on a closed oriented surface', 'Kupka–Smale metric on a closed surface',
          'The draft (p. 3) says "a Kupka–Smale surface metric"; Theorem A of [6] is for closed surfaces, the nonorientable ones through a double cover (DEPENDENCIES.md [6]).')
corrected('w15-b2', 'statement',
          r"Let $u_N=\chi_Nu$ for cutoffs equal to $1$ near $z_0$, with a common support and $|\partial^\alpha\chi_N|\le C(CN)^{|\alpha|}$ for $|\alpha|\le N$, so that $\{u_N\}$ is bounded in $\mathcal E'$.",
          r"Let $\{u_N\}$ be a bounded sequence in $\mathcal E'$ with $u_N=u$ on a neighbourhood of $z_0$ (one may take $u_N=\chi_Nu$ with Ehrenpreis-type cutoffs).",
          'The derivative bounds do not make $\\{\\chi_Nu\\}$ bounded in $\\mathcal E\'$; [15, Prop. B.2] asks for a bounded sequence equal to $u$ near the point (DEPENDENCIES.md [15]), and the draft proves boundedness separately (proof of Lemma 3.3).')
corrected('w8-sec23', 'statement', 'For an invariant measure with uniform base projection', 'For an invariant, reversal-symmetric measure with uniform base projection',
          'Without reversal symmetry the mode-0 equation $\\eta_-\\mu_1=0$ need not hold (ledger C2.2d), and [8] symmetrizes (DEPENDENCIES.md [8]).')
corrected('w7-spec', 'statement', ', which have Liouville measure zero.', '.',
          'In the draft (p. 2) "These strips have Liouville measure zero" is a sentence of its own that cites nothing; it is part of the claim I-g, carried by its own node.')
corrected('w11-thm11', 'statement', r"\quad(f\in C(M)).$$", r"\quad(f\in C^\infty(M)),$$ hence, by density and bounded mass, for all $f\in C(M)$.",
          '[11, Theorem 1.1] is stated for $f\\in C^\\infty(M)$; the extension to continuous $f$ is by density and bounded mass (DEPENDENCIES.md [11]; ledger C3.2).')
corrected('w2-cor42', 'statement', r"If $u\in\mathcal D'(SM)$ satisfies", r"On a closed oriented surface, if $u\in\mathcal D'(SM)$ satisfies",
          'The draft quotes [2] under "Suppose for the moment that $M$ is oriented" (p. 3); the setting of [2] is a closed oriented surface (DEPENDENCIES.md [2]).')

supplies('w15-wf', 'What [15] states', r'''
The manuscript attributes "the characterization of analytic singular support" to "[15, Section 2.3 and Appendix C]"; only the direction "empty $\mathrm{WF}_a$ ⇒ analytic" is stated (in §2.3), which is the direction used. Appendix C statements carry no numbers. (DEPENDENCIES.md, [15].)''')
