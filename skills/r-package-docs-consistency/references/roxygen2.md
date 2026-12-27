# Roxygen2 reference

## Primary sources

When internet access is available and the task depends on exact current
guidance, check only primary sources:

- roxygen2 Rd functions:
  <https://github.com/r-lib/roxygen2/blob/gh-pages/articles/rd-functions.md>.
- roxygen2 S3 documentation:
  <https://github.com/r-lib/roxygen2/blob/gh-pages/articles/rd-S3.md>.
- roxygen2 dataset documentation:
  <https://github.com/r-lib/roxygen2/blob/gh-pages/articles/rd-datasets.md>.
- roxygen2 package documentation:
  <https://github.com/r-lib/roxygen2/blob/gh-pages/articles/rd-packages.md>.
- roxygen2 cross-references:
  <https://github.com/r-lib/roxygen2/blob/gh-pages/articles/index-crossref.md>
  or <https://roxygen2.r-lib.org/articles/index-crossref.html>.
- tidyverse documentation style guide:
  <https://style.tidyverse.org/documentation.html>.

## Tag order

Make the tag structure consistent across related topics. Use this default order
unless a package-local convention is clearer:

- `@title`
- `@description`
- `@details`
- `@inheritParams` or `@param`
- `@return`
- `@section`
- `@source`
- `@seealso`
- `@family` or `@concept`
- `@export`
- `@encoding`
- `@examples`

Keep `@examples` last. Treat this as a package-specific convention, not a
general roxygen2 requirement: if the user requests `@encoding` on every
generated Rd topic, include it once per topic and place it next to `@export`
when that topic has an `@export` tag. Do not add `@export` to a topic solely to
pair the tags.

## Cross-references

Prefer roxygen2 cross-references over plain text names:

- Use `[function()]` for functions in the same package.
- Use `[package::function()]` for external functions when appropriate.
- Use `\CRANpkg{package}` when mentioning CRAN packages in roxygen2 prose.
- Use `@seealso` for a short, curated set of related topics.
- Use `@family` for genuinely related functions and methods. Confirm each
  label exists in `man/roxygen/meta.R` and every member belongs together from
  the user's perspective.
- Check links against actual topic names and aliases. `@rdname` can combine
  multiple objects into one Rd topic.

## Reusing documentation

Reuse stable text only when the meaning is the same in each topic:

- Use `@inheritParams source` to share parameter descriptions, or name the
  selected parameters after `source` when only some apply.
- Use `@inheritSection source section` to share a complete named section.
- Use `@inheritDotParams` to document forwarded `...` arguments.
- Use `@template` and `@templateVar` for reusable package-specific blocks,
  commonly stored in `man/roxygen/`.

Prefer inheritance for material owned by another topic and templates for
reusable package-wide prose. Do not abstract text that appears only once,
changes meaning by topic or becomes harder to understand at its use site.
After changing a template or inheritance source, inspect every affected topic
and regenerate the Rd files.

Primary reference:
<https://roxygen2.r-lib.org/articles/reuse.html>.

## Topic-specific guidance

- **Functions:** document every argument and return value; keep `@export`
  next to `@encoding` when that user-requested convention applies, and put
  `@examples` last.
- **S3:** document the generic as a function. Document methods separately
  when they have distinct behavior or arguments, link them to the generic and
  export registered methods as required.
- **Internal functions:** follow the tidyverse documentation guide: use
  roxygen2 comments and `@noRd` to suppress `.Rd` generation. Keep functions
  unexported and do not add `@noRd` blocks to the pkgdown reference index.
  Add missing documentation only when completeness is in scope. Preserve
  existing internal help topics and shared `@rdname` topics unless changing
  them is explicitly requested; do not suppress them automatically.
- **Datasets:** document a quoted dataset name. Do not add `@export`; use
  `@format` and `@source` when useful.
- **Package topics:** document the `"_PACKAGE"` sentinel and keep
  package-wide metadata in one package topic.

Use the primary sources above for object-specific rules rather than forcing
function tags onto dataset, S3 or package topics.

## Style rules

- Keep family tags aligned with `man/roxygen/meta.R`. Do not invent family
  names without updating the shared metadata.
- Use `-` for roxygen2 lists, not `*`.
- Use concise US English, sentence case, no Oxford comma and consistent terms
  across all topics.
- Prefer `,` over `;` in documentation unless the package has a stricter local
  rule or the user requests semicolons.
