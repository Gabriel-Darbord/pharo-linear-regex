"
I hold the cases of `testdata/regression.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustRegressionTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAdjacentLineBoundary100 [

	self
		check: 'regression/adjacent-line-boundary-100'
		patterns: #( '(?m)^(?:[^ ]+?)$' )
		on: #[108 105 110 101 49 10 108 105 110 101 50]
		options: #( )
		matches: #( #( 0 #( 0 5 ) ) #( 0 #( 6 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAdjacentLineBoundary200 [

	self
		check: 'regression/adjacent-line-boundary-200'
		patterns: #( '(?m)^(?:[^ ]+?)$' )
		on: #[65 10 66]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAhoCorasick100 [

	self
		check: 'regression/aho-corasick-100'
		patterns: #( 'samwise|sam|a|b|c|d|e|f|g|h|i|j|k|l|m|n|o|p|q|r|s|t|u|v|w|x|y|z|A|B|C|D|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z' )
		on: 'samwise'
		options: #( )
		matches: #( #( 0 #( 0 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAltInAlt100 [

	self
		check: 'regression/alt-in-alt-100'
		patterns: #( 'ab?|$' )
		on: 'az'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAltInAlt200 [

	self
		check: 'regression/alt-in-alt-200'
		patterns: #( '^(?:.*?)(?:\n|\r\n?|$)' )
		on: #[97 98 13 99 100]
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAnchoredPrefix100 [

	self
		check: 'regression/anchored-prefix-100'
		patterns: #( '^a[[:^space:]]' )
		on: 'a '
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAnchoredPrefix200 [

	self
		check: 'regression/anchored-prefix-200'
		patterns: #( '^a[[:^space:]]' )
		on: 'foo boo a'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAnchoredPrefix300 [

	self
		check: 'regression/anchored-prefix-300'
		patterns: #( '^-[a-z]' )
		on: 'r-f'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testAsciiWordUnderscore [

	self
		check: 'regression/ascii-word-underscore'
		patterns: #( '[[:word:]]' )
		on: '_'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testCapturesAfterDfaPrematureEnd100 [

	self
		check: 'regression/captures-after-dfa-premature-end-100'
		patterns: #( 'a(b*(X|$))?' )
		on: 'abcbX'
		options: #( )
		matches: #( #( 0 #( 0 1 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testCapturesAfterDfaPrematureEnd200 [

	self
		check: 'regression/captures-after-dfa-premature-end-200'
		patterns: #( 'a(bc*(X|$))?' )
		on: 'abcbX'
		options: #( )
		matches: #( #( 0 #( 0 1 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testCapturesAfterDfaPrematureEnd300 [

	self
		check: 'regression/captures-after-dfa-premature-end-300'
		patterns: #( '(aa$)?' )
		on: 'aaz'
		options: #( )
		matches: #( #( 0 #( 0 0 ) nil ) #( 0 #( 1 1 ) nil ) #( 0 #( 2 2 ) nil ) #( 0 #( 3 3 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testCapturesAfterDfaPrematureEnd400 [

	self
		check: 'regression/captures-after-dfa-premature-end-400'
		patterns: #( '(a)\d*\.?\d+\b' )
		on: 'a0.0c'
		options: #( )
		matches: #( #( 0 #( 0 2 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testCapturesRepeat [

	self
		check: 'regression/captures-repeat'
		patterns: #( '([a-f]){2}(?P<foo>[x-z])' )
		on: 'abx'
		options: #( )
		matches: #( #( 0 #( 0 3 ) #( 1 2 ) #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testCapturesWrongOrder [

	self
		check: 'regression/captures-wrong-order'
		patterns: #( '(a){0}(a)' )
		on: 'a'
		options: #( )
		matches: #( #( 0 #( 0 1 ) nil #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testEmptyFlagExpr [

	self
		check: 'regression/empty-flag-expr'
		patterns: #( '(?:(?:(?x)))' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testEmptyGroupWithUnicode [

	self
		check: 'regression/empty-group-with-unicode'
		patterns: #( '(?:)Ј01' )
		on: 'zЈ01'
		options: #( )
		matches: #( #( 0 #( 1 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testEndNotWordBoundary [

	self
		check: 'regression/end-not-word-boundary'
		patterns: #( '$\B' )
		on: '񜄤򵝬'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testEndlOrWordBoundary [

	self
		check: 'regression/endl-or-word-boundary'
		patterns: #( '(?m:$)|(?-u:\b)' )
		on: '񠡎'
		options: #( )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testFlagsAreUnset [

	self
		check: 'regression/flags-are-unset'
		patterns: #( '(?:(?i)foo)|Bar' )
		on: 'foo Foo bar Bar'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 4 7 ) ) #( 0 #( 12 15 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testFowlerBasic154Unanchored [

	self
		check: 'regression/fowler-basic154-unanchored'
		patterns: #( 'a([bc]*)c*' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 3 ) #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testHirOptimizationOutOfOrderClass [

	self
		check: 'regression/hir-optimization-out-of-order-class'
		patterns: #( '^[[:alnum:]./-]+$' )
		on: 'a-b'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4290 [

	self
		check: 'regression/i429-0'
		patterns: #( '(?:(?-u:\b)|(?u:h))+' )
		on: 'h'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4291 [

	self
		check: 'regression/i429-1'
		patterns: #( '(?u:\B)' )
		on: '鋸'
		options: #( #unicode true #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI42910 [

	self
		check: 'regression/i429-10'
		patterns: #( '(?m:$)(?m:$)^(?su:.)' )
		on: #[10 194 129 194 168 226 128 138]
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI42911 [

	self
		check: 'regression/i429-11'
		patterns: #( '(?-u:\B)(?m:^)' )
		on: #[48 10]
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI42912 [

	self
		check: 'regression/i429-12'
		patterns: #( '(?:(?u:\b)|(?-u:.))+' )
		on: '0'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4292 [

	self
		check: 'regression/i429-2'
		patterns: #( '(?:(?u:\b)|(?s-u:.))+' )
		on: 'oB'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4293 [

	self
		check: 'regression/i429-3'
		patterns: #( '(?:(?-u:\B)|(?su:.))+' )
		on: '󾾀'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4293Utf8 [

	self
		check: 'regression/i429-3-utf8'
		patterns: #( '(?:(?-u:\B)|(?su:.))+' )
		on: '󾾀'
		options: #( #unicode true #utf8 true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4294 [

	self
		check: 'regression/i429-4'
		patterns: #( '(?m:$)(?m:^)(?su:.)' )
		on: #[10 226 128 163]
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4295 [

	self
		check: 'regression/i429-5'
		patterns: #( '(?m:$)^(?m:^)' )
		on: #[10]
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4296 [

	self
		check: 'regression/i429-6'
		patterns: #( '(?P<kp>(?iu:do)(?m:$))*' )
		on: 'dodo'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) nil ) #( 0 #( 1 1 ) nil ) #( 0 #( 2 4 ) #( 2 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4297 [

	self
		check: 'regression/i429-7'
		patterns: #( '(?u:\B)' )
		on: '䡁'
		options: #( #unicode true #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4298 [

	self
		check: 'regression/i429-8'
		patterns: #( '(?:(?-u:\b)|(?u:[\u{0}-W]))+' )
		on: '0'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI4299 [

	self
		check: 'regression/i429-9'
		patterns: #( '((?m:$)(?-u:\B)(?s-u:.)(?-u:\B)$)' )
		on: #[10 10]
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 1 2 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testI969 [

	self
		check: 'regression/i969'
		patterns: #( 'c.*d\z' )
		on: 'ababcd'
		options: #( #bounds #( 4 6 ) #'search-kind' 'earliest' )
		matches: #( #( 0 #( 4 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testImpossibleBranch [

	self
		check: 'regression/impossible-branch'
		patterns: #( '.*[^\s\S]A|B' )
		on: 'B'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testImproperReverseSuffixOptimization [

	self
		check: 'regression/improper-reverse-suffix-optimization'
		patterns: #( '(\\N\{[^}]+})|([{}])' )
		on: 'hiya \N{snowman} bye'
		options: #( )
		matches: #( #( 0 #( 5 16 ) #( 5 16 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testInteriorAnchorCapture [

	self
		check: 'regression/interior-anchor-capture'
		patterns: #( '(a$)b$' )
		on: 'ab'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testInvalidRegexNoCrash100 [

	self
		check: 'regression/invalid-regex-no-crash-100'
		patterns: #( '(*)' )
		on: ''
		options: #( #compiles false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testInvalidRegexNoCrash200 [

	self
		check: 'regression/invalid-regex-no-crash-200'
		patterns: #( '(?:?)' )
		on: ''
		options: #( #compiles false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testInvalidRegexNoCrash300 [

	self
		check: 'regression/invalid-regex-no-crash-300'
		patterns: #( '(?)' )
		on: ''
		options: #( #compiles false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testInvalidRegexNoCrash400 [

	self
		check: 'regression/invalid-regex-no-crash-400'
		patterns: #( '*' )
		on: ''
		options: #( #compiles false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testInvalidRepetition [

	self
		check: 'regression/invalid-repetition'
		patterns: #( '(?m){1,1}' )
		on: ''
		options: #( #compiles false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testLeftmostFirstPrefix [

	self
		check: 'regression/leftmost-first-prefix'
		patterns: #( 'z*azb' )
		on: 'azb'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testLiftCommonPrefixGreedyRepetition [

	self
		check: 'regression/lift-common-prefix-greedy-repetition'
		patterns: #( 'ab*b|ab*c' )
		on: 'abbc'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testLiftCommonPrefixLazyRepetition [

	self
		check: 'regression/lift-common-prefix-lazy-repetition'
		patterns: #( 'a*?b|a*?a' )
		on: 'ab'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testLiteralPanic [

	self
		check: 'regression/literal-panic'
		patterns: #( 'typename type\-parameter\-[0-9]+\-[0-9]+::.+' )
		on: 'test'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testLitsUnambiguous100 [

	self
		check: 'regression/lits-unambiguous-100'
		patterns: #( '(?:ABC|CDA|BC)X' )
		on: 'CDAX'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testLitsUnambiguous200 [

	self
		check: 'regression/lits-unambiguous-200'
		patterns: #( '((IMG|CAM|MG|MB2)_|(DSCN|CIMG))(?P<n>[0-9]+)$' )
		on: 'CIMG2341'
		options: #( )
		matches: #( #( 0 #( 0 8 ) #( 0 4 ) nil #( 0 4 ) #( 4 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testManyAlternates [

	self
		check: 'regression/many-alternates'
		patterns: #( '1|2|3|4|5|6|7|8|9|10|int' )
		on: 'int'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testMissedMatch [

	self
		check: 'regression/missed-match'
		patterns: #( 'e..+e.ee>' )
		on: 'Zeee.eZZZZZZZZeee>eeeeeee>'
		options: #( )
		matches: #( #( 0 #( 1 26 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testNegatedCharClass100 [

	self
		check: 'regression/negated-char-class-100'
		patterns: #( '(?i)[^x]' )
		on: 'x'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testNegatedCharClass200 [

	self
		check: 'regression/negated-char-class-200'
		patterns: #( '(?i)[^x]' )
		on: 'X'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testNegatedFullByteRange [

	self
		check: 'regression/negated-full-byte-range'
		patterns: #( '[^\x00-\xFF]' )
		on: ''
		options: #( #compiles true #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testNegatedUnicodeWordBoundaryDfaFail [

	self
		check: 'regression/negated-unicode-word-boundary-dfa-fail'
		patterns: #( '\B.*' )
		on: '!˗'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testNonPrefixLiteralQuitState [

	self
		check: 'regression/non-prefix-literal-quit-state'
		patterns: #( '.+\b\n' )
		on: #[206 178 55 55 10]
		options: #( )
		matches: #( #( 0 #( 0 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testPartialAnchor [

	self
		check: 'regression/partial-anchor'
		patterns: #( '^a|b' )
		on: 'ba'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testPartialAnchorAlternateBegin [

	self
		check: 'regression/partial-anchor-alternate-begin'
		patterns: #( '^a|z' )
		on: 'yyyyya'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testPartialAnchorAlternateEnd [

	self
		check: 'regression/partial-anchor-alternate-end'
		patterns: #( 'a$|z' )
		on: 'ayyyyy'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testPrefilterWithAhoCorasickStandardSemantics [

	self
		check: 'regression/prefilter-with-aho-corasick-standard-semantics'
		patterns: #( '(?m)^ *v [0-9]' )
		on: 'v 0'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 true )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testRegexToGlob [

	self
		check: 'regression/regex-to-glob'
		patterns: #( '(?-u)^path1/[^/]*$' )
		on: 'path1/foo'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #utf8 false )
		matches: #( #( 0 #( 0 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerFullDfaAccelFalseNegative [

	self
		check: 'regression/reverse-inner-full-dfa-accel-false-negative'
		patterns: #( ' ?a[^a]*b' )
		on: 'ab'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerFullDfaAccelFalsePositive [

	self
		check: 'regression/reverse-inner-full-dfa-accel-false-positive'
		patterns: #( 'b?a[^a]*a' )
		on: 'ab'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerLaterLiteral010 [

	self
		check: 'regression/reverse-inner-later-literal-010'
		patterns: #( '(?:..acbb|b)a(?:c|d)' )
		on: 'xzbacbbac'
		options: #( )
		matches: #( #( 0 #( 1 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerLeadingClassSeparator010 [

	self
		check: 'regression/reverse-inner-leading-class-separator-010'
		patterns: #( '\s[A-Za-z]{0,12}ing\s' )
		on: ' xingabcing '
		options: #( )
		matches: #( #( 0 #( 0 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerPlusShorterThanExpected [

	self
		check: 'regression/reverse-inner-plus-shorter-than-expected'
		patterns: #( '(?:(\d+)[:.])?(\d{1,2})[:.](\d{2})' )
		on: '102:12:39'
		options: #( )
		matches: #( #( 0 #( 0 9 ) #( 0 3 ) #( 4 6 ) #( 7 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerRejectedFallbackPrefilter010 [

	self
		check: 'regression/reverse-inner-rejected-fallback-prefilter-010'
		patterns: #( '(?:ab|c)*c[de]*' )
		on: 'cabac'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerRequiredClassSeparator010 [

	self
		check: 'regression/reverse-inner-required-class-separator-010'
		patterns: #( '\w+\s+Holmes\s+\w+' )
		on: 'abcHolmes xyz Holmes tail'
		options: #( )
		matches: #( #( 0 #( 10 25 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerRequiredClassSeparator020 [

	self
		check: 'regression/reverse-inner-required-class-separator-020'
		patterns: #( '(?:.abc)?a+b+c.*' )
		on: 'xabcabc'
		options: #( )
		matches: #( #( 0 #( 0 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerShort [

	self
		check: 'regression/reverse-inner-short'
		patterns: #( '(?:([0-9][0-9][0-9]):)?([0-9][0-9]):([0-9][0-9])' )
		on: '102:12:39'
		options: #( )
		matches: #( #( 0 #( 0 9 ) #( 0 3 ) #( 4 6 ) #( 7 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerStartOfMatchFailure010 [

	self
		check: 'regression/reverse-inner-start-of-match-failure-010'
		patterns: #( '(?:..acbb|b)a(?:c|d)' )
		on: 'xzbacbbac'
		options: #( )
		matches: #( #( 0 #( 1 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerStartOfMatchFailure011 [

	self
		check: 'regression/reverse-inner-start-of-match-failure-011'
		patterns: #( '(?:\s+.\w+acbb|b)a(?:c|d)' )
		on: ' xzbacbbac'
		options: #( )
		matches: #( #( 0 #( 0 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseInnerStartOfMatchFailure020 [

	self
		check: 'regression/reverse-inner-start-of-match-failure-020'
		patterns: #( '(?:[ac-z]{3}|[ac-z])(?:aba|baa)' )
		on: '!aaabaa'
		options: #( )
		matches: #( #( 0 #( 1 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffix100 [

	self
		check: 'regression/reverse-suffix-100'
		patterns: #( '[0-4][0-4][0-4]000' )
		on: '153.230000'
		options: #( )
		matches: #( #( 0 #( 4 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffix200 [

	self
		check: 'regression/reverse-suffix-200'
		patterns: #( '[0-9][0-9][0-9]000' )
		on: #[49 53 51 46 50 51 48 48 48 48 10]
		options: #( )
		matches: #( #( 0 #( 4 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffix300 [

	self
		check: 'regression/reverse-suffix-300'
		patterns: #( '\w+foobar\b' )
		on: 'xyzfoobarZ'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixAllNoEarlyMatches010 [

	self
		check: 'regression/reverse-suffix-all-no-early-matches-010'
		patterns: #( '.abb|b' )
		on: 'xxfoobarbar'
		options: #( #'match-kind' 'all' )
		matches: #( #( 0 #( 8 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixRejectedFallbackPrefilter010 [

	self
		check: 'regression/reverse-suffix-rejected-fallback-prefilter-010'
		patterns: #( '(?:ab|c)*c' )
		on: 'cabac'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixRequiredClassSeparator010 [

	self
		check: 'regression/reverse-suffix-required-class-separator-010'
		patterns: #( '\w+\s+Holmes' )
		on: 'abcHolmes xyz Holmes'
		options: #( )
		matches: #( #( 0 #( 10 20 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixRequiredClassSeparator020 [

	self
		check: 'regression/reverse-suffix-required-class-separator-020'
		patterns: #( '(?:.abc)?a+b+c' )
		on: 'xabcabc'
		options: #( )
		matches: #( #( 0 #( 0 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixStartOfMatchFailure010 [

	self
		check: 'regression/reverse-suffix-start-of-match-failure-010'
		patterns: #( '.abb|b' )
		on: 'zabb'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixStartOfMatchFailure011 [

	self
		check: 'regression/reverse-suffix-start-of-match-failure-011'
		patterns: #( '.bb|b' )
		on: 'zabb'
		options: #( )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixStartOfMatchFailure012 [

	self
		check: 'regression/reverse-suffix-start-of-match-failure-012'
		patterns: #( '.abb|b' )
		on: 'zzzabbz'
		options: #( )
		matches: #( #( 0 #( 2 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixStartOfMatchFailure020 [

	self
		check: 'regression/reverse-suffix-start-of-match-failure-020'
		patterns: #( '\s+\w+bb|b' )
		on: ' zabb'
		options: #( )
		matches: #( #( 0 #( 0 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixStartOfMatchFailure030 [

	self
		check: 'regression/reverse-suffix-start-of-match-failure-030'
		patterns: #( '(?:[a-wyz]{3}|[a-wyz]).b' )
		on: 'xaaabb'
		options: #( )
		matches: #( #( 0 #( 1 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixStartOfMatchFailure040 [

	self
		check: 'regression/reverse-suffix-start-of-match-failure-040'
		patterns: #( '(?:[ac-z]{2}b[ac-z])?[ac-z]b' )
		on: '!aabaab'
		options: #( )
		matches: #( #( 0 #( 1 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testReverseSuffixStartOfMatchFailure050 [

	self
		check: 'regression/reverse-suffix-start-of-match-failure-050'
		patterns: #( '(?:[a-z]cb|c)[a-z]*b' )
		on: '!acbzb'
		options: #( )
		matches: #( #( 0 #( 1 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testRuffWhitespaceAroundKeywords [

	self
		check: 'regression/ruff-whitespace-around-keywords'
		patterns: #( '^(a|ab)$' )
		on: 'ab'
		options: #( #anchored true #unicode false #utf8 true )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testStops [

	self
		check: 'regression/stops'
		patterns: #( '\bs(?:[ab])' )
		on: #[115 228]
		options: #( #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testStopsAscii [

	self
		check: 'regression/stops-ascii'
		patterns: #( '(?-u:\b)s(?:[ab])' )
		on: #[115 228]
		options: #( #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testStrangeAnchorNonCompletePrefix [

	self
		check: 'regression/strange-anchor-non-complete-prefix'
		patterns: #( 'a^{2}' )
		on: ''
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testStrangeAnchorNonCompleteSuffix [

	self
		check: 'regression/strange-anchor-non-complete-suffix'
		patterns: #( '${2}a' )
		on: ''
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testUnicodeCaseLowerNocaseFlag [

	self
		check: 'regression/unicode-case-lower-nocase-flag'
		patterns: #( '(?i)\p{Ll}+' )
		on: 'ΛΘΓΔα'
		options: #( )
		matches: #( #( 0 #( 0 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testUnsortedBinarySearch100 [

	self
		check: 'regression/unsorted-binary-search-100'
		patterns: #( '(?i-u)[a_]+' )
		on: 'A_'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testUnsortedBinarySearch200 [

	self
		check: 'regression/unsorted-binary-search-200'
		patterns: #( '(?i-u)[A_]+' )
		on: 'a_'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryAlone100 [

	self
		check: 'regression/word-boundary-alone-100'
		patterns: #( '\b' )
		on: 'Should this (work?)'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) #( 0 #( 11 11 ) ) #( 0 #( 13 13 ) ) #( 0 #( 17 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryAlone200 [

	self
		check: 'regression/word-boundary-alone-200'
		patterns: #( '\b' )
		on: 'a b c'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryAsciiCapture [

	self
		check: 'regression/word-boundary-ascii-capture'
		patterns: #( '(?:\B)' )
		on: '𨼾'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryAsciiNoCapture [

	self
		check: 'regression/word-boundary-ascii-no-capture'
		patterns: #( '\B' )
		on: '𨼾'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryAsciiStartX [

	self
		check: 'regression/word-boundary-ascii-start-x'
		patterns: #( '(?-u:\b)^(?-u:X)' )
		on: 'X'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryInteractPoorlyWithLiteralOptimizations [

	self
		check: 'regression/word-boundary-interact-poorly-with-literal-optimizations'
		patterns: #( '(?i:(?:\b|_)win(?:32|64|dows)?(?:\b|_))' )
		on: 'ubi-Darwin-x86_64.tar.gz'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryStartX [

	self
		check: 'regression/word-boundary-start-x'
		patterns: #( '(?u:\b)^(?-u:X)' )
		on: 'X'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryWeird [

	self
		check: 'regression/word-boundary-weird'
		patterns: #( '\b..\b' )
		on: 'I have 12, he has 2!'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 7 9 ) ) #( 0 #( 9 11 ) ) #( 0 #( 11 13 ) ) #( 0 #( 17 19 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryWeirdAscii [

	self
		check: 'regression/word-boundary-weird-ascii'
		patterns: #( '\b..\b' )
		on: 'I have 12, he has 2!'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 7 9 ) ) #( 0 #( 9 11 ) ) #( 0 #( 11 13 ) ) #( 0 #( 17 19 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testWordBoundaryWeirdMinimalAscii [

	self
		check: 'regression/word-boundary-weird-minimal-ascii'
		patterns: #( '\b..\b' )
		on: 'az,,b'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 2 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testYOrEndl [

	self
		check: 'regression/y-or-endl'
		patterns: #( '(?i-u:y)|(?m:$)' )
		on: '򴌱'
		options: #( )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegressionTest >> testZeroOrEnd [

	self
		check: 'regression/zero-or-end'
		patterns: #( '(?i-u:\x00)|$' )
		on: '󦠯'
		options: #( )
		matches: #( #( 0 #( 4 4 ) ) )
]
