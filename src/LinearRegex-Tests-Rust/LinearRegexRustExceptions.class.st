"
I know which cases of the regex library of Rust have another answer here, and why.

```smalltalk
LinearRegexRustExceptions reasonFor: 'flags/3'.
LinearRegexRustExceptions markdown. ""the table in docs/rust-tests.md""
```
"
Class {
	#name : 'LinearRegexRustExceptions',
	#superclass : 'Object',
	#classInstVars : [
		'reasons'
	],
	#category : 'LinearRegex-Tests-Rust-Support',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Support'
}

{ #category : 'cases' }
LinearRegexRustExceptions class >> carriageReturnCases [

	^ 'The flag `R` makes a carriage return and a line feed one end of a line. RE2 has no such flag.' -> #( 'crlf/basic' 'crlf/dot-no-crlf' 'crlf/end-no-split' 'crlf/end-no-split-adjacent' 'crlf/end-no-split-adjacent-cr' 'crlf/end-no-split-adjacent-lf' 'crlf/onepass-wrong-crlf-anchored' 'crlf/onepass-wrong-crlf-with-capture' 'crlf/start-end-before-after' 'crlf/start-end-empty' 'crlf/start-end-non-empty' 'crlf/start-no-split' 'crlf/start-no-split-adjacent' 'crlf/start-no-split-adjacent-cr' 'crlf/start-no-split-adjacent-lf' 'multiline/basic1-crlf' 'multiline/basic1-crlf-cr' 'multiline/basic2-crlf' 'multiline/basic2-crlf-cr' 'multiline/basic3-crlf' 'multiline/basic3-crlf-cr' 'multiline/basic4-crlf' 'multiline/basic4-crlf-cr' 'multiline/basic5-crlf' 'multiline/basic5-crlf-cr' 'multiline/basic6-crlf' 'multiline/basic6-crlf-cr' 'multiline/basic7-crlf' 'multiline/basic7-crlf-cr' 'multiline/basic8-crlf' 'multiline/basic8-crlf-cr' 'multiline/basic9-crlf' 'multiline/match-line-100-crlf' 'multiline/match-line-100-crlf-cr' 'multiline/match-line-200-crlf' 'multiline/match-line-200-crlf-cr' 'multiline/repeat1-crlf' 'multiline/repeat1-crlf-cr' 'multiline/repeat1-no-multi-crlf' 'multiline/repeat1-no-multi-crlf-cr' 'multiline/repeat10-crlf' 'multiline/repeat10-crlf-cr' 'multiline/repeat10-no-multi-crlf' 'multiline/repeat10-no-multi-crlf-cr' 'multiline/repeat11-crlf' 'multiline/repeat11-crlf-cr' 'multiline/repeat11-no-multi-crlf' 'multiline/repeat11-no-multi-crlf-cr' 'multiline/repeat12-crlf' 'multiline/repeat12-crlf-cr' 'multiline/repeat12-no-multi-crlf' 'multiline/repeat12-no-multi-crlf-cr' 'multiline/repeat13-crlf' 'multiline/repeat13-crlf-cr' 'multiline/repeat13-no-multi-crlf' 'multiline/repeat13-no-multi-crlf-cr' 'multiline/repeat14-crlf' 'multiline/repeat14-crlf-cr' 'multiline/repeat14-no-multi-crlf' 'multiline/repeat14-no-multi-crlf-cr' 'multiline/repeat15-crlf' 'multiline/repeat15-crlf-cr' 'multiline/repeat15-no-multi-crlf' 'multiline/repeat15-no-multi-crlf-cr' 'multiline/repeat16-crlf' 'multiline/repeat16-crlf-cr' 'multiline/repeat16-no-multi-crlf' 'multiline/repeat16-no-multi-crlf-cr' 'multiline/repeat17-crlf' 'multiline/repeat17-crlf-cr' 'multiline/repeat17-no-multi-crlf' 'multiline/repeat17-no-multi-crlf-cr' 'multiline/repeat18-crlf' 'multiline/repeat18-crlf-cr' 'multiline/repeat18-no-multi-crlf' 'multiline/repeat18-no-multi-crlf-cr' 'multiline/repeat2-crlf' 'multiline/repeat2-crlf-cr' 'multiline/repeat2-no-multi-crlf' 'multiline/repeat2-no-multi-crlf-cr' 'multiline/repeat3-crlf' 'multiline/repeat3-crlf-cr' 'multiline/repeat3-no-multi-crlf' 'multiline/repeat3-no-multi-crlf-cr' 'multiline/repeat4-crlf' 'multiline/repeat4-crlf-cr' 'multiline/repeat4-no-multi-crlf' 'multiline/repeat4-no-multi-crlf-cr' 'multiline/repeat5-crlf' 'multiline/repeat5-crlf-cr' 'multiline/repeat5-no-multi-crlf' 'multiline/repeat5-no-multi-crlf-cr' 'multiline/repeat6-crlf' 'multiline/repeat6-crlf-cr' 'multiline/repeat6-no-multi-crlf' 'multiline/repeat6-no-multi-crlf-cr' 'multiline/repeat7-crlf' 'multiline/repeat7-crlf-cr' 'multiline/repeat7-no-multi-crlf' 'multiline/repeat7-no-multi-crlf-cr' 'multiline/repeat8-crlf' 'multiline/repeat8-crlf-cr' 'multiline/repeat8-no-multi-crlf' 'multiline/repeat8-no-multi-crlf-cr' 'multiline/repeat9-crlf' 'multiline/repeat9-crlf-cr' 'multiline/repeat9-no-multi-crlf' 'multiline/repeat9-no-multi-crlf-cr' )
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> damagedTextCases [

	^ 'A byte that is no UTF-8 counts as the character U+FFFD, as in RE2 and Go. In the library, `.` and `\B` do not match there.' -> #( 'no-unicode/unanchored-invalid-utf8-nomatch' 'word-boundary/unicode5-not-noutf8' )
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> earliestCases [

	^ 'The library can stop at the first place where a match could end. `matchesPrefix:` and the like look for the end that the pattern prefers.' -> #( 'anchored/greedy-earliest' 'earliest/look-start-test' 'earliest/no-greedy-100' 'earliest/no-greedy-200' 'earliest/no-leftmost-first-100' 'earliest/no-leftmost-first-200' )
]

{ #category : 'accessing' }
LinearRegexRustExceptions class >> groups [
	"Answer associations from a reason to the names of its cases, in the order of the documentation."

	^ {
		  self carriageReturnCases.
		  self lineEndCases.
		  self specialBorderCases.
		  self wordCases.
		  self propertyCases.
		  self earliestCases.
		  self overlappingCases.
		  self insideCharacterCases.
		  self damagedTextCases.
		  self liteCases.
		  self syntaxCases }
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> insideCharacterCases [

	^ 'The library searches byte by byte, and an option says whether an empty match can lie between two bytes of one character. Here a search goes from character to character, as in Go.' -> #( 'no-unicode/anchored-iter-empty-utf8' 'no-unicode/iter1-bytes' 'regression/i429-3' 'utf8/empty-utf8no' 'utf8/empty-utf8no-anchored' 'utf8/empty-utf8yes-anchored' 'utf8/empty-utf8yes-anchored-bounds' 'utf8/empty-utf8yes-anchored-bounds-overlapping' 'utf8/empty-utf8yes-anchored-startbound' 'utf8/empty-utf8yes-anchored-startbound-overlapping' 'utf8/empty-utf8yes-bounds' 'utf8/empty-utf8yes-bounds-overlapping' 'utf8/empty-utf8yes-startbound' )
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> lineEndCases [

	^ 'The library can take another character than the line feed as the end of a line. RE2 cannot.' -> #( 'line-terminator/carriage' 'line-terminator/dot-changes-with-line-terminator' 'line-terminator/non-ascii' 'line-terminator/non-word-byte' 'line-terminator/not-line-feed' 'line-terminator/not-word-boundary-at' 'line-terminator/nul' 'line-terminator/word-byte' )
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> liteCases [

	^ 'The file tests the smaller library `regex-lite`, which ignores the case of ASCII only, and where a byte array is always read as characters.' -> #( 'regex-lite/case-insensitive-is-ascii-only' 'regex-lite/dot-always-matches-codepoint' 'regex-lite/negated-class-always-matches-codepoint' )
]

{ #category : 'converting' }
LinearRegexRustExceptions class >> markdown [
	"Answer the lists of `docs/rust-tests.md`: a heading with each reason, then its cases."

	^ String streamContents: [ :stream |
			  self groups
				  do: [ :group |
						  stream
							  << group key;
							  lf;
							  lf.
						  self writeNames: group value on: stream ]
				  separatedBy: [ stream lf ] ]
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> overlappingCases [

	^ 'The library reports one match and which pattern made it. `LinearRegexSet` tells all patterns that match.' -> #( 'leftmost-all/multi' 'overlapping/scratch' )
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> propertyCases [

	^ '`\p{…}` knows the general categories and the scripts, as in RE2, and no other property of Unicode.' -> #( 'unicode/class-emoji1' 'unicode/class-emoji2' 'unicode/class-emoji3' 'unicode/class-emoji4' 'unicode/class-gcb1' 'unicode/class-gcb2' 'unicode/class-gcb3' 'unicode/class-gcb4' 'unicode/class-gcb5' 'unicode/class-gcb6' 'unicode/class-gencat17' 'unicode/class-sentence-break1' 'unicode/class-sentence-break2' 'unicode/class-sentence-break3' 'unicode/class-sentence-break4' 'unicode/class-sentence-break5' 'unicode/class-word-break1' 'unicode/class-word-break2' 'unicode/class-word-break3' 'unicode/class-word-break4' 'unicode/class-word-break5' )
]

{ #category : 'accessing' }
LinearRegexRustExceptions class >> reasonFor: aString [
	"Answer nil if the case has the same answer here."

	^ self reasons at: aString ifAbsent: [ nil ]
]

{ #category : 'accessing' }
LinearRegexRustExceptions class >> reasons [
	"Answer a dictionary from the name of each case to its reason."

	^ reasons ifNil: [
			  reasons := Dictionary new.
			  self groups do: [ :group | group value do: [ :case | reasons at: case put: group key ] ].
			  reasons ]
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> specialBorderCases [

	^ 'The borders `\b{start}`, `\b{end}`, `\b{start-half}`, `\b{end-half}`, `\<` and `\>` are not in the syntax of RE2.' -> #( 'word-boundary-special/word-end-ascii-010' 'word-boundary-special/word-end-ascii-020' 'word-boundary-special/word-end-ascii-030' 'word-boundary-special/word-end-ascii-050' 'word-boundary-special/word-end-ascii-090' 'word-boundary-special/word-end-ascii-110' 'word-boundary-special/word-end-half-ascii-010' 'word-boundary-special/word-end-half-ascii-020' 'word-boundary-special/word-end-half-ascii-030' 'word-boundary-special/word-end-half-ascii-040' 'word-boundary-special/word-end-half-ascii-050' 'word-boundary-special/word-end-half-ascii-060' 'word-boundary-special/word-end-half-ascii-070' 'word-boundary-special/word-end-half-ascii-080' 'word-boundary-special/word-end-half-ascii-090' 'word-boundary-special/word-end-half-ascii-110' 'word-boundary-special/word-end-half-unicode-010' 'word-boundary-special/word-end-half-unicode-020' 'word-boundary-special/word-end-half-unicode-030' 'word-boundary-special/word-end-half-unicode-040' 'word-boundary-special/word-end-half-unicode-050' 'word-boundary-special/word-end-half-unicode-060' 'word-boundary-special/word-end-half-unicode-070' 'word-boundary-special/word-end-half-unicode-080' 'word-boundary-special/word-end-half-unicode-090' 'word-boundary-special/word-end-half-unicode-110' 'word-boundary-special/word-end-unicode-010' 'word-boundary-special/word-end-unicode-020' 'word-boundary-special/word-end-unicode-030' 'word-boundary-special/word-end-unicode-050' 'word-boundary-special/word-end-unicode-060' 'word-boundary-special/word-end-unicode-070' 'word-boundary-special/word-end-unicode-080' 'word-boundary-special/word-end-unicode-090' 'word-boundary-special/word-end-unicode-110' 'word-boundary-special/word-start-ascii-010' 'word-boundary-special/word-start-ascii-020' 'word-boundary-special/word-start-ascii-030' 'word-boundary-special/word-start-ascii-050' 'word-boundary-special/word-start-ascii-090' 'word-boundary-special/word-start-ascii-110' 'word-boundary-special/word-start-half-ascii-010' 'word-boundary-special/word-start-half-ascii-020' 'word-boundary-special/word-start-half-ascii-030' 'word-boundary-special/word-start-half-ascii-040' 'word-boundary-special/word-start-half-ascii-050' 'word-boundary-special/word-start-half-ascii-060' 'word-boundary-special/word-start-half-ascii-060-noutf8' 'word-boundary-special/word-start-half-ascii-070' 'word-boundary-special/word-start-half-ascii-080' 'word-boundary-special/word-start-half-ascii-090' 'word-boundary-special/word-start-half-ascii-110' 'word-boundary-special/word-start-half-ascii-carriage' 'word-boundary-special/word-start-half-ascii-customlineterm' 'word-boundary-special/word-start-half-ascii-linefeed' 'word-boundary-special/word-start-half-unicode-010' 'word-boundary-special/word-start-half-unicode-020' 'word-boundary-special/word-start-half-unicode-030' 'word-boundary-special/word-start-half-unicode-040' 'word-boundary-special/word-start-half-unicode-050' 'word-boundary-special/word-start-half-unicode-060' 'word-boundary-special/word-start-half-unicode-070' 'word-boundary-special/word-start-half-unicode-080' 'word-boundary-special/word-start-half-unicode-090' 'word-boundary-special/word-start-half-unicode-110' 'word-boundary-special/word-start-unicode-010' 'word-boundary-special/word-start-unicode-020' 'word-boundary-special/word-start-unicode-030' 'word-boundary-special/word-start-unicode-050' 'word-boundary-special/word-start-unicode-060' 'word-boundary-special/word-start-unicode-070' 'word-boundary-special/word-start-unicode-080' 'word-boundary-special/word-start-unicode-090' 'word-boundary-special/word-start-unicode-110' )
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> syntaxCases [

	^ 'RE2 has no flag `x`, does not read `\u{…}`, allows 1000 repetitions at most, and accepts the empty group of flags `(?)`, as Go does.' -> #( 'expensive/regression-many-repeat-no-stack-overflow' 'regression/empty-flag-expr' 'regression/i429-8' 'regression/invalid-regex-no-crash-300' )
]

{ #category : 'cases' }
LinearRegexRustExceptions class >> wordCases [

	^ '`\d`, `\s`, `\w` and `\b` only know ASCII, as in RE2. In the library they know Unicode.' -> #( 'anchored/word-boundary-unicode-01' 'bytes/perl-decimal-unicode' 'bytes/perl-whitespace-unicode' 'bytes/perl-word-unicode' 'bytes/word-boundary-unicode' 'bytes/word-boundary-unicode-not' 'no-unicode/decimal-unicode' 'no-unicode/space-unicode' 'no-unicode/word-unicode' 'regression/i429-1' 'regression/i429-7' 'substring/unicode-word-end' 'substring/unicode-word-start' 'unicode/perl1' 'unicode/perl4' 'unicode/perl7' 'unicode/wb-100' 'unicode/wb-300' 'word-boundary/unicode3' 'word-boundary/unicode4' )
]

{ #category : 'converting' }
LinearRegexRustExceptions class >> writeNames: someNames on: aStream [
	"One line for each file of the library."

	| files |
	files := someNames groupedBy: [ :case | case copyUpToLast: $/ ].
	files keys sorted do: [ :file |
			aStream << '- `' << file << '`: '.
			(files at: file) do: [ :case | aStream << '`' << (case copyAfterLast: $/) << '`' ] separatedBy: [ aStream << ', ' ].
			aStream lf ]
]
