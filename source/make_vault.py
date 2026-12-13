#!/usr/bin/env python3
"""Writes the paper's network as a CloK network vault, in the format of CM-hypergraph (the min-max Ricci flow network):
numbered sections at the root, one card per statement in GEHypergraph/atoms/<type>s/, one file per edge in GEHypergraph/edges/<kind>/,
and the cited papers in bibliography/references/. reader/scripts/vault-export.mjs (CloK-Website's) compiles it.

    python3 make_vault.py [<data.json>] [<out dir>]      (defaults: data.json next to this file, and ../vault)

The vault is written afresh each time: the out directory is emptied first.
"""
import hashlib, json, os, re, shutil, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'data.json')
OUT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(HERE), 'vault')
P = json.load(open(DATA, encoding='utf-8'))
NODES = P['nodes']
BY = {n['id']: n for n in NODES}
WORKS = {w['id']: w for w in P['works']}
TOPIC = 'grassmannian-equidistribution'
POOL = 'GEHypergraph'
DEPTH = 4                     # the depth reader/package.json's `network` script compiles with
VERB = {'uses': 'the proof consumes the target', 'references': 'a term of the statement', 'depends': 'the statement builds on the target'}
WIKILINK = re.compile(r'!?\[\[([^\]|#]+)(?:#[^\]|]*)?(?:\|([^\]]*))?\]\]')


def vid(n):
    """The vault's own id: a hash of the normalized statement, as the vault's assign_ids does."""
    return hashlib.sha256(re.sub(r'\s+', ' ', n['statement']).strip().encode()).hexdigest()[:12]


def callout(kind, head, body):
    lines = [f'> [!{kind}]{head}']
    for ln in body.split('\n'):
        if ln.lstrip().startswith('>'):
            sys.exit(f'make_vault: a line that would be read as a nested callout: {ln!r}')
        lines.append('> ' + ln if ln.strip() else '>')
    return '\n'.join(lines)


def card(n):
    fm = ['---', f'id: {vid(n)}', f'type: {n["kind"]}']
    refs = []
    for c in n['cites']:
        if re.search(r'[\[\]|]', c['at']):
            sys.exit(f'make_vault: {n["id"]}: a locator a wikilink label cannot hold: {c["at"]!r}')
        refs.append(f'[[{c["work"]}|{c["at"]}]]' if c['at'] else f'[[{c["work"]}]]')
    if refs:
        fm += ['references:'] + [f'  - {json.dumps(r, ensure_ascii=False)}' for r in dict.fromkeys(refs)]
    fm.append('---')
    out = ['\n'.join(fm), '', f'# {n["heading"]}', '', '## Statement', '', callout(n['kind'], ' ' + n['title'], n['statement']), '']
    if n['proof']:
        out += ['## Proof', '', callout('note', '- Proof (click to expand)', n['proof']), '']
    if n['note']:
        out += ['## Notes', '', callout('note', '- Notes (click to expand)', n['note']), '']
    return '\n'.join(out)


def bib(w):
    return '\n'.join(['---', 'kind: "reference"', 'type: object', f'label: {w["number"]}', '---', '',
                      f'# [{w["number"]}] {w["authors"]}, {w["title"]}', '', w['citation'], ''])


def edge(src, e):
    a, b, kind = src, e['to'], e['kind']
    eid = hashlib.sha256(f'{a}>{b}>{kind}'.encode()).hexdigest()[:12]
    return '\n'.join(['---', f'id: {eid}', f'kind: {kind}', 'ref:', f'  - "[[{a}]]"', f'  - "[[{b}]]"', '---', '',
                      f'# `{a}` → `{b}`', '', f'**{kind}**: [[{a}]] {kind} [[{b}]] — {VERB[kind]}.', ''])


def slug(title):
    return re.sub(r'[^a-z0-9]+', '-', title.lower()).strip('-')


def doc(number, title, blocks, first=False):
    fm = ['---', f'topic: {TOPIC}', 'type: topic', f'section: "{number}"']
    if first:
        fm += [f'date: {P["date"]}', f'tags: [{", ".join(P["tags"])}]']
    body = []
    for b in blocks:
        if b['type'] == 'heading':
            body.append(f'## {b["text"]}')
        elif b['type'] == 'text':
            body.append(b['text'])
        else:
            body.append(f'![[{b["id"]}]]')
    return '\n'.join(fm + ['---', '', f'# {title}', '', '\n\n'.join(body), ''])


DOCS = [('00-abstract', 0, P['title'], [dict(type='text', text=P['abstract'])])]
for i, s in enumerate(P['sections'], start=1):          # the numbered sections, then the unnumbered references
    title = re.sub(r'\$([^$]*)\$', r'\1', s['title'])
    DOCS.append((f'{i:02d}-{slug(title)}', i, f'{s["number"]} {s["title"]}' if s['number'] else s['title'], s['blocks']))

# every card is published by the compiler's rule: linked from the narrative, or from a published statement within DEPTH rounds
prose = '\n'.join(b.get('text', '') + (f'![[{b["id"]}]]' if b['type'] == 'card' else '') for _, _, _, blocks in DOCS for b in blocks)
frontier = {m.group(1) for m in WIKILINK.finditer(prose) if m.group(1) in BY}
chosen = set(frontier)
for _ in range(DEPTH):
    frontier = {m.group(1) for c in frontier for m in WIKILINK.finditer(BY[c]['statement']) if m.group(1) in BY} - chosen
    chosen |= frontier
if chosen != set(BY):
    sys.exit(f'make_vault: cards the compiler would not publish: {sorted(set(BY) - chosen)}')
links = {m.group(1) for n in NODES for part in ('statement', 'proof', 'note') for m in WIKILINK.finditer(n[part])}
links |= {m.group(1) for m in WIKILINK.finditer(prose)}
if links - set(BY) - set(WORKS):
    sys.exit(f'make_vault: links to nothing: {sorted(links - set(BY) - set(WORKS))}')

if os.path.isdir(OUT):
    shutil.rmtree(OUT)


def write(rel, text):
    p = os.path.join(OUT, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, 'w', encoding='utf-8') as f:
        f.write(text)


for i, (name, number, title, blocks) in enumerate(DOCS):
    write(f'{name}.md', doc(number, title, blocks, first=i == 0))
for n in NODES:
    folder = {'corollary': 'corollaries'}.get(n['kind'], n['kind'] + 's')
    write(f'{POOL}/atoms/{folder}/{n["id"]}.md', card(n))
edges = 0
for n in NODES:
    for e in n['edges']:
        write(f'{POOL}/edges/{e["kind"]}/{n["id"]}→{e["to"]}.md', edge(n['id'], e))
        edges += 1
for w in WORKS.values():
    write(f'bibliography/references/{w["id"]}.md', bib(w))
write('README.md', '\n'.join([
    f'# {P["title"]}', '',
    'The paper as a network in the format of CloK’s networks: its text in order in the numbered sections, each statement as a card',
    f'under `{POOL}/atoms/`, each dependency between statements as a file under `{POOL}/edges/`, and the bibliography under',
    f'`bibliography/references/`. {len(NODES)} statements, {edges} edges, {len(WORKS)} works, {len(DOCS)} sections.', '',
    f'Generated from {", ".join(f"`{s}`" for s in P["sources"])}: `python3 source/build_data.py && npm --prefix reader run network`.', '']))
print(f'{len(NODES)} cards, {edges} edges, {len(WORKS)} references, {len(DOCS)} sections -> {OUT}')
