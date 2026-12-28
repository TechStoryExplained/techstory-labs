#!/usr/bin/env python3
"""Validate every course lab with one tool (terraform or tofu).

For each lab:
  - start/ and solution/ (and challenge-solution/ if present): fmt -check, init (no backend) and validate.
    A lab can set "start_validates": false in lab.json when start/ is
    deliberately broken or badly formatted (break-and-fix labs); then
    start/ is skipped entirely.
  - Labs with "azure": false: the solution is applied, planned again
    (must show no changes) and destroyed, in a temporary copy.
  - Labs with "azure": true are only validated here. They are run by hand
    on the lab subscription before each lesson ships.

Usage: python3 terraform/course/_tools/run_labs.py --tool terraform|tofu [course_dir]
"""
import argparse
import json
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path


def run(tool: str, args: list[str], cwd: Path, ok_codes=(0,)) -> int:
    cmd = [tool, *args]
    print(f"    $ {' '.join(cmd)}", flush=True)
    proc = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True)
    if proc.returncode not in ok_codes:
        print(proc.stdout[-4000:])
        print(proc.stderr[-4000:], file=sys.stderr)
        raise RuntimeError(f"{tool} {args[0]} failed with exit code {proc.returncode}")
    return proc.returncode


def validate(tool: str, src: Path) -> None:
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp) / src.name
        shutil.copytree(src, work, ignore=shutil.ignore_patterns(".terraform"))
        run(tool, ["fmt", "-check", "-recursive", "-diff"], work)
        run(tool, ["init", "-backend=false", "-input=false", "-no-color"], work)
        run(tool, ["validate", "-no-color"], work)


def full_cycle(tool: str, src: Path) -> None:
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp) / src.name
        shutil.copytree(src, work, ignore=shutil.ignore_patterns(".terraform"))
        run(tool, ["init", "-input=false", "-no-color"], work)
        try:
            run(tool, ["apply", "-auto-approve", "-input=false", "-no-color"], work)
            code = run(tool, ["plan", "-detailed-exitcode", "-input=false", "-no-color"], work, ok_codes=(0, 2))
            if code == 2:
                raise RuntimeError("plan after apply is not empty: the solution does not converge")
        finally:
            run(tool, ["destroy", "-auto-approve", "-input=false", "-no-color"], work)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--tool", required=True, choices=["terraform", "tofu"])
    parser.add_argument("course", nargs="?", default=str(Path(__file__).resolve().parent.parent))
    opts = parser.parse_args()
    course = Path(opts.course)
    os.environ.setdefault("TF_IN_AUTOMATION", "1")

    failures = []
    for lab in sorted(p.parent for p in course.glob("*/lab.json")):
        meta = json.loads((lab / "lab.json").read_text(encoding="utf-8"))
        print(f"== {lab.name} ({meta.get('title', '')})", flush=True)
        try:
            if meta.get("start_validates", True):
                print("  start/: validate")
                validate(opts.tool, lab / "start")
            print("  solution/: validate")
            validate(opts.tool, lab / "solution")
            if not meta.get("azure", True):
                print("  solution/: apply, plan (expect no changes), destroy")
                full_cycle(opts.tool, lab / "solution")
            else:
                print("  needs Azure: validate only")
            if (lab / "challenge-solution").is_dir():
                print("  challenge-solution/: validate, apply, plan (expect no changes), destroy")
                validate(opts.tool, lab / "challenge-solution")
                if not meta.get("azure", True):
                    full_cycle(opts.tool, lab / "challenge-solution")
            print("  ok")
        except RuntimeError as e:
            print(f"  FAIL: {e}")
            failures.append(lab.name)

    if failures:
        print(f"\n{len(failures)} lab(s) failed with {opts.tool}: {', '.join(failures)}")
        return 1
    print(f"\nall labs passed with {opts.tool}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
