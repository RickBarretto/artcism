#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -R src "$work"
runner=$(realpath bin/run.sh)
cd "$work"
mkdir out
cat > exercise.art <<'ART'
import ./"src/artcism.art"!
describe "duplicate names" [
    it.async.tags: ["fast" "task:1"] "same" [
        pause 10
        x: debug.fmt: "slow |value|" 3
        expects -> x = 3
    ]
    it.async "same" [
        discard debug 42
        discard debug 99
        expects -> false
    ]
    it.skip.tags: "task:2" "skipped" [throw "never"]
    it.tags: "task:no" "empty" []
    it.tags: ["task:1" "task:2"] "throws" [throw " \n oops \n "]
    it "long" [discard debug repeat "x" 510 expects -> true]
    it.tags: "task:3" .cases: #[args: [n] rows: [[1] [2]]] "table" [expects -> (debug n) > 0]
]
ART
arturo --no-color src/script.art exercise.art out
test ! -e results.json
test ! -e .unitt
arturo --no-color -e 'r: read.json "out/results.json"
ensure.that: (write.json.compact r null) -> (size r\tests) = 8
ensure -> r\version = 3
ensure -> r\tests\0\task_id = 1
ensure -> r\tests\2\task_id = 2
ensure -> not? key? r\tests\3 "task_id"
ensure -> not? key? r\tests\4 "task_id"
ensure -> r\tests\6\task_id = 3
ensure -> r\tests\7\task_id = 3
ensure -> r\status = "fail"
ensure -> (map r\tests '\''item -> item\status) = ["pass" "fail" "error" "error" "error" "pass" "pass" "pass"]
ensure -> contains? r\tests\0\test_code "pause"
ensure -> r\tests\0\output = "slow 3 :integer\n"
ensure -> r\tests\1\output = "42 :integer\n99 :integer\n"
ensure -> r\tests\4\message = "oops"
ensure -> (size r\tests\5\output) = 500
ensure -> r\tests\6\output = "1 :integer\n"
ensure -> r\tests\7\output = "2 :integer\n"'
cat > whitespace.art <<'ART'
import 'unitt!
describe "whitespace" [
    it "error" [throw " \n error message \n "]
]
ART
arturo --no-color src/script.art whitespace.art out
arturo --no-color -e 'r: read.json "out/results.json"
ensure -> r\status = "error"
ensure -> r\message = "error message"
ensure -> r\tests\0\message = "error message"'
printf '%s\n' 'panic.unstyled "bad exercise"' > broken.art
arturo --no-color src/script.art broken.art
arturo --no-color -e 'r: read.json "results.json"
ensure -> r\status = "error"
ensure -> contains? r\message "bad exercise"'

mkdir -p input/tests
cat > input/solution.art <<'ART'
twoFer: function [name][debug.fmt: "name = |value|" name]
ART
cat > input/tests/test-two-fer.art <<'ART'
import ./"../solution.art"!
describe "hosted" [
    test.skip.tags: "task:4" "runs skipped" [expects -> (twoFer "Alice") = "Alice"]
]
ART
cp -R input original
"$runner" two-fer input/ out/
diff -r original input
arturo --no-color -e 'r: read.json "out/results.json"
ensure.that: (write.json.compact r null) -> (size r\tests) = 1
ensure -> r\status = "pass"
ensure -> r\tests\0\task_id = 4
ensure -> r\tests\0\output = "name = Alice :string\n"
ensure -> not? key? r\tests\0 "message"'
cat > input/tests/test-two-fer.art <<'ART'
import 'unitt!
describe "two-fer" [
    it.skip "runs in a writable copy" [
        write "changed" "scratch.txt"
        expects -> (read "scratch.txt") = "changed"
    ]
]
ART
cp -R input snapshot
arturo --no-color src/script.art two-fer input/ "new output/"
diff -r snapshot input
test ! -e scratch.txt
arturo --no-color -e 'r: read.json "new output/results.json"
ensure.that: (write.json.compact r null) -> r\status = "pass"
ensure -> r\version = 3
ensure -> (size r\tests) = 1'

touch empty.art
for spec in missing.art empty.art; do
    arturo --no-color src/script.art "$spec" out
    arturo --no-color -e 'r: read.json "out/results.json"
    ensure -> r\version = 3
    ensure -> r\status = "error"
    ensure -> not? empty? r\message'
done
