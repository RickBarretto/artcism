Rule Set from Exercism's Documentation
======================================

I've created this Rule Set based on
[Exercism's Documentation for Runners Interface].

This Rule Set help me to track requirements and make sure everything was
right-ly done.

[Exercism's Documentation for Runners Interface]: https://exercism.org/docs/building/tooling/test-runners/interface


Runner Rules
------------

### Rule #1 - Output

The output must be `results.json`.

### Rule #2 - Default Top-Level attributes

 -  `version:` must be an `:integer` equal to 3.
 -  `status:` should be `"pass"` by default and changed if something go wrong.
 -  `message:` should not exist, unless there is an `error`.
 -  `tests:` must be empty by default.

### Rule #3 - Status attribute

 -  `status:` must be `pass`, `fail` or `error`

### Rule #4 - Runtime errors

 -  `status:` must be `error`
 -  `message:` must exist and display Arturo's output.

### Rules #5 - Tests at Runtime errors

Since Arturo reports syntax errors during execution, not before it, an
individual test can have `status: "error"` while the runner continues
collecting other tests.

 -  `tests:` is empty only when the runner cannot produce a valid Unitt report.
 -  A runtime error in one test is represented in that test and does not
    discard other results.


API Rules
---------

### Rule #6 - Name Attribute

 -  `name:` must be a human-readable `:string`

### Rule #7 - Test Code Attribute

 -  `test_code:` must be a `:string` with the code itself.

### Rule #8 - Status Attribute

 -  `status:` must be `pass`, `fail` or `error`
 -  must be `pass` by default
 -  must be `error` is test has uncaught exception
 -  must be `error` if this is empty or skipped
 -  must be `fail` is this fails


Rule 9 - Output Attribute & Debugging
-------------------------------------

The API must provide a `debug` function

 -  This function must take any value, optionally a format string, write into
    `output:` and then return the value it back.

For instance:

~~~~
test "Some test" [

    variable: debug.fmt: "Debug: |value|" expression
    ; => Debug: <value> :type

]
~~~~


Rule 10 - Output Truncate
-------------------------

`output:` must be truncated to 500 characters.


Rule 11 - Message Attribute
---------------------------

Failed and errored tests include a message. Passing tests omit it.


Rule 12 - Task association
--------------------------

Emit numeric `task_id` only for one unambiguous positive integer `task:N` label.
