# Validation reference

Use only checks requested by the user. When they request package loading and
linting, run both in the same R invocation:

```r
devtools::load_all(); devtools::lint()
```

Use `load_all()`, not `devtools::load()`, to load a package during development.
For example, from the package root:

```sh
Rscript -e 'devtools::load_all(); devtools::lint()'
```

For pkgdown reference or article index changes, run:

```r
pkgdown::check_pkgdown()
```

Do not run tests, `R CMD check`, coverage, examples or a full site build unless
the user explicitly asks for them. If the user prohibits tests or similar
checks, stick to the loading, linting and pkgdown checks they named.
