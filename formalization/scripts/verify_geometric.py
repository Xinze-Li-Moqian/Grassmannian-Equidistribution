"""Rebuild the strict library and external target in order and replay all modules.

Run after the workspace build and inventory. The optional --report PATH retains
logs outside the source tree. Only the ten pinned dependencies are shared.
"""
from argparse import ArgumentParser
import csv
from hashlib import sha256
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

from external import SOURCES as EXTERNAL_MODULES
from verify_migration import CONFIG, ENV, LIB, ROOT, check, pinned_packages, run


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def verify(tmp, report):
    src = tmp / "project"
    override = tmp / "deps.json"
    source = [*ROOT.glob("*.lean"), *(ROOT / LIB).rglob("*.lean"),
              *(ROOT / "ExternalInputs").rglob("*.lean"),
              *(ROOT / "scripts").glob("*.lean"), *(ROOT / p for p in CONFIG)]
    for original in source:
        dest = src / original.relative_to(ROOT)
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(original, dest)
    check(not (src / ".lake").exists(), "nonempty initial build directory")
    deps = pinned_packages(override)
    lake = ["lake", f"--packages={override}", "--no-cache"]
    search = run(src, *lake, "env", "printenv", "LEAN_PATH").strip().split(os.pathsep)
    prefix = Path(run(src, *lake, "env", "lean", "--print-prefix").strip())
    obj = Path(".lake/build/lib/lean")
    paths = {(src / p).resolve() for p in search}
    check(paths == deps | {src / obj, (prefix / "lib/lean").resolve()},
          f"unexpected search path {search}")
    print(f"Isolated search path with {len(deps)} checked dependencies", flush=True)

    def invoke(log, *args, threads=None):
        print("lake", *args, flush=True)
        path = report / log
        env = ENV if threads is None else dict(ENV, LEAN_NUM_THREADS=str(threads))
        with path.open("w") as f:
            job = subprocess.run([*lake, *args], cwd=src, env=env, stdout=f, stderr=subprocess.STDOUT)
        check(job.returncode == 0, f"failed {args}\n{path.read_text()[-3000:]}")
        return path

    invoke("build.log", "build")
    modules = {p.relative_to(ROOT).with_suffix("") for p in (ROOT / LIB).rglob("*.lean")}
    modules.add(Path(LIB))
    built = {p.relative_to(src / obj).with_suffix("") for p in (src / obj).rglob("*.olean")}
    check(built == modules, f"module coverage mismatch {modules ^ built}")

    hashes = []
    for module in sorted(modules):
        for suffix in (".olean", ".olean.server", ".olean.private"):
            path = module.with_suffix(suffix)
            h = digest(src / obj / path)
            check(h == digest(ROOT / obj / path), f"workspace object differs for {path}")
            hashes.append(f"{h}  {path}\n")
    (report / "objects.sha256").write_text("".join(hashes))
    print(f"{len(hashes)} identical object parts from {len(modules)} modules", flush=True)

    test = invoke("test.log", "test").read_text()
    with (ROOT / "declarations.tsv").open() as f:
        public = {r["name"] for r in csv.DictReader(f, delimiter="\t") if r["visibility"] == "public"}
    reports = re.findall(r"'([^']+)' (?:depends on axioms:|does not depend on any axioms)", test)
    check(len(reports) == len(set(reports)), "duplicate axiom report")
    check(public <= set(reports), f"missing public reports {public - set(reports)}")
    print(f"{len(public)} public declarations covered by lake test", flush=True)
    invoke("infra.log", "lean", "Infrastructure.lean")
    audit = invoke("audit.tsv", "env", "lean", "scripts/Audit.lean")
    print(run(ROOT, sys.executable, "scripts/inventory.py", "--rows", str(audit)).strip(),
          flush=True)
    # Replay each local library module from its direct imports with Lean's kernel.
    replay = invoke("kernel.log", "env", "leanchecker", "-v", LIB, threads=2).read_text()
    observed = [Path(*s.split(".")) for s in re.findall(r"^replaying (\S+)$", replay, re.M)]
    check(len(observed) == len(modules) and set(observed) == modules,
          f"replay mismatch {set(observed) ^ modules}")
    # External inputs never appear in the strict build or its replay.
    invoke("external-build.log", "build", "ExternalInputs")
    extra = {Path(*m.split(".")) for m in EXTERNAL_MODULES}
    built = {p.relative_to(src / obj).with_suffix("") for p in (src / obj).rglob("*.olean")}
    # The test driver is built after the strict library, before the external target.
    expected = modules | extra | {Path("Checks")}
    check(built == expected, f"unexpected external build: {built ^ expected}")
    for suffix in (".olean", ".olean.server", ".olean.private"):
        path = Path("Checks").with_suffix(suffix)
        check(digest(src / obj / path) == digest(ROOT / obj / path),
              f"different test driver object for {path}")
    ext_hashes = []
    for module in sorted(extra):
        for suffix in (".olean", ".olean.server", ".olean.private"):
            path = module.with_suffix(suffix)
            h = digest(src / obj / path)
            check(h == digest(ROOT / obj / path), f"different external object for {path}")
            ext_hashes.append(f"{h}  {path}\n")
    (report / "external-objects.sha256").write_text("".join(ext_hashes))
    invoke("external-types.log", "env", "lean", "scripts/ExternalTypes.lean")
    rows = invoke("external-raw.tsv", "env", "lean", "scripts/AuditExternal.lean")
    trace = run(ROOT, sys.executable, "scripts/external.py", "--rows", str(rows))
    (report / "external-dependencies.tsv").write_text(trace)
    ext_log = invoke("external-kernel.log", "env", "leanchecker", "-v", "ExternalInputs",
                     threads=2).read_text()
    observed = re.findall(r"^replaying (\S+)$", ext_log, re.M)
    check(len(observed) == len(EXTERNAL_MODULES) and set(observed) == EXTERNAL_MODULES,
          "external replay mismatch")
    print(f"External registration, audit and replay passed for {len(observed)} modules", flush=True)
    for f in source:
        check(digest(f) == digest(src / f.relative_to(ROOT)), f"source changed during check: {f}")
    print(f"Kernel replay passed for {len(modules)} modules including the root", flush=True)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--report", type=Path, help="new directory for logs and object hashes")
    flags = parser.parse_args()
    with TemporaryDirectory(prefix="grassmannian-geometric-") as folder:
        tmp = Path(folder).resolve()
        logs = flags.report.resolve() if flags.report else tmp / "report"
        logs.mkdir(parents=True)
        verify(tmp, logs)
