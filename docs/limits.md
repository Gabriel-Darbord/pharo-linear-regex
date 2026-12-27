# Limits, and what is left out

## What a pattern of a stranger can cost

- **Time to read the pattern.** It grows about in line with the size of the pattern. A repetition such as `{1000}` copies its part, but the part is made as simple as it can be before that. So a long list of alternatives in it is worked out once. What is too large is refused, also before any text is read.
- **Time to read the text.** A character of the text is read a fixed number of times. Most often, reading it is one look into a table. The worst that a pattern can do is to need a new entry of the table for each character. Then the time for a character grows with the size of the pattern, which has a limit.
- **Memory.** The tables have a limit. When they are full, the engine forgets them and begins again. A pattern with thousands of groups also needs large tables for the walk that finds the groups. When these are full, the engine works out each step again, and does not keep it.

```smalltalk
| regex |
regex := '(a|b)*a(a|b){1000}' asLinearRegex.
regex search: (String new: 5000 withAll: $a). "true"
regex engine memory < 20000000. "true"
```

An automaton with all states of this pattern would have more than 2^1000 of them.

## The limits

`LinearRegexOptions` has them. The values without a word from you are good for a server.

| Message | Limits | Without it |
| --- | --- | --- |
| `maximumPatternSize:` | the characters of a pattern | 100,000 |
| `maximumDepth:` | how many groups are in each other | 1,000 |
| `maximumInstructions:` | the size of the program that a pattern becomes. `a{500}` needs 500 instructions and a few more | 10,000 |
| `maximumMemory:` | the bytes for the tables of one automaton. A pattern has up to six automata, each made when it is needed | 8 MB |

A pattern over a limit signals a `LinearRegexLimitError` before any text is read:

```smalltalk
LinearRegex on: 'a{500}' options: (LinearRegexOptions new maximumInstructions: 100). "LinearRegexLimitError: The pattern needs more than 100 instructions, at 1 in the pattern a{500}"
```

Sets that are joined count for `maximumMemory:` too. `\pL|\pM` and `[\pL\pM]` join two sets, and each has hundreds of ranges of characters. A few of them are no problem. A pattern that joins hundreds of such large sets is refused, although its program would be small.

If many users give you patterns, lower `maximumInstructions:` and `maximumMemory:`. The time and the memory for one match grow at most with the product of the first one and the length of the text: for each character, the engine looks at each instruction a few times at most.

A pattern that was accepted gives no such error later. `matches:` needs a program with one instruction more than `search:`, so room for it is kept when the pattern is read.

The patterns of a `LinearRegexSet` share one limit of instructions.

There is no limit for the text, and none for the number of matches. `split:` and `matchesIn:` make an object for each match. Use `matchesIn:do:` and leave the block when you have enough.

A stream is read in blocks, and only as far as it is needed. `matchesStreamPrefix:` and `matchesStream:` stop at the block where they know that nothing matches. But a pattern such as `.*b|a` can ask for all the rest of the stream before it knows the first match, and `matchesStream:` holds what it reads. Limit the stream itself if it comes from a stranger.

## What is left out

These are refused with a `LinearRegexUnsupportedError`, which says what it is and where:

| Pattern | What it is | What to do instead |
| --- | --- | --- |
| `(?=a)` `(?!a)` `(?<=a)` `(?<!a)` | looking around | Take the neighbour into the match and read a group. Or match, then check the neighbour in Pharo |
| `(a)\1` `\k<name>` `(?P=name)` | what a group matched, once more | Match two groups and compare them in Pharo |
| `(?R)` `(?1)` `(?&name)` | a pattern that calls itself | A parser |
| `(?>a)` `a++` | no going back | Leave it out: this engine never goes back |
| `(?(1)a\|b)` `(?\|a)` `(?#a)` `(?x)` | conditions, groups that share numbers, comments, free layout | |
| `\Z` `\G` `\K` `\R` `\X` `\h` `\N` `\C` | other places and sets | `\z` for the end, `(?:\r\n\|\n\|\r)` for a line end, `[ \t]` for a space in a line |

These are not known, and are errors in the syntax:

- `\p{Alphabetic}`, `\p{Script=Greek}` and other properties: only categories and scripts have a name.
- `\e` and `\cA`. Write `\x1B` and `\x01`.
- `[a&&b]` is no error: it is a set with `a`, `&` and `b`, as in Go.

Other differences from engines that you may know:

- **The first way wins, not the longest one.** `a|ab` on `ab` matches `a`. RE2 and Go can also be asked for the longest match. This engine cannot.
- **Letters whose upper case has two characters.** `(?i)ß` matches `ß` and `ẞ`, and not `SS`. A pattern reads one character at a time.
- **No normal forms.** `é` can be one character or two, and a pattern sees which.
