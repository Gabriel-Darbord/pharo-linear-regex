# Coming from Pharo's own engine

Pharo has regular expressions of its own: `asRegex`, `matchesRegex:` and others, from the package `Regex-Core`. Their messages and most of their syntax are like the ones here. But some patterns mean something else. This page says which.

## Ask for one pattern

The package `LinearRegex-Migration` reads a pattern as Pharo's engine does, and tells whether it means the same here:

```smalltalk
(LinearRegexMigration on: '[a-z]+=[0-9]*') isSame. "true"
(LinearRegexMigration on: 'a|ab') isSame. "false"
(LinearRegexMigration on: '\w+') isSame. "false"
(LinearRegexMigration on: '\w+') isSameInPlainText. "true"
(LinearRegexMigration on: '\w+') translation. "'[\pL\p{Nd}_]+'"
```

`report` says all of it as text. For `(LinearRegexMigration on: 'a|ab') report`:

```
The pattern does not mean the same here.
- There, the longest match wins. Here, the first way that matches wins. In 'ab', the match here is 'a'.
```

| Message | Answers |
| --- | --- |
| `isAccepted` | whether Pharo's engine can read the pattern at all |
| `isSame` | whether each text gives the same matches and groups |
| `isSameInPlainText` | the same, for texts that are one line of ASCII without control characters |
| `differences` | what differs, each with its place in the pattern |
| `translation` | a pattern for `asLinearRegex` with the old meaning, or `nil` if none is known |
| `report` | all this as text |

If the tool cannot be sure, it says that the pattern is not the same. To find out whether the longest match can differ from the preferred one, it follows the automata of the pattern, and shows the shortest text where they differ. For a very large pattern it stops and says that it does not know.

A translation uses the Unicode tables of this engine. They are newer than those of Pharo. So a few letters count here that Pharo does not know, or has in another category.

## What differs in the patterns

**Which match wins.** Pharo's engine tries all ways and keeps the longest match. Here the first way that matches wins, as in Perl, Go and RE2. `a|ab` on `ab` gives `ab` there and `a` here. Write the longer alternative first, or make the pattern so that only one way matches.

**Letters outside ASCII.** There, `\w`, `\d` and `\b` know the letters and digits of Unicode. Here they only know those of ASCII, as in RE2. Write `[\p{L}\p{Nd}_]` for the letters, digits and `_` of all scripts, and `\p{Nd}` for the digits.

**Lines.** There, `^` and `$` match at each line, and a carriage return ends a line too. Here they match at the two ends of the text. With `(?m)` they match at each line, and only a line feed ends one. Beware: `String cr` is a carriage return, so change the line ends of a text with such lines first (`aString withUnixLineEndings`).

**The dot.** There, `.` matches each character but the one with the code 0. Here it matches each character but the line feed. With `(?s)` it matches them all.

**What there is only there.**

| There | Here |
| --- | --- |
| `(?=a)`, `(?!a)`: look ahead | refused: this engine cannot do it in linear time |
| `:isLetter:`: send a message to the character | plain text. Write a class such as `\p{L}` |
| `\<`, `\>`: begin and end of a word | `\b` matches at both |
| `\e`: escape | `\x1B` |
| `[[abc]d]`: a set in a set | the first `]` ends the set |
| `[:alpha:]` with Unicode | the ASCII ones, as in POSIX |
| `[:space:]` without the vertical tab | the same with it, as in POSIX. `\s` leaves it out in both |
| `a{01}`, `a{,2}`: a number of times | plain text. Write `a{1}`, `a{0,2}` |

**What there is only here.** Lazy repetition (`a*?`), groups with names, groups that remember nothing (`(?:a)`), flags (`(?i)`), `\p{…}`, `\A`, `\z`, `\Q…\E`. See [the syntax](syntax.md).

**Where the old engine does not do what the pattern says.** `a{0}` matches one `a`, `a{3,}` matches `aa`, and a number of times after a group, such as `(a|b){2}`, can match something else or never end. Here they do what they say. The translation of such a pattern keeps the old meaning where that is possible. Often you want the new one.

**Empty matches.** For a pattern that can match the empty text, such as `x*`, the old engine leaves out some empty matches and reports others twice. `'abc' copyWithRegex: 'x*' matchesReplacedWith: '-'` gives `abc-` there. Here each place where the pattern matches counts, and an empty match right after another match does not, as in Go:

```smalltalk
'x*' asLinearRegex copy: 'abc' replacingMatchesWith: '-'. "'-a-b-c-'"
```

## The messages

These have the same name and the same meaning as in Pharo's engine. They are messages to the pattern:

`matches:`, `matchesPrefix:`, `search:`, `searchStream:`, `matchesStream:`, `matchesStreamPrefix:`, `matchesIn:`, `matchesIn:do:`, `matchesIn:collect:`, `matchesOnStream:`, `matchesOnStream:do:`, `matchesOnStream:collect:`, `matchingRangesIn:`, `split:`, `split:indicesDo:`, `copy:replacingMatchesWith:`, `copy:translatingMatchesUsing:`, `copyStream:to:replacingMatchesWith:`, `copyStream:to:translatingMatchesUsing:`.

These differ:

| There | Here |
| --- | --- |
| `'a+' asRegex` | `'a+' asLinearRegex` |
| `'a+' asRegexIgnoringCase` | `'(?i)a+' asLinearRegex`, or `LinearRegex on: 'a+' options: LinearRegexOptions new ignoreCase` |
| `regex search: text`, then `regex subexpression: 2` | `(regex matchIn: text) group: 1`, or `subexpression: 2` |
| `regex matches: text`, then `regex subexpression: 2` | `(regex wholeMatchIn: text) group: 1`, or `subexpression: 2` |
| `regex subexpressionCount` | `regex groupCount + 1`, or `match subexpressionCount` |
| `regex subBeginning:`, `regex subEnd:` | `match rangeOfGroup:` |
| `text matchesRegex: 'a+'` | `'a+' asLinearRegex matches: text` |
| `text prefixMatchesRegex: 'a+'` | `'a+' asLinearRegex matchesPrefix: text` |
| `text allRegexMatches: 'a+'` | `'a+' asLinearRegex matchesIn: text` |
| `text allRangesOfRegexMatches: 'a+'` | `'a+' asLinearRegex matchingRangesIn: text` |
| `text regex: 'a+' matchesDo: aBlock` | `'a+' asLinearRegex matchesIn: text do: aBlock` |
| `text regex: 'a+' matchesCollect: aBlock` | `'a+' asLinearRegex matchesIn: text collect: aBlock` |
| `text copyWithRegex: 'a+' matchesReplacedWith: 'b'` | `'a+' asLinearRegex copy: text replacingMatchesWith: 'b'` |
| `text copyWithRegex: 'a+' matchesTranslatedUsing: aBlock` | `'a+' asLinearRegex copy: text translatingMatchesUsing: aBlock` |

- **A pattern does not remember its last match.** A `LinearRegexMatch` does. So many processes can use one pattern at the same time. Group 0 is the whole match, where the old engine counts it as number 1.
- **`split:` with a pattern that matches the empty text** is an error there. Here `'x*' asLinearRegex split: 'abc'` gives the single letters.
- **Errors.** A pattern that cannot be read signals `LinearRegexSyntaxError` instead of `RegexSyntaxError`. It has the place in the pattern.

## How this is checked

A random check makes patterns with all that Pharo's engine knows, and texts for them. Wherever `LinearRegexMigration` says that a pattern means the same, or gives a translation, both engines must give the same matches and groups. CI runs a part of it on each version of Pharo. See [How it is checked](checks.md).
