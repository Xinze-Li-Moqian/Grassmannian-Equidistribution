"""audit/MAPPING.md: every claim id of the ledger against the nodes of data.json, and every node against the ledger.

Written by build_data.py from what it has just assembled, so the file cannot fall out of step with the data. The correspondence
itself is audit.py's LEDGER; this module only lays it out, checks the edge paths it quotes, and counts.
"""
import collections, re

ORDER = ['VERIFIED', 'GAP', 'ERROR', 'NOT CHECKED']
KINDS = ['theorem', 'proposition', 'lemma', 'corollary', 'remark', 'definition', 'step', 'cited', 'standard', 'work',
         'finding', 'repair', 'example']
ADDED_BY_AUDIT = ('finding', 'repair', 'example')

# Each immediate dependency in a "Dep." line of the ledger, and the chain of edges of data.json that realizes it.
DEP_PATHS = [
    ('T1.1', 'T1.2', [['thm-1-1', 'thm-1-2']]),
    ('T1.1', 'T1.3', [['thm-1-1', 'thm-1-3']]),
    ('T1.1', '[11]', [['thm-1-1', 'w11-thm11']]),
    ('T1.1', 'C6a', [['thm-1-1', 'step-hopf-empty', 'w9-hopf']]),
    ('T1.1', 'C6b', [['thm-1-1', 'step-indiv-cum']]),
    ('T1.2', 'P3.5', [['thm-1-2', 'prop-3-5']]),
    ('T1.2', 'C2.1b', [['thm-1-2', 'step-bn-closed', 'step-2-1'], ['thm-1-2', 'def-p']]),
    ('T1.3', 'P5.3', [['thm-1-3', 'prop-5-3']]),
    ('T1.3', 'L5.2', [['thm-1-3', 'lem-5-2']]),
    ('L3.1', 'C2.2b', [['lem-3-1', 'w2-cor42']]),
    ('L3.1', 'C2.2d', [['lem-3-1', 'def-u']]),
    ('L3.1', 'C2.1d', [['lem-3-1', 'step-2-3']]),
    ('L3.3', 'C2.3e', [['lem-3-3', 'w15-b2'], ['lem-3-3', 'w15-wf']]),
    ('L3.3', 'C2.1d', [['lem-3-3', 'step-2-3']]),
    ('P3.4', 'L3.3', [['prop-3-4', 'lem-3-3']]),
    ('P3.4', 'C2.3f', [['prop-3-4', 'w15-d2']]),
    ('P3.5', 'C3.2', [['prop-3-5', 'cor-3-2']]),
    ('P3.5', '[11]', [['prop-3-5', 'w11-thm11']]),
    ('P3.5', 'C2.3a', [['prop-3-5', 'w1-bumpy']]),
    ('P3.5', 'C2.3b', [['prop-3-5', 'w6-thmA']]),
    ('P3.5', 'C2.3c', [['prop-3-5', 'w6-accum']]),
    ('P3.5', 'C2.3d', [['prop-3-5', 'w6-homoclinic']]),
    ('P3.5', '[16]', [['prop-3-5', 'w16-thm1'], ['prop-3-5', 'w16-thm2']]),
    ('P3.5', 'P3.4', [['prop-3-5', 'prop-3-4']]),
    ('P5.3', 'C4a', [['prop-5-3', 'step-5-4', 'w3-currents']]),
    ('P5.3', 'C4.1c', [['prop-5-3', 'step-5-4', 'def-lg'], ['prop-5-3', 'step-5-9', 'def-c-nu']]),
    ('P5.3', 'L4.1', [['prop-5-3', 'lem-4-1']]),
    ('P5.3', 'L4.2', [['prop-5-3', 'step-5-7', 'lem-4-2']]),
    ('P5.3', 'P4.3', [['prop-5-3', 'prop-4-3']]),
    ('P5.3', 'L5.1', [['prop-5-3', 'step-5-6', 'lem-5-1']]),
    ('P5.3', 'L5.2', [['prop-5-3', 'step-5-8', 'step-5-3', 'lem-5-2']]),
    ('P5.3', 'C5a', [['prop-5-3', 'step-5-8', 'step-5-3']]),
    ('P5.3', 'C2.1b', [['prop-5-3', 'step-2-1']]),
]
# Each line of the ledger's "Dependency graph (essential edges only)".
GRAPH_PATHS = [
    ('[2] BLP Cor 4.2 ──► L3.1', [['lem-3-1', 'w2-cor42']]),
    ('L3.1 ──► C3.2', [['cor-3-2', 'lem-3-1']]),
    ('C3.2, [11], [1], [6], [16] ──► P3.5', [['prop-3-5', 'cor-3-2'], ['prop-3-5', 'w11-thm11'], ['prop-3-5', 'w1-bumpy'],
                                             ['prop-3-5', 'w6-thmA'], ['prop-3-5', 'w6-accum'], ['prop-3-5', 'w6-homoclinic'],
                                             ['prop-3-5', 'w16-thm1'], ['prop-3-5', 'w16-thm2']]),
    ('[15]/Hörmander ──► L3.3 ──► P3.4 ──► P3.5', [['lem-3-3', 'w15-b2'], ['lem-3-3', 'w15-wf'], ['prop-3-4', 'lem-3-3'], ['prop-3-5', 'prop-3-4']]),
    ('P3.5 ──► T1.2 ──► T1.1', [['thm-1-2', 'prop-3-5'], ['thm-1-1', 'thm-1-2']]),
    ('[3] Bonahon ──► §4 currents', [['def-current', 'w3-currents'], ['step-4-1', 'w3-currents']]),
    ('no-conj-pt geometry ([5],[13]) ──► L4.1, L4.2, P4.3', [['step-lines', 'w5-cor25'], ['step-lines', 'w5-prop26'], ['step-lines', 'w13-a1'],
                                                             ['lem-4-1', 'step-lines'], ['lem-4-2', 'step-lines'], ['prop-4-3', 'step-4-10', 'step-lines']]),
    ('§4 currents ──► L4.1, L4.2, P4.3', [['lem-4-1', 'def-c-nu', 'def-current'], ['lem-4-2', 'def-lg', 'def-c-nu'], ['prop-4-3', 'def-c-nu']]),
    ('L4.1, L4.2, P4.3 ──► P5.3', [['prop-5-3', 'lem-4-1'], ['prop-5-3', 'step-5-7', 'lem-4-2'], ['prop-5-3', 'prop-4-3']]),
    ('L5.1 ──► L5.2 ──► (5.3) ──► P5.3', [['lem-5-2', 'lem-5-1'], ['step-5-3', 'lem-5-2'], ['prop-5-3', 'step-5-8', 'step-5-3']]),
    ('P5.3 ──► T1.3 ──► T1.1', [['thm-1-3', 'prop-5-3'], ['thm-1-1', 'thm-1-3']]),
    ('[9] Hopf ──► §6 (χ ≥ 0) ──► T1.1', [['step-hopf-empty', 'w9-hopf'], ['thm-1-1', 'step-hopf-empty']]),
    ('[11] Li–Staffa ──► T1.1', [['thm-1-1', 'w11-thm11']]),
    ('[2] BLP Lemma 5.2 ──► C6.1', [['cor-6-1', 'w2-lem52']]),
]
# Edges of data.json that are finer than, or outside, the ledger's dependencies.
NOT_DEPENDENCIES = [
    ('def-u', 'w8-sec23', 'The draft only remarks that the construction "also appears in [8, Section 2.3]". This edge is what makes [8] reachable from `thm-1-2`.'),
    ('rem-6-2', 'prop-4-3', 'Remark 6.2 mentions Proposition 4.3; nothing in it is deduced from the proposition.'),
]
# What the ledger says about the nodes that carry no entry of their own.
SAYS = {
    'w2-fourier': 'C2.2a: the derived mode equations "match [2, §2]".',
    'w2-lem52': 'C6.1: "Source [2, Lemma 5.2] confirmed, including the remark that positive curvature is not used." Also the source of I-f.',
    'w5-cor25': 'C4.1a: "Sources. [5, Cor. 2.5, Prop. 2.6], [13, Prop. A.1] confirmed."',
    'w5-prop26': 'C4.1a: the same sentence.',
    'w5-liouville': 'C4.1c: the normalisations are "consistent with … [5, Def. 4.2, Prop. 4.4]".',
    'w7-spec': 'I-g: "cited items exist; the lifting step is asserted, not proved". The claim I-g is `NOT CHECKED`; the cited items themselves are not.',
    'w8-sec23': 'Not named in the ledger.',
    'w13-a1': 'C4.1a: the same sentence as `w5-cor25`; the evidence uses "divergence of rays (Green; [13, Prop. A.1])".',
    'w16-thm1': 'P3.5: Dep. "[16]"; the bullet on Whitney is marked ✔. P3.5 itself is `GAP` (G1), for another step.',
    'w16-thm2': 'P3.5: as `w16-thm1`.',
}


def write(paper, LEDGER, A, path):
    nodes = paper['nodes']
    BY = {n['id']: n for n in nodes}
    ledger_ids = list(LEDGER)
    carried = collections.defaultdict(list)
    named = collections.defaultdict(list)
    for lid, e in A.LEDGER.items():
        for nid, role, share in e['carriers']: carried[nid].append((lid, role, share))
        for nid, what in e['inputs']: named[nid].append((lid, what))
    for n in nodes:
        if n.get('case'): carried[n['id']].append((n['case'][0], 'case', 'sub-case'))

    def out(n):
        return n['about'] + n['uses'] + ([n['work']] if n.get('work') else []) + [r['id'] for r in n['read_at']]

    def closure(nid, kinds=None):
        seen, todo = set(), [nid]
        while todo:
            x = todo.pop()
            for y in BY[x]['about'] + BY[x]['uses'] + ([BY[x]['work']] if BY[x].get('work') else []):
                if y not in seen: seen.add(y); todo.append(y)
        return seen

    def works(nid):
        return sorted((x for x in closure(nid) if BY[x]['kind'] == 'work' and re.fullmatch(r'w\d+', x)), key=lambda x: int(x[1:]))

    for _, _, paths in DEP_PATHS:
        for p in paths:
            for a, b in zip(p, p[1:]): assert b in out(BY[a]), (a, b)
    for _, paths in GRAPH_PATHS:
        for p in paths:
            for a, b in zip(p, p[1:]): assert b in out(BY[a]), (a, b)
    for a, b, _ in NOT_DEPENDENCIES: assert b in out(BY[a]), (a, b)
    assert 'thm-1-3' not in closure('thm-1-2') and 'thm-1-2' not in closure('thm-1-3')
    assert 'prop-5-3' not in closure('thm-1-2') and 'prop-3-5' not in closure('thm-1-3')
    assert 'cor-6-1' in closure('t11-sphere') and 'cor-6-1' not in closure('thm-1-1')

    def c(x): return f'`{x}`'
    def cell(s): return s.replace('|', '\\|').replace('\n', ' ')
    def chain(p): return ' → '.join(c(x) for x in p)
    def rel(lid):
        k = len(A.LEDGER[lid]['carriers'])
        r = 'no node' if k == 0 else 'one-to-one' if k == 1 else 'one-to-many'
        shared = [nid for nid, _, _ in A.LEDGER[lid]['carriers'] if len({x[0] for x in carried[nid] if x[1] != 'case'}) > 1]
        return r, shared

    W = []
    w = W.append
    w('# MAPPING.md — ledger claims ↔ network nodes')
    w('')
    w('Every claim id of `audit/CLAIM_LEDGER.md` (audit of 2026-12-11) against the nodes of `source/data.json`, and every node against the ledger. '
      '`source/build_data.py` writes this file each time it assembles the data, from the correspondence in `source/audit.py`; '
      'statuses and ledger texts are read from the ledger itself, and every edge path quoted in section E is checked to exist. Do not edit it by hand.')
    w('')
    w(f"The network has {len(nodes)} nodes. Its numbered statements are in the draft's own words, transcribed from `paper/draft.pdf` (`source/draft/`); "
      "the other statements of the draft are in the words of the extraction of 2026-12-11 (`source/extraction.py`), corrected against the audit where they were wrong; "
      "the findings, repairs, examples and sources are the audit's (`source/audit.py`).")
    w('')
    w('## Conventions')
    w('')
    w('**Role of a node in a ledger entry.** `claim`: the node states the ledger claim, or a named fragment of it. '
      '`proof`: the entry audits the proof of the node (T1.2-proof, T1.3-proof, C6b). '
      '`step`: a step of the claim\'s own argument that the extraction made into a node; the ledger audits it inside this entry. '
      '`input`: the entry names the node as something the claim uses (a quoted source, a standard fact, a definition) without auditing it. '
      '`case`: the node states one of the sub-cases that the entry lists with a status of its own ("Sub-cases with no open item").')
    w('')
    w('**Relation.** Counted over the nodes with role `claim`, `proof` or `step`: *one-to-one*, *one-to-many*, *no node*. '
      'A node that carries more than one ledger id is *shared* (many-to-one).')
    w('')
    w('**Status of a node** (the audit badge). The status of the ledger entry the node carries as `claim`, `proof` or `step`, copied verbatim, '
      'unless `audit/REAUDIT.md` changes it (section F lists every such change); `input` transfers none. '
      'Two nodes carry entries with different statuses (`thm-1-1`: T1.1 and C6b; `thm-1-2`: T1.2 and T1.2-proof); there the entry about the statement decides. '
      'A node that carries no entry has no ledger status (badge *no ledger entry*); section D says why for each. '
      'For works and quoted statements, the check of `DEPENDENCIES.md` is shown separately in its own words (CHECKED, NOT CHECKED, NOT FOUND) and is never turned into a ledger status. '
      'Findings, repairs and examples are the audit\'s own material and have no ledger status.')
    w('')

    w('## A. Ledger → nodes')
    w('')
    w(f'One line per ledger id, in the order of the ledger ({len(ledger_ids)} ids).')
    w('')
    w('| Ledger id | Status (ledger text) | Relation | Nodes carrying the entry | Nodes named as input |')
    w('|---|---|---|---|---|')
    for lid in ledger_ids:
        r, shared = rel(lid)
        if shared: r += '; shared: ' + ', '.join(c(x) for x in shared)
        car = '; '.join(f'{c(nid)} ({role}{": " + share if share else ""})' for nid, role, share in A.LEDGER[lid]['carriers']) or '—'
        inp = '; '.join(f'{c(nid)} ({what})' for nid, what in A.LEDGER[lid]['inputs']) or '—'
        w(f'| {lid} | {cell(LEDGER[lid]["status"])} | {r} | {cell(car)} | {cell(inp)} |')
    w('')
    w('Remarks.')
    w('')
    w('1. **C2.3b, C2.3c, C6a, C6b.** The extraction had already split the paragraph of §2.3 on [6] into three nodes: C2.3b is `w6-thmA`, C2.3c `w6-accum`, C2.3d `w6-homoclinic`. '
      'C6a is carried by `w9-hopf` (Hopf\'s theorem) and `step-hopf-empty` (the deductions); C6b by the proof of `thm-1-1` and `step-indiv-cum`.')
    w('2. **The claims of §1.1.** I-a to I-e and I-h are attributions: each attributed statement is a quoted node, which carries the entry. I-f is Corollary 6.1. '
      'I-g had no node; it is now `step-no-focal`. The extraction\'s paraphrase of §1.1 as one node (`rem-relation`) is gone: §1.1 is in the reader in the draft\'s own words, with each attribution linked.')
    w('3. **Entries on proofs.** T1.2-proof, T1.3-proof and C6b are carried by the proof of a theorem node, next to the entry on its statement.')
    w('4. **Sources.** A quoted statement carries a status only where the ledger has an entry for the quotation itself (C2.2b, C2.3a–f, C4a, C6a, I-a to I-e, I-h). '
      'Where an entry on the manuscript\'s own claim says its sources were confirmed (C2.2a, C4.1a, C4.1c, C6.1), the source nodes are inputs; section D quotes what the ledger says.')
    w('')

    w('## B. Ledger content without an id')
    w('')
    w('**Sub-cases of T1.1.** The entry T1.1 marks two sub-cases `VERIFIED` ("Sub-cases with no open item"). Each is a node attached to `thm-1-1`:')
    w('')
    for nid in ('t11-sphere', 't11-interior'):
        n = BY[nid]
        w(f'- {c(nid)} — {n["title"]}; uses {", ".join(c(x) for x in n["uses"])}.')
    w('')
    w('**Counterexample tests (Phase III).** The ledger\'s table "Counterexample tests carried out" has eleven rows; each is an example node, attached to the claims it tests. '
      'Two more example nodes hold what `AUDIT.md` §4 and §8.2 add: the hypotheses of Proposition 3.4, and the constants checked by several scripts.')
    w('')
    w('| Example node | Ledger row | Attached to | Scripts |')
    w('|---|---|---|---|')
    for n in nodes:
        if n['kind'] != 'example': continue
        w(f'| {c(n["id"])} | {cell(n.get("row") or "— (AUDIT.md §4, §8.2)")} | {", ".join(c(x) for x in n["about"])} | '
          f'{", ".join(c(s) for s in n.get("scripts", [])) or "none"} |')
    w('')
    w('The second-pass table of the ledger adds no claim; its content is with the entries it concerns.')
    w('')

    w('## C. Nodes → ledger')
    w('')
    w(f'All {len(nodes)} nodes, by kind, in reading order. "Carries": the entries the node carries, with role. "Named in": the entries that name it as input.')
    w('')
    status_of = {n['id']: n['audit']['status'] for n in nodes}
    for kind in KINDS:
        grp = [n for n in nodes if n['kind'] == kind]
        if not grp: continue
        w(f'### {kind} ({len(grp)})')
        w('')
        w('| Node | Where | Carries | Named in | Status |')
        w('|---|---|---|---|---|')
        for n in grp:
            car = '; '.join(f'{lid} ({role}{": " + share if share else ""})' for lid, role, share in carried.get(n['id'], [])) or '—'
            nam = ', '.join(sorted({lid for lid, _ in named.get(n['id'], [])}, key=ledger_ids.index)) or '—'
            st = status_of[n['id']]
            w(f'| {c(n["id"])} | {cell(n.get("where") or "")} | {cell(car)} | {nam} | {"`" + st + "`" if st else "—"} |')
        w('')

    none = [n for n in nodes if not status_of[n['id']] and n['source'] != 'repair']
    by_repair = [n for n in nodes if n['source'] == 'repair']
    assert all(not status_of[n['id']] for n in by_repair)
    w('## D. Nodes with no ledger entry')
    w('')
    w(f'{len(none) + len(by_repair)} nodes carry no ledger entry: {len(none)} of the draft, the extraction and the audit, and {len(by_repair)} added by the repairs. '
      'None of them states a claim the ledger lists.')
    w('')
    grp = [n for n in none if n['kind'] == 'work' and re.fullmatch(r'w\d+', n['id'])]
    w(f'**Entries of the draft\'s bibliography ({len(grp)}).** The ledger has no entry for a reference as such; `DEPENDENCIES.md` checks each, and its status line is quoted.')
    w('')
    w('| Node | Reference | DEPENDENCIES.md, status line |')
    w('|---|---|---|')
    for n in grp:
        w(f'| {c(n["id"])} | {cell(n["label"])} | {cell(n["audit"]["sources"]["text"])} |')
    w('')
    grp = [n for n in none if n['kind'] == 'cited']
    assert set(SAYS) == {n['id'] for n in grp}, set(SAYS) ^ {n['id'] for n in grp}
    w(f'**Quoted statements without an entry of their own ({len(grp)}).**')
    w('')
    w('| Node | Locator in the draft | What the ledger says | DEPENDENCIES.md on the reference |')
    w('|---|---|---|---|')
    for n in grp:
        s = n['audit']['sources']
        w(f'| {c(n["id"])} | {cell(n["where"])} | {cell(SAYS[n["id"]])} | [{s["ref"]}]: {cell(s["text"])} |')
    w('')
    for kind, head in (('definition', 'Definitions'), ('standard', 'Standard facts'), ('step', 'Steps')):
        grp = [n for n in none if n['kind'] == kind]
        if not grp: continue
        w(f'**{head} ({len(grp)}).** They fix notation or are standard; the entries that use them are named.')
        w('')
        for n in grp:
            nam = ', '.join(sorted({lid for lid, _ in named.get(n['id'], [])}, key=ledger_ids.index)) or 'not named'
            unc = f' DEPENDENCIES.md: "{n["audit"]["uncited"]["comment"]}"' if n['audit']['uncited'] else ''
            w(f'- {c(n["id"])} ({cell(n["label"])}): {nam}.{unc}')
        w('')
    grp = [n for n in none if n['kind'] in ADDED_BY_AUDIT or (n['kind'] == 'work' and not re.fullmatch(r'w\d+', n['id']))]
    w(f'**Added by the audit ({len(grp)}).** Findings, repairs, examples, and the sources the audit read or recommends: the audit\'s own material, which no ledger entry is about.')
    w('')
    w(', '.join(c(n['id']) for n in grp) + '.')
    w('')
    rest = [n for n in none if n not in grp and n['kind'] not in ('definition', 'standard', 'step', 'cited') and not (n['kind'] == 'work')]
    assert not rest, [n['id'] for n in rest]
    w(f'**Added by the repairs ({len(by_repair)}).** Statements and sources that the repair of G1 (R1) adds, from `source/repair.py`; '
      'no ledger entry is about them, and their verdict is the re-audit\'s (section F).')
    w('')
    w(', '.join(c(n['id']) for n in by_repair) + '.')
    w('')

    n_edges = sum(len(out(n)) for n in nodes)
    w('## E. Dependency edges: the ledger against data.json')
    w('')
    w(f'`data.json` has {n_edges} edges: `about` (the statement names the target), `uses` (the proof uses it), `work` (a quoted statement and its reference), '
      '`read_at` (where the audit read a statement in place of the cited source). A node\'s findings, repairs and examples point to it through their `about`.')
    w('')
    w('### E.1 The "Dep." lines of the ledger')
    w('')
    w('| Entry | Depends on | Realized by |')
    w('|---|---|---|')
    for a, b, paths in DEP_PATHS:
        w(f'| {a} | {b} | {"; ".join(chain(p) for p in paths)} |')
    w('')
    w('Every immediate dependency of the ledger is present. Seven are realized through a step node of the same claim rather than a direct edge: '
      'the closed-graph half of T1.2 → C2.1b (through `step-bn-closed`), and P5.3 → C4a, C4.1c, L4.2, L5.1, L5.2, C5a (through `step-5-4` … `step-5-9`).')
    w('')
    w('### E.2 The dependency graph of the ledger')
    w('')
    w('| Line of the graph | Realized by |')
    w('|---|---|')
    for a, paths in GRAPH_PATHS:
        w(f'| {a} | {"; ".join(chain(p) for p in paths)} |')
    w('')
    w('### E.3 The minimal dependency sets')
    w('')
    w('| Node | References reachable | Ledger | Difference |')
    w('|---|---|---|---|')
    def refs(nid): return ', '.join(f'[{x[1:]}]' for x in works(nid))
    w(f'| `thm-1-2` | {refs("thm-1-2")} | [2], [11], [1], [6], [15], [16] | [8] only through the remark `def-u` → `w8-sec23` (E.5) |')
    w(f'| `thm-1-3` | {refs("thm-1-3")} | [3], classical geometry ([5], [13]) | [9] through `step-hopf-empty`, for the vacuous case $\\chi(M)\\ge0$ only |')
    w(f'| `thm-1-1` | {refs("thm-1-1")} | T1.2, T1.3, [11], [9] | none beyond the two rows above, [11] and [9] |')
    w(f'| `cor-6-1` | {refs("cor-6-1")} | [2, Lemma 5.2] only | none |')
    w(f'| `t11-sphere` | {refs("t11-sphere")} | "C6.1 and [11] alone (no use of P3.5, of T1.3, or of [9])" | none |')
    w('')
    w('Theorem 1.2 and Theorem 1.3 are logically independent in the ledger; in `data.json` neither reaches the other, nor the other\'s key proposition. '
      '`build_data.py` refuses circular dependencies.')
    w('')
    w('### E.4 Edges that were missing')
    w('')
    w('The route of Theorem 1.1 on $S^2$ and $\\mathbb{RP}^2$ through Corollary 6.1 and [11] alone was not in the network. It is the node `t11-sphere`, with edges to '
      '`cor-6-1` and `w11-thm11`, not an edge out of `thm-1-1`: the draft\'s own proof of Theorem 1.1 (§6) goes through Theorem 1.2 on all of $\\mathcal C$ and does not use it. '
      'No other dependency of the ledger is missing.')
    w('')
    w('### E.5 Edges that are not dependencies in the ledger')
    w('')
    for a, b, why in NOT_DEPENDENCIES:
        w(f'- {c(a)} → {c(b)}: {why}')
    w('- All other edges are finer than the ledger and consistent with it: a statement naming a definition, a proof using one of its own steps, a preliminary, a standard fact or a quoted source.')
    w('')

    w('## F. Findings and repairs → nodes')
    w('')
    w('| Finding | Class | Concerns | Repair |')
    w('|---|---|---|---|')
    for n in nodes:
        if n['kind'] == 'finding':
            w(f'| {c(n["id"])} | {n["cls"]} | {", ".join(c(x) for x in n["about"])} | {n.get("repair") or "none"} |')
    w('')
    w('G1 concerns only the branch of the proof of Proposition 3.5 in which the continued orbit is hyperbolic. It reaches `thm-1-2` and `thm-1-1` by inheritance of status; '
      'it does not reach `thm-1-3`, `cor-6-1` or `t11-sphere`. M9 and M10 are covered by no item of the repair plan.')
    w('')
    w('| Repair | Priority | Concerns | Versions beside the text (source/repair.py) | State |')
    w('|---|---|---|---|---|')
    for n in nodes:
        if n['kind'] == 'repair':
            on = [m['id'] for m in nodes if any(p['kind'] == 'repair' and p.get('repair') == n['id'] and p['title'] != 'Read for repair R1' for p in m['parts'])]
            w(f'| {c(n["id"])} | {n["priority"]} | {", ".join(c(x) for x in n["about"])} | {", ".join(c(x) for x in on)} | {n["audit"]["repair"]["state"]} |')
    w('')
    changed = [n for n in nodes if n['audit'].get('reaudit') and n['audit']['reaudit']['entry']]
    if changed:
        w('**Ledger statuses after the re-audit.** Only `audit/REAUDIT.md` changes a status; the ledger\'s own text is kept on each node.')
        w('')
        w('| Node | Entry | AUDIT.md | REAUDIT.md |')
        w('|---|---|---|---|')
        for n in changed:
            r = n['audit']['reaudit']
            w(f'| {c(n["id"])} | {r["entry"]} | `{r["before"]}` | `{r["after"]}` |')
        w('')
    else:
        w('**Ledger statuses after the re-audit.** The re-audit has not been written; every status is the ledger\'s.')
        w('')

    w('## G. Statistics')
    w('')
    cnt = collections.Counter(LEDGER[l]['code'] for l in ledger_ids)
    w(f'**Ledger ids by status** ({len(ledger_ids)} ids): ' + ', '.join(f'`{k}` {cnt[k]}' for k in ORDER) + '.')
    w('')
    rels = collections.Counter(rel(l)[0] for l in ledger_ids)
    shared = sorted({x for l in ledger_ids for x in rel(l)[1]}, key=lambda x: list(BY).index(x))
    w(f'**Ledger ids by relation:** one-to-one {rels["one-to-one"]}, one-to-many {rels["one-to-many"]}, no node {rels["no node"]}. '
      'Shared nodes: ' + ', '.join(f'{c(x)} ({", ".join(sorted({l for l, _, _ in carried[x]}, key=ledger_ids.index))})' for x in shared) + '.')
    w('')
    w(f'**Nodes by status** ({len(nodes)} nodes):')
    w('')
    w('| Kind | ' + ' | '.join(f'`{k}`' for k in ORDER) + ' | no ledger entry | total |')
    w('|---|' + '---|' * (len(ORDER) + 2))
    tot = collections.Counter()
    for kind in KINDS:
        grp = [n for n in nodes if n['kind'] == kind]
        if not grp: continue
        row = collections.Counter(status_of[n['id']] or 'none' for n in grp)
        tot.update(row)
        w(f'| {kind} | ' + ' | '.join(str(row[s]) for s in ORDER) + f' | {row["none"]} | {len(grp)} |')
    w('| **all** | ' + ' | '.join(f'**{tot[s]}**' for s in ORDER) + f' | **{tot["none"]}** | **{len(nodes)}** |')
    assert sum(tot.values()) == len(nodes)
    w('')
    for code in ORDER[1:]:
        w(f'- `{code}`: ' + ', '.join(c(n['id']) for n in nodes if status_of[n['id']] == code) + '.')
    w('')
    unmatched = [l for l in ledger_ids if not A.LEDGER[l]['carriers']]
    assert not unmatched, unmatched
    w('**Items without a counterpart.**')
    w('')
    w('- Ledger ids with no node: 0.')
    w('- Ledger content without an id and without a node: 0 (the two sub-cases of T1.1 and the eleven tests of Phase III are nodes, section B).')
    w(f'- Nodes with no ledger entry: {len(none)}, each explained in section D.')
    with open(path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(W) + '\n')
