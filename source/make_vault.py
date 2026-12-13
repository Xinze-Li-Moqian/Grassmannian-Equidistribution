#!/usr/bin/env python3
"""Write the network as a Markdown vault: the reader's sections at the root, one card per node under GEHypergraph/atoms/<kind>/.
Links are wikilinks [[id|text]] and cards are named by id, so the vault reads in Obsidian. scripts/vault-export.mjs compiles it.

    python3 make_vault.py [<data.json>] [<out dir>]      (defaults: data.json next to this file, and ../vault)

A card is a JSON front matter (everything but the texts: kind, label, provenance, edges, the audit field), the statement,
and its parts, each opened by a line `%% part {…} %%` that carries the part's kind and provenance. A section is a JSON front
matter and its blocks, one per paragraph; `%% page n %%`, `%% readas id … %%` and `![[id#Proof]]` mark what is not prose, and
`%% from <source> %%` … `%% end %%` fence a text whose source is not the section's own (the re-audit's summary in the Audit part).
"""
import json, os, shutil, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'data.json')
OUT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(HERE), 'vault')
with open(DATA, encoding='utf-8') as f:
    P = json.load(f)
POOL = 'GEHypergraph'
TOPIC = 'grassmannian-equidistribution'


def write(rel, text):
    p = os.path.join(OUT, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, 'w', encoding='utf-8') as f:
        f.write(text)


def front(meta):
    return '---\n' + json.dumps(meta, ensure_ascii=False, indent=1) + '\n---\n'


def card(n):
    meta = {k: v for k, v in n.items() if k not in ('statement', 'parts')}
    out = [front(meta), f"# {n['label']} — {n['title']}", '', '## Statement', '', n['statement'], '']
    for p in n['parts']:
        pm = {k: v for k, v in p.items() if k != 'body'}
        out += [f'%% part {json.dumps(pm, ensure_ascii=False)} %%', f"## {p['title']}", '']
        if 'body' in p: out += [p['body'], '']
    return '\n'.join(out)


OWN = {'draft': 'draft', 'network': 'reader', 'audit': 'audit', 'repair': 'repair', 'reaudit': 'reaudit'}   # a part's own source


def block(b, part):
    t = b['t']
    if t == 'page': return f"%% page {b['n']} %%"
    if t == 'heading': return f"## {b['text']} ^{b['anchor']}"
    if t in ('text', 'quote') and b.get('source', OWN[part]) != OWN[part]:
        return f"%% from {b['source']} %%\n\n" + block({**b, 'source': OWN[part]}, part) + '\n\n%% end %%'
    if t == 'text': return b['md']
    if t == 'quote': return '\n'.join('> ' + ln for ln in b['md'].split('\n'))
    if t == 'node': return f"![[{b['id']}]]"
    if t == 'proof': return f"![[{b['of']}#Proof]]"
    if t == 'readas': return '%% readas ' + ' '.join(b['ids']) + ' %%'
    raise ValueError(t)


if os.path.isdir(OUT): shutil.rmtree(OUT)
FOLDER = {'corollary': 'corollaries', 'work': 'works', 'repair': 'repairs'}
for n in P['nodes']:
    write(f"{POOL}/atoms/{FOLDER.get(n['kind'], n['kind'] + 's')}/{n['id']}.md", card(n))
for i, s in enumerate(P['sections']):
    meta = {k: v for k, v in s.items() if k != 'blocks'}
    if i == 0:
        meta.update(topic=TOPIC, title_of_work=P['title'], source=P['source'], extracted=P['extracted'], audited=P['audited'],
                    subsections=P['subsections'])
    head = s['title'] if not s['number'] else f"{s['number']}. {s['title']}"
    write(f"{i:02d}-{s['id']}.md", front(meta) + f'\n# {head}\n\n' + '\n\n'.join(block(b, s['part']) for b in s['blocks']) + '\n')
write('README.md', '\n'.join([
    f"# {P['title']}", '',
    'The network of the draft and of its audit, as Markdown: the reader\'s sections at the root, in reading order, and one card per node',
    f'under `{POOL}/atoms/`. Written by `source/make_vault.py` from `source/data.json`; compiled for the reader by `scripts/vault-export.mjs`.',
    'Generated: edit `source/` instead.', '',
    f"{len(P['nodes'])} nodes, {len(P['sections'])} sections.", '']))
print(f"{len(P['nodes'])} cards, {len(P['sections'])} sections -> {OUT}")
