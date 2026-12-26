#!/bin/sh
# Downloads the tests of the regex library of Rust, at the commit that the
# package LinearRegex-Tests-Rust is made from, into rust-tests/. Git ignores
# that directory: only a change of the commit or of the generator needs it.
#
#   scripts/fetch-rust-tests.sh
#
# Then make the tests again, in an image that has the group Generator:
#
#   LinearRegexRustTestGenerator generateFrom: 'rust-tests/testdata' asFileReference
set -eu

commit=fde4946d4a3cb367338a21493ec91ec7106a12b4
cd "$(dirname "$0")/.."

rm -rf rust-tests
mkdir rust-tests
curl --fail --silent --show-error --location \
	"https://github.com/rust-lang/regex/archive/$commit.tar.gz" |
	tar -xz -C rust-tests --strip-components 1 "regex-$commit/testdata"
echo "rust-tests/testdata has $(find rust-tests/testdata -name '*.toml' | wc -l) files."
