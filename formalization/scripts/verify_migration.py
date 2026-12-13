"""Rebuild both editions of the Phase 1 checkpoint in separate temporary trees.

Run after fetching the pinned packages in this Lake workspace. Reuse only the
dependency builds. The archived source is never placed on the new LEAN_PATH.
"""
import csv
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
LIB = "GrassmannianEquidistribution"
ARCHIVE = ROOT / "checkpoints/lean-before-phase1-2026-12-13.zip"
DIGEST = "e08720e545342311f47eb2faf371460496d5b7dcc3fd957050971998d81edffd"
CONFIG = ("lakefile.toml", "lake-manifest.json", "lean-toolchain")
ENV = {k: v for k, v in os.environ.items() if k not in ("LEAN_PATH", "LEAN_SRC_PATH")}
ENV.setdefault("LEAN_NUM_THREADS", "3")


def check(ok, message):
    if not ok:
        raise SystemExit(message)


def run(cwd, *args):
    result = subprocess.run(args, cwd=cwd, env=ENV, text=True, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT)
    check(result.returncode == 0, result.stdout or f"failed command {args}")
    return result.stdout


def pinned_packages(target):
    manifest = json.loads((ROOT / CONFIG[1]).read_text())
    packages = []
    for entry in manifest["packages"]:
        path = (ROOT / manifest["packagesDir"] / entry["name"]).resolve()
        check(path.is_dir(), f"missing dependency {path}")
        rev = run(path, "git", "rev-parse", "HEAD").strip()
        dirty = run(path, "git", "--no-optional-locks", "status", "--porcelain", "--untracked-files=no")
        check(rev == entry["rev"] and not dirty, f"check version or tracked edits in {path}")
        pkg = {k: entry[k] for k in ("name", "scope", "inherited", "configFile", "manifestFile")}
        packages.append(dict(pkg, type="path", dir=str(path)))
    target.write_text(json.dumps(dict(version=manifest["version"], packages=packages)))
    return {Path(p["dir"]) / ".lake/build/lib/lean" for p in packages}


def check_reports(directory, text):
    with (directory / "axioms.tsv").open() as f:
        baseline = {r["declaration"]: set(r["axioms"].split(","))
                    for r in csv.DictReader(f, delimiter="\t")}
    with (directory / "source-declarations.tsv").open() as f:
        public = {n for _, _, n, v in csv.reader(f, delimiter="\t") if v == "public"}
    matches = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text)
    reports = {n: set(re.findall(r"[\w.]+", a)) for n, a in matches}
    check(len(matches) == len(reports) and reports.keys() == public | baseline.keys(),
          "missing, duplicate or unexpected axiom report")
    check(all(reports[n] == a for n, a in baseline.items()), "baseline axioms changed")
    check(set.union(*reports.values()) <= {"propext", "Classical.choice", "Quot.sound"},
          "unexpected axiom")
    print(f"{len(reports)} reports including {len(baseline)} unchanged baseline reports", flush=True)


def verify(tmp):
    old, new, override = tmp / "before", tmp / "after", tmp / "deps.json"
    check(hashlib.sha256(ARCHIVE.read_bytes()).hexdigest() == DIGEST, "baseline ZIP changed")
    with ZipFile(ARCHIVE) as archive:
        archive.extractall(old)
    new.mkdir()
    for f in CONFIG:
        check((ROOT / f).read_bytes() == (old / f).read_bytes(), f"changed {f}")
        shutil.copy2(ROOT / f, new / f)
    sources = [*ROOT.glob("*.lean"), *(ROOT / LIB).rglob("*.lean"), *(ROOT / "scripts").glob("*.lean")]
    for f in sources:
        dest = new / f.relative_to(ROOT)
        dest.parent.mkdir(exist_ok=True, parents=True)
        shutil.copy2(f, dest)
    deps = pinned_packages(override)

    def lake(folder, *args):
        return run(folder, "lake", f"--packages={override}", "--no-cache", *args)

    for tree in (old, new):
        check(not (tree / ".lake").exists(), "unexpected Lake cache")
        search = lake(tree, "env", "printenv", "LEAN_PATH").strip().split(os.pathsep)
        paths = {(tree / p).resolve() for p in search}
        sysroot = Path(lake(tree, "env", "lean", "--print-prefix").strip()) / "lib/lean"
        out = tree / ".lake/build/lib/lean"
        check(paths == deps | {out, sysroot.resolve()}, f"unexpected search path {search}")
        print(f"Building {tree.name} with {len(deps)} pinned dependencies", flush=True)
        lake(tree, "build")
        actual = {p.relative_to(out).with_suffix(".lean") for p in out.rglob("*.olean")}
        expected = {p.relative_to(tree) for p in (tree / LIB).rglob("*.lean")} | {Path(LIB + ".lean")}
        check(actual == expected, f"module coverage differs by {actual ^ expected}")
    logs = old / "verification"
    check_reports(logs, lake(new, "test"))
    lake(new, "lean", "Infrastructure.lean")
    rows = tmp / "compiled.tsv"
    rows.write_text(lake(new, "env", "lean", "scripts/Audit.lean"))
    print(run(ROOT, sys.executable, "scripts/inventory.py", "--migration", "--rows", rows).strip())
    print(lake(new, "env", "lean", "--run", "scripts/CompareAPI.lean", old,
               logs / "source-declarations.tsv").strip())


if __name__ == "__main__":
    with TemporaryDirectory(prefix="grassmannian-migration-") as tmpdir:
        verify(Path(tmpdir).resolve())
