import copy
import importlib.util
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

from jsonschema import Draft202012Validator


POLICY = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("validator", POLICY / "scripts/validate_trainers.py")
policy = importlib.util.module_from_spec(spec)
spec.loader.exec_module(policy)
SCHEMA = Draft202012Validator(json.loads((POLICY / "trainer.schema.json").read_text(encoding="utf-8")))
ASM = "[ENABLE]\nalloc(code,64)\ncode:\nmov eax,1\n[DISABLE]\ndealloc(code)\n"
TRAINER = {
    "formatVersion": 1,
    "game": {"steamAppId": 123, "name": "Test game", "process": "Game.exe"},
    "trainer": {"id": "test", "name": "Test trainer", "version": "1.0.0", "author": "Original author & port author"},
    "scripts": {"setup": ["scripts/setup.lua"], "bootstrap": [{"id": "common", "file": "scripts/test.asm"}]},
    "cheats": [{"id": "test", "name": "Test", "control": "toggle", "requires": ["common"],
                "action": {"type": "auto_assembler", "file": "scripts/test.asm"}}],
}


class ValidationTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.repo = Path(self.temp.name).resolve()
        self.package = self.repo / "trainers/123"
        (self.package / "scripts").mkdir(parents=True)
        (self.package / "scripts/test.asm").write_text(ASM, encoding="utf-8")
        (self.package / "scripts/setup.lua").write_text("return 1\n", encoding="utf-8")
        self.data = copy.deepcopy(TRAINER)
        self.save()
        self.git("init", "-q")
        self.git("config", "user.email", "tests@example.invalid")
        self.git("config", "user.name", "Policy tests")
        self.git("config", "core.autocrlf", "false")
        self.commit()
        self.base = self.git("rev-parse", "HEAD").decode().strip()

    def git(self, *args):
        return policy.git(self.repo, *args)

    def save(self):
        (self.package / "trainer.json").write_text(json.dumps(self.data), encoding="utf-8")

    def commit(self):
        self.git("add", "--all")
        self.git("-c", "commit.gpgsign=false", "commit", "-qm", "fixture")

    def validate(self, base=None):
        self.save()
        return policy.validate_package(self.repo, "123", SCHEMA, base)

    def test_valid_package(self):
        self.assertEqual(len(self.validate()), 2)
        policy.check_tree(self.repo, ["123"])

    def test_author_required(self):
        for author in (None, "", " \t\n"):
            with self.subTest(author=author), self.assertRaises(ValueError):
                self.data["trainer"]["author"] = author
                self.validate()
        del self.data["trainer"]["author"]
        with self.assertRaisesRegex(ValueError, "author"):
            self.validate()

    def test_release_version(self):
        for value in ("1", "1.0", "v1.0.0", "01.0.0", "1.0.0-beta", " 1.0.0", "1.0.0\n", 1):
            with self.subTest(version=value), self.assertRaises(ValueError):
                self.data["trainer"]["version"] = value
                self.validate()

    def test_version_must_increase(self):
        for value in ("1.0.0", "0.9.9"):
            with self.subTest(version=value), self.assertRaisesRegex(ValueError, "increase"):
                self.data["trainer"]["version"] = value
                self.validate(self.base)
        self.data["trainer"]["version"] = "1.0.1"
        self.assertEqual(len(self.validate(self.base)), 2)

    def test_script_only_update_needs_version_bump(self):
        (self.package / "scripts/setup.lua").write_text("return 2", encoding="utf-8")
        self.commit()
        self.assertEqual(policy.changed_packages(self.repo, self.base, "HEAD"), ["123"])
        with self.assertRaisesRegex(ValueError, "increase"):
            self.validate(self.base)

    def test_new_package_does_not_need_previous_version(self):
        self.git("rm", "-qr", "trainers")
        self.git("-c", "commit.gpgsign=false", "commit", "-qm", "remove fixture")
        empty_base = self.git("rev-parse", "HEAD").decode().strip()
        self.git("checkout", self.base, "--", "trainers")
        self.assertEqual(len(self.validate(empty_base)), 2)

    def test_app_id_must_match(self):
        self.data["game"]["steamAppId"] = 456
        with self.assertRaisesRegex(ValueError, "steamAppId"):
            self.validate()

    def test_schema_rejects_unknown_fields(self):
        self.data["trainer"]["extra"] = True
        with self.assertRaisesRegex(ValueError, "Additional properties"):
            self.validate()

    def test_duplicate_json_keys_and_non_json_numbers(self):
        for text in ('{"a": 1, "a": 2}', '{"a": NaN}', '{"a": Infinity}'):
            with self.subTest(text=text), self.assertRaises(ValueError):
                policy.read_json(text)

    def test_bad_script_references(self):
        for path in ("../outside.lua", "/etc/passwd", "scripts\\setup.lua", "C:/setup.lua",
                     "scripts/missing.lua", "scripts/test.asm", "trainer.json"):
            with self.subTest(path=path), self.assertRaises(ValueError):
                self.data["scripts"]["setup"] = [path]
                self.validate()

    def test_missing_manifest(self):
        (self.package / "trainer.json").unlink()
        with self.assertRaisesRegex(ValueError, "trainer.json is required"):
            policy.validate_package(self.repo, "123", SCHEMA)

    def test_extra_package_files(self):
        for name in ("README.md", "scripts/extra.json", "test.asm", "scripts/binary.exe"):
            path = self.package / name
            path.write_text("extra", encoding="utf-8")
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, "forbidden package file"):
                self.validate()
            path.unlink()

    def test_empty_script(self):
        (self.package / "scripts/test.asm").write_text(" \n", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "empty script"):
            self.validate()

    def test_duplicate_cheats(self):
        self.data["cheats"] *= 2
        with self.assertRaisesRegex(ValueError, "duplicate cheat"):
            self.validate()

    def test_duplicate_components(self):
        self.data["scripts"]["bootstrap"] *= 2
        with self.assertRaisesRegex(ValueError, "duplicate bootstrap"):
            self.validate()

    def test_unknown_dependency(self):
        self.data["cheats"][0]["requires"] = ["missing"]
        with self.assertRaisesRegex(ValueError, "unknown bootstrap"):
            self.validate()

    def test_patch_lengths(self):
        self.data["cheats"][0]["action"] = {
            "type": "patch", "expected": "90 90", "enabled": "90",
            "resolver": {"type": "absolute", "address": "0x1000"},
        }
        with self.assertRaisesRegex(ValueError, "byte lengths"):
            self.validate()

    def test_inline_lua_is_checked(self):
        self.data["scriptSetup"] = "return 1"
        self.data["cheats"][0]["action"] = {
            "type": "freeze", "valueType": "int32", "value": 10,
            "resolver": {"type": "script", "code": "return 123"},
        }
        self.assertEqual(len(self.validate()), 4)

    def test_forbidden_pr_paths_even_when_trainer_also_changes(self):
        self.data["trainer"]["version"] = "1.0.1"
        self.save()
        forbidden = self.repo / ".github/workflows/bypass.yml"
        forbidden.parent.mkdir(parents=True)
        forbidden.write_text("name: bypass", encoding="utf-8")
        self.commit()
        with self.assertRaisesRegex(ValueError, "forbidden file"):
            policy.changed_packages(self.repo, self.base, "HEAD")

    def test_renamed_forbidden_file_is_not_hidden(self):
        path = self.repo / "bad.lua"
        path.write_text("return 1", encoding="utf-8")
        self.commit()
        base = self.git("rev-parse", "HEAD").decode().strip()
        self.git("mv", "bad.lua", "trainers/123/scripts/renamed.lua")
        self.commit()
        with self.assertRaisesRegex(ValueError, "forbidden file"):
            policy.changed_packages(self.repo, base, "HEAD")

    def test_unchanged_existing_forbidden_file_is_rejected(self):
        (self.package / "bad.txt").write_text("bad", encoding="utf-8")
        self.commit()
        with self.assertRaisesRegex(ValueError, "forbidden file"):
            policy.check_tree(self.repo, ["123"])

    def test_executable_file_is_rejected(self):
        self.git("update-index", "--chmod=+x", "trainers/123/scripts/test.asm")
        self.git("-c", "commit.gpgsign=false", "commit", "-qm", "executable fixture")
        with self.assertRaisesRegex(ValueError, "Git mode"):
            policy.check_tree(self.repo, ["123"])

    def test_symlink_git_mode_is_rejected(self):
        blob = self.git("rev-parse", "HEAD:trainers/123/scripts/setup.lua").decode().strip()
        self.git("update-index", "--add", "--cacheinfo", f"120000,{blob},trainers/123/scripts/link.lua")
        self.git("-c", "commit.gpgsign=false", "commit", "-qm", "symlink fixture")
        with self.assertRaisesRegex(ValueError, "Git mode"):
            policy.check_tree(self.repo, ["123"])

    def test_submodule_is_rejected(self):
        self.git("update-index", "--add", "--cacheinfo", f"160000,{self.base},trainers/123/scripts/submodule.asm")
        self.git("-c", "commit.gpgsign=false", "commit", "-qm", "submodule fixture")
        with self.assertRaisesRegex(ValueError, "Git mode"):
            policy.check_tree(self.repo, ["123"])

    def test_missing_include_is_rejected(self):
        (self.package / "scripts/test.asm").write_text("{$include missing.asm}\n" + ASM, encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "missing script"):
            self.validate()

    def test_include_cannot_escape_or_read_manifest(self):
        for include in ("../../outside.asm", "../trainer.json"):
            (self.package / "scripts/test.asm").write_text("{$include " + include + "}\n" + ASM, encoding="utf-8")
            with self.subTest(include=include), self.assertRaises(ValueError):
                self.validate()

    @unittest.skipUnless(os.environ.get("SYNTAX_CHECKER"), "set SYNTAX_CHECKER for integration checks")
    def test_real_syntax_checker(self):
        def check(jobs):
            result = subprocess.run([os.environ["SYNTAX_CHECKER"]], input=json.dumps(jobs),
                                    text=True, encoding="utf-8", capture_output=True, check=True)
            return json.loads(result.stdout)

        self.assertEqual(check(self.validate()), [])
        # Both would throw/hang if executed. Compilation must never run them.
        self.assertEqual(check([{"kind": "lua", "name": "no-execution", "source": "error('do not run'); while true do end"}]), [])
        self.assertTrue(check([{"kind": "lua", "name": "invalid", "source": "function broken("}]))
        for invalid in ("bogus eax,1", "mov eax,rax", "db 0xZZ", 'db "unterminated',
                        "aobscan(test,ZZ)", "alloc(test,)", "code2: bogus eax,1", "code2: db 0xZZ"):
            (self.package / "scripts/test.asm").write_text(ASM.replace("mov eax,1", invalid), encoding="utf-8")
            with self.subTest(invalid=invalid):
                self.assertTrue(check(self.validate()))
        (self.package / "scripts/test.asm").write_text(ASM.replace("mov eax,1", "mov eax,[ecx+4]"), encoding="utf-8")
        self.assertEqual(check(self.validate()), [])  # 32-bit targets are supported.
        (self.package / "scripts/helper.asm").write_text(ASM, encoding="utf-8")
        (self.package / "scripts/test.asm").write_text("{$include helper.asm}", encoding="utf-8")
        self.assertEqual(check(self.validate()), [])  # Entry sections may come from includes.
        (self.package / "scripts/test.asm").write_text(ASM.replace("[DISABLE]", ""), encoding="utf-8")
        self.assertTrue(check(self.validate()))
        (self.package / "scripts/test.asm").write_text("{$include test.asm}\n" + ASM, encoding="utf-8")
        self.assertTrue(check(self.validate()))

    @unittest.skipUnless(os.environ.get("SYNTAX_CHECKER"), "set SYNTAX_CHECKER for integration checks")
    def test_pr_cli(self):
        self.data["trainer"]["version"] = "1.0.1"
        self.save()
        self.commit()
        command = [sys.executable, "-I", str(POLICY / "scripts/validate_trainers.py"),
                   "--repo", str(self.repo), "--schema", str(POLICY / "trainer.schema.json"),
                   "--syntax-checker", os.environ["SYNTAX_CHECKER"], "--base", self.base]
        result = subprocess.run(command, capture_output=True, text=True, check=False)
        self.assertEqual(result.returncode, 0, result.stderr)
        (self.repo / "extra.txt").write_text("extra", encoding="utf-8")
        self.commit()
        result = subprocess.run(command, capture_output=True, text=True, check=False)
        self.assertEqual(result.returncode, 1)
        self.assertIn("forbidden file", result.stderr)


if __name__ == "__main__":
    unittest.main()
