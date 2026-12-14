"""Report the local library graph and Lean's dependency and axiom data.

Run after 'lake build'. The default checks the published index without writing.
The optional migration check compares source declarations with the frozen package.
"""
import argparse
from collections import Counter, defaultdict
from pathlib import Path
import os
import re
import subprocess
from zipfile import ZipFile

if __package__:
    from . import external
else:
    import external

ROOT = "GrassmannianEquidistribution"
PACKAGE = Path(__file__).resolve().parents[1]
ARCHIVE = PACKAGE / "checkpoints/lean-before-phase1-2026-12-13.zip"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
KINDS = {"theorem": "thm", "lemma": "thm", "def": "def", "abbrev": "def",
         "structure": "inductive"}
# Current project conventions. Each named declaration starts in column one.
DECL = re.compile(r"^(?:@\[[^\n]*?\]\s+)?(private |protected )?"
                  r"(?:noncomputable )?(theorem|lemma|structure|def|abbrev)\s+([^ \n(\[{]+)", re.M)
IMPORT = re.compile(r"^(public )?import (\S+)", re.M)
CATEGORIES = {
    "Analysis.Calculus": "Differential calculus",
    "Analysis.Normed": "Normed spaces",
    "Analysis.Analytic": "Real analytic estimates",
    "Analysis.Distribution.WaveFrontSet.Smooth": "Smooth wave front sets",
    "Analysis.Distribution.WaveFrontSet.Analytic": "Analytic wave front sets",
    "Analysis.Distribution.WaveFrontSet": "Shared wave front estimates",
    "Analysis.Distribution": "Distributions and test functions",
    "Analysis.Fourier": "Fourier analysis",
    "Analysis.ODE": "Analytic ODEs",
    "Dynamics.Flow": "Local flows",
    "Dynamics.StableManifold": "Stable manifolds and continuation",
    "Dynamics.Iteration": "Iteration and local return maps",
    "Geometry.Manifold.VectorBundle.Section.Distribution": "Distributions on manifolds",
    "Geometry.Manifold.VectorBundle.Section.WaveFrontSet": "Analytic wave front sets on manifolds",
    "Geometry.Manifold.VectorBundle.Cotangent": "Cotangent geometry",
    "Geometry.Manifold.Diffeomorph": "Diffeomorphisms",
    "Geometry.Manifold.VectorField": "Manifold vector fields",
    "Geometry.Manifold.Riemannian": "Riemannian geometry",
    "Geometry.Manifold": "Manifolds",
    "LinearAlgebra.Planar": "Planar linear algebra",
    "Examples": "Independent examples",
    "Topology": "Topology",
    "MeasureTheory.Measure": "Weak limits and probability",
    "Paper.External": "Paper, literature statements and applications",
    "Paper.Section01": "Paper, main results",
    "Paper.Section02": "Paper, preliminaries",
    "Paper.Section03": "Paper, conjugate points",
    "Paper.Section04": "Paper, intersections",
    "Paper.Section05": "Paper, selection",
    "Paper.Section06": "Paper, conclusion",
    "Paper.ConjugatePoints": "Paper, conjugate points",
    "Paper.Examples": "Paper, flat regression",
    "Paper": "Paper, definitions",
}


def require(cond, message):
    if not cond:
        raise SystemExit(message)


def subject(module):
    name = module.removeprefix(ROOT + ".")
    return next(area for key, area in CATEGORIES.items() if name.startswith(key + "."))


def local(name):
    return re.sub(r"^_private\..+?\.\d+\.", "", name)


def link(module):
    path = module.replace(".", "/") + ".lean"
    return f"[`{module.removeprefix(ROOT + '.')}`]({path})"


def blocks(text):
    for match in DECL.finditer(text):
        lines = text[match.start():].splitlines()
        end = 1
        while end < len(lines) and (not lines[end] or lines[end].startswith(" ")):
            end += 1
        vis, kind, name = match.groups()
        yield (name, kind, "private" if vis == "private " else "public",
               text.count("\n", 0, match.start()) + 1, "\n".join(lines[:end]).rstrip())


def sources():
    files = [PACKAGE / (ROOT + ".lean")] + sorted((PACKAGE / ROOT).rglob("*.lean"))
    texts = {".".join(p.relative_to(PACKAGE).with_suffix("").parts): p.read_text() for p in files}
    drivers = set()
    for path, dirs, entries in os.walk(PACKAGE):
        # The conditional paper library has its own entry point and joint audit.
        dirs[:] = [d for d in dirs if d != ".lake" and
                   Path(path) / d != PACKAGE / "GrassmannianYangyang"]
        for entry in entries:
            p = Path(path) / entry
            if p.suffix == ".lean" and p not in files:
                drivers.add(p.relative_to(PACKAGE).as_posix())
    expected = {"Checks.lean", "Infrastructure.lean", "scripts/Audit.lean", "scripts/CompareAPI.lean"}
    expected |= {"GrassmannianYangyang.lean", "scripts/AuditCombined.lean"}
    expected |= external.FILES | external.DRIVERS
    external.check_sources()
    require(drivers == expected, f"Review standalone drivers: {drivers ^ expected}")
    for m, text in texts.items():
        require(not re.search(r"\b(?:sorry|sorryAx|admit|native_decide|unsafe)\b|^axiom\s", text, re.M),
                f"forbidden token in strict source {m}")
        require(not any(i.partition(".")[0] in {"ExternalInputs", "GrassmannianYangyang", "GrassmannianPorted"}
                        for _, i in IMPORT.findall(text)), f"external import in strict module {m}")
    edges = {m: [(i, bool(p)) for p, i in IMPORT.findall(t)] for m, t in texts.items()}

    def closure(m, exported=True):
        todo, seen = [m], set()
        while todo:
            n = todo.pop()
            if n in seen:
                continue
            seen.add(n)
            todo.extend(d for d, pub in edges[n] if d in texts and (pub or not exported))
        return seen

    for m, imports in edges.items():
        require(len({i for i, _ in imports}) == len(imports), f"duplicate imports in {m}")
        for d, public in imports:
            if d == ROOT or d.startswith(ROOT + "."):
                require(d in texts, f"{m} imports missing {d}")
                require(m not in closure(d, False), f"cycle at {m}")
                for other, exp in imports:
                    if other != d and other in texts and (exp or not public):
                        require(d not in closure(other), f"{m} already reaches {d} via {other}")
        if m == ROOT:
            continue
        if not m.startswith(ROOT + ".Paper."):
            require(not any(i.startswith(ROOT + ".Paper.") for i in closure(m, False)),
                    f"generic module {m} reaches Paper")
        if ".WaveFrontSet.Smooth." in m or m.endswith(".SmoothOrbit"):
            require(not any(".WaveFrontSet.Analytic." in i for i in closure(m, False)),
                    f"smooth module {m} reaches analytic wave front theory")
    require(closure(ROOT) == texts.keys(), f"outside public root: {texts.keys() - closure(ROOT)}")
    return texts, edges


def load_rows(path):
    if path:
        raw = path.read_text()
    else:
        raw = subprocess.run(["lake", "env", "lean", "scripts/Audit.lean"], cwd=PACKAGE,
                             check=True, text=True, stdout=subprocess.PIPE).stdout
    rows, owned = {}, defaultdict(list)
    for line in raw.splitlines():
        m, n, k, ax, deps, tau = line.split("\t")
        require(n not in rows, f"duplicate row for {n}")
        require(k != "axiom" and set(ax.split(",")) - {""} <= ALLOWED, f"axiom failure at {n}")
        rows[n] = (m, k, ax, set(deps.split(",")) - {""}, set(tau.split(",")) - {""})
        owned[m].append(n)
    return rows, owned


def identify(texts, rows, owned):
    records = {}
    require(set(owned) == texts.keys() - {ROOT}, "source and object module lists differ")
    for m, text in texts.items():
        for name, kind, vis, line, block in blocks(text):
            matches = [n for n in owned[m] if n.endswith("." + name) and rows[n][1] == KINDS[kind]
                       and n.startswith("_private.") == (vis == "private")]
            require(len(matches) == 1, f"check source inventory for {m}.{name}: {matches}")
            n = matches[0]
            require(n not in records, f"duplicate declaration {n}")
            records[n] = (m, kind, vis, line, block)
    return records


def baseline(records, check):
    with ZipFile(ARCHIVE) as old:
        report = old.read("verification/source-declarations.tsv").decode()
        old_names = {local(n): (m, kind, vis) for m, kind, n, vis in
                     (row.split("\t") for row in report.splitlines())}
        if check:
            before = Counter(b for p in old.namelist() if p.startswith(ROOT + "/") and p.endswith(".lean")
                             for *_, b in blocks(old.read(p).decode()))
            require(before == Counter(r[-1] for r in records.values()), "declaration text changed")
            new_names = {local(n): (r[1], r[2]) for n, r in records.items()}
            require(new_names == {n: v[1:] for n, v in old_names.items()}, "names or visibility changed")
            require(len(new_names) == len(records), "ambiguous private name")
    return old_names


def dependencies(n, records, rows):
    # Follow compiler helpers, stopping at the first handwritten constant.
    # This includes fields and auto-generated equation lemmas through their bodies.
    todo, seen, deps, tau = [n], set(), set(), set()
    while todo:
        d = todo.pop()
        if d in seen:
            continue
        seen.add(d)
        if d != n and d in records:
            deps.add(local(d))
        else:
            todo.extend(rows[d][3])
            tau.update(rows[d][4])
    return ",".join(sorted(deps)), ",".join(sorted(tau))


def tables(records, rows, edges, old):
    tsv = ["module\tline\tvisibility\tkind\tname\tprevious_module\tlocal_dependencies\ttau_ceti_references\taxioms"]
    stats, incoming, subjects = defaultdict(Counter), defaultdict(Counter), defaultdict(set)
    changes, names = defaultdict(Counter), defaultdict(list)
    for n, (m, k, vis, line, _) in sorted(records.items(), key=lambda item: (item[1][0], item[1][3])):
        before = old.get(local(n), ("",))[0]
        if before:
            changes[before][m] += 1
        names[m].append(n)
        stats[subject(m)][vis, k] += 1
        tsv.append("\t".join((m, str(line), vis, k, local(n), before,
                              *dependencies(n, records, rows), rows[n][2])))
    for m, imp in edges.items():
        if m == ROOT:
            continue
        area = subject(m)
        incoming[area]["modules"] += 1
        for i, _ in imp:
            if i in edges:
                incoming[area]["local"] += 1
                if subject(i) != area:
                    subjects[area].add(subject(i))
            else:
                incoming[area][i.split(".")[0]] += 1
    out = [
        "# Library inventory", "",
        "Run `python3 scripts/inventory.py` after `lake build` to check these tables. "
        "Use `--write` to refresh them after a source change. "
        "The [declaration index](declarations.tsv) gives one row per handwritten declaration, "
        "including the source line, previous module and Lean axiom set.", "",
        "## Counts by subject", "",
        "The definition and theorem columns give public / private counts. Structures "
        "and abbreviations have their own columns. Imports count direct source lines "
        "including proof-only imports. The root, examples written with `example`, "
        "test drivers and compiler-generated constants are excluded.", "",
        "| Subject | Modules | Defs | Structures | Abbrevs | Theorems | Local imports | Tau Ceti | Mathlib |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |"]
    fields = [a for a in CATEGORIES.values() if a in stats]
    stats["Total"] = sum(stats.values(), Counter())
    incoming["Total"] = sum(incoming.values(), Counter())
    for a in fields + ["Total"]:
        c, im = stats[a], incoming[a]
        def pair(k):
            return f"{c['public', k]} / {c['private', k]}"
        out.append(f"| {a} | {im['modules']} | {pair('def')} | {c['public','structure']} | "
                   f"{c['public','abbrev']} | {pair('theorem')} | {im['local']} | "
                   f"{im['TauCeti']} | {im['Mathlib']} |")
    out += ["", "## Dependencies between subjects", "",
            "Each row lists other subjects imported directly. Within-subject imports are omitted. "
            "The graph of individual modules is acyclic. Grouping modules by topic can hide their order.",
            "", "| Subject | Direct local inputs |", "| --- | --- |"]
    for a in fields:
        out.append(f"| {a} | {', '.join(sorted(subjects[a])) or 'None'} |")
    out += ["", "In the TSV, local dependencies follow references in elaborated types and "
            "values through compiler helpers until they reach another source declaration. "
            "Tau Ceti references use the same stopping rule and are identified by their "
            "defining module. They include instances. A reference in a type alone does "
            "not certify an application of a theorem. See [the proof map](INFRASTRUCTURE.md) "
            "for that distinction. Private names omit Lean's file-specific prefix.", "",
            "## Module map", "",
            "Names below omit the package prefix `GrassmannianEquidistribution.`. "
            "Each dependency number refers to a row of this table. An asterisk marks "
            "a proof-only local import. The root adds "
            + str(len(edges[ROOT])) + " public imports and reaches every row.", "",
            "| No. | Module | Declarations | Direct local inputs |", "| ---: | --- | ---: | --- |"]
    ids = {m: j for j, m in enumerate(sorted(names), 1)}
    for m, j in ids.items():
        labels = [f"{ids[d]}"+("" if pub else "\\*") for d, pub in edges[m] if d in ids]
        out.append(f"| {j} | {link(m)} | {len(names[m])} | {', '.join(labels) or 'None'} |")
    out += ["", "## Previous import paths", "",
            "Replace the suffix of an old import with the linked suffixes. "
            "Parentheses count moved declarations. For a narrower import look up the "
            "specific name in the TSV. The root import and declaration namespaces are unchanged.",
            "", "| Before Phase 1 | Current modules |", "| --- | --- |"]
    for m, entries in sorted(changes.items()):
        new = "<br>".join(f"{link(p)} ({n})" for p, n in sorted(entries.items()))
        out.append(f"| `{m.removeprefix(ROOT + '.')}` | {new} |")
    return {"INVENTORY.md": "\n".join(out) + "\n", "declarations.tsv": "\n".join(tsv) + "\n"}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows", type=Path, help="reuse TSV output from scripts/Audit.lean")
    parser.add_argument("--write", action="store_true", help="refresh index files")
    parser.add_argument("--migration", action="store_true", help="also require the exact pre-migration declarations")
    args = parser.parse_args()
    texts, edges = sources()
    rows, owned = load_rows(args.rows)
    records = identify(texts, rows, owned)
    old = baseline(records, args.migration)
    for f, content in tables(records, rows, edges, old).items():
        target = PACKAGE / f
        if args.write:
            target.write_text(content)
        else:
            require(target.is_file() and target.read_text() == content, f"{f} needs regeneration")
    print(f"{len(texts)-1} library modules, {len(records)} handwritten declarations, "
          f"{len(rows)} distinct compiled constants. Inventory and axiom checks passed.")


if __name__ == "__main__":
    main()
