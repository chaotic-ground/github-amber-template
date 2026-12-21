# github-amber-template

The starting point for small [Amber](https://amber-lang.com) libraries in chaotic-ground.
Each library does one thing, lives in its own repository, and stays small enough to review in one sitting.

Use at your own risk.

## Rules for a library

- **One thing.** A few public functions, a few hundred lines with tests at most.
  When it grows past that, split it.
- **Plain shell underneath.** Depend only on what a POSIX system has, such as awk and sed.
  A faster path through a tool like jq is fine when the plain one gives the same results.
- **Depend freely.** Use other small libraries, ours or anyone's, instead of copying code.
  Declare them in `Jura.toml`.
- **English** for code, comments and docs.

## Starting a new library

A name-only [repository request](https://github.com/chaotic-ground/chaotic-ground-rules/issues/new?template=request.yml)
starts from github-template, not from this one. Instead, use this template to create a public
repository under your own account, then request that repository's URL to copy it into the organization.

1. Replace `github-amber-template` with the new repository's name everywhere.
2. In `.tf/repository.tf`, remove `is_template` and set `description` and `topics`.
3. Rename `template.ab` and `tests/template.ab`, then replace the example with your code and tests.
   Keep one `.ab` file at the top: it is what users import, and what the API below is made from.
4. Rewrite this README above the API section: what the library does, how to install it,
   and a short example.
5. Run `tofu apply` in `.tf/` with your own token, then add an import block
   for the ruleset it created (`<name>:<ruleset id>`).

## Development

```sh
amber test .        # run the tests
scripts/docs.sh     # regenerate the API section below from the doc comments
```

Write a `///` doc comment above each `pub fun`. `scripts/docs.sh` keeps the public functions
from `amber docs` and writes them below; CI fails when this README is out of date.
Run `lefthook install` once after cloning to have the docs regenerated on commit and the tests
run on push. Tool versions are pinned in `.tool-versions`, which updatecli keeps current.

## Releases

Merging to `main` with [Conventional Commits](https://www.conventionalcommits.org/) titles
lets release-please open a release pull request. Releases start at 0.1.0 and stay below 1.0.0
until `bump-minor-pre-major` is removed from `.release-please-config.json`.
Users pin a release in their `Jura.toml` with `{ tag = "v0.1.0" }`.

## API

<!-- api start -->

### `greet`

```ab
pub fun greet(name: Text): Text?
```

Returns a greeting for `name`, or fails with status 1 if `name` is empty.

<!-- api end -->

## License

[MPL-2.0](LICENSE)
