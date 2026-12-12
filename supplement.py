"""Compile the additional comparison and replay the entire combined project."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

os.chdir(Path(__file__).resolve().parent)
if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")
cli = argparse.ArgumentParser(description=__doc__)
cli.add_argument("--packages", type=Path, default=Path(".lake/packages"))
cli.add_argument("--build", type=Path, default=Path(".lake/build/lib/lean"),
                 help="directory containing the built Rainbow.olean and its submodules")
cli.add_argument("--record", action="store_true")
args = cli.parse_args()
env = dict(os.environ, LEAN_NUM_THREADS="1", GIT_OPTIONAL_LOCKS="0")
log = []


def note(line):
    log.append(line)
    print(line, flush=True)


def run(cmd, cwd=None):
    res = subprocess.run(cmd, cwd=cwd, env=env, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT, encoding="utf-8", errors="replace")
    text = res.stdout.rstrip()
    if text:
        note(text)
    if res.returncode or any(w in text for w in ("PANIC", "uncaught exception", "error:", "warning:")):
        raise SystemExit("Command failed")
    return text


def inputs():
    paths = [Path(x) for x in ["lean-toolchain", "lakefile.toml", "lake-manifest.json",
                                "Rainbow.lean", "supplement.py"]]
    paths += sorted(Path("Rainbow").glob("*.lean")) + sorted(Path("Supplement").glob("*.lean"))
    return {f.as_posix(): hashlib.sha256(f.read_bytes()).hexdigest() for f in paths}


initial = inputs()
if not (args.build / "Rainbow.olean").is_file():
    raise SystemExit("Build Rainbow first with lake build Rainbow or pass --build")
for src in Path("Supplement").glob("*.lean"):
    if re.search(r"\b(sorry|sorryAx|admit|axiom|unsafe|partial|native_decide|ofReduceBool|"
                 r"ofReduceNat|implemented_by|extern|run_tac|run_cmd|trustCompiler)\b",
                 src.read_text(encoding="utf-8")) and src.name == "Comparison.lean":
        raise SystemExit("Unexpected construct in the supplementary proof")
note("$ lean --version")
version = run(["lean", "--version"])
if "version 4.19.0," not in version or "6caaee842e94" not in version:
    raise SystemExit("Use the pinned Lean release")
paths = []
for pkg in json.loads(Path("lake-manifest.json").read_text(encoding="utf-8"))["packages"]:
    folder = (args.packages / pkg["name"]).resolve()
    note(pkg["name"])
    if run(["git", "rev-parse", "HEAD"], folder) != pkg["rev"]:
        raise SystemExit("Dependency revision mismatch")
    if run(["git", "status", "--porcelain", "--untracked-files=no"], folder):
        raise SystemExit("Modified dependency")
    paths.append(folder / ".lake/build/lib/lean")
opts = ["lean", "-j1", "-DwarningAsError=true"]
with tempfile.TemporaryDirectory(prefix="addendum-") as tmp:
    env["LEAN_PATH"] = os.pathsep.join(map(str, [tmp, args.build.resolve(), *paths]))
    out = Path(tmp) / "Supplement" / "Comparison.olean"
    out.parent.mkdir()
    note("The addendum is built into an empty directory against the compiled main library.")
    note("$ lean -j1 -DwarningAsError=true -o $BUILD/Supplement/Comparison.olean Supplement/Comparison.lean")
    run([*opts, "-o", out, "Supplement/Comparison.lean"])
    note("$ lean -j1 -DwarningAsError=true Supplement/Audit.lean")
    info = run([*opts, "Supplement/Audit.lean"])
    check = re.search(r"PASS transitive axiom audit for (\d+) declarations", info)
    if not check or any("'" + name + "'" not in info for name in
                        ["Rainbow.ChainRate.above_five_fourths", "Rainbow.ChainRate.chain_window"]):
        raise SystemExit("Missing audit")
    note("$ lean -j1 -DwarningAsError=true --run Supplement/Replay.lean")
    replay = run([*opts, "--run", "Supplement/Replay.lean"])
    modules = ["Rainbow", "Supplement.Comparison"] + ["Rainbow." + f.stem
              for f in Path("Rainbow").glob("*.lean")]
    if (f"PASS kernel replay, {len(modules)} modules, {check[1]} declarations," not in replay
            or any("\n" + name + "  " not in "\n" + replay for name in modules)):
        raise SystemExit("Incomplete combined replay")
if initial != inputs():
    raise SystemExit("Inputs changed")
note("SHA-256 of combined verification inputs")
for path, digest in initial.items():
    note(f"{digest}  {path}")
note("PASS combined checks")
if args.record:
    Path("verification").mkdir(exist_ok=True)
    Path("verification/comparison.txt").write_bytes(("\n".join(log) + "\n").encode("utf-8"))
