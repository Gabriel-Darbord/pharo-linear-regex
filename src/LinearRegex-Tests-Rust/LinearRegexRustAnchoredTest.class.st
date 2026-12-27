"
I hold the cases of `testdata/anchored.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustAnchoredTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testGreedy [

	self
		check: 'anchored/greedy'
		patterns: #( '(abc)+' )
		on: 'abcabcabc'
		options: #( #anchored true )
		matches: #( #( 0 #( 0 9 ) #( 6 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testGreedyEarliest [

	self
		check: 'anchored/greedy-earliest'
		patterns: #( '(abc)+' )
		on: 'abcabcabc'
		options: #( #anchored true #'search-kind' 'earliest' )
		matches: #( #( 0 #( 0 3 ) #( 0 3 ) ) #( 0 #( 3 6 ) #( 3 6 ) ) #( 0 #( 6 9 ) #( 6 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testNoMatchAtStart [

	self
		check: 'anchored/no-match-at-start'
		patterns: #( '.c' )
		on: 'abc'
		options: #( #anchored true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testNoMatchAtStartBounds [

	self
		check: 'anchored/no-match-at-start-bounds'
		patterns: #( '.c' )
		on: 'aabc'
		options: #( #anchored true #bounds #( 1 4 ) )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testNoMatchAtStartReverseAnchored [

	self
		check: 'anchored/no-match-at-start-reverse-anchored'
		patterns: #( '.c[a-z]$' )
		on: 'abcz'
		options: #( #anchored true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testNoMatchAtStartReverseAnchoredBounds [

	self
		check: 'anchored/no-match-at-start-reverse-anchored-bounds'
		patterns: #( '.c[a-z]$' )
		on: 'aabcz'
		options: #( #anchored true #bounds #( 1 5 ) )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testNoMatchAtStartReverseInner [

	self
		check: 'anchored/no-match-at-start-reverse-inner'
		patterns: #( '.c[a-z]' )
		on: 'abcz'
		options: #( #anchored true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testNoMatchAtStartReverseInnerBounds [

	self
		check: 'anchored/no-match-at-start-reverse-inner-bounds'
		patterns: #( '.c[a-z]' )
		on: 'aabcz'
		options: #( #anchored true #bounds #( 1 5 ) )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testNongreedy [

	self
		check: 'anchored/nongreedy'
		patterns: #( '(abc)+?' )
		on: 'abcabcabc'
		options: #( #anchored true )
		matches: #( #( 0 #( 0 3 ) #( 0 3 ) ) #( 0 #( 3 6 ) #( 3 6 ) ) #( 0 #( 6 9 ) #( 6 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testNongreedyAll [

	self
		check: 'anchored/nongreedy-all'
		patterns: #( '(abc)+?' )
		on: 'abcabcabc'
		options: #( #anchored true #'match-kind' 'all' )
		matches: #( #( 0 #( 0 9 ) #( 6 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testWordBoundaryNounicode01 [

	self
		check: 'anchored/word-boundary-nounicode-01'
		patterns: #( '\b\w+\b' )
		on: 'abcβ'
		options: #( #anchored true #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustAnchoredTest >> testWordBoundaryUnicode01 [

	self
		check: 'anchored/word-boundary-unicode-01'
		patterns: #( '\b\w+\b' )
		on: 'βββ☃'
		options: #( #anchored true )
		matches: #( #( 0 #( 0 6 ) ) )
]
