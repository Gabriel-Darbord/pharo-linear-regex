# How the engine works

The references for this engine are the articles of Russ Cox about [regular expressions](https://swtch.com/~rsc/regexp/), and the documentation of [RE2](https://github.com/google/re2/wiki). It takes no source from another engine.

## From a pattern to a match

1. `LinearRegexParser` reads the pattern into a tree of `LinearRegexNode`.
2. The tree is made simpler. Alternatives that are one character each become one set, and parts that match nothing but the empty text go away. This happens once, before a repetition copies its part.
3. `LinearRegexCompiler` makes a list of small instructions of it, a `LinearRegexProgram`: read one of these characters, go one of two ways, remember this place, match.
4. `LinearRegexAlphabet` puts the characters that the pattern cannot tell apart into one class. `[a-z]+\d` has three classes. So the tables stay narrow, for Unicode too. `LinearRegexPartition` finds the classes. It joins the sets in pairs, then the pairs, and so on. So many sets with many ranges stay quick to read.
5. `LinearRegexForwardAutomaton` reads the text forward. Its state is the list of all instructions where a match could be now, the preferred one first. It makes a state when a text needs it, and keeps it in a table. The next time, the same step is one look into the table. This finds where the match ends.
6. `LinearRegexBackwardAutomaton` reads from there backward, and finds where the match begins.
7. If you ask for groups, one more walk goes from the beginning to the end. At each place where the pattern can go two ways, the state of the backward automaton says at once which one leads to the match. So the walk never goes back.

So one search reads each character three times at most, or two times without groups. When the tables are full, they are made again.

To find all matches, one text can need many searches. A pattern like `.*b|a` reads to the end of the line for each of them. When the finder sees that it reads the same characters again and again, it reads the whole text backward once, and knows from then on where any match begins.

## The number that chose it

Four ways were built and measured on the same patterns and texts, before one was chosen.

- **A Pike machine** follows all ways through the program at once, one character after the other, and carries the groups of each way. It is simple, and needs little memory.
- **An automaton with lazy states, and a Pike machine for the groups.** This is what RE2 and Go did first.
- **An automaton with lazy states, and a second one backward for the groups.** This is the one above.
- **A machine for patterns that never leave a choice**, "one-pass" in the words of RE2. It is quick for groups, but refuses many patterns. `(\d+)-(\d+)` can be read this way, and `(.*) (.*)` cannot.

Milliseconds for all matches in 200,000 characters:

| Pattern | Pike machine | Automaton, Pike machine for groups | Automaton, second automaton for groups | Automaton, one-pass for groups |
| --- | ---: | ---: | ---: | ---: |
| `lighthouse` | 25 | 2 | 2 | 2 |
| `Sherlock\|Watson\|Holmes` | 90 | 3 | 3 | 3 |
| `\w+` | 50 | 7 | 7 | 7 |
| `[a-z]+ing\b` | 60 | 3 | 3 | 3 |
| `(\w+) (\w+)` | 65 | 55 | 12 | 11 |
| `(\d{4})-(\d\d)-(\d\d)` | 45 | 7 | 4 | 3 |
| a line of a log with 6 groups | 80 | 50 | 6 | not possible |
| `(.*)` | 50 | 59 | 7 | 11 |

The Pike machine was measured on 40,000 characters, and the number is five times that.

The second automaton is as good as the one-pass machine where that one works, and works for every pattern. So there is one engine, and nothing to choose for you or for the program. The Pike machine is still in the tests. It is the simplest of all, so it is the judge of the other: both must give the same answer to every random pattern.

There is one kind of pattern where the Pike machine wins: when nearly each character needs a new state. For `a[ab]{100}c` on random letters it needed 83 ms for 20,000 characters, and the automata 125 ms. For others of this kind the automata win. The difference was never large enough to keep two engines.

## Which engine to choose when

| You have | Take |
| --- | --- |
| A pattern from a user, or from a file that you did not write | This engine. It is the only one here whose time has a bound for every pattern |
| Your own pattern, and a long text | This engine, or pharo-pcre2 with the native library |
| Many patterns, and the question which of them match | `LinearRegexSet` |
| A pattern with looking around, references or recursion | pharo-pcre2. Set its limit, and expect an error for a bad text |
| A short pattern of your own in a small program, without another project | Pharo's `asRegex` |
| A text that is no string, but a grammar: JSON, a language | A parser |
| A plain word | `includesSubstring:`. It needs no pattern |

[The measurements](measurements.md) have the numbers.
