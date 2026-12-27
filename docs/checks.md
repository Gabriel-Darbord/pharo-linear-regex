# How it is checked

An engine with faults gives wrong answers quietly. So this one has several judges that know nothing of each other.

## The tests

Load the group `Tests`. It has two packages.

`LinearRegex-Tests`:

- What each message answers, for strings, bytes, streams and sets of patterns.
- `LinearRegexRandomTest`: random patterns, where the automata must give the same matches and groups as a Pike machine. That machine is only in the tests. It works in another way, and is short enough to check by reading it.
- `LinearRegexLinearTimeTest`: the work for ten times the text is about ten times the work. It counts steps, so a slow computer changes nothing. See [Measurements](measurements.md#the-time-grows-with-the-text). One more test compares how long a step takes in several large patterns, so that a step cannot hide other work.
- `LinearRegexReadingTimeTest`: patterns written to be slow to read, as large as the limits allow. Reading one may take at most 60 times as long as reading an ordinary pattern of about 10,000 sets. This test needs a clock, so it compares two times on the same computer and tries three times.
- `LinearRegexPartitionTest`: the classes of characters for random sets, compared with what their definition says.
- `LinearRegexMemoryTest`: patterns that would make a huge automaton stay within the limit, and what the engine says about its memory is what its tables take.
- `LinearRegexErrorTest`: 5,000 damaged patterns can be read or give a `LinearRegexSyntaxError` with a place, never another error.
- `LinearRegexMigrationTest`: what `LinearRegexMigration` says is true for random patterns, asked of Pharo's own engine.
- `LinearRegexExamplesTest`: the examples in the comments of the classes and methods.

`LinearRegex-Tests-Rust` has [the tests of the regex library of Rust](rust-tests.md).

## The comparison with Go

`LinearRegexGoComparison` writes random patterns with texts, in several scripts. A small program in Go, in `comparison/go`, answers them with the package `regexp`. Then each match and each group must be the same, for the text as a string and as bytes. A pattern that Go refuses must be refused here too.

Random patterns can miss a rare case. So `LinearRegexShortPatterns` also gives every short pattern that a few pieces of the syntax can make, such as `a{01}` or `[^]-a]`, and Go answers them too.

The random texts only have characters that Unicode 17 and 18 treat alike, because Go still has the tables of Unicode 17.

To run it, load the groups `Tests` and `Comparison` into an image, save it, and give it to the script:

```sh
scripts/compare.sh path/to/pharo path/to/Pharo.image
```

The script takes 50,000 patterns. It also compares as many with the Pike machine and with what `LinearRegexMigration` says, and runs the examples in the README and on these pages.

## The checks of the checks

A comparison that finds nothing can also be blind. So there are three classes with a fault, and each check must find them:

- `LinearRegexGreedyFault`: a lazy repetition takes as much as it can.
- `LinearRegexLastAlternativeFault`: the last of two alternatives wins.
- `LinearRegexEmptyTwiceFault`: an empty match right after another match is reported too.

## In CI

The tests run on Pharo 13, 14 and 15. The comparison runs on Pharo 14.

## Make the files again

Some classes are made from files of other projects. The group `Generator` has what makes them:

- `scripts/fetch-unicode-data.sh` and `LinearRegexUnicodeGenerator` for the tables of Unicode.
- `scripts/fetch-rust-tests.sh` and `LinearRegexRustTestGenerator` for the tests of Rust.
- `LinearRegexBenchmark` for the tables in [Measurements](measurements.md).
