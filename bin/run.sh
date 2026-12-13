#!/bin/sh
set -eu

runner=$(realpath "$0")
exec arturo --no-color "${runner%/*}/../src/script.art" "$@"
