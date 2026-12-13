#!/bin/sh
set -eu

if [ "$#" -ne 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
    echo "Usage: $0 <exercise-slug> <solution-dir> <output-dir>" >&2
    exit 1
fi

runner=$(realpath "$0")
solution=$(realpath "$2")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -R "$solution/." "$work/"
mkdir -p -- "$3"
output=$(realpath "$3")

cd "$work"
arturo --no-color "${runner%/*}/../src/script.art" "$1" "$work/" "$output"
