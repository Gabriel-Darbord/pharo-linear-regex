"
I hold the cases of `testdata/crlf.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustCrlfTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testBasic [

	self
		check: 'crlf/basic'
		patterns: #( '(?mR)^[a-z]+$' )
		on: #[97 98 99 13 10 100 101 102 13 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 5 8 ) ) #( 0 #( 10 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testDotNoCrlf [

	self
		check: 'crlf/dot-no-crlf'
		patterns: #( '(?R).' )
		on: #[13 10 13 10 13 10]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testEndNoSplit [

	self
		check: 'crlf/end-no-split'
		patterns: #( '(?mR)$' )
		on: #[97 98 99 13 10 100 101 102 13 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 3 3 ) ) #( 0 #( 8 8 ) ) #( 0 #( 13 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testEndNoSplitAdjacent [

	self
		check: 'crlf/end-no-split-adjacent'
		patterns: #( '(?mR)$' )
		on: #[13 10 13 10 13 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 4 4 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testEndNoSplitAdjacentCr [

	self
		check: 'crlf/end-no-split-adjacent-cr'
		patterns: #( '(?mR)$' )
		on: #[13 13 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testEndNoSplitAdjacentLf [

	self
		check: 'crlf/end-no-split-adjacent-lf'
		patterns: #( '(?mR)$' )
		on: #[10 10 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testOnepassWrongCrlfAnchored [

	self
		check: 'crlf/onepass-wrong-crlf-anchored'
		patterns: #( '(?Rm:.$)' )
		on: #[90 90 13]
		options: #( #anchored true #bounds #( 1 3 ) )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testOnepassWrongCrlfWithCapture [

	self
		check: 'crlf/onepass-wrong-crlf-with-capture'
		patterns: #( '(?Rm:().$)' )
		on: #[90 90 13]
		options: #( )
		matches: #( #( 0 #( 1 2 ) #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testStartEndBeforeAfter [

	self
		check: 'crlf/start-end-before-after'
		patterns: #( '(?mR)^$' )
		on: #[13 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testStartEndEmpty [

	self
		check: 'crlf/start-end-empty'
		patterns: #( '(?mR)^$' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testStartEndNonEmpty [

	self
		check: 'crlf/start-end-non-empty'
		patterns: #( '(?mR)^$' )
		on: #[97 98 99 13 10 100 101 102 13 10 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testStartNoSplit [

	self
		check: 'crlf/start-no-split'
		patterns: #( '(?mR)^' )
		on: #[97 98 99 13 10 100 101 102 13 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 5 5 ) ) #( 0 #( 10 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testStartNoSplitAdjacent [

	self
		check: 'crlf/start-no-split-adjacent'
		patterns: #( '(?mR)^' )
		on: #[13 10 13 10 13 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 4 4 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testStartNoSplitAdjacentCr [

	self
		check: 'crlf/start-no-split-adjacent-cr'
		patterns: #( '(?mR)^' )
		on: #[13 13 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrlfTest >> testStartNoSplitAdjacentLf [

	self
		check: 'crlf/start-no-split-adjacent-lf'
		patterns: #( '(?mR)^' )
		on: #[10 10 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]
