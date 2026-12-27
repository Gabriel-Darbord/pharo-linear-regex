#!/bin/sh
# Compares the engine with others on random patterns, and runs the examples of
# the documentation. The image has the groups `Tests` and `Comparison`. It is
# not changed. Go is on the path; go.mod names the version.
#
#   scripts/compare.sh path/to/pharo path/to/Pharo.image [patterns] [seed]
#
# It takes 50000 patterns and the seed 1, or the numbers given. For each
# pattern it compares
#
# - the matches and groups with those of the package regexp of Go,
# - the matches and groups with those of the Pike machine of the tests,
# - what LinearRegexMigration says with what Pharo's own engine does.
#
# It also compares all short patterns that a few pieces of the syntax can make
# with Go.
#
# It fails when there is any difference, or when the comparison with Go does
# not find a planted fault.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
root=$here/..
vm=$1
image=$2
count=${3:-50000}
seed=${4:-1}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

pharo() {
	"$vm" --headless "$image" --no-default-preferences eval \
		"(LinearRegexLongChecks on: '$work' asFileReference count: $count seed: $seed) $1"
}

pharo writeCases &
cases=$!
pharo writeShortPatterns &
short=$!
(cd "$root/comparison/go" && go build -o "$work/judge" .)
wait "$cases"
wait "$short"
"$work/judge" < "$work/cases.jsonl" > "$work/answers.jsonl"
"$work/judge" < "$work/short.jsonl" > "$work/short-answers.jsonl"

# Three at a time: they do not depend on each other.
(pharo checkGo && pharo checkShortPatterns) &
go=$!
(pharo checkEngines && pharo checkPlantedFaults) &
engines=$!
(pharo checkMigration && pharo "checkDocumentationIn: '$root' asFileReference") &
migration=$!
wait "$go"
wait "$engines"
wait "$migration"
