# Measurements

All numbers are milliseconds, the best of three rounds, on an ARM64 computer with Pharo 14. Yours will differ. Compare the columns, not the numbers with another computer.

## Beside other engines

`LinearRegexBenchmark new comparisonMarkdown` writes this table. The texts have 200,000 characters: words in lines, or the log of a server. The words in several scripts have 50,000 characters. Each engine finds all matches and gives their texts. In a row "with groups", this engine also gives the groups. The others always find them.

- **Pharo's own** is `asRegex`. It cannot read some of the patterns. For others, a pattern with the same meaning took their place.
- **pharo-pcre2, in Pharo** is version 2.4.0 with its engine in Pharo.
- **pharo-pcre2, native** is the same with the library PCRE2 10, without and with machine code (JIT).

| What | Pattern | This engine | Pharo's own | pharo-pcre2, in Pharo | pharo-pcre2, native | the same with JIT |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| a rare word | `lighthouse` | 1.5 | 26 | 22 | 0.24 | 0.22 |
| the same, upper or lower case | `(?i)lighthouse` | 1.4 | not possible | 26 | 0.23 | 0.24 |
| one of three names | `Sherlock\|Watson\|Holmes` | 1.9 | 39 | 1408 | 3.2 | 3.2 |
| each word | `\w+` | 8.2 | 146 | more than 10 s | 86 | 73 |
| words with an end | `[a-z]+ing\b` | 2.0 | 158 | 2411 | 5.6 | 5.7 |
| each line | `.+` | 3.7 | 60 | 2260 | 5.3 | 5.5 |
| two words, with groups | `(\w+) (\w+)` | 15 | 179 | more than 10 s | 28 | 27 |
| e-mail addresses | `[\w.+-]+@[\w-]+\.[\w.-]+` | 2.1 | 475 | 1518 | 3.6 | 3.6 |
| quoted texts | `"(?:[^"\\]\|\\.)*"` | 2.1 | 159 | 1524 | 3.5 | 3.5 |
| dates, with groups | `(\d\d\d\d)-(\d\d)-(\d\d)` | 3.4 | 267 | 1546 | 3.5 | 3.5 |
| lines of a log, with groups | `(?m)^(\S+) \S+ \S+ \[([^\]]+)\] "(\S+) (\S+) [^"]*" (\d+) (\d+)` | 11 | 681 | 1569 | 3.7 | 3.7 |
| Greek words | `\p{Greek}+` | 1.7 | not possible | 2506 | 8.4 | 8.1 |
| words with a capital | `\p{Lu}\p{Ll}+` | 3.9 | not possible | 3762 | 11 | 12 |
| many short checks | `[\w.+-]+@[\w-]+\.[\w.-]+` | 2.2 | 122 | 53 | 27 | 36 |
| read a pattern, 200 times | `(?m)^(\S+) \S+ \S+ \[([^\]]+)\] "(\S+) (\S+) [^"]*" (\d+) (\d+)` | 18 | 3.2 | 101 | 2.8 | 2.8 |
| a bad pattern, 25 letters | `(a+)+b` | 0.10 | more than 10 s | 1086 | `PCRE2MatchError` | `PCRE2MatchError` |
| a bad pattern, 10,000 letters | `(a+)+b` | 0.16 | more than 10 s | more than 10 s | `PCRE2MatchError` | `PCRE2MatchError` |
| a pattern with many states | `(a\|b)*a(a\|b){200}c` | 160 | not possible | more than 10 s | `PCRE2MatchError` | `PCRE2MatchError` |

What the table says:

- **This engine is quicker than Pharo's own for every search.** It looks at each character once, and only into a table.
- **It is about as quick as the native library**, and quicker when there are many short matches or many short texts. Each call of a native library costs time by itself.
- **It is slower for a rare word.** The native library has machine code that jumps to the first letter of the word. This engine looks at each character. For a plain word without a pattern, use `includesSubstring:`.
- **It is slower for the groups of long matches**, as in the lines of a log: it reads such a match two more times.
- **It is slower to read a pattern**, about six times slower than the two others that are quick at it. So make a pattern once and keep it. Do not write `asLinearRegex` in a loop.
- **The first text is slower than the next one**, because the states are not there yet. A program that uses each pattern once for a short text has nothing from this engine but its safety.
- **For a bad pattern, the others do not end, or end with an error.** `PCRE2MatchError` is the limit of PCRE2 that stops it.
- **A pattern with many states** is the worst for this engine: here nearly each character needs a new state.

## The time grows with the text

`LinearRegexBenchmark new growthMarkdown` writes this table. These patterns are known to be bad for engines that go back. Some stopped large web sites. The text repeats what the second column says. The time is for all matches with their groups, and for asking whether the whole text matches. It has the time to make the states, which counts only once.

| Pattern | The text repeats | 10,000 | 100,000 | 1,000,000 |
| --- | --- | ---: | ---: | ---: |
| `(a+)+b` | `a` | 0.18 | 1.3 | 13 |
| `(a*)*b` | `a` | 0.15 | 1.3 | 13 |
| `(a\|a)*b` | `a` | 0.16 | 1.2 | 13 |
| `(a\|aa)+$` | `a` | 0.15 | 1.3 | 12 |
| `(a\|b\|ab)*c` | `ab` | 0.17 | 1.3 | 13 |
| `(a*?)*?b` | `a` | 0.15 | 1.3 | 13 |
| `(?:a*)*(?:a*)*b` | `a` | 0.15 | 1.3 | 12 |
| `(a?){30}a{30}` | `a` | 1.7 | 6.2 | 53 |
| `((a{1,10}){1,10}){1,9}b` | `a` | 272 | 272 | 280 |
| `a.*a.*a.*a.*b` | `a` | 0.18 | 1.2 | 12 |
| `(x+x+)+y` | `x` | 0.17 | 1.3 | 12 |
| `(.*)*x` | `a` | 0.16 | 1.3 | 12 |
| `(.*a){20}` | `a` | 1.2 | 8.5 | 80 |
| `.*b\|a` | `a` | 1.5 | 15 | 152 |
| `(.*b)\|(a)` | `a` | 2.1 | 22 | 224 |
| `(?s).*?b\|.` | `a` | 1.6 | 16 | 162 |
| `^(\w+\s?)*$` | `word ` | 0.20 | 1.5 | 14 |
| `(\w+\s+)+\w+!` | `word ` | 0.21 | 1.5 | 13 |
| `\d*\d*\d*\d*x` | `7` | 0.16 | 1.5 | 13 |
| `(\d+)*x` | `7` | 0.18 | 1.4 | 12 |
| `\s+$` | ` ` | 0.16 | 1.2 | 12 |
| `^[\s\x{200c}]+\|[\s\x{200c}]+$` | ` ` | 0.10 | 0.66 | 6.3 |
| `([a-zA-Z]+)*$` | `a` | 0.16 | 1.3 | 12 |
| `^(([a-z])+.)+[A-Z]([a-z])+$` | `a` | 0.17 | 1.3 | 12 |
| `^([a-zA-Z0-9])(([\-.]\|[_]+)?([a-zA-Z0-9]+))*(@){1}[a-z0-9]+[.]{1}(([a-z]{2,3})\|([a-z]{2,3}[.]{1}[a-z]{2,3}))$` | `a` | 0.20 | 1.3 | 13 |
| `` (?:(?:"\|'\|\]\|\}\|\\\|\d\|(?:nan\|infinity\|true\|false\|null\|undefined\|symbol\|math)\|`\|-\|\+)+[)]*;?((?:\s\|-\|~\|!\|\{\}\|\\|\\|\|\+)*.*(?:.*=.*))) `` | `x` | 0.23 | 0.82 | 6.4 |
| `^(?:(?:[a-z]+)+\.)+[a-z]{2,}$` | `ab.` | 0.17 | 1.3 | 13 |
| `"(?:[^"\\]\|\\.)*"` | `\\` | 0.16 | 1.3 | 13 |
| `<!--.*?-->` | `<!--` | 0.19 | 1.3 | 12 |
| `(?s)/\*.*?\*/\|/` | `/*` | 0.51 | 4.7 | 45 |
| `([^,]*,){10}x` | `a,` | 0.19 | 0.77 | 6.3 |
| `(?:(a)\|b\|(c))*d` | `abc` | 0.22 | 1.3 | 13 |
| `(?m)^(\s*\S+\s*)*;$` | `ab ` | 0.17 | 1.3 | 12 |
| `(?i)(k+)+s\b` | `kK` | 0.16 | 1.3 | 13 |
| `[ab]*a[ab]{12}c` | `aabab` | 0.23 | 1.4 | 13 |
| `(a\|b)*a(a\|b){20}c` | `abbab` | 0.31 | 1.5 | 13 |

`((a{1,10}){1,10}){1,9}b` takes most of its time for its states. The number of letters hardly matters.

The same for 200 random patterns, from `LinearRegexBenchmark new randomGrowthMarkdown`:

|  | 10,000 | 100,000 | 1,000,000 |
| --- | ---: | ---: | ---: |
| The middle one | 0.70 | 3.2 | 20 |
| The slowest one | 6.7 | 38 | 377 |
| The greatest growth |  | 10.6 times | 10.8 times |

Ten times the text takes about ten times as long. A bit more is possible, because only the longer text makes the engine read it backward as well.

The tests do not count seconds, because a slow computer would make them fail. They count steps: characters read and instructions followed. For each of these patterns, and for 200 random ones, ten times the text may need ten times the steps, and at most twelve more steps for each more character. `LinearRegexLinearTimeTest` does it.
