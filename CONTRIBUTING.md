# Submitting a trainer

Add one package per Steam AppID:

```text
trainers/<appid>/trainer.json
trainers/<appid>/scripts/<name>.asm
trainers/<appid>/scripts/<name>.lua
```

Scripts are optional. Nested script directories are allowed. Use letters,
numbers, underscores, and hyphens for directory names; file names may also
contain dots. No other files may be changed in a trainer submission, including
README files, images, Cheat Engine tables, binaries, schema files, and workflows.
Put source links, licensing details, and test results in the PR description.
Package files must be ordinary, non-executable Git files; symlinks and submodules
are rejected. Removing an entire package requires a maintainer change.

Use the pull request template and a title such as
`trainer: add Game Name (123456)` or `trainer: update Game Name (123456)`.

## Required checks

- `trainer.json` must match the bundled DeckForge JSON schema; unknown fields
  are rejected. Its `game.steamAppId` must match the package directory.
- `trainer.author` must contain non-empty author credit. Preserve original
  credits when porting a trainer. This checks the credit field, not GitHub
  account ownership or proof of authorship.
- `trainer.version` must be a release version `X.Y.Z`, such as `1.2.3`, with no
  leading zeroes. Every update must increase it over the target branch's
  version, including updates that only change ASM or Lua scripts.
- Script references must exist inside the same package's `scripts/` tree and
  use the right extension: `.lua` for setup/resolvers, `.asm` for bootstrap,
  Auto Assembler actions, and includes. Duplicate cheat/component IDs, unknown
  `requires`, and unequal patch byte lengths are rejected.
- All Lua files and inline Lua chunks are compiled with Lua 5.4, without being
  executed. All ASM files are checked with DeckForge's source loader, directive
  parser, and x86/x64 instruction encoder. Declared ASM entry scripts must have
  `[ENABLE]` and `[DISABLE]` sections after expanding includes. Include paths, missing
  includes, and cycles are checked; helper fragments may omit section markers.

CI uses placeholder addresses for dynamic ASM symbols. It cannot verify symbol
resolution, game-specific signatures, live addresses, allocation ranges, hook
behavior, or restoration. Test cheats on the target game build and record the
results in the PR. Never mark untested behavior as passed.

## Run validation locally

You need Python 3.13, Rust/Cargo, and a C compiler for the vendored Lua compiler.
Clone DeckForge alongside this repository, using the engine revision pinned in
`.github/workflows/validate-trainers.yml`.

```bash
python -m pip install -r .github/requirements.txt
export DECKFORGE_SOURCE_DIR=/absolute/path/to/deckforge
export CARGO_TARGET_DIR=/tmp/deckforge-trainer-syntax
cargo build --locked --manifest-path .github/syntax-checker/Cargo.toml
export SYNTAX_CHECKER="$CARGO_TARGET_DIR/debug/trainer-syntax"
python -m unittest discover -s .github/scripts -p 'test_*.py'
python .github/scripts/validate_trainers.py \
  --repo . --schema .github/trainer.schema.json \
  --syntax-checker "$SYNTAX_CHECKER"
```

To check the complete PR diff and version bumps, add `--base origin/master`
(or the actual target branch). Fetch the target branch first. Without `--base`,
validation checks all packages, without requiring a version bump.

## Maintainer setup

Install these policy files on the default branch before opening trainer PRs.
The `Validate trainer submission` check runs on every PR, without a path filter,
using the policy from the target branch. The submitted checkout is read only
as data: contributor scripts, build files, and actions are never executed.
The workflow has read-only repository permissions and does not persist checkout
credentials or use a shared build cache.

Configure a branch ruleset/protection rule for the default branch to require
`Validate trainer submission` before merging. A failing workflow only blocks
merges when the repository requires that check. GitHub's
[protected branch documentation](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)
explains how to require status checks.

Policy updates belong in maintainer changes rather than trainer submissions:
the trainer PR file allowlist deliberately rejects changes to CI and docs.
Pushes to `main`/`master` and manual runs validate the full catalog.

The bundled `.github/trainer.schema.json` is an unmodified copy from DeckForge
commit `4b1b6649e19918c4518d170766fedcc97fc809b2`. Update it together with the
pinned engine revision and review changes to the parser. Dependencies are
recorded in the checker Cargo lockfile and `.github/requirements.txt`.
