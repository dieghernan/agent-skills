# DESCRIPTION and pkgdown reference

## Primary sources

When internet access is available and the task depends on exact current
guidance, check only primary sources:

- R extensions manual section for `DESCRIPTION`:
  <https://cran.r-project.org/doc/manuals/r-devel/R-exts.html#The-DESCRIPTION-file>.
- pkgdown reference index:
  <https://github.com/r-lib/pkgdown/blob/gh-pages/reference/build_reference.md>.
- pkgdown articles index:
  <https://github.com/r-lib/pkgdown/blob/gh-pages/reference/build_articles.md>.
- pkgdown configuration checker:
  <https://pkgdown.r-lib.org/reference/check_pkgdown.html>.
- tidyverse documentation style guide:
  <https://style.tidyverse.org/documentation.html>.

## DESCRIPTION rules

- Keep `Title` in title case, without markup and without a trailing period.
- Keep `Description` as one paragraph.
- Preserve existing single quotes around package names, external software,
  project names, non-English terms and acronyms when already present.
- Keep URLs in angle brackets when they appear in prose.
- Do not overstate endorsement, sponsorship or institutional relationships.

## pkgdown rules

- Keep reference sections aligned with exported topics and generated Rd pages.
- Group related functions by user task and conceptual family, not by
  implementation file. Use the `@family` metadata from
  `man/roxygen/meta.R` to align cross-links and reference groups.
- Keep article entries aligned with actual vignettes and articles.
- Avoid duplicate entries and stale topics.
- Use `build_reference()` and `build_articles()` documentation for current
  configuration fields and supported index structure.
- Validate pkgdown configuration with:

  ```r
  pkgdown::check_pkgdown()
  ```
