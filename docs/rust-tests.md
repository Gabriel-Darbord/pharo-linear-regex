# The tests of the regex library of Rust

The regular expressions of Rust are linear in time too, and that library keeps its tests in files that other projects can read: the directory [testdata](https://github.com/rust-lang/regex/tree/fde4946d4a3cb367338a21493ec91ec7106a12b4/testdata), at commit `fde4946d`. The package `LinearRegex-Tests-Rust` has one test for each case of these files. The tests of that library are under the MIT licence or the Apache licence 2.0, as you like. [licenses/rust-regex-MIT.txt](../licenses/rust-regex-MIT.txt) is the first one.

To make the Pharo tests from the files:

1. Load the group `Generator`, which brings the TOML reader [pharo-toml](https://github.com/Gabriel-Darbord/pharo-toml).
2. Run `scripts/fetch-rust-tests.sh`.
3. Evaluate this in the image:

```smalltalk
LinearRegexRustTestGenerator generateFrom: 'rust-tests/testdata' asFileReference
```

## How a case is read

`LinearRegexRustCase` runs one case. Its comment says what each option does.

- In that library, `\w`, `\d`, `\s` and `\b` know Unicode, and `(?-u)` limits them to ASCII. Here they always know ASCII only, as in RE2. So the flag `u` is taken out of the pattern before a case runs.
- Some cases ask for each place where a match can end. `LinearRegexSet` tells which patterns match, and not where. So these cases compare only which patterns match. They are the cases with `search-kind = "overlapping"` or `match-kind = "all"`.

## Cases with another answer

A test for one of these cases passes only as long as the answer differs. So the list cannot keep a case that needs no reason any more. The class `LinearRegexRustExceptions` has the list, and `LinearRegexRustExceptions markdown` writes what follows.

The flag `R` makes a carriage return and a line feed one end of a line. RE2 has no such flag.

- `crlf`: `basic`, `dot-no-crlf`, `end-no-split`, `end-no-split-adjacent`, `end-no-split-adjacent-cr`, `end-no-split-adjacent-lf`, `onepass-wrong-crlf-anchored`, `onepass-wrong-crlf-with-capture`, `start-end-before-after`, `start-end-empty`, `start-end-non-empty`, `start-no-split`, `start-no-split-adjacent`, `start-no-split-adjacent-cr`, `start-no-split-adjacent-lf`
- `multiline`: `basic1-crlf`, `basic1-crlf-cr`, `basic2-crlf`, `basic2-crlf-cr`, `basic3-crlf`, `basic3-crlf-cr`, `basic4-crlf`, `basic4-crlf-cr`, `basic5-crlf`, `basic5-crlf-cr`, `basic6-crlf`, `basic6-crlf-cr`, `basic7-crlf`, `basic7-crlf-cr`, `basic8-crlf`, `basic8-crlf-cr`, `basic9-crlf`, `match-line-100-crlf`, `match-line-100-crlf-cr`, `match-line-200-crlf`, `match-line-200-crlf-cr`, `repeat1-crlf`, `repeat1-crlf-cr`, `repeat1-no-multi-crlf`, `repeat1-no-multi-crlf-cr`, `repeat10-crlf`, `repeat10-crlf-cr`, `repeat10-no-multi-crlf`, `repeat10-no-multi-crlf-cr`, `repeat11-crlf`, `repeat11-crlf-cr`, `repeat11-no-multi-crlf`, `repeat11-no-multi-crlf-cr`, `repeat12-crlf`, `repeat12-crlf-cr`, `repeat12-no-multi-crlf`, `repeat12-no-multi-crlf-cr`, `repeat13-crlf`, `repeat13-crlf-cr`, `repeat13-no-multi-crlf`, `repeat13-no-multi-crlf-cr`, `repeat14-crlf`, `repeat14-crlf-cr`, `repeat14-no-multi-crlf`, `repeat14-no-multi-crlf-cr`, `repeat15-crlf`, `repeat15-crlf-cr`, `repeat15-no-multi-crlf`, `repeat15-no-multi-crlf-cr`, `repeat16-crlf`, `repeat16-crlf-cr`, `repeat16-no-multi-crlf`, `repeat16-no-multi-crlf-cr`, `repeat17-crlf`, `repeat17-crlf-cr`, `repeat17-no-multi-crlf`, `repeat17-no-multi-crlf-cr`, `repeat18-crlf`, `repeat18-crlf-cr`, `repeat18-no-multi-crlf`, `repeat18-no-multi-crlf-cr`, `repeat2-crlf`, `repeat2-crlf-cr`, `repeat2-no-multi-crlf`, `repeat2-no-multi-crlf-cr`, `repeat3-crlf`, `repeat3-crlf-cr`, `repeat3-no-multi-crlf`, `repeat3-no-multi-crlf-cr`, `repeat4-crlf`, `repeat4-crlf-cr`, `repeat4-no-multi-crlf`, `repeat4-no-multi-crlf-cr`, `repeat5-crlf`, `repeat5-crlf-cr`, `repeat5-no-multi-crlf`, `repeat5-no-multi-crlf-cr`, `repeat6-crlf`, `repeat6-crlf-cr`, `repeat6-no-multi-crlf`, `repeat6-no-multi-crlf-cr`, `repeat7-crlf`, `repeat7-crlf-cr`, `repeat7-no-multi-crlf`, `repeat7-no-multi-crlf-cr`, `repeat8-crlf`, `repeat8-crlf-cr`, `repeat8-no-multi-crlf`, `repeat8-no-multi-crlf-cr`, `repeat9-crlf`, `repeat9-crlf-cr`, `repeat9-no-multi-crlf`, `repeat9-no-multi-crlf-cr`

The library can take another character than the line feed as the end of a line. RE2 cannot.

- `line-terminator`: `carriage`, `dot-changes-with-line-terminator`, `non-ascii`, `non-word-byte`, `not-line-feed`, `not-word-boundary-at`, `nul`, `word-byte`

The borders `\b{start}`, `\b{end}`, `\b{start-half}`, `\b{end-half}`, `\<` and `\>` are not in the syntax of RE2.

- `word-boundary-special`: `word-end-ascii-010`, `word-end-ascii-020`, `word-end-ascii-030`, `word-end-ascii-050`, `word-end-ascii-090`, `word-end-ascii-110`, `word-end-half-ascii-010`, `word-end-half-ascii-020`, `word-end-half-ascii-030`, `word-end-half-ascii-040`, `word-end-half-ascii-050`, `word-end-half-ascii-060`, `word-end-half-ascii-070`, `word-end-half-ascii-080`, `word-end-half-ascii-090`, `word-end-half-ascii-110`, `word-end-half-unicode-010`, `word-end-half-unicode-020`, `word-end-half-unicode-030`, `word-end-half-unicode-040`, `word-end-half-unicode-050`, `word-end-half-unicode-060`, `word-end-half-unicode-070`, `word-end-half-unicode-080`, `word-end-half-unicode-090`, `word-end-half-unicode-110`, `word-end-unicode-010`, `word-end-unicode-020`, `word-end-unicode-030`, `word-end-unicode-050`, `word-end-unicode-060`, `word-end-unicode-070`, `word-end-unicode-080`, `word-end-unicode-090`, `word-end-unicode-110`, `word-start-ascii-010`, `word-start-ascii-020`, `word-start-ascii-030`, `word-start-ascii-050`, `word-start-ascii-090`, `word-start-ascii-110`, `word-start-half-ascii-010`, `word-start-half-ascii-020`, `word-start-half-ascii-030`, `word-start-half-ascii-040`, `word-start-half-ascii-050`, `word-start-half-ascii-060`, `word-start-half-ascii-060-noutf8`, `word-start-half-ascii-070`, `word-start-half-ascii-080`, `word-start-half-ascii-090`, `word-start-half-ascii-110`, `word-start-half-ascii-carriage`, `word-start-half-ascii-customlineterm`, `word-start-half-ascii-linefeed`, `word-start-half-unicode-010`, `word-start-half-unicode-020`, `word-start-half-unicode-030`, `word-start-half-unicode-040`, `word-start-half-unicode-050`, `word-start-half-unicode-060`, `word-start-half-unicode-070`, `word-start-half-unicode-080`, `word-start-half-unicode-090`, `word-start-half-unicode-110`, `word-start-unicode-010`, `word-start-unicode-020`, `word-start-unicode-030`, `word-start-unicode-050`, `word-start-unicode-060`, `word-start-unicode-070`, `word-start-unicode-080`, `word-start-unicode-090`, `word-start-unicode-110`

`\d`, `\s`, `\w` and `\b` only know ASCII, as in RE2. In the library they know Unicode.

- `anchored`: `word-boundary-unicode-01`
- `bytes`: `perl-decimal-unicode`, `perl-whitespace-unicode`, `perl-word-unicode`, `word-boundary-unicode`, `word-boundary-unicode-not`
- `no-unicode`: `decimal-unicode`, `space-unicode`, `word-unicode`
- `regression`: `i429-1`, `i429-7`
- `substring`: `unicode-word-end`, `unicode-word-start`
- `unicode`: `perl1`, `perl4`, `perl7`, `wb-100`, `wb-300`
- `word-boundary`: `unicode3`, `unicode4`

`\p{…}` knows the general categories and the scripts, as in RE2, and no other property of Unicode.

- `unicode`: `class-emoji1`, `class-emoji2`, `class-emoji3`, `class-emoji4`, `class-gcb1`, `class-gcb2`, `class-gcb3`, `class-gcb4`, `class-gcb5`, `class-gcb6`, `class-gencat17`, `class-sentence-break1`, `class-sentence-break2`, `class-sentence-break3`, `class-sentence-break4`, `class-sentence-break5`, `class-word-break1`, `class-word-break2`, `class-word-break3`, `class-word-break4`, `class-word-break5`

The library can stop at the first place where a match could end. `matchesPrefix:` and the like look for the end that the pattern prefers.

- `anchored`: `greedy-earliest`
- `earliest`: `look-start-test`, `no-greedy-100`, `no-greedy-200`, `no-leftmost-first-100`, `no-leftmost-first-200`

The library reports one match and which pattern made it. `LinearRegexSet` tells all patterns that match.

- `leftmost-all`: `multi`
- `overlapping`: `scratch`

The library searches byte by byte, and an option says whether an empty match can lie between two bytes of one character. Here a search goes from character to character, as in Go.

- `no-unicode`: `anchored-iter-empty-utf8`, `iter1-bytes`
- `regression`: `i429-3`
- `utf8`: `empty-utf8no`, `empty-utf8no-anchored`, `empty-utf8yes-anchored`, `empty-utf8yes-anchored-bounds`, `empty-utf8yes-anchored-bounds-overlapping`, `empty-utf8yes-anchored-startbound`, `empty-utf8yes-anchored-startbound-overlapping`, `empty-utf8yes-bounds`, `empty-utf8yes-bounds-overlapping`, `empty-utf8yes-startbound`

A byte that is no UTF-8 counts as the character U+FFFD, as in RE2 and Go. In the library, `.` and `\B` do not match there.

- `no-unicode`: `unanchored-invalid-utf8-nomatch`
- `word-boundary`: `unicode5-not-noutf8`

The file tests the smaller library `regex-lite`, which ignores the case of ASCII only, and where a byte array is always read as characters.

- `regex-lite`: `case-insensitive-is-ascii-only`, `dot-always-matches-codepoint`, `negated-class-always-matches-codepoint`

RE2 has no flag `x`, does not read `\u{…}`, allows 1000 repetitions at most, and accepts the empty group of flags `(?)`, as Go does.

- `expensive`: `regression-many-repeat-no-stack-overflow`
- `regression`: `empty-flag-expr`, `i429-8`, `invalid-regex-no-crash-300`
