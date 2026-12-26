"
I hold the cases of `testdata/regex-lite.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustRegexLiteTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testCaseInsensitiveIsAsciiOnly [

	self
		check: 'regex-lite/case-insensitive-is-ascii-only'
		patterns: #( 's' )
		on: 'ſ'
		options: #( #'case-insensitive' true #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testDotAlwaysMatchesCodepoint [

	self
		check: 'regex-lite/dot-always-matches-codepoint'
		patterns: #( '.' )
		on: '💩'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testEmptyNoSplitCodepoint [

	self
		check: 'regex-lite/empty-no-split-codepoint'
		patterns: #( '' )
		on: '💩'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testNegatedClassAlwaysMatchesCodepoint [

	self
		check: 'regex-lite/negated-class-always-matches-codepoint'
		patterns: #( '[^a]' )
		on: '💩'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testPerlClassDecimal [

	self
		check: 'regex-lite/perl-class-decimal'
		patterns: #( '\d' )
		on: '᠕'
		options: #( #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testPerlClassSpace [

	self
		check: 'regex-lite/perl-class-space'
		patterns: #( '\s' )
		on: ' '
		options: #( #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testPerlClassWord [

	self
		check: 'regex-lite/perl-class-word'
		patterns: #( '\w' )
		on: 'δ'
		options: #( #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testWordBoundary [

	self
		check: 'regex-lite/word-boundary'
		patterns: #( '\b' )
		on: 'δ'
		options: #( #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRegexLiteTest >> testWordBoundaryNegated [

	self
		check: 'regex-lite/word-boundary-negated'
		patterns: #( '\B' )
		on: 'δ'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) )
]
