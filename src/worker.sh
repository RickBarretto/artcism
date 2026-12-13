#!/bin/sh
set -eu

# Unitt passes its worker script first, followed by the test and reporting options.
shift
exec arturo "${0%/*}/worker.art" "$@"
