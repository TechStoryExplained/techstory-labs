#!/usr/bin/env python3
"""Check that every course lab has the parts the course promises.

Usage: python3 terraform/course/_tools/check_labs.py [course_dir]
Exits 1 and lists every problem if any lab is incomplete.
"""
import json
import re
import sys
from pathlib import Path

LAB_NAME = re.compile(r"^\d{2}-\d+-[a-z0-9]+(-[a-z0-9]+)*$")
REQUIRED_FILES = ["README.md", "exercise.md", "lab.json"]
REQUIRED_DIRS = ["start", "solution"]
REQUIRED_HEADINGS = ["## Goal", "## What you need", "## Steps", "## Check your work", "## Cleanup"]
FORBIDDEN = ["*.tfstate", "*.tfstate.*", "*.tfvars", "*.tfvars.json", "*.tfplan", ".terraformrc", "terraform.rc"]


def lab_dirs(course: Path):
    for d in sorted(course.iterdir()):
        if d.is_dir() and (d.name == "_template" or not d.name.startswith((".", "_"))):
            yield d


def check_lab(d: Path) -> list[str]:
    problems = []
    if d.name != "_template" and not LAB_NAME.match(d.name):
        problems.append(f"folder name must look like 03-2-reading-a-plan")
    for f in REQUIRED_FILES:
        if not (d / f).is_file():
            problems.append(f"missing {f}")
    for sub in REQUIRED_DIRS:
        if not (d / sub).is_dir():
            problems.append(f"missing {sub}/")
        elif not list((d / sub).glob("*.tf")):
            problems.append(f"{sub}/ has no .tf files")
    readme = d / "README.md"
    if readme.is_file():
        text = readme.read_text(encoding="utf-8")
        for h in REQUIRED_HEADINGS:
            if not re.search(rf"^{re.escape(h)}\s*$", text, re.M):
                problems.append(f"README.md has no '{h}' section")
    meta = d / "lab.json"
    if meta.is_file():
        try:
            data = json.loads(meta.read_text(encoding="utf-8"))
        except json.JSONDecodeError as e:
            problems.append(f"lab.json is not valid JSON: {e}")
        else:
            for key, kind in [("lesson", str), ("title", str), ("azure", bool), ("cost", str), ("minutes", int)]:
                if not isinstance(data.get(key), kind):
                    problems.append(f"lab.json needs '{key}' ({kind.__name__})")
            versions = data.get("min_versions", {})
            for tool in ("terraform", "opentofu"):
                if not isinstance(versions.get(tool), str):
                    problems.append(f"lab.json needs min_versions.{tool}")
            if "start_validates" in data and not isinstance(data["start_validates"], bool):
                problems.append("lab.json start_validates must be true or false")
    for pattern in FORBIDDEN:
        for hit in d.rglob(pattern):
            problems.append(f"must not be committed: {hit.relative_to(d)}")
    return problems


def main() -> int:
    course = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent
    failed = False
    count = 0
    for d in lab_dirs(course):
        count += 1
        problems = check_lab(d)
        if problems:
            failed = True
            print(f"FAIL {d.name}")
            for p in problems:
                print(f"  - {p}")
        else:
            print(f"ok   {d.name}")
    print(f"{count} lab folder(s) checked")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
