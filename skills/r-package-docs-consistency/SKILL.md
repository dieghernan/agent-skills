---
name: r-package-docs-consistency
description: Review and edit R package documentation for internal consistency across roxygen2 comments, generated Rd files, DESCRIPTION and pkgdown configuration. Use when asked to align roxygen2 tag order, cross-references, documentation terminology, pkgdown reference/articles, DESCRIPTION wording or package documentation checks without running package tests.
---

# R package documentation consistency

## Scope

Use this skill to review and edit documentation surfaces in an R package:

- Roxygen2 comments in `R/`.
- Generated Rd files in `man/`.
- Reusable roxygen files such as `man/roxygen/meta.R` and `man/chunks/`.
- Narrative documentation such as `README`, `index.qmd`, vignettes, articles
  and `NEWS.md`.
- `DESCRIPTION`.
- pkgdown configuration such as `pkgdown/_pkgdown.yml`, `_pkgdown.yml`,
  `pkgdown.yml` or equivalent.

Do not run package tests unless the user explicitly asks for tests. Do not
change executable code unless the requested documentation change requires a
literal user-facing message update.

## Reference sources

Load only the reference files needed for the requested work:

- Read `references/roxygen2.md` before editing roxygen2 comments, generated
  Rd topics or reusable roxygen chunks.
- Read `references/description-pkgdown.md` before editing `DESCRIPTION`,
  pkgdown reference indexes or article indexes.
- Read `references/user-facing-messages.md` before proofreading literal
  messages from `message()`, `warning()`, `stop()` or `cli::` calls.
- Read `references/validation.md` before deciding which documentation checks
  to run.

## Roxygen2 workflow

1. Inspect all roxygen2 blocks in `R/`, plus `man/roxygen/meta.R` and
   reusable files in `man/chunks/` and `man/roxygen/` when present.
2. Make the tag structure consistent across related topics using
   `references/roxygen2.md` unless a package-local convention is clearer.
3. Improve cross-references using actual topic names and aliases. Check that
   `@family` labels are defined in `man/roxygen/meta.R`; do not invent labels.
4. Look for safe reuse with `@inheritParams`, `@inheritSection`,
   `@inheritDotParams`, `@template` and `@templateVar`. Reuse wording only when
   it is genuinely shared and remains accurate in each topic.
5. Follow requested `@encoding` placement next to `@export` when applicable.
   Do not add `@export` to datasets or internal topics just to satisfy it.
6. Keep `@examples` last and preserve example behavior.
7. Keep concise US English, sentence case, no Oxford comma and consistent
   terms across all topics.
8. Regenerate documentation after roxygen2 edits with:

    ```r
    roxygen2::roxygenise()
    ```

## DESCRIPTION workflow

Follow `references/description-pkgdown.md` and the R extensions manual.

## pkgdown workflow

Review package website configuration only when the task includes pkgdown or the
documentation index:

- Keep reference sections aligned with exported topics and generated Rd pages.
- Group reference topics by user task and conceptual family, using the current
  `build_reference()` guidance.
- Keep article entries aligned with actual vignettes and articles.
- Validate configuration and index coverage with `pkgdown::check_pkgdown()`
  when the index changes. Do not build the full site unless requested.

## User-facing messages

When reviewing documentation consistency, also proofread literal user-facing
messages in `message()`, `warning()`, `stop()` and `cli::` calls if the user
asks for message review or the messages are part of the documented interface.

Do not change control flow, conditions, interpolation or message semantics.

## Validation

Use the checks requested by the user. For the full documentation-consistency
workflow, follow `references/validation.md`. Do not run tests during this
workflow unless the user explicitly asks for tests.

## Reporting

When edits are applied, report only:

- The documentation surfaces changed.
- Any checks run and their result.
- Any checks intentionally skipped because the user prohibited them.
- Any ambiguous wording left for human review.
