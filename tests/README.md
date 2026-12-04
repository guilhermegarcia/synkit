# synkit tests

The test suite uses [tytanic](https://typst-community.github.io/tytanic/) (`tt`). Version 0.4.1 targets Typst 0.15.1.

```sh
brew install tytanic             # or: cargo binstall tytanic
tt run                           # run every test
tt run eg                        # run tests whose id matches "eg"
tt update <test-id>              # accept a new reference after an intended change
```

The suite uses only the fonts embedded in Typst, so references render identically on every machine and in CI.

## Layout

Each test is a folder `tests/<module>/<case>/` with a `test.typ`:

- **Reference tests** have a `ref/` folder with the expected PNG pages. A failing run writes `out/` (current output) and `diff/` (differences). Both are gitignored.
- **Logic tests** (`logic-*`) are compile-only. They check values with `assert.eq` and errors with `assert-panic`.

Test files import the package root-relative: `#import "/lib.typ": *`.

## Rules

- Every bug fix adds or updates a test that would have caught it.
- Run `tt update` only when an output change is intended, and look at the new reference first.
- The `eg/defaults-*` and `gloss/defaults-*` references guard the default layout of `#eg()` and `#gloss()`. They were first generated from the code before 0.3.0, and only intended changes have been accepted since: numbers and letters on the first line of wrapped items (see `eg/wrapped`), the title gap following `row-gap`, `#move()` reserving space for its arrows, and sub-example letters aligned left instead of centred (text positions unchanged). Don't update them unless a change to the defaults is intended.
- The GitHub workflow (`.github/workflows/tests.yml`) runs the suite on every push and pull request to `main`. If it fails, download the `artifacts` zip to see the `diff/` images.
