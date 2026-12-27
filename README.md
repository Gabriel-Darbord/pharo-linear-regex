# Linear Regex

[![Pharo 13-15](https://img.shields.io/badge/Pharo-13--15-%23aac9ff.svg)](https://github.com/pharo-project/pharo)
[![CI](https://github.com/Gabriel-Darbord/pharo-linear-regex/actions/workflows/ci.yml/badge.svg?branch=main&event=push)](https://github.com/Gabriel-Darbord/pharo-linear-regex/actions/workflows/ci.yml?query=branch%3Amain+event%3Apush)

Regular expressions for Pharo that never hang.

Most engines for regular expressions try one way after the other. With a pattern like `(a+)+b`, a short text can then take longer than anybody waits. This engine follows all ways at once. Its time grows only in line with the length of the text, whatever the pattern is. So a server can run a pattern that a stranger wrote.

It has the syntax of [RE2](https://github.com/google/re2/wiki/Syntax) and of the package `regexp` of Go: groups with and without names, lazy repetition, flags, classes, and `\p{…}` with the categories and scripts of Unicode 18. It is written in Pharo only, and needs no other project.

## Example

```smalltalk
| regex match |
regex := '(?<user>\w+)@(?<host>[\w.]+)' asLinearRegex.
regex search: 'write to ann@example.org'. "true"
regex matchesIn: 'ann@home, bob@work'. "an OrderedCollection('ann@home' 'bob@work')"

match := regex matchIn: 'write to ann@example.org'.
match group: 'user'. "'ann'"
match range. "(10 to: 24)"

regex copy: 'ann@home' replacingMatchesWithTemplate: '${user} is at ${host}'. "'ann is at home'"
```

The pattern that other engines cannot finish:

```smalltalk
'(a+)+b' asLinearRegex search: (String new: 1000000 withAll: $a). "false"
```

A pattern that cannot be read says why, and where:

```smalltalk
'(a|b)*c(?=d)' asLinearRegex. "LinearRegexUnsupportedError: Looking around with (?=, (?!, (?<= or (?<! cannot be done in linear time by this engine, at 8 in the pattern (a|b)*c(?=d)"
```

## Load it

In Pharo 13 or later:

```smalltalk
Metacello new
	baseline: 'LinearRegex';
	repository: 'github://Gabriel-Darbord/pharo-linear-regex:main/src';
	load
```

This loads the engine, the panes for the inspector, and the tool that compares a pattern with Pharo's own engine. `load: 'Core'` loads only the engine. `load: 'Tests'` adds the tests.

## What it does not cover

- **Looking around and references to groups**: `(?=a)`, `(?<!a)`, `(a)\1`. Nobody knows how to follow references in linear time, and looking around needs another kind of engine. RE2 and Go do not have them either. Such a pattern is refused, with the reason and the place.
- **Letters of all scripts in `\w`, `\d`, `\s` and `\b`.** They know ASCII only, as in RE2. Write `\p{L}` for a letter of any script.
- **Properties of Unicode other than categories and scripts**, such as `\p{Alphabetic}`.
- **Graphemes.** A character is one code point.

[What is left out](docs/limits.md#what-is-left-out) has the whole list.

## Other engines for Pharo

- **`Regex-Core`** is always there: `'a+' asRegex`. It can look ahead, and ask a character with a message of your own. It goes back, so some patterns take very long. [Coming from Pharo's own engine](docs/migration.md) says what differs.
- **[pharo-pcre2](https://github.com/Gabriel-Darbord/pharo-pcre2)** has the whole syntax of Perl, with looking around, references and recursion. It uses the native library PCRE2, or an engine in Pharo. It goes back too, and a limit on its steps stops a bad pattern with an error.
- **[PharoRegex](https://github.com/rvillemeur/PharoRegex)** has looking around and references, in Pharo only. It goes back.
- **[building-a-regexp-machine](https://github.com/samWson/building-a-regexp-machine)** is an exercise. Read it to learn how such an engine works.

Choose this engine when the pattern or the text comes from somebody that you do not know, or when the text is long. Choose one of the others when you write the pattern yourself and need what is left out here.

## Documentation

- [Examples](docs/examples.md): match, find, groups, split, replace, streams, bytes, many patterns at once.
- [The syntax](docs/syntax.md) of a pattern.
- [Limits, and what is left out](docs/limits.md): what a stranger can ask for.
- [How the engine works](docs/engine.md), and which engine to choose when.
- [Coming from Pharo's own engine](docs/migration.md).
- [In the inspector](docs/inspector.md): a pattern as a tree, and a text with its matches.
- [Measurements](docs/measurements.md), beside other engines.
- [How it is checked](docs/checks.md), and [the tests of the regex library of Rust](docs/rust-tests.md).
- [Changelog](CHANGELOG.md)

## License

[MIT](LICENSE). The tables of Unicode are under the [licence of Unicode](data/LICENSE.txt). Many tests come from the regex library of Rust, under its [MIT licence](licenses/rust-regex-MIT.txt).
