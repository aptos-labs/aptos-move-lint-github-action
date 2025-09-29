# Aptos Move Lint — GitHub Action

Composite action that runs `aptos move lint` using the npm‑delivered Aptos CLI (`npx @aptos-labs/aptos-cli`). Fast to adopt, no build step, and works across repos with one line in your workflow.

Supported runners: Ubuntu and macOS

## Usage

```yaml
- uses: aptos-labs/aptos-move-lint-action@v1
  with:
    version: "latest" # npm wrapper version (not the CLI binary)
    path-glob: "**/Move.toml" # glob of Move package manifests
    checks: "strict" # default|strict|experimental
    named-addresses: "" # e.g. std=0x1,Admin=0xa11ce
    args: "" # extra args passed to the linter
    fail-on-warnings: "true" # fail if warnings are found
```

## Inputs

- `version` (default: `latest`) — npm version of `@aptos-labs/aptos-cli` to use with `npx`.
- `path-glob` (default: `**/Move.toml`) — glob pattern for Move package manifests.
- `named-addresses` (default: empty) — comma‑separated list, e.g. `std=0x1,Admin=0xa11ce`.
- `checks` (default: `default`) — one of `default|strict|experimental`.
- `args` (default: empty) — extra args passed through to `aptos move lint`.
- `fail-on-warnings` (default: `true`) — when `true`, warnings cause the job to fail.

## How it works

- Sets up Node 20 and uses `npx -p @aptos-labs/aptos-cli@<version>` to invoke the CLI.
- Finds `Move.toml` files with portable `find -path` matching your `path-glob`,
  deduplicates their directories, and lints each package.
- Captures lint output and optionally treats warnings as failures.

## Examples

This repo includes runnable GitHub Actions examples:

- `examples/github-actions/lint-basic.yml` — single Ubuntu job, warnings fail.
- `examples/github-actions/lint-strict-matrix.yml` — matrix across Ubuntu/macOS and checks (default/strict).
- `examples/github-actions/lint-nonfatal.yml` — warnings allowed (do not fail the job).

There is also a minimal Move package used by the examples at `examples/basic-move/` that intentionally triggers a linter warning (an unused variable) so you can see failure/behavior differences when `fail-on-warnings` is toggled.

Tip: In your own repo, set `path-glob` to match your packages (e.g. `**/Move.toml`) and consider a matrix to validate both Ubuntu and macOS.
