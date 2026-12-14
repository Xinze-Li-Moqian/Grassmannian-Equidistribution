"""Check the source registry and the compiled ExternalInputs dependency graph."""
from pathlib import Path
import argparse
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
# Every entry gives the imported theorem's name and its shared strict predicate.
INPUTS = {
    "ExternalInputs.GeodesicReturn": {
        "ExternalInputs.greenLine": "External.GreenLine B M",
        "ExternalInputs.primeReturnPerturbation": "External.PrimeReturnPerturbation B M",
    },
    "ExternalInputs.Whitney": {
        "ExternalInputs.whitneyEmbedding": "External.WhitneyEmbedding B M",
        "ExternalInputs.whitneyApproximation": "External.WhitneyApproximation B M",
    },
    "ExternalInputs.Contreras": {
        "ExternalInputs.contreras": "External.Contreras B M",
    },
    "ExternalInputs.ContrerasOliveira": {
        "ExternalInputs.contrerasOliveira": "External.ContrerasOliveira B M",
    },
    "ExternalInputs.SymplecticReturn": {
        "ExternalInputs.symplecticReturn": "External.SymplecticReturn B M",
    },
    "ExternalInputs.AbbondandoloMajer": {
        "ExternalInputs.abbondandoloMajer": "External.AbbondandoloMajer",
    },
    "ExternalInputs.StrohmaierWitten": {
        "ExternalInputs.strohmaierWitten": "External.StrohmaierWitten E N",
    },
    "ExternalInputs.BLP": {
        "ExternalInputs.blpSmoothProjection": "External.BLPSmoothProjection B M",
        "ExternalInputs.blpExpansion": "External.BLPExpansion B M",
        "ExternalInputs.blpSzego": "External.BLPSzego B M",
        "ExternalInputs.blpSingularSupport": "External.BLPSingularSupport B M",
    },
    "ExternalInputs.Liouville": {
        "ExternalInputs.liouville": "External.Liouville B M",
    },
    "ExternalInputs.MorseIndex": {
        "ExternalInputs.morseIndex": "External.MorseIndex B M",
    },
    "ExternalInputs.LiStaffa": {
        "ExternalInputs.liStaffa": "External.LiStaffa B M",
    },
}
# Applications have no holes. Assert the exact transitive set of citations for each.
APPLICATIONS = {
    "ExternalInputs.GeodesicApplications": {
        "ExternalInputs.lemma52": {"ExternalInputs.symplecticReturn", "ExternalInputs.greenLine",
                                   "ExternalInputs.primeReturnPerturbation"},
    },
    "ExternalInputs.DensityApplications": {
        "ExternalInputs.proposition35": {"ExternalInputs.liStaffa", "ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex", "ExternalInputs.symplecticReturn", "ExternalInputs.contreras", "ExternalInputs.contrerasOliveira", "ExternalInputs.whitneyEmbedding", "ExternalInputs.whitneyApproximation", "ExternalInputs.strohmaierWitten", "ExternalInputs.abbondandoloMajer"},
        "ExternalInputs.theorem13": {"ExternalInputs.liStaffa", "ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex", "ExternalInputs.symplecticReturn", "ExternalInputs.contreras", "ExternalInputs.contrerasOliveira", "ExternalInputs.whitneyEmbedding", "ExternalInputs.whitneyApproximation", "ExternalInputs.strohmaierWitten", "ExternalInputs.abbondandoloMajer"},
        "ExternalInputs.main_of_individual": {"ExternalInputs.liStaffa", "ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex", "ExternalInputs.symplecticReturn", "ExternalInputs.contreras", "ExternalInputs.contrerasOliveira", "ExternalInputs.whitneyEmbedding", "ExternalInputs.whitneyApproximation", "ExternalInputs.strohmaierWitten", "ExternalInputs.abbondandoloMajer"},
        "ExternalInputs.closing_of_individual": {"ExternalInputs.liStaffa", "ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex", "ExternalInputs.symplecticReturn", "ExternalInputs.contreras", "ExternalInputs.contrerasOliveira", "ExternalInputs.whitneyEmbedding", "ExternalInputs.whitneyApproximation", "ExternalInputs.strohmaierWitten", "ExternalInputs.abbondandoloMajer"},
    },
    "ExternalInputs.WhitneyApplications": {
        "ExternalInputs.analytic_metric_density": {"ExternalInputs.whitneyApproximation"},
        "ExternalInputs.exists_analytic_model": {"ExternalInputs.whitneyEmbedding", "ExternalInputs.whitneyApproximation"},
    },
    "ExternalInputs.MarkedApplications": {
        "ExternalInputs.smooth_marked_in_open": {"ExternalInputs.liStaffa", "ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex", "ExternalInputs.symplecticReturn", "ExternalInputs.contreras", "ExternalInputs.contrerasOliveira"},
    },
    "ExternalInputs.OrientationApplications": {
        "ExternalInputs.lift_kupka_smale": {"ExternalInputs.symplecticReturn"},
        "ExternalInputs.lift_hyperbolic": {"ExternalInputs.symplecticReturn"},
        "ExternalInputs.marked_homoclinic": {"ExternalInputs.symplecticReturn", "ExternalInputs.contrerasOliveira"},
    },
    "ExternalInputs.DynamicsApplications": {
        "ExternalInputs.surface_returns": {"ExternalInputs.symplecticReturn"},
        "ExternalInputs.transverse_homoclinic": {"ExternalInputs.contrerasOliveira"},
    },
    "ExternalInputs.Continuation": {
        "ExternalInputs.constant_of_waveFront": {"ExternalInputs.strohmaierWitten"},
    },
    "ExternalInputs.AnalyticApplications": {
        "ExternalInputs.rigidity_of_marked": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.strohmaierWitten", "ExternalInputs.abbondandoloMajer", "ExternalInputs.symplecticReturn"},
        "ExternalInputs.proposition34": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.strohmaierWitten", "ExternalInputs.abbondandoloMajer", "ExternalInputs.symplecticReturn"},
        "ExternalInputs.proposition34_of_saddle": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.strohmaierWitten", "ExternalInputs.abbondandoloMajer"},
        "ExternalInputs.proposition34_in_section": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.strohmaierWitten", "ExternalInputs.abbondandoloMajer"},
        "ExternalInputs.analytic_obstruction": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.strohmaierWitten"},
        "ExternalInputs.analytic_admissible": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville"},
    },
    "ExternalInputs.SupportApplications": {
        "ExternalInputs.liouville_mem": {"ExternalInputs.liouville"},
        "ExternalInputs.support": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex"},
        "ExternalInputs.negative": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex"},
        "ExternalInputs.negative_orbit": {"ExternalInputs.liStaffa", "ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex"},
    },
    "ExternalInputs.FourierApplications": {
        "ExternalInputs.support_oriented": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex"},
        "ExternalInputs.negative_oriented": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville", "ExternalInputs.blpSingularSupport", "ExternalInputs.morseIndex"},
        "ExternalInputs.positive_modes": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.liouville"},
        "ExternalInputs.admissible_regular": {"ExternalInputs.blpSmoothProjection", "ExternalInputs.blpExpansion", "ExternalInputs.blpSzego", "ExternalInputs.blpSingularSupport", "ExternalInputs.liouville"},
    },
    "ExternalInputs.Applications": {
        "ExternalInputs.oriented_admissible": {"ExternalInputs.liouville"},
        "ExternalInputs.generic_base": {"ExternalInputs.liStaffa"},
        "ExternalInputs.index_criterion": {"ExternalInputs.morseIndex"},
        "ExternalInputs.closed_no_conjugate": {"ExternalInputs.morseIndex"},
        "ExternalInputs.main_reduction": {"ExternalInputs.liStaffa", "ExternalInputs.morseIndex"},
        "ExternalInputs.closing_reduction": {"ExternalInputs.liStaffa", "ExternalInputs.morseIndex"},
    },
}
SOURCES = {"ExternalInputs", *INPUTS, *APPLICATIONS}
FILES = {s.replace(".", "/") + ".lean" for s in SOURCES}
DRIVERS = {"scripts/AuditExternal.lean", "scripts/ExternalTypes.lean"}


def check(ok, message):
    if not ok:
        raise SystemExit(message)


def check_sources():
    actual = {p.relative_to(ROOT).as_posix() for p in (ROOT / "ExternalInputs").rglob("*.lean")}
    check(actual == FILES - {"ExternalInputs.lean"}, f"unregistered external files: {actual ^ FILES}")
    for module in SOURCES:
        path = ROOT / (module.replace(".", "/") + ".lean")
        text = path.read_text()
        check(not re.search(r"\b(?:admit|native_decide|sorryAx|unsafe|axiom)\b", text),
              f"forbidden token in {module}")
        inputs = INPUTS.get(module, {})
        declarations = {**inputs, **APPLICATIONS.get(module, {})}
        check(len(re.findall(r"\bsorry\b", text)) == len(inputs), f"wrong hole count in {module}")
        for name, statement in inputs.items():
            signature = f"theorem {name.split('.')[-1]} : {statement} := by sorry"
            check(text.splitlines().count(signature) == 1, f"unexpected external statement: {name}")
        found = set(re.findall(r"^theorem (\w+)", text, re.M))
        check(found == {n.split(".")[-1] for n in declarations}, f"register theorems in {module}")
    for name in DRIVERS:
        check(not re.search(r"\b(?:admit|native_decide|unsafe|sorry)\b", (ROOT / name).read_text()),
              f"forbidden token in {name}")


def names(s):
    return set(s.split(",")) - {""}


def audit(raw):
    modules, rows = set(), {}
    for line in raw.splitlines():
        if line.startswith("module\t"):
            modules.add(line.split("\t")[1])
            continue
        mod, n, k, ax, direct, deps, strict = line.split("\t")
        check(n not in rows and mod in SOURCES, f"duplicate or unknown owner of {n}")
        check(k != "axiom" and names(ax) <= ALLOWED | {"sorryAx"}, f"unexpected axiom at {n}")
        check((direct == "true") == (n in INPUTS.get(mod, {})), f"unregistered hole or stale entry: {n}")
        rows[n] = (mod, k, names(ax), names(deps), names(strict))
    check(modules == SOURCES, f"module closure differs: {modules ^ SOURCES}")
    for m, ns in {**INPUTS, **APPLICATIONS}.items():
        for n in ns:
            check(n in rows and rows[n][:2] == (m, "thm"), f"missing theorem {n}")
    print("declaration\tregistered_inputs\tstrict_direct_references\taxioms")
    for n, (m, k, axs, _, strict) in sorted(rows.items()):
        todo, seen, cites = [n], set(), set()
        while todo:
            d = todo.pop()
            if d in seen:
                continue
            seen.add(d)
            owner, _, _, deps, _ = rows[d]
            if d in INPUTS.get(owner, {}):
                cites.add(d)
            todo.extend(deps)
        check(("sorryAx" in axs) == bool(cites), f"unaccounted axiom path at {n}")
        if n in APPLICATIONS.get(m, {}):
            check(cites == APPLICATIONS[m][n], f"citation mismatch at {n}: {cites}")
        if n in INPUTS.get(m, {}):
            check(cites == {n}, f"dependent black box {n}")
        print(n, *[",".join(sorted(xs)) for xs in (cites, strict, axs)], sep="\t")
    check(set().union(*(c for a in APPLICATIONS.values() for c in a.values())) ==
          {n for ns in INPUTS.values() for n in ns}, "unused or missing input")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows", type=Path, help="reuse scripts/AuditExternal.lean output")
    args = parser.parse_args()
    check_sources()
    raw = (args.rows.read_text() if args.rows else subprocess.run(
        ["lake", "env", "lean", "scripts/AuditExternal.lean"], cwd=ROOT,
        check=True, stdout=subprocess.PIPE, text=True).stdout)
    audit(raw)

