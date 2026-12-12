#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -R src "$work"
cd "$work"
mkdir out
cat > exercise.art <<'ART'
import ./"src/artcism.art"!
describe "duplicate names" [
    it.async "same" [
        pause 10
        x: debug.fmt: "slow |value|" 3
        expects -> x = 3
    ]
    it.async "same" [
        discard debug 42
        discard debug 99
        expects -> false
    ]
    it.skip "skipped" [throw "never"]
    it "empty" []
    it "throws" [throw "oops"]
    it "long" [discard debug repeat "x" 510 expects -> true]
    it.cases: #[args: [n] rows: [[1] [2]]] "table" [expects -> (debug n) > 0]
]
ART
arturo --no-color src/script.art exercise.art out
test ! -e results.json
test ! -e .unitt
arturo --no-color -e 'r: read.json "out/results.json"
ensure -> r\version = 2
ensure -> r\status = "fail"
ensure -> (map r\tests '\''item -> item\status) = ["pass" "fail" "error" "error" "error" "pass" "pass" "pass"]
ensure -> contains? r\tests\0\test_code "pause"
ensure -> r\tests\0\output = "slow 3 :integer\n"
ensure -> r\tests\1\output = "42 :integer\n99 :integer\n"
ensure -> r\tests\4\message = "oops"
ensure -> (size r\tests\5\output) = 500
ensure -> r\tests\6\output = "1 :integer\n"
ensure -> r\tests\7\output = "2 :integer\n"'
printf '%s\n' 'panic.unstyled "bad exercise"' > broken.art
arturo --no-color src/script.art broken.art
arturo --no-color -e 'r: read.json "results.json"
ensure -> r\status = "error"
ensure -> contains? r\message "bad exercise"'
