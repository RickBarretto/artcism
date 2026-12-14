<h1 align="center"><i>{<b>Art</b>}cism</i></h1>

<p align="center">
    <i>Exercism test runner for Arturo.</i>
    <br><br><br>
    <img src="https://github.com/arturo-lang/arturo/raw/master/docs/images/logo.png#gh-light-mode-only" alt="Arturo logo" width="20" />
    <img src="https://github.com/arturo-lang/arturo/raw/master/docs/images/logo-lightgray.png#gh-dark-mode-only" alt="Arturo logo" width="20" />
    <br>
    <b>~ CODE IS ART ~</b>
    <br><br>
</p>

<p align="center">
    <a href="https://arturo-lang.io/"><img src="https://img.shields.io/badge/language-Arturo-000000?style=flat&amp;colorA=000000&amp;colorB=000000" alt="Language: Arturo" /></a>
    &nbsp;
    <a href="LICENSE"><img src="https://img.shields.io/github/license/RickBarretto/artcism?style=flat&amp;colorA=000000&amp;colorB=000000" alt="MIT License" /></a>
    &nbsp;
    <a href="https://github.com/RickBarretto/artcism/actions"><img src="https://img.shields.io/github/actions/workflow/status/RickBarretto/artcism/test.yml?style=flat&amp;colorA=000000&amp;colorB=000000" alt="CI status" /></a>
</p>

Write tests with Unitt’s Arturo API and turn the results into an Exercism
report. Artcism records assertions, case errors, debug output, and links to
exercise tasks.

~~~~ arturo
import {unitt}!

describe "List append" [
    it.tags: "task:1" "preserves element order" [
        actual: [1 2] ++ [3]
        expects.be: 'equal? @[[1 2 3] actual]
    ]
]
~~~~

> [!IMPORTANT]
> Requires **Arturo 0.11 or later** and **Unitt 4.0.0**.

[At a glance](#at-a-glance) · [Installation](#installation) ·
[Quick start](#quick-start) · [Run tests](#run-tests) ·
[Write tests](#write-tests) · [Use from Arturo](#use-from-arturo) ·
[Documentation](#documentation)


At a glance
-----------

Artcism writes one Exercism v3 report to `results.json`. Each case has a name,
status, and test code. The report includes a message for failures and errors,
captured output when present, and a numeric `task_id` when the case has a valid
task tag.


Installation
------------

~~~~ sh
arturo --package install unitt 4.0.0
arturo --package install artcism
~~~~


Quick start
-----------

Save the opening example as `append.spec.art` and run it.

~~~~ sh
artcism append.spec.art
~~~~

Open `results.json` to see the passing case and `task_id` set to `1`. Change
the expected list to `[3 2 1]` and run it again to see how Artcism reports a
failed assertion.


Run tests
---------

Pass a test file and, optionally, an existing output directory. The output
defaults to the current directory.

~~~~ sh
artcism append.spec.art
artcism append.spec.art ./output/
~~~~

For hosted exercises, pass the slug, solution directory, and output directory.
Artcism finds `tests/test-<slug>.art` inside the solution and enables skipped
cases using Unitt’s `.unskip` option. The CLI runs hosted tests in a temporary
copy and creates the output directory automatically.

~~~~ sh
artcism two-fer ./solution/ ./output/
~~~~

A completed report exits with code zero even when tests fail. Use the report’s
`status` field to read the outcome. In single-file mode, skipped cases are
reported as errors. Cases that complete without assertions are also reported as
errors.


Write tests
-----------

Use `describe` to group cases, `it` to name a case, and `expects` to record an
assertion. Unitt also provides the `suite`, `test`, and `assert` aliases and
supports async and parameterized cases.

Use `it.tags: "task:1"` or `test.tags: ["fast" "task:1"]` to associate a case
with task 1 in the exercise instructions. Each parameterized row inherits that
association. Leave cases that cover multiple tasks untagged. Invalid or
ambiguous task tags produce no `task_id`.

When run through Artcism, tests and student solutions can call `debug`
directly. It returns its input and attaches a line to the active case,
including async cases. Use `.fmt:` with `|value|` to add context.

~~~~ arturo
text: debug.fmt: "value: |value|" "hello"
~~~~

Artcism limits captured output to 500 characters per case. When using the
helper from an Arturo script outside the Artcism runner, import Artcism
explicitly.


Use from Arturo
---------------

From the Artcism checkout, load the Exercism reporter to format a Unitt
document. For example, this runs a test file and prints the report.

~~~~ arturo
import 'unitt!
import ./"src/reporter.art"!

document: unitt\run.jobs:1 "example.spec.art"
print unitt\render 'exercism document
~~~~

Import Unitt with `!` when writing tests so Arturo exposes the test syntax.


Documentation
-------------

| Looking for…                                                  | Read                     |
| ------------------------------------------------------------- | ------------------------ |
| Result fields, statuses, and task associations                | [Runner rules](Rules.md) |
| Assertions, fixtures, async cases, and the test DSL           | [Unitt test API]         |
| Exercism’s runner contract                                    | [Test runner interface]  |
| Plans for the official Exercism runner and Docker integration | [Roadmap](ROADMAP.md)    |

Run `bash tests/runner.sh` from the checkout with Unitt 4 installed to check
the adapter.

[MIT License](LICENSE)

[Unitt test API]: https://github.com/RickBarretto/unitt/blob/master/docs/API.md
[Test runner interface]: https://exercism.org/docs/building/tooling/test-runners/interface
