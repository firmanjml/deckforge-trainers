"""Validate trainer submissions using policy from the trusted base branch."""

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path, PurePosixPath

from jsonschema import Draft202012Validator


ALLOWED = re.compile(
    r"trainers/([1-9][0-9]*)/(?:trainer\.json|scripts/(?:[A-Za-z0-9_-]+/)*[A-Za-z0-9_-][A-Za-z0-9_.-]*\.(?:asm|lua))"
)
VERSION = re.compile(r"(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)")
INCLUDE = re.compile(r"^\{\$include(.*?)\}$", re.IGNORECASE)


class InvalidTrainer(ValueError):
    pass


def git(repo, *args):
    return subprocess.check_output(["git", "-C", str(repo), *args])


def read_json(text):
    def pairs(items):
        result = {}
        for key, value in items:
            if key in result:
                raise InvalidTrainer(f"duplicate JSON key: {key}")
            result[key] = value
        return result

    def constant(value):
        raise InvalidTrainer(f"invalid JSON constant: {value}")

    return json.loads(text, object_pairs_hook=pairs, parse_constant=constant)


def version(value):
    if not isinstance(value, str) or not VERSION.fullmatch(value):
        raise InvalidTrainer("trainer.version must be a release version X.Y.Z (no leading zeroes)")
    return tuple(map(int, value.split(".")))


def changed_packages(repo, base, head):
    if git(repo, "rev-parse", "HEAD").decode().strip() != git(repo, "rev-parse", head).decode().strip():
        raise InvalidTrainer("checkout does not match the requested PR head")
    ancestor = git(repo, "merge-base", base, head).decode().strip()
    # Disable rename detection: BOTH the old and new paths must be allowed.
    fields = git(repo, "diff", "--no-renames", "--name-only", "-z", ancestor, head).split(b"\0")
    packages = set()
    for raw in filter(None, fields):
        name = raw.decode("utf-8")
        match = ALLOWED.fullmatch(name)
        if not match:
            raise InvalidTrainer(f"PR changes a forbidden file: {name!r}")
        packages.add(match[1])
    if not packages:
        raise InvalidTrainer("PR must add or update at least one trainer")
    return sorted(packages)


def check_tree(repo, packages, head="HEAD"):
    """Git modes also catch symlinks, executable scripts, and submodules."""
    entries = git(repo, "ls-tree", "-r", "-z", head, "--", *(f"trainers/{p}" for p in packages))
    found = set()
    for entry in filter(None, entries.split(b"\0")):
        meta, raw = entry.split(b"\t", 1)
        name = raw.decode("utf-8")
        mode, kind, _ = meta.split()
        if not ALLOWED.fullmatch(name) or mode != b"100644" or kind != b"blob":
            raise InvalidTrainer(f"forbidden file or Git mode in package: {name!r} ({mode.decode()})")
        found.add(name)
    return found


def script_path(repo, package, relative, extension, base=None):
    if not isinstance(relative, str) or not relative or "\\" in relative or ":" in relative:
        raise InvalidTrainer(f"invalid script path: {relative!r}")
    rel = PurePosixPath(relative)
    if rel.is_absolute():
        raise InvalidTrainer(f"absolute script path: {relative!r}")
    package = package.resolve()
    path = ((base or package) / relative).resolve()
    if not path.is_relative_to(package):
        raise InvalidTrainer(f"script path escapes package: {relative!r}")
    name = path.relative_to(repo).as_posix()
    if not ALLOWED.fullmatch(name) or path.suffix != extension:
        raise InvalidTrainer(f"script must be a {extension} file below this package's scripts/: {relative!r}")
    if not path.is_file() or any(p.is_symlink() for p in [path, *path.parents] if p.is_relative_to(package)):
        raise InvalidTrainer(f"missing script or symlink: {relative!r}")
    return path


def validate_package(repo, appid, validator, base=None):
    package = repo / "trainers" / appid
    manifest = package / "trainer.json"
    if not manifest.is_file():
        raise InvalidTrainer(f"{appid}: trainer.json is required; package deletion is not a trainer submission")
    data = read_json(manifest.read_text(encoding="utf-8"))
    errors = sorted(validator.iter_errors(data), key=lambda e: e.json_path)
    if errors:
        raise InvalidTrainer("; ".join(f"{e.json_path}: {e.message}" for e in errors))
    if data["game"]["steamAppId"] != int(appid):
        raise InvalidTrainer("game.steamAppId must match the package directory")
    author = data["trainer"].get("author")
    if not isinstance(author, str) or not author.strip():
        raise InvalidTrainer("trainer.author is required and must contain non-whitespace author credit")
    current_version = version(data["trainer"]["version"])
    if base:
        old = subprocess.run(
            ["git", "-C", str(repo), "show", f"{base}:trainers/{appid}/trainer.json"],
            capture_output=True, check=False,
        )
        if old.returncode == 0:
            old_data = read_json(old.stdout.decode("utf-8"))
            if current_version <= version(old_data["trainer"]["version"]):
                raise InvalidTrainer("trainer.version must increase for every package update, including script-only changes")
        elif git(repo, "ls-tree", base, "--", f"trainers/{appid}").strip():
            raise InvalidTrainer("could not read the existing trainer from the base commit")

    jobs = []
    entries = set()

    def reference(relative, extension):
        path = script_path(repo, package, relative, extension)
        if extension == ".asm":
            entries.add(path)
        return path

    def lua(source, name):
        jobs.append({"kind": "lua", "name": name, "source": source})

    if "scriptSetup" in data:
        lua(data["scriptSetup"], f"{manifest}:scriptSetup")
    scripts = data.get("scripts", {})
    for path in scripts.get("setup", []):
        reference(path, ".lua")
    components = set()
    for component in scripts.get("bootstrap", []):
        name = component["id"] if isinstance(component, dict) else PurePosixPath(component).stem
        if name in components:
            raise InvalidTrainer(f"duplicate bootstrap component id: {name}")
        components.add(name)
        reference(component["file"] if isinstance(component, dict) else component, ".asm")
    cheats = set()
    for cheat in data.get("cheats", []):
        if cheat["id"] in cheats:
            raise InvalidTrainer(f"duplicate cheat id: {cheat['id']}")
        cheats.add(cheat["id"])
        for required in cheat.get("requires", []):
            if required not in components:
                raise InvalidTrainer(f"{cheat['id']}: unknown bootstrap component {required}")
        action = cheat["action"]
        if action["type"] == "patch" and len(action["expected"].split()) != len(action["enabled"].split()):
            raise InvalidTrainer(f"{cheat['id']}: expected/enabled patch byte lengths differ")
        if action["type"] == "auto_assembler":
            if cheat["control"] != "toggle":
                raise InvalidTrainer(f"{cheat['id']}: Auto Assembler requires a toggle")
            reference(action["file"], ".asm")
        resolver = action.get("resolver", {})
        if resolver.get("type") == "script":
            if "file" in resolver:
                reference(resolver["file"], ".lua")
            else:
                lua(resolver["code"], f"{manifest}:cheats.{cheat['id']}.resolver.code")

    # Check every file, including helpers not directly referenced by trainer.json.
    for path in sorted(package.rglob("*")):
        if path.is_symlink():
            raise InvalidTrainer(f"symlinks are forbidden: {path}")
        if path.is_dir():
            continue
        name = path.relative_to(repo).as_posix()
        if not ALLOWED.fullmatch(name):
            raise InvalidTrainer(f"forbidden package file: {name}")
        if path == manifest:
            continue
        source = path.read_text(encoding="utf-8")
        if not source.strip():
            raise InvalidTrainer(f"empty script: {name}")
        if path.suffix == ".lua":
            lua(source, name)
        else:
            for line in source.splitlines():
                include = INCLUDE.fullmatch(line.strip())
                if include:
                    script_path(repo, package, include[1].strip(), ".asm", path.parent)
            jobs.append({"kind": "asm", "name": name, "package": str(package),
                         "file": path.relative_to(package).as_posix(), "entry": path in entries})
    return jobs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", type=Path, required=True)
    parser.add_argument("--schema", type=Path, required=True)
    parser.add_argument("--syntax-checker", type=Path, required=True)
    parser.add_argument("--base")
    parser.add_argument("--head", default="HEAD")
    args = parser.parse_args()
    try:
        repo = args.repo.resolve()
        schema = read_json(args.schema.read_text(encoding="utf-8"))
        Draft202012Validator.check_schema(schema)
        validator = Draft202012Validator(schema)
        if args.base:
            packages = changed_packages(repo, args.base, args.head)
        else:
            packages = sorted(p.name for p in (repo / "trainers").iterdir() if p.is_dir())
            if not packages or any(not re.fullmatch(r"[1-9][0-9]*", p) for p in packages):
                raise InvalidTrainer("trainers/ must contain numeric Steam AppID package directories")
        check_tree(repo, packages, args.head)
        jobs, errors = [], []
        for appid in packages:
            try:
                jobs.extend(validate_package(repo, appid, validator, args.base))
            except (InvalidTrainer, OSError, ValueError) as exc:
                errors.append(f"trainers/{appid}: {exc}")
        if jobs:
            result = subprocess.run([str(args.syntax_checker.resolve())], input=json.dumps(jobs),
                                    text=True, encoding="utf-8", capture_output=True, timeout=120, check=True)
            errors.extend(json.loads(result.stdout))
        if errors:
            raise InvalidTrainer("\n".join(errors))
        print(f"Validated {len(packages)} trainer package(s) and {len(jobs)} ASM/Lua source(s).")
    except (InvalidTrainer, OSError, ValueError, subprocess.SubprocessError) as exc:
        # Serialize each line so source text cannot inject workflow commands.
        for line in str(exc).splitlines():
            print(f"Trainer validation failed: {line}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
