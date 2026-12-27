# Examples

A pattern is an object of the class `LinearRegex`. Make it once and use it as often as you like: it keeps what it learned about the pattern, so the second text is faster. Many processes can use the same one.

```smalltalk
'\d+' asLinearRegex.
LinearRegex on: '\d+'.
LinearRegex on: 'hello' options: LinearRegexOptions new ignoreCase.
```

Many messages have the names of Pharo's own engine. [Coming from Pharo's own engine](migration.md) lists them.

## Does it match?

```smalltalk
| regex |
regex := '\d+' asLinearRegex.
regex matches: '42'. "true"
regex matches: '42 apples'. "false"
regex matchesPrefix: '42 apples'. "true"
regex search: 'I have 42 apples'. "true"
```

`matches:` asks about the whole text, `matchesPrefix:` about its beginning, and `search:` about any place in it.

## Find

```smalltalk
| regex |
regex := '\d+' asLinearRegex.
regex matchesIn: '1, 22 and 333'. "an OrderedCollection('1' '22' '333')"
regex matchingRangesIn: '1, 22 and 333'. "an OrderedCollection((1 to: 1) (4 to: 5) (11 to: 13))"
regex matchesIn: '1, 22 and 333' collect: [ :each | each asInteger * 2 ]. "an OrderedCollection(2 44 666)"
```

Matches never overlap. An empty match right after another match does not count, as in Go.

## Groups

`matchIn:` answers the first match as a `LinearRegexMatch`, or `nil`. `wholeMatchIn:` does so if the whole text matches. `allMatchesIn:` answers all of them.

```smalltalk
| regex match |
regex := '(?<key>\w+)=(?<value>\w*)(;)?' asLinearRegex.
match := regex matchIn: 'set size=42'.
match contents. "'size=42'"
match range. "(5 to: 11)"
match group: 1. "'size'"
match group: 'value'. "'42'"
match rangeOfGroup: 'value'. "(10 to: 11)"
match groups. "#('size' '42' nil)"
(regex allMatchesIn: 'a=1 b=2') collect: [ :each | each group: 'value' ]. "an OrderedCollection('1' '2')"
regex matchIn: 'nothing'. "nil"
```

Group 0 is the whole match. A group that took no part in the match is `nil`.

## Split

```smalltalk
', *' asLinearRegex split: 'a, b,c'. "an OrderedCollection('a' 'b' 'c')"
'x*' asLinearRegex split: 'abc'. "an OrderedCollection('a' 'b' 'c')"
```

## Replace

With the same text for each match:

```smalltalk
'\d+' asLinearRegex copy: 'a1b22' replacingMatchesWith: '#'. "'a#b#'"
```

With groups, in a template. `$1` is a group by its number, `${name}` one by its name, `$0` the whole match and `$$` a dollar:

```smalltalk
'(?<first>\w+) (\w+)' asLinearRegex copy: 'ann lee' replacingMatchesWithTemplate: '$2, ${first}'. "'lee, ann'"
```

With a block. One message gives the text of the match to the block, the other one the whole `LinearRegexMatch`:

```smalltalk
'\w+' asLinearRegex copy: 'to be' translatingMatchesUsing: [ :text | text asUppercase ]. "'TO BE'"
'(\w)(\w*)' asLinearRegex copy: 'to be' replacingMatchesUsing: [ :match | (match group: 1) asUppercase , (match group: 2) ]. "'To Be'"
```

## Put a text into a pattern

`escape:` makes a pattern that matches exactly this text:

```smalltalk
LinearRegex escape: '1+1'. "'1\+1'"
```

## Bytes

A byte array is text in UTF-8. The places count bytes, and the parts are byte arrays:

```smalltalk
| bytes match |
bytes := 'Zürich 8001' utf8Encoded.
match := '\d+' asLinearRegex matchIn: bytes.
match contents utf8Decoded. "'8001'"
match start. "9"
```

A byte that is not part of a correct character counts as one character, U+FFFD. To read each byte as one character of its own, use the option `readsBytesAsCharacters: true`:

```smalltalk
| regex |
regex := LinearRegex on: '\x{FF}+' options: (LinearRegexOptions new readsBytesAsCharacters: true).
regex matchesIn: #[ 1 255 255 2 ]. "an OrderedCollection(#[255 255])"
```

## Streams

`allMatchesOnStream:do:` finds the matches while it reads. It holds only the part of the stream that a match can still need:

```smalltalk
| found |
found := OrderedCollection new.
'(\w+)=(\d+)' asLinearRegex allMatchesOnStream: 'a=1, b=22' readStream do: [ :match | found add: (match group: 2) ].
found. "an OrderedCollection('1' '22')"
```

`copyStream:to:replacingMatchesWith:` and its relatives do the same for replacing:

```smalltalk
String streamContents: [ :out | '\d+' asLinearRegex copyStream: 'a1b22' readStream to: out replacingMatchesWith: '#' ]. "'a#b#'"
```

These messages see the place of the stream as the beginning of the text. There are also messages to ask about the text at the place of a stream: `matchesStreamPrefix:` and `searchStream:` leave the stream behind the match. They look at what came before, so `^` only matches at the very beginning. They need a stream that can change its place.

Some patterns need more of the stream than one match. With `.*b|a`, only the end of the line says whether an `a` is a match. Then that much is held in memory.

## Many patterns at once

`LinearRegexSet` tells which of many patterns match somewhere in a text. It reads the text once, however many patterns there are:

```smalltalk
| set |
set := LinearRegexSet on: #( 'error|fatal' 'disk \w+' 'user=(\w+)' ).
set matchingIndicesIn: 'fatal: disk full'. "#(1 2)"
set matchingPatternsIn: 'user=ann'. "#('user=(\w+)')"
set search: 'all is well'. "false"
```

It does not know where a pattern matched. `matchingRegexesIn:` answers the patterns that match as `LinearRegex`, and you can ask each of them.

## Errors

All errors are subclasses of `LinearRegexError`:

| Class | When |
| --- | --- |
| `LinearRegexSyntaxError` | The pattern cannot be read. |
| `LinearRegexUnsupportedError` | It has something that other engines know and this one cannot do, or does not have. |
| `LinearRegexLimitError` | It is over a limit of `LinearRegexOptions`. |
| `LinearRegexTemplateError` | A template for replacing cannot be read, or names a group that is not there. |

The last three are subclasses of the first one. Each has the place, counted from 1:

```smalltalk
[ 'a(b' asLinearRegex ] on: LinearRegexSyntaxError do: [ :error | { error position. error reason } ]. "#(2 'The group is never closed')"
```
