<h1 align="center">
    {Art}cism
</h1>

<p align="center">
    <i>{Art}cism</i> is an Exercism runner for the 
    <a href="https://github.com/arturo-lang/arturo/">
        Arturo Programming language
    </a>
    <br><br>
    <img 
        alt="Arturo logo" 
        width="20" 
        src="https://github.com/arturo-lang/arturo/raw/master/docs/images/logo.png#gh-light-mode-only"
    />
    <img 
        alt="Arturo logo" 
        width="20" 
        src="https://github.com/arturo-lang/arturo/raw/master/docs/images/logo-lightgray.png#gh-dark-mode-only" 
    />
</p>

## Trying {Art}cism

**Installation**

Run these commands from the Artcism checkout with Arturo 0.11. The temporary patch changes the installed Unitt release candidate for this user. It keeps the terminal renderer inside its module and resolves the worker path relative to the package. Apply it once per fresh installation. CI applies the same patch.

```
arturo -p install unitt 4.0.0-rc.1
patch --forward --batch --fuzz=0 -d "$HOME/.arturo/packages/cache/unitt/4.0.0-rc.1" -p1 < patches/unitt-4.0.0-rc.1.patch
arturo -p install artcism
```

**Running**

```
artcism example.spec.art
```

### Testing code

A real example of tests:

```art
import {artcism}!

describe "simple append" [

    it "will fail" [
        expects.be: 'equal? [[a] [b]]
    ]

    it.tags: "task:1" "keeps the order" [
        concat: debug.fmt: "Debugging: |value|" [a] ++ [b c d] 
        expects [equal? [a b c d] concat]
    ]
]

suite "append `:string`s" [

    it "results in :string" [
        expects.be: 'string? @[to :literal "Art" ++ "uro"] 
    ]
   
    it ":char appending results in :string" [
        expects.be: 'string? @['H'  ++ 'i'  ]
    ]

    it "works with :char" [
        expects.be: 'equal? @["Artur" ++ "o" "Artur" ++ 'o'] 
    ]
    
    test "Arturo can be generated from :string and :char appending" [
        assert.with: 'equal? @["Arturo" "Art" ++ "uro"]
    ]
]

describe "append magic-method" [

    define :container [
        init:   method [ initial ][ this\_block: [] ++ initial ]
        append: method [  value  ][ append this\_block value ]
    ]

    it "should work for magic-methods" [
        container: to :container [[]]!
        
        expects.be: 'equal? @[[1 2] do -> container\append [1 2]]
    ]

]
```

The command writes one Exercism v3 report to **results.json**. Pass a second argument to choose an existing output directory.

### Hosted exercises

```sh
artcism two-fer ./solution/ ./output/
```

This runs `solution/tests/test-two-fer.art` with Unitt’s `.unskip` option and writes `output/results.json`. Artcism leaves the input directory unchanged. A completed report exits with code zero even when tests fail.

Use `it.tags: "task:1"` or `test.tags: ["fast" "task:1"]` to link a case to task 1 in the exercise instructions. Each parameterized row inherits the same numeric `task_id`. Leave tests covering multiple tasks untagged. Ambiguous or invalid task tags produce no link.

The CLI loads `src/reporter.art` in the parent process. To render an existing Unitt document from the repository root, import that file and call `unitt\render 'exercism document`.

## Documentation

### *Compatibility*

Artcism 2 targets Arturo 0.11 and compatible nightlies with Unitt 4.0.0-rc.1. The CLI calls **unitt\run** for one exercise. It reads the ordered test tree, code and attachments directly in memory. The final report is the only file Artcism writes.

The public DSL remains `describe`, `it`, and `expects`, with `suite`, `test`, and `assert` as aliases. The `it.async` attribute is supported. The `debug` helper still captures formatted output in each Exercism test result, including output from async tests.

```art
import {artcism}!

describe "string helpers" [
    it.async "reports a value" [
        text: debug.fmt: "value: |value|" "hello"
        expects.be: 'equal? @["hello" text]
    ]
]
```

The debug helper returns its input. Messages accumulate on the active case and each test receives at most 500 characters of output. In file mode, skipped and pending tests are reported as errors. A mixed set of passing and errored tests has overall status **fail**.

Run **bash tests/runner.sh** with Unitt 4 installed to check the adapter.

### *RSpec-ish API*

- `describe: $[description :string tests :block]`:
    Groups tests around some feature.
- `it: $[description :string, testCase :block]`:
    The test case itself, you need to pass a clear description to it,
    And the logic that you're trying to assert.
    - `.skip :logical`:
        Skips tests for some condition. 
        Will just skip if no condition is provided.
- `expects: $[condition :block]`:
    A function that is only available inside the `it`/`test` case,
    makes an assertion given the `condition`.
    - `.to :literal` (or `.be`)
        Uses some function to evaluate the statement.
        This helps to show the function name on display, 
        instead of a `true`/`false`.

### *XUnit-ish API*

- `test: $[description :string, testCase :block]`:
    The same as `it`. 
    - `.skip :logical`
- `assert: $[condition :block]`:
    The same as `expects`
    - `.with`
        The same as `.to` and `.be`
- `suite: $[description :string tests :block]`:
    The same as `describe`.


> [!WARNING]
> Never import this lib as `.lean`, or this will break the current code. This happens due to the nature of Arturo (being concatenative),  and the way we importings are working right now. This may change in future.
