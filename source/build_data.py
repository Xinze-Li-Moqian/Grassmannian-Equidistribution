#!/usr/bin/env python3
"""The network of the paper in ../paper, read from its LaTeX: paper/main.tex, the section files it inputs and the
bibliography it inputs. Writes data.json beside this file; make_vault.py writes the network from it.

    python3 source/build_data.py

What becomes a card
  - every theorem, proposition, lemma, corollary and remark, and the local lemma, with its proof wherever the paper puts it;
  - every passage of running text the paper refers back to: one holding a numbered display ("(2.2)"), or one stating a
    result that a later proof cites by its section ("the residual set of Section 2.3"). PASSAGES fixes where each begins
    and ends, by its first and last words, and gives it a title taken from its own wording;
  - the two results set off under italic headings, "Continuity of the endpoints" and "Individual approximation without
    focal points";
  - a display inside a statement that another statement uses as a condition ((1.2) and (1.4)): a card of its own, so that
    using the condition is not read as using the theorem it is displayed in;
  - the list of references, as the last section: one card citing every work. The compiler publishes a work only when a
    card cites it, and the introduction cites works that no statement does.
The rest is the narrative: the paper's text in its order, with each card in its place. Every sentence of the paper is
written once, in the narrative or in a card. A theorem proved later in the paper is shown again where its proof stands.

Links and edges
  \\ref and \\eqref link to the card holding their target. A section reference links to the card holding the result it
  points to (SECTION_LINKS), or stays text where that is the card it stands in. A link in a statement is an edge `depends`
  (`references` when it reaches a definition or a display card); a link in a proof is an edge `uses`. A citation links to
  its work in the bibliography and is recorded on the card with its locator.
"""
import json, os, re, sys, unicodedata
from datetime import date

HERE = os.path.dirname(os.path.abspath(__file__))
PAPER = os.path.join(os.path.dirname(HERE), 'paper')
OUT = os.path.join(HERE, 'data.json')


def read(rel):
    with open(os.path.join(PAPER, rel), encoding='utf-8') as f:
        return f.read()


def fail(msg):
    sys.exit(f'build_data: {msg}')


# ---------------------------------------------------------------- what the running text contributes
def P(id, kind, title, file, start, end, proof_from=None, proof=None):
    """A passage of running text, from the words `start` to the words `end` in `file`. Its proof begins at the words
    `proof_from`, or stands elsewhere: `proof` = (file, start, end). `title` is None where the paper sets one in italics."""
    return dict(id=id, kind=kind, title=title, file=file, start=start, end=end, proof_from=proof_from, proof=proof)


PASSAGES = [
    P('liouville', 'definition', 'Liouville probability and its image on G₁(M) (1.1)', '01-introduction',
      r'Let $M$ be a closed connected smooth surface. Write', r'Both formulas are independent of the frame, including its orientation.'),
    P('no-focal', 'claim', None, '01-introduction',
      r'For each fixed metric without focal points on a closed surface of', r'This includes all nonpositively curved metrics on such a surface.',
      proof=('06-conclusion', r'\medskip \noindent\textit{Individual approximation without focal points.}',
             r'In either case symmetrization preserves the limit.')),
    P('regions', 'definition', 'The sets 𝒩, 𝒞 and 𝒪 (1.3)', '01-introduction',
      r'Put \begin{equation}\label{eq:regions}', r'for reversal and $\pi:S_gM\to M$ for projection.'),
    P('orbital', 'definition', 'Symmetrized orbital measures (1.5)', '01-introduction',
      r'For a closed geodesic $\gamma$ of length $\ell$, its symmetrized', r'\end{equation}'),
    P('pg', 'claim', 'Compactness and closed graph of 𝒫g (2.1)', '02-preliminaries',
      r'Write $\mathcal P_g$ for the probabilities satisfying', r'test is equivalent to flow invariance.',
      proof_from=r'Indeed, projection and reversal pass to weak limits.'),
    P('lift', 'claim', 'Lift to the orientation double cover', '02-preliminaries',
      r'If $M$ is nonorientable, give its connected orientation double cover', r'uniqueness upstairs implies uniqueness downstairs.'),
    P('index-form', 'claim', 'The normal index form (2.2), conjugate points and openness of 𝒞', '02-preliminaries',
      r'For $z\in S_gM$ let $\gamma_z(t)=\pi(\varphi_t^g z)$.', r'invariant set, and $\mathcal C$ is open.'),
    P('positive-jacobi', 'claim', 'Positive Jacobi solutions (2.3)', '02-preliminaries',
      r'A positive solution of the normal Jacobi equation', r'admits no positive global normal Jacobi solution.',
      proof_from=r'This follows by writing $b=j(b/j)$'),
    P('frame', 'claim', 'The frame X, H, V and the Jacobi equation', '02-preliminaries',
      r'Suppose that $M$ is oriented. Write $X=X_g$', r'since $\xi_t$ would annihilate the entire frame.'),
    P('fourier-modes', 'claim', 'Fourier modes (2.4)', '02-preliminaries',
      r'Write $\Omega_k=\ker(V-ik)$', r'the mode equations follow by testing against single modes.',
      proof_from=r'Indeed, $[V,\eta_\pm]=\pm i\eta_\pm$'),
    P('regularity', 'claim', 'Regularity theorem of Bohr, Lefeuvre and Paternain', '02-preliminaries',
      r'We use the regularity theorem of Bohr, Lefeuvre and Paternain', r'consists of geodesics without conjugate points.'),
    P('positive-frequency', 'definition', 'The positive-frequency construction (2.5)–(2.7)', '02-preliminaries',
      r'For $\mu\in\mathcal P_g$ disintegrate over normalized area.', r'derivative of $\operatorname{Im} F$.'),
    P('residual-set', 'claim', 'The residual set of Section 2.3', '02-preliminaries',
      r'On any closed surface, possibly nonorientable, there is a residual', r'nonzero scalar.',
      proof_from=r'Indeed, apply Contreras'),
    P('analytic-wavefront', 'claim', 'Analytic wavefront sets (2.8)', '02-preliminaries',
      r'For the analytic part of the argument we use the analytic wavefront', r'then vanishing on a nonempty open set implies $w=0$ on $Z$.'),
    P('bonahon', 'claim', 'Density theorem for currents (4.1)', '04-currents',
      r'A nontrivial free homotopy class, taken up to inversion, defines a', r'This gives the assertions about the pairing downstairs.',
      proof_from=r'For clarity, these two facts pass to a nonorientable'),
    P('endpoints', 'claim', None, '04-currents',
      r'\medskip \noindent\textit{Continuity of the endpoints.}', r'The backward rays give $v_h^-$.',
      proof_from=r'To prove this, take'),
    P('liouville-current', 'definition', 'The Liouville current (4.2)–(4.5)', '04-currents',
      r'Define the unnormalized Liouville measure and its current by', r'This extends marked length and gives $\ell_g(C_g)=A_g$.'),
    P('length-variation', 'claim', 'First variation of length (5.2)–(5.3)', '05-selection',
      r'For a closed-curve current $c$ denote its geodesic representative at', r'continuation neighborhood for infinitely many curves.',
      proof_from=r'The curve variation vanishes by stationarity'),
]

# Every section reference, by the words around it: the card holding the result it points to, or None where that is the
# card the reference stands in.
SECTION_LINKS = [
    ('01-introduction', r'from Gelfert and Ruggiero \cite{GR} in Section~\ref{sec:conclusion}', 'no-focal'),
    ('03-conjugate-points', r'the regularity theorem in Section~\ref{sec:fourier}', 'regularity'),
    ('03-conjugate-points', r'The calculation in Section~\ref{sec:fourier}', 'frame'),
    ('03-conjugate-points', r'use the lift of $\mu$ from Section~\ref{sec:measures}', 'lift'),
    ('03-conjugate-points', r'as in Section~\ref{sec:fourier}', 'frame'),
    ('03-conjugate-points', r'By Section~\ref{sec:measures} it is open', 'index-form'),
    ('03-conjugate-points', r'residual set of Section~\ref{sec:inputs}', 'residual-set'),
    ('03-conjugate-points', r'topologies by Section~\ref{sec:measures}', 'index-form'),
    ('03-conjugate-points', r'Thus Section~\ref{sec:inputs} gives nondegeneracy', 'residual-set'),
    ('03-conjugate-points', r'Transversality follows from Section~\ref{sec:inputs}', 'residual-set'),
    ('03-conjugate-points', r'from Section~\ref{sec:measures} must therefore', 'lift'),
    ('03-conjugate-points', r'the closed graph property in Section~\ref{sec:measures}', 'pg'),
    ('05-selection', r'By the density theorem of Section~\ref{sec:currents}', 'bonahon'),
    ('06-conclusion', r'Section~\ref{sec:selection} proves the theorem in all remaining cases', None),
    ('06-conclusion', r'We justify the assertion in Section~\ref{sec:previous}', None),
    ('06-conclusion', r'by the lift in Section~\ref{sec:measures}', 'lift'),
]
# A statement named in words rather than by \ref: (file, words around it, the words linked, card).
PHRASE_LINKS = [
    ('03-conjugate-points', r'By the local lemma in that section', 'local lemma', 'local-lemma'),
]
TAGS = ['closed-geodesics', 'equidistribution', 'geodesic-flows', 'surfaces']


# ---------------------------------------------------------------- reading TeX
def group(text, i):
    """The group opening at text[i] ('{' or '['), as (content, index past its end). Braces nest; a backslash escapes."""
    close = {'{': '}', '[': ']'}[text[i]]
    depth, j = 0, i + 1
    while j < len(text):
        c = text[j]
        if c == '\\':
            j += 2
            continue
        if c == '{':
            depth += 1
        elif c == '}':
            if depth == 0 and close == '}':
                return text[i + 1:j], j + 1
            depth -= 1
        elif c == close and depth == 0:
            return text[i + 1:j], j + 1
        j += 1
    fail(f'unbalanced group at {text[i:i + 40]!r}')


def command(text, name):
    """(optional argument or None, argument) of the first \\name in text."""
    m = re.search(r'\\' + name + r'(?![A-Za-z])', text)
    if not m:
        fail(f'no \\{name}')
    i, opt = m.end(), None
    if text[i] == '[':
        opt, i = group(text, i)
    while text[i].isspace():
        i += 1
    return opt, group(text, i)[0]


def words(phrase):
    """A pattern for `phrase` in which every run of white space matches any run of white space."""
    return r'\s+'.join(map(re.escape, phrase.split()))


def find(text, phrase, where, after=None):
    """The first match of `phrase` after `after`; without `after`, the only match in the text."""
    hits = [m for m in re.finditer(words(phrase), text) if after is None or m.start() >= after]
    if not hits:
        fail(f'{where}: words not found: {phrase!r}')
    if after is None and len(hits) > 1:
        fail(f'{where}: words found {len(hits)} times: {phrase!r}')
    return hits[0]


def kebab(s):
    return re.sub(r'(?<=[a-z])(?=[A-Z])', '-', s).replace(' ', '-').lower()


MAIN = read('main.tex')
OPERATORS = dict(re.findall(r'\\DeclareMathOperator\{\\(\w+)\}\{([^}]*)\}', MAIN))
ENVS = {}
for star, env, shared, name, within in re.findall(r'\\newtheorem(\*?)\{(\w+)\}(?:\[(\w+)\])?\{([^}]*)\}(?:\[(\w+)\])?', MAIN):
    if not star and not (shared == 'theorem' or (env == 'theorem' and within == 'section')):
        fail(f'environment {env} is not numbered with the theorems, by section')
    ENVS[env] = dict(name=name, numbered=not star)
if not re.search(r'\\numberwithin\{equation\}\{section\}', MAIN):
    fail('equations are expected to be numbered by section')
TITLE_TEX = re.sub(r'\\\\\s*', ' ', command(MAIN, 'title')[1]).strip()
ABSTRACT_TEX = re.search(r'\\begin\{abstract\}(.*?)\\end\{abstract\}', MAIN, re.S).group(1)
INPUTS = re.findall(r'^\\input\{([^}]+)\}', MAIN, re.M)
SECTION_FILES = [f for f in INPUTS if f.startswith('sections/')]
BIB_FILES = [f for f in INPUTS if not f.startswith('sections/')]
if len(BIB_FILES) != 1:
    fail(f'expected one bibliography among the inputs, found {BIB_FILES}')
SOURCES = ['main.tex'] + [f + '.tex' for f in INPUTS]

# ---------------------------------------------------------------- the bibliography
_bib = read(BIB_FILES[0] + '.tex').split(r'\begin{thebibliography}', 1)[1].split(r'\end{thebibliography}', 1)[0]
_parts = re.split(r'\\bibitem\{([^}]+)\}', _bib)
WORKS = [dict(key=k, number=n, id='ref-' + kebab(k), tex=t.strip()) for n, (k, t) in enumerate(zip(_parts[1::2], _parts[2::2]), start=1)]
WORK = {w['key']: w for w in WORKS}

# ---------------------------------------------------------------- pass 1: the structure and its numbers
HEADING = re.compile(r'\\(sub)?section\{')
BEGIN = re.compile(r'\\begin\{(' + '|'.join(map(re.escape, list(ENVS) + ['proof', 'equation'])) + r')\}')
SPEC = {p['id']: p for p in PASSAGES}
SECTIONS, LABELS, NODES = [], {}, {}


def scan(file, text):
    """The spans of one section file, in order: headings, statements, proofs, displays and passages."""
    spans = []
    for m in HEADING.finditer(text):
        title, i = group(text, m.end() - 1)
        lm = re.match(r'\s*\\label\{([^}]+)\}', text[i:])
        spans.append(dict(what='subsection' if m.group(1) else 'section', title=title,
                          label=lm.group(1) if lm else None, a=m.start(), b=i + (lm.end() if lm else 0)))
    for m in BEGIN.finditer(text):
        env = m.group(1)
        close = '\\end{%s}' % env
        end = text.index(close, m.end())
        i, opt = m.end(), None
        if text[i] == '[':
            opt, i = group(text, i)
        lm = re.match(r'\s*\\label\{([^}]+)\}', text[i:end])
        spans.append(dict(what=env if env in ('proof', 'equation') else 'env', env=env, opt=opt,
                          label=lm.group(1) if lm else None, body=text[i + (lm.end() if lm else 0):end],
                          a=m.start(), b=end + len(close)))
    for p in PASSAGES:
        for part, (f, start, end) in (('statement', (p['file'], p['start'], p['end'])), ('proof', p['proof'] or (None,) * 3)):
            if f == file:
                a = find(text, start, file)
                b = find(text, end, file, after=a.start())
                spans.append(dict(what='passage', id=p['id'], part=part, a=a.start(), b=b.end()))
    return sorted(spans, key=lambda s: s['a'])


def strip_head(raw):
    """A passage without its italic heading, and the heading."""
    m = re.match(r'\\medskip\s*\\noindent\s*\\textit\{', raw)
    if not m:
        return raw, None
    italic, i = group(raw, m.end() - 1)
    return raw[i:], italic.strip().rstrip('.')


for f in SECTION_FILES:
    file, text = os.path.basename(f), read(f + '.tex')
    spans = scan(file, text)
    outer = [s for s in spans if s['what'] != 'equation']
    for x, y in zip(outer, outer[1:]):
        if y['a'] < x['b']:
            fail(f'{file}: {x["what"]} {x.get("label") or x.get("id")} overlaps {y["what"]} {y.get("label") or y.get("id")}')
    if outer[0]['what'] != 'section':
        fail(f'{file} does not begin with \\section')
    sec = len(SECTIONS) + 1
    LABELS[outer[0]['label']] = dict(kind='section', number=str(sec), node=None)
    S = dict(file=file, number=sec, title=outer[0]['title'], text=text, start=outer[0]['b'], spans=outer[1:])
    SECTIONS.append(S)
    thm = sub = 0
    previous = None                       # the statement just before, while nothing else intervenes
    for s in S['spans']:
        s['where'] = f'{sec}.{sub}' if sub else str(sec)
        if s['what'] == 'subsection':
            sub += 1
            s['where'] = s['number'] = f'{sec}.{sub}'
            LABELS[s['label']] = dict(kind='section', number=s['number'], node=None)
        elif s['what'] == 'env':
            env = ENVS[s['env']]
            number = None
            if env['numbered']:
                thm += 1
                number = f'{sec}.{thm}'
            nid = s['label'].replace(':', '-') if s['label'] else kebab(env['name'])
            if nid in NODES:
                fail(f'two cards named {nid}')
            title = f'{env["name"]} {number}' if number else env['name']
            if s['opt']:
                title += f' — {s["opt"]}'
            NODES[nid] = dict(id=nid, kind='lemma' if s['env'] == 'locallemma' else s['env'], number=number, title=title,
                              heading=title, where=s['where'], proved=[], statement_tex=(file, s['body']), proof_tex=[])
            if s['label']:
                LABELS[s['label']] = dict(kind='env', number=number, node=nid)
            s['node'] = nid
        elif s['what'] == 'proof':
            m = re.search(r'\\ref\{([^}]+)\}', s['opt'] or '')
            s['node'] = m.group(1).replace(':', '-') if m else (previous or {}).get('node')
            if s['node'] is None:
                fail(f'{file}: a proof that follows no statement')
            s['again'] = previous is None or previous.get('node') != s['node']
        elif s['what'] == 'passage':
            s['raw'], italic = strip_head(text[s['a']:s['b']])
            p = SPEC[s['id']]
            if italic and not p['title']:
                p['title'], p['italic'] = italic, True
            if s['part'] == 'statement':
                statement, proof = s['raw'], ''
                if p['proof_from']:
                    k = find(s['raw'], p['proof_from'], s['id']).start()
                    statement, proof = s['raw'][:k], s['raw'][k:]
                em = re.match(r'\s*\\emph\{', statement)
                if em:
                    inner, i = group(statement, em.end() - 1)
                    if not statement[i:].strip():
                        statement = inner
                NODES[p['id']] = dict(id=p['id'], kind=p['kind'], number=None, title=p['title'], where=s['where'], proved=[],
                                      statement_tex=(file, statement), proof_tex=[(None, file, proof)] if proof.strip() else [],
                                      passage=True)
            s['node'] = p['id']
        previous = s if s['what'] == 'env' else None
    eqn = 0
    for s in spans:                       # displays: their numbers, and the card each stands in
        if s['what'] != 'equation':
            continue
        eqn += 1
        number = f'{sec}.{eqn}'
        host = next((o for o in outer if o['a'] < s['a'] and s['b'] <= o['b']), None)
        if not s['label']:
            fail(f'{file}: display ({number}) has no label')
        if host is None or host['what'] not in ('env', 'proof', 'passage'):
            fail(f'{file}: display ({number}) stands in running text that no card holds: add a passage')
        LABELS[s['label']] = dict(kind='equation', number=number, node=host['node'], body=s['body'],
                                  in_statement_of=host['node'] if host['what'] == 'env' else None)

for p in PASSAGES:
    if p['id'] not in NODES:
        fail(f'passage {p["id"]}: {p["file"]} is not among the inputs of main.tex')
    NODES[p['id']]['title'] = p['title']
    NODES[p['id']]['heading'] = f'{p["kind"].capitalize()} — {p["title"]}'

for S in SECTIONS:                        # proofs standing apart from their statements, and passages proved elsewhere
    for s in S['spans']:
        if s['what'] == 'proof':
            if s['node'] not in NODES:
                fail(f'{S["file"]}: a proof of an unknown statement {s["node"]}')
            NODES[s['node']]['proof_tex'].append((s['opt'], S['file'], s['body']))
            if s['again']:
                NODES[s['node']]['proved'].append(s['where'])
        elif s['what'] == 'passage' and s['part'] == 'proof':
            NODES[s['node']]['proof_tex'].append((None, S['file'], s['raw']))
            NODES[s['node']]['proved'].append(s['where'])

# a display inside a statement that another statement uses as a condition gets a card of its own
for label, L in list(LABELS.items()):
    if L['kind'] != 'equation' or not L['in_statement_of']:
        continue
    host = L['in_statement_of']
    pattern = re.compile(r'\\eqref\{%s\}' % re.escape(label))
    if any(pattern.search(n['statement_tex'][1]) for n in NODES.values() if n['id'] != host and n['statement_tex']):
        nid = 'eq-' + label.split(':', 1)[1]
        title = f'Display ({L["number"]}) in {NODES[host]["title"]}'
        NODES[nid] = dict(id=nid, kind='definition', number=None, title=title, heading=f'Definition — {title}',
                          where=NODES[host]['where'], proved=[], statement_tex=None, proof_tex=[], display=label, host=host)
        L['node'] = nid

# ---------------------------------------------------------------- pass 2: TeX to Markdown, with links
ACCENT = {"'": '\u0301', '"': '\u0308', '`': '\u0300', '^': '\u0302', '~': '\u0303'}
LINKS = {}                                # (card, part) -> {target: how}
CITES = {}                                # card -> [(work id, locator)]
USED = set()
STASH = []


def protect(md):
    """Finished Markdown that the text conversion must leave alone."""
    STASH.append(md)
    return f'\ue000{len(STASH) - 1}\ue001'


def unprotect(s):
    while '\ue000' in s:
        s = re.sub('\ue000(\\d+)\ue001', lambda m: STASH[int(m.group(1))], s)
    return s


def math(m):
    return re.sub(r'\\(' + '|'.join(OPERATORS) + r')(?![A-Za-z])', lambda x: r'\operatorname{%s}' % OPERATORS[x.group(1)], m)


def text_part(s):
    s = re.sub(r'\\([\'"`^~])\{?([A-Za-z])\}?', lambda m: m.group(2) + ACCENT[m.group(1)], s)
    s = re.sub(r'\\(medskip|smallskip|bigskip|noindent|par)(?![A-Za-z])', '', s)
    s = s.replace('---', '—').replace('--', '–').replace('``', '“').replace("''", '”').replace("'", '’').replace('~', '\u00a0')
    return re.sub(r'\\([%&#_$])', r'\1', s)


def link(target, label, here, part, how='link'):
    if target is None or target == here:
        return label
    if here is not None:
        LINKS.setdefault((here, part), {}).setdefault(target, how)
    return protect(f'[[{target}|{label}]]')


def apply_rules(tex, file, here, part):
    for i, (f, ctx, target) in enumerate(SECTION_LINKS):
        m = re.search(words(ctx), tex) if f == file else None
        if m:
            if ('section', i) in USED:
                fail(f'{file}: words of a section link found twice: {ctx!r}')
            USED.add(('section', i))
            inner = m.group(0)
            r = re.search(r'Section~\\ref\{([^}]+)\}', inner)
            shown = link(target, f'Section\u00a0{LABELS[r.group(1)]["number"]}', here, part)
            tex = tex[:m.start()] + inner[:r.start()] + shown + inner[r.end():] + tex[m.end():]
    for i, (f, ctx, phrase, target) in enumerate(PHRASE_LINKS):
        m = re.search(words(ctx), tex) if f == file else None
        if m:
            if ('phrase', i) in USED:
                fail(f'{file}: words of a phrase link found twice: {ctx!r}')
            USED.add(('phrase', i))
            tex = tex[:m.start()] + m.group(0).replace(phrase, link(target, phrase, here, part), 1) + tex[m.end():]
    return tex


def cite(m, here):
    opt, key = m.group(1), m.group(2)
    if key not in WORK:
        fail(f'citation of an unknown work {key}')
    w = WORK[key]
    at = unprotect(text_part(re.sub(r"\$'\$", '′', opt[1:-1]))) if opt else ''
    if here is not None and (w['id'], at) not in CITES.setdefault(here, []):
        CITES[here].append((w['id'], at))
    # a '[' right before a wikilink would be read as part of it: a word joiner keeps them apart
    return protect('[\u2060' + f'[[{w["id"]}|{w["number"]}]]' + (f', {at}' if at else '') + ']')


def ref(m, here, part):
    word, kind, label = m.group(1), m.group(2), m.group(3)
    if label not in LABELS:
        fail(f'reference to an unknown label {label}')
    L = LABELS[label]
    if L['kind'] == 'section':
        fail(f'a section reference that SECTION_LINKS does not cover: {m.group(0)!r}')
    shown = f'({L["number"]})' if kind == 'eqref' else L['number']
    if word:
        shown = f'{word}\u00a0{shown}'
    return link(L['node'], shown, here, part, 'display' if NODES.get(L['node'], {}).get('display') else 'link')


def inline_commands(tex, here, part):
    """\\cite, \\ref, \\eqref, emphasis, \\href and the bibliography's macros, outside math."""
    tex = re.sub(r'\\cite(\[(?:[^\[\]$]|\$[^$]*\$)*\])?\{([^}]+)\}', lambda m: cite(m, here), tex)
    tex = re.sub(r'(?:(Theorem|Lemma|Proposition|Corollary|Remark|Section)~)?\\(ref|eqref)\{([^}]+)\}', lambda m: ref(m, here, part), tex)
    tex = re.sub(r'\\doi\{([^}]+)\}', lambda m: protect(f'[doi:{m.group(1)}](https://doi.org/{m.group(1)})'), tex)
    tex = re.sub(r'\\arxiv\{([^}]+)\}', lambda m: protect(f'[arXiv:{m.group(1)}](https://arxiv.org/abs/{m.group(1)})'), tex)
    out, i = [], 0
    for m in re.finditer(r'\\(emph|textit|textbf|href|nolinkurl)\{', tex):
        if m.start() < i:
            continue
        out.append(tex[i:m.start()])
        arg, j = group(tex, m.end() - 1)
        if m.group(1) == 'href':
            shown, j = group(tex, j)
            out.append(protect('[') + inline_commands(shown, here, part) + protect(f']({arg})'))
        elif m.group(1) == 'nolinkurl':
            out.append(arg)
        else:
            mark = protect('**' if m.group(1) == 'textbf' else '*')
            out.append(mark + inline_commands(arg, here, part) + mark)
        i = j
    out.append(tex[i:])
    return ''.join(out)


def md(tex, here=None, part=None, file=None):
    """Markdown with $-math for one stretch of the paper's TeX; links from `here` are recorded as its edges."""
    if file:
        tex = apply_rules(tex, file, here, part)
    tex = inline_commands(tex, here, part)
    out, i = [], 0
    for m in re.finditer(r'\\begin\{equation\}|\\\[|\$', tex):
        if m.start() < i:
            continue
        out.append(text_part(tex[i:m.start()]))
        if m.group(0) == '$':
            j = tex.index('$', m.end())
            out.append('$' + re.sub(r'\s+', ' ', math(tex[m.end():j])).strip() + '$')
            i = j + 1
            continue
        close = r'\]' if m.group(0) == r'\[' else r'\end{equation}'
        j = tex.index(close, m.end())
        body, tag = tex[m.end():j], ''
        lm = re.search(r'\\label\{([^}]+)\}', body)
        if lm:
            tag = r' \tag{%s}' % LABELS[lm.group(1)]['number']
            body = body[:lm.start()] + body[lm.end():]
        lines = [ln.strip() for ln in math(body).strip().split('\n') if ln.strip()]
        out.append('\n\n$$\n' + '\n'.join(lines) + tag + '\n$$\n\n')
        i = j + len(close)
    out.append(text_part(tex[i:]))
    paras = []
    for para in re.split(r'\n\s*\n', ''.join(out)):
        # ASCII white space only: the no-break spaces written for "~" stay
        para = para.strip() if para.lstrip().startswith('$$') else re.sub(r'[ \t\r\n\f\v]+', ' ', para).strip(' \t\r\n\f\v')
        if para:
            paras.append(para)
    s = unicodedata.normalize('NFC', unprotect('\n\n'.join(paras)))
    prose = re.sub(r'\$\$.*?\$\$|\$[^$]*\$', '', s, flags=re.S)
    stray = re.findall(r'\\[A-Za-z]+|[{}]', prose)
    if stray:
        fail(f'TeX left in the text: {sorted(set(stray))} in {s[:160]!r}')
    return s


for node in NODES.values():
    if node.get('display'):
        L = LABELS[node['display']]
        node['statement'] = md(r'\begin{equation}\label{%s}%s\end{equation}' % (node['display'], L['body']), node['id'], 'statement')
        node['proof'] = ''
        continue
    file, tex = node['statement_tex']
    node['statement'] = md(tex, node['id'], 'statement', file)
    parts = []
    for opt, file, tex in node['proof_tex']:
        body = md(tex, node['id'], 'proof', file)
        parts.append(f'*{md(opt, node["id"], "proof")}.* {body}' if opt else body)
    node['proof'] = '\n\n'.join(parts)


# ---------------------------------------------------------------- the narrative
def narrative(S):
    blocks, text, pos = [], S['text'], S['start']
    for s in S['spans'] + [dict(what='end', a=len(text), b=len(text))]:
        for para in re.split(r'\n\s*\n', text[pos:s['a']]):
            if para.strip():
                blocks.append(dict(type='text', text=md(para, None, None, S['file'])))
        if s['what'] == 'subsection':
            blocks.append(dict(type='heading', text=f'{s["number"]} {md(s["title"])}'))
        elif s['what'] == 'env' or (s['what'] == 'passage' and s['part'] == 'statement'):
            blocks.append(dict(type='card', id=s['node']))
        elif s['what'] == 'passage' or (s['what'] == 'proof' and s['again']):
            blocks.append(dict(type='card', id=s['node'], again=True))
        pos = s['b']
    return blocks


for S in SECTIONS:
    S['blocks'] = narrative(S)
unused = [r[1] for i, r in enumerate(SECTION_LINKS) if ('section', i) not in USED]
unused += [r[1] for i, r in enumerate(PHRASE_LINKS) if ('phrase', i) not in USED]
if unused:
    fail(f'link rules whose words were not found: {unused}')

# ---------------------------------------------------------------- edges
for nid, node in NODES.items():
    deps = {}
    for part in ('statement', 'proof'):
        for target, how in LINKS.get((nid, part), {}).items():
            kind = 'uses' if part == 'proof' else 'references' if how == 'display' or NODES[target]['kind'] == 'definition' else 'depends'
            deps.setdefault(target, kind)
    node['edges'] = [dict(to=t, kind=k) for t, k in deps.items()]
    node['cites'] = [dict(work=w, at=at.replace('\u00a0', ' ')) for w, at in CITES.get(nid, [])]
    where = f'Section {node["where"]}'
    proved = ' and '.join(f'Section {p}' for p in node['proved'])
    if node.get('display'):
        node['note'] = f'Displayed in the statement of [[{node["host"]}|{NODES[node["host"]]["title"]}]], {where}.'
    elif node.get('passage'):
        if SPEC[nid].get('italic') and proved:
            node['note'] = f'Stated in the running text of {where}; proved in {proved} under the italic heading that titles this card. Not numbered in the paper.'
        elif SPEC[nid].get('italic'):
            node['note'] = f'Set off under an italic heading in {where}. Not numbered in the paper.'
        else:
            node['note'] = f'Running text of {where}. Not numbered in the paper.'
    else:
        node['note'] = f'Stated in {where}; proved in {proved}.' if proved else ''


def cycles():
    found, state = [], {}

    def visit(n, path):
        state[n] = 1
        for e in NODES[n]['edges']:
            if state.get(e['to']) == 1:
                found.append(path[path.index(e['to']):] + [e['to']])
            elif e['to'] not in state:
                visit(e['to'], path + [e['to']])
        state[n] = 2
    for n in NODES:
        if n not in state:
            visit(n, [n])
    return found


# ---------------------------------------------------------------- write
def plain(tex):
    """Text for a title: the site shows titles without rendering their mathematics."""
    sub = lambda x: x.group(1).replace(r'\infty', '∞').replace('^', '').replace('{', '').replace('}', '')
    return re.sub(r'\s+', ' ', re.sub(r'\$([^$]*)\$', sub, tex)).strip()


for w in WORKS:
    authors = w['tex'].split(r'\emph{', 1)[0].strip().rstrip(',')
    surnames = [re.sub(r'^(?:[A-Z]\.~?)+\s*', '', a.strip()) for a in re.split(r',\s*(?:and\s+)?|\s+and\s+', authors) if a.strip()]
    w['authors'] = unicodedata.normalize('NFC', text_part('–'.join(surnames))).replace('\u00a0', ' ')
    w['title'] = plain(md(group(w['tex'], w['tex'].index(r'\emph{') + len(r'\emph'))[0]))
    w['citation'] = md(w['tex'])

# The paper's list of references, as its last section. It is a card because the compiler publishes a work only when a card
# cites it, and the introduction cites several works that no statement does.
NODES['references'] = dict(id='references', kind='citation', number=None, title='References', heading='Citation — References',
                           where=None, statement='\n\n'.join(f'[⁠[[{w["id"]}|{w["number"]}]]] {w["citation"]}' for w in WORKS),
                           proof='', note='', edges=[], cites=[dict(work=w['id'], at='') for w in WORKS])
SECTIONS.append(dict(file='references', number=None, title='References', blocks=[dict(type='card', id='references')]))

newest = max(os.path.getmtime(os.path.join(PAPER, f)) for f in SOURCES)
data = dict(
    title=plain(TITLE_TEX),
    abstract=md(ABSTRACT_TEX),
    date=date.fromtimestamp(newest).isoformat(),
    tags=TAGS,
    sources=['paper/' + f for f in SOURCES],
    sections=[dict(file=S['file'], number=S['number'], title=md(S['title']) if S['number'] else S['title'], blocks=S['blocks'])
              for S in SECTIONS],
    nodes=[dict(id=n['id'], kind=n['kind'], number=n['number'], title=n['title'], heading=n['heading'], where=n['where'],
                statement=n['statement'], proof=n['proof'], note=n['note'], edges=n['edges'], cites=n['cites']) for n in NODES.values()],
    works=[dict(id=w['id'], key=w['key'], number=w['number'], authors=w['authors'], title=w['title'], citation=w['citation']) for w in WORKS],
)
with open(OUT, 'w', encoding='utf-8') as f:
    json.dump(data, f, ensure_ascii=False, indent=1)
    f.write('\n')

count = {}
for n in NODES.values():
    count[n['kind']] = count.get(n['kind'], 0) + 1
print(f'{data["title"]}: {len(SECTIONS) - 1} sections and the references, {len(NODES)} cards ({", ".join(f"{v} {k}" for k, v in sorted(count.items()))}), '
      f'{sum(len(n["edges"]) for n in NODES.values())} edges, {sum(len(n["cites"]) for n in NODES.values())} citations '
      f'of {len(WORKS)} works -> {OUT}')
for c in cycles():
    print('  cycle: ' + ' → '.join(c))
