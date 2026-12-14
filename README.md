# Agent skills

Personal skills maintained by Diego Hernangomez for R package documentation
and GitHub repository maintenance.

## Available skills

| Skill | Purpose |
| --- | --- |
| `proofread-comments` | Review roxygen2 documentation and inline R comments. |
| `proofread-docs` | Review README files, vignettes and other prose documentation. |
| `r-package-docs-consistency` | Align roxygen2, Rd, DESCRIPTION and pkgdown documentation. |
| `github-repo-triage` | Audit and maintain GitHub labels, issues, PRs, Discussions and branches. |

## Installation

List the available skills:

```sh
npx skills add dieghernan/agent-skills --list
```

Install one skill globally for Codex:

```sh
npx skills add dieghernan/agent-skills --skill proofread-comments -g -a codex
```

Install a project-local copy from inside the destination repository:

```sh
npx skills add dieghernan/agent-skills --skill proofread-comments -a codex --copy
```

Use `--skill '*'` to select all four skills. Omit `-g` for project-local
installation. Inspect the selected destination paths before replacing any
existing installation. The CLI chooses agent-specific paths; it does not
necessarily install into an existing `.github/skills/` directory.

This repository is initially private. Installation requires access through
your configured Git, GitHub CLI or SSH credentials.

## Updates

```sh
npx skills check
npx skills update
```

Updates are explicit, not live links to this GitHub repository. Review and
commit project-local changes after updating.

## Maintenance

Edit the source under `skills/` and publish changes here before updating
installed copies. Supporting references, scripts and UI metadata travel with
their skill. Review scripts before execution; GitHub mutations require the
user's authorization.

The initial files were imported from the existing personal installations.
Third-party skills, Chulapa-specific skills and standalone `.agent.md`
definitions are not included. Existing global and repository-local
installations have not been replaced by creating this repository.
