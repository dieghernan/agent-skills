# User-facing messages reference

## Primary sources

When internet access is available and the task depends on exact current
guidance, check only primary sources:

- cli inline markup reference:
  <https://cli.r-lib.org/reference/inline-markup.html#classes>.
- tidyverse documentation style guide:
  <https://style.tidyverse.org/documentation.html>.

## Message rules

- Proofread literal user-facing messages in `message()`, `warning()`, `stop()`
  and `cli::` calls only when the user asks for message review or the messages
  are part of the documented interface.
- For `cli` messages, use inline markup classes such as `.arg`, `.cls`,
  `.code`, `.file`, `.fn`, `.pkg`, `.str`, `.url`, `.val`, `.or` and `.type`.
- Correct obvious spelling, capitalization, spacing and punctuation issues.
- Do not change control flow, conditions, interpolation or message semantics.
