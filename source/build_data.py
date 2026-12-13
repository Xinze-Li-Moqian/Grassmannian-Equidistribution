#!/usr/bin/env python3
"""Assemble the network of 'Grassmannian equidistribution of closed geodesics for generic metrics on surfaces' into data.json.

Five sources, each with its own provenance, kept apart all the way to the reader:
  draft/*.md      the draft's own words, transcribed verbatim from paper/draft.pdf
  extraction.py   what the extraction of 2026-12-11 made of the draft: nodes, titles, dependencies, written-out proofs
  audit.py        the audit of 2026-12-11; statuses, ledger texts, repair items and source checks are read verbatim from audit/*.md
  repair.py       the repairs made after the audit: versions beside the draft's text, the nodes they add, the sources they read
  REAUDIT.md      the re-audit of the repairs (read verbatim from audit/REAUDIT.md, when it exists): the only source of the
                  repairs' verdicts and of any change of a ledger status
Checks: ids unique, every reference resolves, no circular dependency, every ledger id carried, every node placed once,
links never change the text they are put on. Also writes audit/MAPPING.md (mapping.py).
"""
import json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import extraction as X  # noqa: E402
import audit as A       # noqa: E402
import repair as RP     # noqa: E402

TITLE = 'Grassmannian equidistribution of closed geodesics for generic metrics on surfaces'


def read(rel):
    with open(os.path.join(ROOT, rel), encoding='utf-8') as f:
        return f.read()


# ================================================================ the draft
ENV = {'theorem': 'thm', 'lemma': 'lem', 'proposition': 'prop', 'corollary': 'cor', 'remark': 'rem'}


def pages(ps):
    ps = sorted(set(ps))
    return f'p. {ps[0]}' if len(ps) == 1 else f'pp. {ps[0]}–{ps[-1]}'


def split_body(lines, page):
    """Paragraphs of a fenced block, and the pages it touches."""
    paras, cur, touched = [], [], [page]
    for ln in lines:
        if ln.startswith('@page '):
            if cur: paras.append('\n'.join(cur)); cur = []
            page = int(ln.split()[1]); touched.append(page)
        elif not ln.strip():
            if cur: paras.append('\n'.join(cur)); cur = []
        else:
            cur.append(ln)
    if cur: paras.append('\n'.join(cur))
    return paras, touched


def parse_draft_file(name, text):
    lines = text.rstrip('\n').split('\n')
    assert lines[0].startswith('# '), name
    head = lines[0][2:].strip()
    m = re.match(r'(\d+)\. (.+)$', head)
    number, title = (m.group(1), m.group(2)) if m else ('', head)
    blocks, para, page, i = [], [], None, 1

    def flush():
        if para:
            blocks.append(dict(t='text', md='\n'.join(para), page=page))
            para.clear()

    while i < len(lines):
        ln = lines[i]
        if ln.startswith('@page '):
            flush(); page = int(ln.split()[1]); blocks.append(dict(t='page', n=page))
        elif ln.startswith('## '):
            flush()
            hm = re.match(r'## (\d+\.\d+)\. (.+)$', ln)
            assert hm, (name, ln)
            blocks.append(dict(t='heading', number=hm.group(1), text=hm.group(2), page=page))
        elif ln.startswith(':::'):
            flush()
            fm = re.match(r':::\s*(theorem|lemma|proposition|corollary|remark|proof)\s+(\d+\.\d+)(?:\s*\|\s*(.+?))?\s*$', ln)
            assert fm, (name, ln)
            j = i + 1
            while lines[j].strip() != ':::': j += 1
            paras, touched = split_body(lines[i + 1:j], page)
            page = touched[-1]
            blocks.append(dict(t=fm.group(1), number=fm.group(2), heading=fm.group(3), paras=paras, pages=touched))
            i = j
        elif ln.startswith('> '):
            flush()
            q = []
            while i < len(lines) and lines[i].startswith('> '):
                q.append(lines[i][2:]); i += 1
            blocks.append(dict(t='quote', md='\n'.join(q), page=page))
            continue
        elif not ln.strip():
            flush()
        else:
            para.append(ln)
        i += 1
    flush()
    return number, title, blocks


DRAFT_DIR = os.path.join(HERE, 'draft')
DRAFT = []   # (section id, number, title, blocks)
for f in sorted(os.listdir(DRAFT_DIR)):
    if f.endswith('.md'):
        DRAFT.append((re.sub(r'^\d+-', '', f[:-3]),) + parse_draft_file(f, read(f'source/draft/{f}')))
assert [d[0] for d in DRAFT] == ['front', 'introduction', 'preliminaries', 'metrics-with-conjugate-points', 'geodesic-currents',
                                 'interior', 'proof-of-the-main-theorem', 'references'], [d[0] for d in DRAFT]

ENV_BY_NUMBER = {}   # '3.1' -> 'lem-3-1'
for _, _, _, blocks in DRAFT:
    for b in blocks:
        if b['t'] in ENV:
            ENV_BY_NUMBER[b['number']] = f"{ENV[b['t']]}-{b['number'].replace('.', '-')}"
assert set(ENV_BY_NUMBER.values()) == set(X.ENVS), set(ENV_BY_NUMBER.values()) ^ set(X.ENVS)
SUBSECTIONS = {}     # '2.2' -> section id
for sid, number, _, blocks in DRAFT:
    if number: SUBSECTIONS[number] = sid
    for b in blocks:
        if b['t'] == 'heading': SUBSECTIONS[b['number']] = sid

# ================================================================ the audit's own files
LEDGER_MD, DEPS_MD, PLAN_MD = read('audit/CLAIM_LEDGER.md'), read('audit/DEPENDENCIES.md'), read('audit/REPAIR_PLAN.md')
CODE = re.compile(r'`(VERIFIED|GAP|ERROR|NOT CHECKED)`')


def parse_ledger(text):
    led, cur = {}, None
    for line in text.split('\n'):
        m = re.match(r'^### (\S+)(?: — (.*))?$', line)
        if m:
            cur = m.group(1) if re.match(r'^[TLPCR]\d[\w.\-]*$', m.group(1)) else None
            if cur: led[cur] = dict(claim=(m.group(2) or '').strip(), lines=[])
            continue
        if line.startswith('## '): cur = None
        if cur: led[cur]['lines'].append(line)
        t = re.match(r'^\| (I-[a-h]) \| (.*?) \| (.*?) \| (.*?) \|$', line)
        if t: led[t.group(1)] = dict(claim=t.group(2), status=t.group(3), evidence=t.group(4), lines=[])
    out = {}
    for lid, e in led.items():
        status = e.get('status')
        if status is None:
            status = next(l.split('**Status.**', 1)[1].strip() for l in e['lines'] if l.startswith('- **Status.**'))
        code = CODE.search(status).group(1)
        open_ = []
        if code != 'VERIFIED':
            for l in e['lines']:
                m = re.match(r'^- \*\*(Unresolved obligations|Open point)\.\*\* (.*)$', l)
                if m: open_.append(m.group(2).strip())
            if not open_:
                rest = CODE.sub('', status, count=1).strip(' .—')
                open_.append(e.get('evidence') if 'evidence' in e else rest.strip('()'))
        inh = re.search(r'inherited from ([TLPC][\w.\-]+)', status)
        gap = re.search(r'gap (G\d)', status)
        cases, in_cases = [], False
        for l in e['lines']:
            if l.startswith('- **Sub-cases with no open item.**'): in_cases = True; continue
            if in_cases and l.startswith('  - '): cases.append(l[4:].strip()); continue
            if in_cases and l.startswith('- '): in_cases = False
        out[lid] = dict(code=code, status=status, claim=e['claim'], open=open_, cases=cases,
                        inherited=dict(entry=inh.group(1).rstrip(','), finding=gap.group(1) if gap else None) if inh else None)
    return out


def parse_deps(text):
    status, cur, uncited = {}, None, []
    for line in text.split('\n'):
        m = re.match(r'^## \[(\d+)\]', line)
        if m: cur = int(m.group(1)); continue
        if line.startswith('## '): cur = None
        m = re.match(r'^- \*\*Status:\*\* (.*)$', line)
        if m and cur and cur not in status: status[cur] = m.group(1).strip()
    table = text.split('## Summary table', 1)[1].split('\n\n', 2)[1].strip()
    rows = text.split('## Uncited results on which proofs rely', 1)[1].strip().split('\n')
    for r in rows[2:]:
        cells = [c.strip() for c in re.split(r'(?<!\\)\|', r.strip()[1:-1])]
        if len(cells) == 3: uncited.append(cells)
    return status, table, uncited


def parse_plan(text):
    items, parts, pri = {}, {}, None
    chunks = re.split(r'\n(?=## |### )', text)
    for ch in chunks:
        m = re.match(r'## Priority (\d)', ch)
        if m:
            pri = int(m.group(1))
            parts[f'Priority {pri}'] = re.sub(r'^## [^\n]*\n', '', ch).strip().rstrip('-').strip()
            continue
        m = re.match(r'## (What would change the verdict)', ch)
        if m:
            parts[m.group(1)] = re.sub(r'^## [^\n]*\n', '', ch).strip()
            continue
        m = re.match(r'### (R\d)\. (.+?)\s+—\s+(LOCAL|WEAKENS|INVALIDATES)\s*\n(.*)', ch, re.S)
        if m:
            items[m.group(1)] = dict(title=m.group(2).strip(), tag=m.group(3), priority=pri,
                                     body=re.sub(r'\n-{3,}\s*$', '', m.group(4).strip()).strip())
    return items, parts


LEDGER = parse_ledger(LEDGER_MD)
DEPS, DEPS_TABLE, UNCITED_ROWS = parse_deps(DEPS_MD)
PLAN, PLAN_PARTS = parse_plan(PLAN_MD)
assert list(LEDGER) == list(A.LEDGER), set(LEDGER) ^ set(A.LEDGER)
assert sorted(PLAN) == sorted(A.REPAIRS) == [f'R{i}' for i in range(1, 10)]

# ================================================================ nodes
NODES = {}


def put(n):
    assert n['id'] not in NODES, n['id']
    n.setdefault('parts', [])
    n.setdefault('about', [])
    n.setdefault('uses', [])
    n.setdefault('read_at', [])
    NODES[n['id']] = n
    return n


WORD = {'theorem': 'Theorem', 'lemma': 'Lemma', 'proposition': 'Proposition', 'corollary': 'Corollary', 'remark': 'Remark'}
SECTIONS = []          # the reader's sections, in reading order
HOME = {}              # node id -> section id


def place(nid, sid):
    assert nid not in HOME, f'{nid} placed twice'
    HOME[nid] = sid


# ---------------------------------------------------------------- the draft's sections, numbered statements and bibliography
for sid, number, title, blocks in DRAFT:
    out = []
    last_env = None
    for b in blocks:
        t = b['t']
        if t in ENV:
            nid = ENV_BY_NUMBER[b['number']]
            E = X.ENVS[nid]
            put(dict(id=nid, kind=t, label=f"{WORD[t]} {b['number']}", title=E['title'], source='draft',
                     statement='\n\n'.join(b['paras']), where=pages(b['pages']), about=E['about'], uses=E['uses']))
            place(nid, sid)
            out.append(dict(t='node', id=nid))
            last_env = nid
        elif t == 'proof':
            nid = ENV_BY_NUMBER[b['number']]
            NODES[nid]['parts'].append(dict(kind='proof', source='draft', title=b['heading'] or 'Proof',
                                            body='\n\n'.join(b['paras']), where=pages(b['pages'])))
            if last_env != nid:   # a proof the draft gives away from its statement stays where the draft has it
                out.append(dict(t='proof', of=nid))
            last_env = None
        elif t == 'text' and sid == 'references':
            m = re.match(r'\[(\d+)\] (.*)$', b['md'], re.S)
            n = int(m.group(1))
            W = X.WORKS[n]
            put(dict(id=f'w{n}', kind='work', label=f"[{n}] {W['label']}", title=W['title'], source='draft',
                     statement=m.group(2), where=f"References, p. {b['page']}", url=W['url']))
            place(f'w{n}', sid)
            out.append(dict(t='node', id=f'w{n}'))
            last_env = None
        else:
            if t == 'heading':
                out.append(dict(t='heading', text=f"{b['number']}. {b['text']}", anchor='sec-' + b['number'].replace('.', '-')))
            elif t in ('text', 'quote'):
                out.append(dict(t=t, md=b['md'], source='draft'))
            else:
                out.append(b)
            if t != 'page': last_env = None
    SECTIONS.append(dict(id=sid, part='draft', number=number, title='Abstract' if sid == 'front' else title, blocks=out))
assert set(X.WORKS) == {int(n['id'][1:]) for n in NODES.values() if n['kind'] == 'work'}

# Theorem 1.1 is proved in the running text of §6, not in a proof environment
NODES['thm-1-1']['parts'].append(dict(kind='proof', source='draft', title='Proof',
                                      at=dict(section='proof-of-the-main-theorem', text='the running text of §6, pp. 12–13')))
for nid, E in X.ENVS.items():
    if E['expansion']:
        NODES[nid]['parts'].append(dict(kind='expansion', source='extraction', title='Proof as written out at extraction', body=E['expansion']))

# ---------------------------------------------------------------- the extraction's nodes
for n in X.NODES:
    put(dict(id=n['id'], kind=n['kind'], label=n['label'], title=n['title'], source='extraction', statement=n['statement'],
             where=n['where'], about=n['about'], uses=n['uses'], work=n['work'], part=n['part'], said=n['said']))
    if n['expansion']:
        NODES[n['id']]['parts'].append(dict(kind='expansion', source='extraction', title='Argument as written out at extraction',
                                            body=n['expansion']))

# ---------------------------------------------------------------- corrections of the extraction's words, against the audit
for c in A.CORRECTIONS:
    n = NODES[c['node']]
    if c['field'] == 'expansion':
        part = next(p for p in n['parts'] if p['kind'] == 'expansion')
        holder, key = part, 'body'
    else:
        holder, key = n, c['field']
    assert holder[key].count(c['old']) == 1, (c['node'], c['field'], c['old'][:60])
    holder[key] = holder[key].replace(c['old'], c['new'])
    n.setdefault('corrections', []).append(dict(field=c['field'], old=c['old'], new=c['new'], why=c['why']))

# ---------------------------------------------------------------- the audit's nodes
for n in A.NODES:
    d = {k: v for k, v in n.items() if k not in ('said',)}
    d['source'] = 'audit'
    put(d)
for rid, R in PLAN.items():
    put(dict(id=rid, kind='repair', label=rid, title=R['title'], source='audit', statement=R['body'], where='REPAIR_PLAN.md',
             about=A.REPAIRS[rid], priority=R['priority'], tag=R['tag']))
for r in A.REFS:
    NODES[r['node']]['read_at'].append(dict(id=r['work'], at=r['at']))
for b in A.BLOCKS:
    NODES[b['node']]['parts'].append(dict(kind='supplement', source='audit', title=b['title'], body=b['body'], finding=b['finding']))
for n in NODES.values():
    for s in n.get('scripts', []):
        assert os.path.exists(os.path.join(ROOT, 'audit', 'scripts', s)), s
        n['parts'].append(dict(kind='run', source='audit', title=f'Script output: {s}', body=A.SCRIPT_RUNS[s], script=s))
    if n['kind'] == 'example' and not n.get('scripts'):
        n['parts'].append(dict(kind='run', source='audit', title='Numerical check',
                               body='No script of `audit/scripts/` checks this example; the audit checked it by hand.'))
assert {s for n in NODES.values() for s in n.get('scripts', [])} == set(A.SCRIPT_RUNS)

# ---------------------------------------------------------------- the repairs (repair.py): versions beside the draft's text, never in its place
for r in RP.NODES:
    put(dict(id=r['id'], kind=r['kind'], label=r['label'], title=r['title'], source='repair', statement=r['statement'], where=r['where'],
             uses=r['uses'], work=r['work'], url=r['url'], **({'said': 'repair'} if r['kind'] == 'work' else {})))
    if r['proof']:
        NODES[r['id']]['parts'].append(dict(kind='repair', source='repair', repair='R1', note=r['note'], body=r['proof'],
                                            title='Proof' if r['kind'] == 'step' else 'Where it is stated, and how it applies'))
for v in RP.VERSIONS:
    NODES[v['node']]['parts'].append(dict(kind='repair', source='repair', repair=v['repair'], title=v['title'], body=v['body'], note=v['note']))
for x in RP.READ:
    body = f"**Copy opened.** {x['copy']}.\n\n**Read.** {x['pages']}\n\n**What it supplies to the repair.** {x['supplies']}"
    if x['unread']: body += f"\n\n**Not read.** {x['unread']}"
    NODES[x['node']]['parts'].append(dict(kind='repair', source='repair', repair='R1', title='Read for repair R1', body=body))
REPAIRED = {v['repair'] for v in RP.VERSIONS}
assert REPAIRED == set(PLAN), set(PLAN) - REPAIRED

# ---------------------------------------------------------------- the re-audit (audit/REAUDIT.md), the only source of the repairs' verdicts
STATUSES = ('VERIFIED', 'GAP', 'ERROR', 'NOT CHECKED')
WORST = ('ERROR', 'GAP', 'NOT CHECKED', 'VERIFIED')
REAUDIT_PATH = os.path.join(ROOT, 'audit', 'REAUDIT.md')
REAUDIT = None   # {'items': {item: dict(node, repair, verdict, why)}, 'repairs': {R: verdict}, 'changes': [...], 'summary': md}


def table_after(text, heading):
    """The rows of the first Markdown table after `heading`, as lists of cells."""
    i = text.index(heading)
    rows = []
    for ln in text[i:].split('\n')[1:]:
        if ln.startswith('|'):
            cells = [c.strip() for c in re.split(r'(?<!\\)\|', ln.strip())[1:-1]]
            if not set(''.join(cells)) <= set('-: '): rows.append(cells)
        elif rows:
            break
    return rows[1:]


def verdict_of(cell):
    m = re.search(r'\*\*`?(VERIFIED|GAP|ERROR|NOT CHECKED)`?\*\*', cell)
    assert m, cell
    return m.group(1)


if os.path.exists(REAUDIT_PATH):
    T = read('audit/REAUDIT.md')
    items, repairs, changes = {}, {}, []
    for row in table_after(T, '### 1.1 '):
        item, node, _, _, verdict = row[:5]
        nid = node.strip('`')
        assert nid in NODES, nid
        k = re.match(r'(\d)\.', item)
        items[item] = dict(node=nid, repair=f'R{k.group(1)}' if k else 'R1', verdict=verdict_of(verdict), row=row)
    for row in table_after(T, '### 1.2 '):
        rid, stated = row[0], verdict_of(row[-1])
        computed = next(w for w in WORST if any(x['verdict'] == w for x in items.values() if x['repair'] == rid))
        assert stated == computed, (rid, stated, computed)
        repairs[rid] = stated
    assert sorted(repairs) == sorted(PLAN), repairs
    for row in table_after(T, '### 1.3 '):
        lid, node, before, after, why = row[:5]
        assert lid in LEDGER, lid
        changes.append(dict(entry=lid, node=node.strip('`'), before=verdict_of(before), after=verdict_of(after), why=why))
    summary = T.split('### 1.4 ', 1)[1].split('\n', 1)[1].split('\n## ', 1)[0].strip()
    REAUDIT = dict(items=items, repairs=repairs, changes=changes, summary=summary)
    for v in RP.VERSIONS + [dict(node=r['id']) for r in RP.NODES if r['proof']]:
        assert any(x['node'] == v['node'] for x in items.values()), ('no re-audit verdict for', v['node'])


def repair_state(rid):
    if REAUDIT is None: return 'awaiting re-audit', None
    return f"re-audit: {REAUDIT['repairs'][rid]}", REAUDIT['repairs'][rid]


def item_verdict(nid, rid):
    if REAUDIT is None: return None
    vs = [x['verdict'] for x in REAUDIT['items'].values() if x['node'] == nid and x['repair'] == rid]
    return next(w for w in WORST if w in vs) if vs else None


for n in NODES.values():
    for p in n['parts']:
        if p['kind'] == 'repair' and p['title'] != 'Read for repair R1':
            v = item_verdict(n['id'], p['repair'])
            p['state'] = f're-audit: {v}' if v else 'awaiting re-audit'

# ================================================================ the audit field of every node
carried, named = {}, {}
for lid, e in A.LEDGER.items():
    L = LEDGER[lid]
    for nid, role, share in e['carriers']:
        assert nid in NODES, (lid, nid)
        carried.setdefault(nid, []).append(dict(id=lid, role=role, share=share, code=L['code'], status=L['status'], claim=L['claim'],
                                                note=e['note']))
    for nid, what in e['inputs']:
        assert nid in NODES, (lid, nid)
        named.setdefault(nid, []).append(dict(id=lid, what=what))
assert set(A.PRIMARY) == {nid for nid, es in carried.items() if len({x['code'] for x in es}) > 1}
CARRIERS = {lid: [c[0] for c in e['carriers']] for lid, e in A.LEDGER.items()}

uncited = {}
for nid, first in A.UNCITED.items():
    row = next(r for r in UNCITED_ROWS if r[0].startswith(first))
    uncited[nid] = dict(result=row[0], where=row[1], comment=row[2])

concerns = {}   # node -> findings and repairs that name it
for n in NODES.values():
    if n['kind'] in ('finding', 'repair'):
        for t in n['about']:
            concerns.setdefault(t, []).append(n['id'])

for nid, n in NODES.items():
    if n.get('case'):   # a sub-case that the ledger lists under an entry, with its own status
        lid, k = n['case']
        text = LEDGER[lid]['cases'][k]
        carried[nid] = [dict(id=lid, role='case', share='sub-case', code=CODE.search(text).group(1), status=text, claim=LEDGER[lid]['claim'], note='')]
    es = carried.get(nid, [])
    decisive = None
    if es:
        codes = {x['code'] for x in es}
        decisive = A.PRIMARY[nid] if len(codes) > 1 else next(x['id'] for x in es if x['code'] in codes)
    status = (es[0]['code'] if n.get('case') else LEDGER[decisive]['code']) if decisive else None
    inh = LEDGER[decisive]['inherited'] if decisive and not n.get('case') else None
    findings = [f for f in concerns.get(nid, []) if f in NODES and NODES[f]['kind'] == 'finding']
    if inh and inh['finding'] and inh['finding'] not in findings: findings.append(inh['finding'])
    repairs = [r for r in concerns.get(nid, []) if NODES[r]['kind'] == 'repair']
    for f in findings:
        r = NODES[f].get('repair')
        if r and r not in repairs: repairs.append(r)
    work = n.get('work') or (nid if n['kind'] == 'work' and re.fullmatch(r'w\d+', nid) else None)
    n['audit'] = dict(
        status=status,
        entries=es,
        named=named.get(nid, []),
        open=[dict(entry=x['id'], text=t) for x in es if x['code'] != 'VERIFIED' and x['role'] != 'case' for t in LEDGER[x['id']]['open']],
        inherited=dict(entry=inh['entry'], finding=inh['finding'], carriers=CARRIERS[inh['entry']]) if inh else None,
        findings=findings,
        repairs=repairs,
        sources=dict(ref=int(work[1:]), text=DEPS[int(work[1:])]) if work and re.fullmatch(r'w\d+', work) else None,
        uncited=uncited.get(nid),
    )
    if n['kind'] == 'finding':
        r = n.get('repair')
        state, verdict = ('open', None) if not r else repair_state(r)
        if r: state = 'repaired, awaiting re-audit' if verdict is None else f'repaired; {state}'
        n['audit']['finding'] = dict(cls=n['cls'], state=state, verdict=verdict)
    if n['kind'] == 'repair':
        state, verdict = repair_state(nid)
        n['audit']['repair'] = dict(priority=n['priority'], tag=n['tag'], state=f'carried out; {state}', verdict=verdict)
    if n['source'] == 'repair' and n['kind'] != 'work':
        v = item_verdict(nid, 'R1')
        n['audit']['reaudit'] = dict(entry=None, before=None, after=v, text='A statement added by repair R1; it has no ledger entry.' if v is None else
                                     next(x['row'][3] for x in REAUDIT['items'].values() if x['node'] == nid))
if REAUDIT:
    for ch in REAUDIT['changes']:
        for nid in CARRIERS[ch['entry']]:
            n = NODES[nid]
            decisive = n['audit']['entries'] and (A.PRIMARY.get(nid) or n['audit']['entries'][0]['id'])
            if decisive != ch['entry']: continue
            assert n['audit']['status'] == ch['before'], (nid, n['audit']['status'], ch['before'])
            n['audit']['status'] = ch['after']
            n['audit']['reaudit'] = dict(entry=ch['entry'], before=ch['before'], after=ch['after'], text=ch['why'])

# ================================================================ the network's own sections
PART_ORDER = ['§1 Introduction', '§2 Preliminaries', '§3 Metrics with conjugate points', '§4 Geodesic currents',
              '§5 Interior of the no-conjugate set', '§6 Proof of the main theorem']
read = [dict(t='text', source='reader', md='The definitions, displayed formulas and steps that the extraction of 2026-12-11 read out of the running text of the draft, grouped by the section they come from. Their words are the extraction’s, not the draft’s: the draft’s own text is in the sections above, and each node says where it was read. Where the extraction’s words were wrong, they have been corrected against the audit, and the node lists each correction.')]
for part in PART_ORDER:
    ids = [n['id'] for n in NODES.values() if n.get('part') == part and n['kind'] in ('definition', 'step')]
    read.append(dict(t='heading', text=part, anchor='read-' + part.split()[0].strip('§')))
    for i in ids:
        place(i, 'read'); read.append(dict(t='node', id=i))
quoted = [dict(t='text', source='reader', md='What the draft takes from other papers, in the extraction’s words: each statement is what the draft says its source says, under the locator the draft gives. `DEPENDENCIES.md` checked the sources; its verdict is on each statement and on the work in the References. Then the standard facts the draft uses without a reference.')]
for w in sorted((n for n in NODES.values() if n['kind'] == 'work' and re.fullmatch(r'w\d+', n['id'])), key=lambda n: int(n['id'][1:])):
    ids = [n['id'] for n in NODES.values() if n['kind'] == 'cited' and n.get('work') == w['id'] and n['source'] != 'repair']
    if not ids: continue
    quoted.append(dict(t='heading', text=w['label'], anchor='quoted-' + w['id']))
    for i in ids:
        place(i, 'quoted'); quoted.append(dict(t='node', id=i))
quoted.append(dict(t='heading', text='Standard facts used without a reference', anchor='quoted-standard'))
for n in NODES.values():
    if n['kind'] == 'standard':
        place(n['id'], 'quoted'); quoted.append(dict(t='node', id=n['id']))
SECTIONS.append(dict(id='read', part='network', number='', title='Statements read from the draft', blocks=read))
SECTIONS.append(dict(id='quoted', part='network', number='', title='Results used from elsewhere', blocks=quoted))


def lay_out(sections, source, part):
    for s in sections:
        blocks = []
        for item in s['items']:
            kind = item[0]
            if kind == 'heading':
                blocks.append(dict(t='heading', text=item[1], anchor=re.sub(r'[^a-z0-9]+', '-', item[1].lower()).strip('-')[:48]))
            elif kind == 'text':
                blocks.append(dict(t='text', md=item[1], source=source))
            elif kind == 'cards':
                for i in item[1]:
                    place(i, s['id']); blocks.append(dict(t='node', id=i))
            elif kind == 'plan':
                blocks.append(dict(t='text', md=PLAN_PARTS[item[1]], source='audit'))
            elif kind == 'sources-table':
                blocks.append(dict(t='text', md=DEPS_TABLE, source='audit'))
            else:
                raise ValueError(kind)
        SECTIONS.append(dict(id=s['id'], part=part, number='', title=s['title'], blocks=blocks))


lay_out(A.SECTIONS, 'audit', 'audit')


# ---------------------------------------------------------------- the repairs, and the re-audit
def anchor(text):
    return re.sub(r'[^a-z0-9]+', '-', text.lower()).strip('-')[:48]


def heading(text):
    return dict(t='heading', text=text, anchor=anchor(text))


def wiki(nid):
    """A link to a node under its label; a label that holds brackets ("[6] Contreras–Oliveira") is named by the reference number."""
    label = NODES[nid]['label']
    m = re.match(r'\[(\d+)\] (.*)$', label)
    return f"[[{nid}|{m.group(2)}]] [{m.group(1)}]" if m and '[' not in m.group(2) else f"[[{nid}|{label}]]"


def where_versions(rid):
    out = []
    for v in RP.VERSIONS:
        if v['repair'] == rid and v['node'] not in out: out.append(v['node'])
    return ', '.join(wiki(nid) for nid in out)


R1_NODES = [r['id'] for r in RP.NODES if r['kind'] != 'work']
R1_WORKS = [r['id'] for r in RP.NODES if r['kind'] == 'work']
rep = [dict(t='text', source='repair', md=(
    'The repairs made after the audit, on 2026-12-12. Each is a version beside the text it concerns, never in its place: on the node, after the '
    'draft\'s proof and the audit\'s blocks, in a block marked *Repair*, which quotes the draft\'s words it would replace and gives the revised '
    'words. The draft itself is unchanged. Every repair block shows the verdict of the re-audit on it, or that the re-audit is pending; only '
    '`audit/REAUDIT.md` sets these verdicts. The items of the repair plan that it leaves to the author (Priority 4) were not carried out; they are '
    'listed with the [[R1|repair plan]].'))]
rep.append(heading('R1 — Proposition 3.5 in the smooth category'))
rep.append(dict(t='text', source='repair', md=(
    f"The repaired proof of [[prop-3-5|Proposition 3.5]] stays among smooth metrics until the last step: it chooses $g_0$ in the intersection of "
    f"two residual subsets of $\\mathrm{{Met}}^\\infty(M)$, finds a hyperbolic closed geodesic with a negative compact index variation and a "
    f"transverse homoclinic for $g_0$ itself, and only then approximates $g_0$ by an analytic metric. It rests on the three statements below and "
    f"does not use [1]. The revised sentences of §2.3 are on {where_versions('R1')}.")))
for i in R1_NODES:
    place(i, 'repair'); rep.append(dict(t='node', id=i))
rep.append(heading('Sources opened for R1'))
rows = ['| Source | Copy opened | Supplies |', '|---|---|---|']
for x in RP.READ:
    rows.append(f"| {wiki(x['node'])} | {x['copy']} | {x['supplies']} |")
rep.append(dict(t='text', source='repair', md='Every external statement the repaired proof uses, where it was read; the block *Read for repair R1* on each '
                'source says what else was read and what was not.\n\n' + '\n'.join(r.replace('\n', ' ') for r in rows)))
for i in R1_WORKS:
    place(i, 'repair'); rep.append(dict(t='node', id=i))
rep.append(heading('R2–R9'))
rep.append(dict(t='text', source='repair', md='\n'.join(
    f"- [[{rid}|{rid}]] ({PLAN[rid]['title']}): {where_versions(rid)}." for rid in sorted(PLAN) if rid != 'R1')))
SECTIONS.append(dict(id='repair', part='repair', number='', title='Repairs after the audit', blocks=rep))

if REAUDIT:
    body = T.split('\n---\n', 1)[1]
    blocks = [dict(t='text', source='reaudit', md=T.split('\n---\n', 1)[0].split('\n', 1)[1].strip())]
    for chunk in re.split(r'\n(?=## )', body.strip()):
        head, _, rest = chunk.partition('\n')
        if head.startswith('## '): blocks.append(heading(head[3:].strip()))
        rest = rest.strip().strip('-').strip()
        if rest: blocks.append(dict(t='text', source='reaudit', md=rest))
    SECTIONS.append(dict(id='reaudit', part='reaudit', number='', title='Re-audit of the repairs', blocks=blocks))
    audit_sec = next(x for x in SECTIONS if x['id'] == 'audit')
    audit_sec['blocks'][1:1] = [heading('Re-audit of the repairs (2026-12-12)'),
                                dict(t='text', source='reaudit', md=REAUDIT['summary'] + '\n\nThe full report is [[sec:reaudit|Re-audit of the repairs]].')]

# ================================================================ links: "Lemma 3.1", "(2.3)", "[2, Corollary 4.2]", "G1", "C2.3d" …
def math_ranges(text):
    out, i = [], 0
    while i < len(text):
        if text[i] == '$' and (i == 0 or text[i - 1] != '\\'):
            close = '$$' if text[i:i + 2] == '$$' else '$'
            j = i + len(close)
            while j < len(text) and not (text.startswith(close, j) and text[j - 1] != '\\'): j += 1
            if j >= len(text): break
            out.append((i, j + len(close))); i = j + len(close)
        else:
            i += 1
    return out


KIND_OF = {'thm': 'theorem', 'lem': 'lemma', 'prop': 'proposition', 'cor': 'corollary', 'rem': 'remark'}
NUM_WORD = re.compile(r'\b(Theorems?|Thm\.?|Lemmas?|Propositions?|Prop\.|Corollar(?:y|ies)|Cor\.|Remarks?)\s+'
                      r'(\d+\.\d+)((?:\s*(?:,|and|–)\s*\d+\.\d+)*)')
WORD_KIND = [('Thm', 'theorem'), ('Theorem', 'theorem'), ('Lemma', 'lemma'), ('Prop', 'proposition'), ('Corollar', 'corollary'),
             ('Cor', 'corollary'), ('Remark', 'remark')]
LEDGER_ID = re.compile(r'(?<![\w.\-])(' + '|'.join(re.escape(k) for k in sorted(A.LEDGER, key=len, reverse=True)) + r')(?![\w\-]|\.\d)')
FINDING_ID = re.compile(r'(?<![\w.\-])(G1|E1|M1[01]|M[1-9]|R[1-9])(?![\w.\-]|\.\d)')
CITE = re.compile(r'\[(\d{1,2})(?:,\s*([^\[\]]+?))?\]')
EQ = re.compile(r'\((\d\.\d{1,2})\)')
SECREF = re.compile(r'\b(?:Section|§)\s?(\d)(?:\.(\d))?\b')
UNLINKED = []
WIKILINK = re.compile(r'\[\[([A-Za-z][^|\[\]]*)\|([^\]]*)\]\]')


def unlink(md):
    return WIKILINK.sub(r'\2', md)


def link(md, self_id, source):
    """Put [[id|text]] around the references in `md`, outside math; the text itself is not changed."""
    taken = list(math_ranges(md))
    taken += [m.span() for m in WIKILINK.finditer(md)]
    spans = []

    def free(a, b):
        return all(b <= x or a >= y for x, y in taken)

    def add(a, b, target):
        if target == self_id or not free(a, b): return False
        taken.append((a, b)); spans.append((a, b, target)); return True

    for m in CITE.finditer(md):
        n, loc = int(m.group(1)), m.group(2)
        if not free(*m.span()): continue
        inner_a, inner_b = m.start() + 1, m.end() - 1
        if loc is None or re.fullmatch(r'\d{1,2}(?:,\s*\d{1,2})*', loc):
            for k in re.finditer(r'\d{1,2}', md[inner_a:inner_b]):
                if f'w{int(k.group())}' in NODES: add(inner_a + k.start(), inner_a + k.end(), f'w{int(k.group())}')
            taken.append(m.span())
            continue
        key = f'{n}, ' + re.sub(r'\s+', ' ', loc.strip())
        target = X.CITATIONS.get(key)
        if target is None:
            target = f'w{n}'
            if source == 'draft': UNLINKED.append(key)
        if target in NODES and target != self_id: add(inner_a, inner_b, target)
        taken.append(m.span())
    if source != 'draft':
        for m in LEDGER_ID.finditer(md):
            add(*m.span(), CARRIERS[m.group(1)][0])
        for m in FINDING_ID.finditer(md):
            if m.group(1) in NODES: add(*m.span(), m.group(1))
    for m in NUM_WORD.finditer(md):
        word = m.group(1)
        kind = next(k for w, k in WORD_KIND if word.startswith(w))
        if md[max(0, m.start() - 6):m.start()] == 'their ' or re.match(r'\s+of\s+(?:v\d|\[|[A-Z])', md[m.end():m.end() + 8]): continue
        nums = [(m.start(2), m.end(2))] + [(m.start(3) + k.start(), m.start(3) + k.end()) for k in re.finditer(r'\d+\.\d+', m.group(3))]
        for idx, (a, b) in enumerate(nums):
            nid = ENV_BY_NUMBER.get(md[a:b])
            if nid and KIND_OF[nid.split('-')[0]] == kind:
                add(m.start() if idx == 0 else a, b, nid)
    for m in EQ.finditer(md):
        nid = X.EQUATIONS.get(m.group(1))
        if nid: add(*m.span(), nid)
    for m in SECREF.finditer(md):
        key = m.group(1) + (f'.{m.group(2)}' if m.group(2) else '')
        if key in SUBSECTIONS: add(*m.span(), 'sec:' + key)
    for pat, nid in X.PHRASES:   # the first free mention only
        m = next((x for x in re.finditer(pat, md) if free(*x.span())), None)
        if m: add(*m.span(), nid)
    out = md
    for a, b, target in sorted(spans, reverse=True):
        out = out[:a] + f'[[{target}|{out[a:b]}]]' + out[b:]
    assert unlink(out) == unlink(md), 'a link changed the text'
    return out


for n in NODES.values():
    n['statement'] = link(n['statement'], n['id'], n['source'])
    for p in n['parts']:
        if 'body' in p: p['body'] = link(p['body'], n['id'], p['source'])
        if p.get('note'): p['note'] = link(p['note'], n['id'], p['source'])
for s in SECTIONS:
    for b in s['blocks']:
        if b['t'] in ('text', 'quote'): b['md'] = link(b['md'], None, b['source'])

# nodes read from a display of the draft are named under the paragraph that holds it
for s in SECTIONS:
    if s['part'] != 'draft': continue
    out = []
    for b in s['blocks']:
        out.append(b)
        if b['t'] == 'text':
            ids = []
            for tag in re.findall(r'\\tag\{(\d\.\d+)\}', b['md']):
                nid = X.EQUATIONS.get(tag)
                if nid and nid not in ids and HOME.get(nid) in ('read', 'quoted'): ids.append(nid)
            if ids: out.append(dict(t='readas', ids=ids))
    s['blocks'] = out

# ================================================================ checks and output
ids = set(NODES)
edges = [(n['id'], t, k) for n in NODES.values() for k in ('about', 'uses') for t in n[k]]
edges += [(n['id'], n['work'], 'work') for n in NODES.values() if n.get('work')]
edges += [(n['id'], r['id'], 'read_at') for n in NODES.values() for r in n['read_at']]
bad = [e for e in edges if e[1] not in ids]
assert not bad, bad
deps = {i: set() for i in ids}
for a, b, _ in edges: deps[a].add(b)
state = {}


def visit(x, trail):
    if state.get(x) == 2: return
    assert state.get(x) != 1, 'circle: ' + ' -> '.join(trail + [x])
    state[x] = 1
    for d in sorted(deps[x]): visit(d, trail + [x])
    state[x] = 2


for x in sorted(ids): visit(x, [])
assert set(HOME) == ids, ('not placed', sorted(ids - set(HOME)))
targets = set()
for n in NODES.values():
    for text in [n['statement']] + [p.get('body', '') for p in n['parts']] + [p.get('note', '') for p in n['parts']]:
        targets |= {m.group(1) for m in WIKILINK.finditer(text)}
for s in SECTIONS:
    for b in s['blocks']:
        if b['t'] in ('text', 'quote'): targets |= {m.group(1) for m in WIKILINK.finditer(b['md'])}
bad = [t for t in targets if not (t in ids or (t.startswith('sec:') and (t[4:] in SUBSECTIONS or t[4:] in {x['id'] for x in SECTIONS})))]
assert not bad, bad
for n in NODES.values(): n['section'] = HOME[n['id']]

paper = dict(title=TITLE, source='paper/draft.pdf (draft, 14 pages)', extracted='2026-12-11', audited='2026-12-11',
             subsections=SUBSECTIONS, sections=SECTIONS, nodes=list(NODES.values()))
with open(os.path.join(HERE, 'data.json'), 'w', encoding='utf-8') as f:
    json.dump(paper, f, ensure_ascii=False, indent=1)

import mapping  # noqa: E402
mapping.write(paper, LEDGER, A, os.path.join(ROOT, 'audit', 'MAPPING.md'))

kinds, statuses = {}, {}
for n in NODES.values():
    kinds[n['kind']] = kinds.get(n['kind'], 0) + 1
    statuses[n['audit']['status'] or '—'] = statuses.get(n['audit']['status'] or '—', 0) + 1
print(f'{len(NODES)} nodes {kinds}; {len(edges)} edges; {len(SECTIONS)} sections; statuses {statuses}')
if UNLINKED: print('citations of the draft that name no quoted statement (linked to the work):', sorted(set(UNLINKED)))
print(f'{len(A.CORRECTIONS)} corrections of the extraction applied')
