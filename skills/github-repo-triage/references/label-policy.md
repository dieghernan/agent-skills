# Label policy

## Canonical labels

Use `usethis::tidy_labels()` as the base canonical set:

- `breaking change :skull_and_crossbones:`
- `bug`
- `documentation`
- `feature`
- `upkeep`
- `wip`
- `good first issue :heart:`
- `help wanted :heart:`
- `reprex`
- `tidy-dev-day :nerd_face:`

Use `usethis::tidy_label_colours()` and
`usethis::tidy_label_descriptions()` for colors and descriptions.

Add `ai-assisted :robot:` as a canonical extra label:

- color: `b60205`
- description: `changes include AI-assisted development or review`

## Common non-canonical labels

- `bot`: automated issue or pull request
- `dependencies`: dependency updates
- `github_actions`: updates to GitHub Actions workflows or actions
- `q&a :grey_question:`: questions about using the repo/package
- `not-downloading`: data cannot be downloaded from the provider API

Use lower-case initial descriptions in the style of `usethis`, but keep product
names such as GitHub Actions, SpatRaster and package names in their normal case.

## Classification heuristics

- `bug`: unexpected behavior, errors, regressions, failing examples.
- `feature`: requests for new behavior, new functions, or expanded support.
- `documentation`: READMEs, vignettes, examples, docs, translations.
- `upkeep`: maintenance, CI, pkgcheck, awesome-list inclusions, infrastructure.
- `q&a :grey_question:`: support questions and usage clarifications.
- `not-downloading`: recurring failures caused by provider/API downloads.
- `github_actions`: dependency or maintenance touching `.github/workflows` or
  GitHub Actions versions.
- `dependencies`: dependency version bumps.
- `bot`: bot-authored items or automated reports.

When in doubt, do not apply a thematic label.
