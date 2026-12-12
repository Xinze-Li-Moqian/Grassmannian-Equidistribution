#!/usr/bin/env python3
"""Writes the paper's network as a CloK network vault, in the format of CM-hypergraph (the min-max Ricci flow network):
numbered sections at the root, one card per statement in GEHypergraph/atoms/<type>s/, one file per edge in GEHypergraph/edges/<kind>/,
and the cited papers in bibliography/references/. CloK-Website's scripts/vault-export.mjs compiles it.

    python3 make_vault.py [<data.json>] [<out dir>]      (defaults: data.json next to this file, and ../vault)
"""
import hashlib, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'data.json')
OUT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(HERE), 'vault')
P = json.load(open(DATA))
NODES = P['nodes']
BY = {n['id']: n for n in NODES}
TOPIC = 'grassmannian-equidistribution'
POOL = 'GEHypergraph'
DATE = P['extracted']

# ---------------------------------------------------------------- what each node becomes
BIB = {  # work id -> (slug, label)
    'w1': ('ref-anosov', 'Ano83'), 'w2': ('ref-bohr-lefeuvre-paternain', 'BLP24'), 'w3': ('ref-bonahon', 'Bon88'),
    'w4': ('ref-ckms', 'CKMS25'), 'w5': ('ref-constantine', 'Con18'), 'w6': ('ref-contreras-oliveira', 'CO25'),
    'w7': ('ref-gelfert-ruggiero', 'GR19'), 'w8': ('ref-han', 'Han26'), 'w9': ('ref-hopf', 'Hop48'), 'w10': ('ref-irie', 'Iri21'),
    'w11': ('ref-li-staffa', 'LS23'), 'w12': ('ref-liu-liu', 'LL25'), 'w13': ('ref-mamani-ruggiero', 'MR25'),
    'w14': ('ref-marques-neves-song', 'MNS19'), 'w15': ('ref-strohmaier-witten', 'SW24'), 'w16': ('ref-whitney', 'Whi36'),
}
TYPE = {'theorem': 'theorem', 'proposition': 'proposition', 'lemma': 'lemma', 'corollary': 'corollary', 'definition': 'definition',
        'remark': 'remark', 'step': 'lemma', 'cited': 'theorem', 'standard': 'theorem'}
TYPE_OVERRIDE = {'w2-fourier': 'definition'}
CALLOUT = {'theorem': 'theorem', 'proposition': 'proposition', 'lemma': 'lemma', 'corollary': 'corollary', 'definition': 'definition', 'remark': 'remark'}
HEAD = {'theorem': 'Theorem', 'proposition': 'Proposition', 'lemma': 'Lemma', 'corollary': 'Corollary', 'definition': 'Definition', 'remark': 'Remark'}

def ctype(n): return TYPE_OVERRIDE.get(n['id'], TYPE[n['kind']])

# plain titles: the site shows a card's title as text
UNI = [(r'\mathcal P', '𝒫'), (r'\mathcal N', '𝒩'), (r'\mathcal C', '𝒞'), (r'\mathcal O', '𝒪'), (r'\mathrm{Met}^\infty', 'Met∞'), (r'\mathrm{Prob}', 'Prob'),
       (r'\varphi', 'φ'), (r'\nu', 'ν'), (r'\eta', 'η'), (r'\gamma', 'γ'), (r'\ell', 'ℓ'), (r'\alpha', 'α'), (r'\Lambda', 'Λ'), (r'\mu', 'μ'),
       (r'\chi', 'χ'), (r'\ge', '≥'), (r'\varnothing', '∅'), (r'\mapsto', '↦'), (r'\cup', '∪'), (r'\sin', 'sin'), (r'\pi', 'π'), (r'\infty', '∞')]
def plain(s):
    def m(x):
        t = x.group(1)
        for a, b in UNI: t = t.replace(a, b)
        t = re.sub(r'[_^]\{?([^{}\s]+?)\}?(?=[\s,)]|$)', r'\1', t)
        return t.replace('{', '').replace('}', '').replace('\\', '')
    return re.sub(r'\$([^$]*)\$', m, s)

NUMBERED = re.compile(r'^(Theorem|Lemma|Proposition|Corollary|Remark) \d+\.\d+$')
def title(n):
    short, t = plain(n['short']), plain(n['title'] or '')
    if NUMBERED.match(short): return f'{short} — {t}' if t else short
    eq = re.search(r'\((\d+\.\d+)\)(?:–\((\d+\.\d+)\))?', short)
    base = t if t and n['kind'] != 'standard' else short
    if eq and eq.group(0) not in base: base = f'{base} {eq.group(0)}'
    return base

AUTHORS = {'w1': 'Anosov', 'w2': 'Bohr–Lefeuvre–Paternain', 'w3': 'Bonahon', 'w4': 'Contreras–Knieper–Mazzucchelli–Schulz', 'w5': 'Constantine',
           'w6': 'Contreras–Oliveira', 'w7': 'Gelfert–Ruggiero', 'w8': 'Han', 'w9': 'Hopf', 'w10': 'Irie', 'w11': 'Li–Staffa', 'w12': 'Liu–Liu',
           'w13': 'Mamani–Ruggiero', 'w14': 'Marques–Neves–Song', 'w15': 'Strohmaier–Witten', 'w16': 'Whitney'}
TITLE_OVERRIDE = {'step-hopf-empty': '𝒪 is empty when χ(M) ≥ 0', 'step-indiv-cum': 'Individual convergence implies cumulative convergence'}
_title = title
def title(n):
    if n['id'] in TITLE_OVERRIDE: return TITLE_OVERRIDE[n['id']]
    t = _title(n)
    return f'{t} ({AUTHORS[n["work"]]})' if n['work'] else t

def vid(n):  # the vault's own id: a hash of the normalized statement, as the vault's assign_ids does
    return hashlib.sha256(re.sub(r'\s+', ' ', n['statement']).strip().encode()).hexdigest()[:12]

# ---------------------------------------------------------------- links in prose: "Lemma 3.1", "(2.3)", "[2, Cor. 4.2]" -> wikilinks
LABEL = {}
for n in NODES:
    s = plain(n['short'])
    if NUMBERED.match(s): LABEL[s] = n['id']
for n in NODES:
    for eq in re.findall(r'\((\d\.\d+)\)', n['short']):
        LABEL.setdefault(f'({eq})', n['id'])
LABEL.update({'(4.12)': 'std-sin', '(3.4)': 'def-cumul', '(1.2)': 'def-equidist', '(1.4)': 'def-p', '(1.5)': 'def-orbit', '(2.1)': 'step-2-1',
              '(2.3)': 'step-2-3', '(2.6)': 'def-u', '(3.1)': 'step-3-1', '(3.2)': 'lem-3-3', '(3.3)': 'step-3-3', '(4.4)': 'step-crofton', '(4.6)': 'step-4-6',
              '(4.8)': 'lem-4-2', '(4.7)': 'lem-4-2', '(4.9)': 'prop-4-3', '(4.10)': 'step-4-10', '(4.11)': 'step-4-11', '(4.13)': 'step-4-13', '(5.3)': 'step-5-3',
              '(5.4)': 'step-5-4', '(5.5)': 'step-5-4', '(5.7)': 'step-5-7', '(5.8)': 'step-5-8', '(5.9)': 'step-5-9', '(1.6)': 'thm-1-3', '(4.1)': 'step-4-1',
              '(4.5)': 'def-lg', '(1.3)': 'def-nco', '(2.4)': 'def-fourier', '(2.5)': 'def-modes', '(2.7)': 'def-u'})
# a citation like "[2, Cor. 4.2]" is linked as "Bohr–Lefeuvre–Paternain, Cor. 4.2": a wikilink's label cannot hold a bracket
CITED = {'[2, Cor. 4.2]': ('w2-cor42', 'Bohr–Lefeuvre–Paternain, Cor. 4.2'), '[2, Lemma 5.2]': ('w2-lem52', 'Bohr–Lefeuvre–Paternain, Lemma 5.2'),
         '[6, Thm A]': ('w6-thmA', 'Contreras–Oliveira, Thm A'), '[16, Thm 1]': ('w16-thm1', 'Whitney, Thm 1'), '[16, Thm 2(a),(d)]': ('w16-thm2', 'Whitney, Thm 2(a),(d)'),
         '[5, Cor. 2.5]': ('w5-cor25', 'Constantine, Cor. 2.5'), '[5, Prop. 2.6]': ('w5-prop26', 'Constantine, Prop. 2.6'), '[13, Prop. A.1]': ('w13-a1', 'Mamani–Ruggiero, Prop. A.1'),
         '[8, §2.3]': ('w8-sec23', 'Han, §2.3')}
PHRASES = [(r'\bstructure equations\b', 'std-structure'), (r'\bMorse index theorem\b', 'std-morse-index'), (r'\bidentity theorem\b', 'std-identity'),
           (r'\bunique continuation\b', 'w15-d2'), (r'\bcutoff criterion\b', 'w15-b2'), (r'\banalytic elliptic regularity\b', 'w15-wf'),
           (r'\bMorse lemma\b', 'std-morse-lemma'), (r'\bGauss–Bonnet\b', 'std-gauss-bonnet'), (r'\bimplicit function theorem\b', 'std-ift'),
           (r'\bbumpy\b', 'w1-bumpy'), (r'\bLi–Staffa residual set\b', 'w11-thm11'), (r'\borientation double cover\b', 'step-double-cover'),
           (r'\bHerglotz transform\b', 'std-herglotz'), (r'\bLebesgue differentiation\b', 'std-measure'), (r'\bFatou\b', 'std-measure'),
           (r'\bBy Hopf\b', 'w9-hopf')]

def math_ranges(text):
    out, i = [], 0
    while i < len(text):
        if text[i] == '$' and (i == 0 or text[i - 1] != '\\'):
            close = '$$' if text[i:i + 2] == '$$' else '$'
            j = text.find(close, i + len(close))
            if j < 0: break
            out.append((i, j + len(close))); i = j + len(close)
        else: i += 1
    return out

def link(text, self_id):
    """Wikilinks for the first mention of each node in `text`, outside math; never to itself."""
    done = set()
    pats = [(re.escape(k) + r'(?![\d.])', v) for k, v in LABEL.items()] + [(re.escape(k), v) for k, v in CITED.items()] + PHRASES
    shown = {re.escape(k): lab for k, (_, lab) in CITED.items()}
    pats = [(p, t[0] if isinstance(t, tuple) else t) for p, t in pats]
    pats.sort(key=lambda p: -len(p[0]))
    spans = []
    for pat, target in pats:
        if target == self_id or target not in BY: continue
        for m in re.finditer(pat, text):
            a, b = m.span()
            if any(x <= a < y for x, y in math_ranges(text)) or any(not (b <= x or a >= y) for x, y, _ in spans): continue
            if target in done: break
            spans.append((a, b, target)); done.add(target); break
    for a, b, target in sorted(spans, reverse=True):
        lab = next((v for k, v in shown.items() if re.fullmatch(k, text[a:b])), text[a:b])
        text = text[:a] + f'[[{target}|{lab}]]' + text[b:]
    return text

def displays(text):
    text = re.sub(r'[ \t]*\$\$(.+?)\$\$[ \t]*', lambda m: '\n$$\n' + m.group(1).strip() + '\n$$\n', text, flags=re.S)
    return re.sub(r'\n{3,}', '\n\n', re.sub(r'\n\n(\$\$\n)', r'\n\1', text)).strip()

def callout(kind, head, body):
    body = displays(body)
    lines = [f'> [!{kind}]{head}']
    for ln in body.split('\n'): lines.append('> ' + ln if ln.strip() else '>')
    return '\n'.join(lines)

ORIGIN_NOTE = {'stated': 'Stated in the draft', 'in-text': 'Said in the running text of the draft, not as a numbered statement',
               'explicit': 'Not said as such in the draft: made explicit in reading it', 'cited': 'As the draft cites it; not checked against the cited work',
               'standard': 'Used in the draft without a reference'}

def card(n):
    t, typ = title(n), ctype(n)
    refs = []
    if n['work']:
        slug, _ = BIB[n['work']]
        at = re.sub(r'^\[\d+,?\s*', '', plain(n['where'])).replace('[', '').replace(']', '')     # a wikilink's label cannot hold a bracket
        refs.append(f'[[{slug}|{at}]]')
    fm = ['---', f'id: {vid(n)}', f'type: {typ}', 'rigor: outline' if n['origin'] in ('explicit', 'in-text') else 'rigor: stated']
    if refs: fm += ['references:'] + [f'  - {json.dumps(r, ensure_ascii=False)}' for r in refs]
    fm.append('---')
    named = NUMBERED.match(plain(n['short']))
    head = f'# {t}' if named else f'# {HEAD[typ]} — {t}'
    out = ['\n'.join(fm), '', head, '', plain(n['title'] or t) + '.', '', '## Statement', '', callout(CALLOUT[typ], ' ' + (plain(n['short']) if named else t), link(n['statement'], n['id'])), '']
    if n['proof']:
        out += ['', '## Proof', '', callout('note', '- Proof (click to expand)', link(n['proof'], n['id'])), '']
    notes = [f'- {ORIGIN_NOTE[n["origin"]]}; {plain(n["where"])}.']
    deps = n['about'] + n['uses']
    if deps: notes.append('- Rests on: ' + ', '.join(f'[[{d}|{title(BY[d]).split(" — ")[0]}]]' for d in dict.fromkeys(deps) if BY[d]['kind'] != 'work') + '.')
    out += ['', '## Notes', '', callout('note', '- Notes (click to expand)', '\n'.join(notes)), '']
    return '\n'.join(out)

def bib(w):
    slug, _ = BIB[w['id']]
    label = w['short'].split(']')[0].lstrip('[')
    body = [f'---', 'kind: "reference"', 'type: object', f'label: {label}', '---', '', f'# [{label}] {w["short"].split("] ", 1)[1]}, {w["title"]}', '', w['ref']]
    if w['url']: body += ['', w['url']]
    return slug, '\n'.join(body) + '\n'

# ---------------------------------------------------------------- the narrative, in the paper's order
E = lambda *ids: '\n\n'.join(f'![[{i}]]' for i in ids)
SECTIONS = [
 ('00-introduction', '0', 'Grassmannian equidistribution of closed geodesics for generic metrics on surfaces', [
  'For a Baire-generic smooth metric on any closed surface, orientable or not, some sequence of closed geodesics equidistributes in the bundle of unoriented tangent lines with respect to Liouville measure: their directions, and not only their footprints on the surface.',
  'This network is read from a draft of fourteen pages. Each numbered statement of the draft, each definition and display it uses, and each result it takes from another paper is a card; the steps the draft runs through quickly are written out as cards of their own and marked as made explicit. The dependencies between them are the edges.',
  '## The objects',
  E('def-g1', 'def-liouville', 'def-equidist'),
  '## The theorem',
  E('thm-1-1'),
  'Base equidistribution for generic metrics is [[w11-thm11|Li and Staffa’s theorem]]; the point here is the angular part. The proof splits the space of metrics by conjugate points.',
  E('def-nco', 'def-flow', 'def-p'),
  'On the side with conjugate points, the invariant measures with the right base projection are generically only Liouville, so any base-equidistributed sequence is automatically equidistributed in lines:',
  E('thm-1-2'),
  'On the interior of the side without conjugate points, more is true: single closed geodesics approximate Liouville measure.',
  E('def-orbit', 'thm-1-3'),
  '## Where it stands',
  E('rem-relation'),
 ]),
 ('01-preliminaries', '1', 'Preliminaries', [
  'All unit tangent bundles are identified with one compact space, so that measures of different metrics can be compared; the set $\\mathcal P_g$ then behaves well under limits of metrics.',
  E('def-y', 'step-2-1'),
  '## Conjugate points and the index form',
  'Conjugate points are detected by a negative compactly supported variation of the index form, which makes them an open condition, and they rule out positive Jacobi solutions.',
  E('def-index', 'step-conj-open', 'step-2-3', 'step-co-dense'),
  '## Fourier modes',
  'On an oriented surface, a measure in $\\mathcal P_g$ is a distribution with vertical Fourier modes. Its positive-frequency part is again invariant, and this is the object the rest of the argument studies.',
  E('def-fourier', 'def-modes', 'def-u'),
 ]),
 ('02-metrics-with-conjugate-points', '2', 'Metrics with conjugate points', [
  'Normalized area projection forces the support of an invariant measure to contain every direction with conjugate points: outside the support, the Herglotz function would produce a positive Jacobi solution.',
  E('step-3-1', 'step-double-cover', 'lem-3-1'),
  'Combined with base equidistribution, this puts conjugate points on one of the closed geodesics.',
  E('def-cumul', 'step-weak-limit', 'cor-3-2'),
  '## Analytic rigidity',
  'For an analytic metric, positive-frequency invariant distributions have analytic wavefront set in a half cone, so they are analytic near any direction with a negative index variation. A hyperbolic orbit with a transverse homoclinic then spreads a constant value over an open set, and unique continuation does the rest.',
  E('step-3-3', 'lem-3-3', 'prop-3-4'),
  '## Density and the category argument',
  'Generic surface dynamics and analytic approximation reach such a metric near any metric with conjugate points, and a closed-graph argument makes the uniqueness set a $G_\\delta$. This proves [[thm-1-2|Theorem 1.2]].',
  E('prop-3-5', 'step-bn-closed'),
 ]),
 ('03-geodesic-currents', '3', 'Geodesic currents without conjugate points', [
  'From here on $\\chi(M)<0$. A metric without conjugate points turns an invariant measure into a geodesic current, and the intersection pairing of currents sees the angular distribution of the measure.',
  E('def-current', 'step-4-1', 'step-lines', 'def-c-nu'),
  '## The Liouville current',
  E('step-crofton', 'def-lg', 'step-4-6', 'lem-4-1', 'lem-4-2'),
  '## A sharp angular inequality',
  'Counting short crossing segments bounds the self-intersection of a current by a sine integral over each fibre, whose Fourier expansion is maximal only for the uniform distribution. So the Liouville current determines the measure once the base projection is fixed.',
  E('step-4-10', 'step-4-11', 'step-4-13', 'prop-4-3'),
 ]),
 ('04-interior-of-the-no-conjugate-set', '4', 'The interior of the no-conjugate set', [
  'In $\\mathcal O$, closed geodesics minimize in their free homotopy classes, are unique there and are nondegenerate, so their lengths are smooth functions of the metric.',
  E('lem-5-1', 'lem-5-2', 'step-5-3'),
  '## Conformal selection',
  'Approximate the Liouville current by weighted single curves and maximize a penalized length over a finite family of conformal changes: at the maximum, the orbital measures have prescribed base moments. Their limits then have the right current and the right base projection, and the angular inequality identifies them.',
  E('step-5-4', 'step-5-6', 'step-5-7', 'step-5-8', 'step-5-9', 'prop-5-3'),
  '## The category argument',
  'Nondegeneracy makes “having a closed geodesic whose probability is $1/k$-close to Liouville” an open condition, and the selection makes it dense. This proves [[thm-1-3|Theorem 1.3]].',
  E('def-ek'),
 ]),
 ('05-proof-of-the-main-theorem', '5', 'Proof of the main theorem', [
  'For $\\chi(M)\\ge0$ the interior $\\mathcal O$ is empty; individual convergence implies cumulative convergence; and the two residual sets together with the nowhere dense boundary $\\partial\\mathcal N$ give [[thm-1-1|Theorem 1.1]].',
  E('step-hopf-empty', 'step-indiv-cum'),
  '## Two consequences and a caution',
  E('cor-6-1', 'rem-6-2'),
 ]),
 ('06-what-the-argument-takes-from-elsewhere', '6', 'What the argument takes from elsewhere', [
  'The results of other papers the draft uses, as it cites them, and the standard facts it uses without a reference.',
  '## Dynamics of geodesic flows',
  E('w1-bumpy', 'w6-thmA', 'w6-accum', 'w6-homoclinic', 'w11-thm11', 'w12-thm14', 'w9-hopf'),
  '## Invariant distributions and analytic microlocal analysis',
  E('w2-fourier', 'w2-cor42', 'w2-lem52', 'w8-sec23', 'w15-wf', 'w15-b2', 'w15-d2', 'w16-thm1', 'w16-thm2'),
  '## Surfaces without conjugate points and geodesic currents',
  E('w3-currents', 'w5-cor25', 'w5-prop26', 'w5-liouville', 'w13-a1'),
  '## Background cited in the introduction',
  E('w4-question', 'w7-spec', 'w8-thm11', 'w10-thm', 'w12-finsler', 'w14-question'),
  '## Standard facts',
  E(*[n['id'] for n in NODES if n['kind'] == 'standard']),
 ]),
]

def write(rel, text):
    p = os.path.join(OUT, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, 'w') as f: f.write(text)

# every card is in the narrative exactly once
embedded = [m for _, _, _, parts in SECTIONS for part in parts for m in re.findall(r'!\[\[([^\]]+)\]\]', part)]
cards = [n for n in NODES if n['kind'] != 'work']
assert sorted(embedded) == sorted(n['id'] for n in cards), (set(n['id'] for n in cards) ^ set(embedded))

for i, (name, sec, head, parts) in enumerate(SECTIONS):
    fm = ['---', f'topic: {TOPIC}', 'type: topic', f'section: "{sec}"']
    if i == 0: fm += [f'date: {DATE}', 'tags: [closed-geodesics, equidistribution, geodesic-flows, surfaces]']
    write(f'{name}.md', '\n'.join(fm + ['---', '', f'# {head}', '', '\n\n'.join(parts), '']))
for n in cards:
    folder = {'corollary': 'corollaries'}.get(ctype(n), ctype(n) + 's')
    write(f'{POOL}/atoms/{folder}/{n["id"]}.md', card(n))
for w in (n for n in NODES if n['kind'] == 'work'):
    slug, text = bib(w); write(f'bibliography/references/{slug}.md', text)
edges = 0
for n in cards:
    for d in dict.fromkeys(n['about'] + n['uses']):
        if BY[d]['kind'] == 'work': continue
        kind = 'uses' if d in n['uses'] and d not in n['about'] else ('references' if BY[d]['kind'] == 'definition' else 'depends')
        verb = {'uses': 'the proof consumes the target', 'references': 'a term of the statement', 'depends': 'the statement builds on the target'}[kind]
        eid = hashlib.sha256(f'{n["id"]}>{d}>{kind}'.encode()).hexdigest()[:12]
        write(f'{POOL}/edges/{kind}/{n["id"]}→{d}.md', '\n'.join(['---', f'id: {eid}', f'kind: {kind}', 'ref:', f'  - "[[{n["id"]}]]"', f'  - "[[{d}]]"', '---', '',
              f'# `{n["id"]}` → `{d}`', '', f'**{kind}**: [[{n["id"]}]] {kind} [[{d}]] — {verb}.', '']))
        edges += 1
write('README.md', '\n'.join([f'# {SECTIONS[0][2]}', '', SECTIONS[0][3][0], '',
    'A network in the format of CloK’s networks: the argument in prose in the numbered sections, every statement it turns on as a card under',
    f'`{POOL}/atoms/`, every dependency as a file under `{POOL}/edges/`, and the cited papers under `bibliography/references/`.',
    f'{len(cards)} statements, {edges} edges, {len(BIB)} works cited, {len(SECTIONS)} sections. Read from a draft; nothing here is checked against the cited works.', '',
    'Regenerate: `python3 source/make_vault.py` (the content is `source/data.json`, written by `source/build_data.py`).', '']))
print(f'{len(cards)} cards, {edges} edges, {len(BIB)} references, {len(SECTIONS)} sections -> {OUT}')
