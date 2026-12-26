# The syntax of a pattern

The syntax is the one of [RE2](https://github.com/google/re2/wiki/Syntax), as the package `regexp` of Go takes it.

## One character

| Pattern | Matches |
| --- | --- |
| `a` | this character |
| `.` | any character but the line feed. With the flag `s`, any character |
| `[a-z_]` | one of these characters |
| `[^a-z_]` | any other character |
| `\d` `\s` `\w` | a digit, a space, a character of a word: `[0-9]`, `[\t\n\f\r ]`, `[0-9A-Za-z_]` |
| `\D` `\S` `\W` | any other character |
| `[[:alpha:]]` | a set of POSIX, for ASCII: `alnum`, `alpha`, `ascii`, `blank`, `cntrl`, `digit`, `graph`, `lower`, `print`, `punct`, `space`, `upper`, `word`, `xdigit` |
| `\p{Greek}` | a character of this script of Unicode |
| `\p{Lu}`, `\pL` | a character of this category of Unicode |
| `\P{Greek}`, `\p{^Greek}` | any other character |

`\d`, `\s`, `\w` and the sets of POSIX know ASCII only. Use `\p{Nd}` and `\p{L}` for the digits and letters of all scripts:

```smalltalk
'\w+' asLinearRegex matchesIn: 'Ελλάδα 2026'. "an OrderedCollection('2026')"
'\p{L}+' asLinearRegex matchesIn: 'Ελλάδα 2026'. "an OrderedCollection('Ελλάδα')"
'\p{Greek}+' asLinearRegex matchesIn: 'Hello Ελλάδα'. "an OrderedCollection('Ελλάδα')"
```

The categories and scripts are those of Unicode 18. The tables are part of the package, so each version of Pharo gives the same answer. `\p{Any}`, `\p{ASCII}`, `\p{Assigned}` and the long names of categories, such as `\p{Letter}`, work too.

## Special characters

`\.` is a plain period. A backslash before any sign of ASCII gives this sign. A letter after a backslash must mean something.

| Pattern | Character |
| --- | --- |
| `\t` `\n` `\r` `\f` `\v` `\a` | tab, line feed, carriage return, form feed, vertical tab, bell |
| `\x41`, `\x{1F600}` | the character with this number, in base 16 |
| `\101`, `\0` | the character with this number, in base 8 |
| `\Q1+1\E` | all between is plain text |

## Together

| Pattern | Matches |
| --- | --- |
| `ab` | `a`, then `b` |
| `a\|b` | `a` or `b`. If both lead to a match, `a` wins |
| `a*` `a+` `a?` | many times, once or more, once or not at all. As many as possible |
| `a{2}` `a{2,}` `a{2,5}` | two times, two or more, two to five |
| `a*?` `a+?` `a??` `a{2,5}?` | the same, but as few as possible |

A part can be repeated 1000 times at most. This also counts for repetitions in each other: `(a{100}){100}` is refused.

```smalltalk
'a|ab' asLinearRegex matchesIn: 'ab'. "an OrderedCollection('a')"
'<.+>' asLinearRegex matchesIn: '<a><b>'. "an OrderedCollection('<a><b>')"
'<.+?>' asLinearRegex matchesIn: '<a><b>'. "an OrderedCollection('<a>' '<b>')"
```

`{` is a plain character when no number of times follows, as in `a{x}` or `a{,3}`. A number has no zero before it: `a{01}` is plain text too, as in RE2 and Go.

## Groups

| Pattern | Meaning |
| --- | --- |
| `(a)` | a group with a number, counted by the opening parentheses from 1 |
| `(?<name>a)`, `(?P<name>a)` | a group with a number and a name |
| `(?:a)` | a group that remembers nothing |
| `(?i:a)` | the same, with flags for this group |

Two groups can have the same name, as in Go. RE2 refuses that. `group: 'name'` then answers the first of them.

## Flags

`(?i)` sets a flag from there to the end of the group, and `(?-i)` takes it away. `(?ims)` sets several.

| Flag | Meaning |
| --- | --- |
| `i` | Upper and lower case are the same, for all scripts |
| `m` | `^` and `$` also match at the begin and end of each line |
| `s` | `.` also matches a line feed |
| `U` | `a*` takes as few as possible, and `a*?` as many as possible |

`LinearRegexOptions` can set the same flags for a whole pattern.

## Places

| Pattern | Place |
| --- | --- |
| `^` | the beginning of the text. With the flag `m`, also after each line feed |
| `$` | the end of the text. With the flag `m`, also before each line feed |
| `\A` `\z` | the beginning and the end of the text, whatever the flags are |
| `\b` `\B` | a border of a word, and any other place. A word has the characters of `\w` |

Only a line feed ends a line, not a carriage return. Beware of texts that were written with `String cr`:

```smalltalk
'(?m)^\w+$' asLinearRegex matchesIn: 'one' , String lf , 'two'. "an OrderedCollection('one' 'two')"
'(?m)^\w+$' asLinearRegex matchesIn: 'one' , String cr , 'two'. "an OrderedCollection()"
```

What other engines have besides is in [What is left out](limits.md#what-is-left-out).
