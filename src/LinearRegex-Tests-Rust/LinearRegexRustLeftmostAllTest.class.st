"
I hold the cases of `testdata/leftmost-all.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustLeftmostAllTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustLeftmostAllTest >> testAlt [

	self
		check: 'leftmost-all/alt'
		patterns: #( 'foo|foobar' )
		on: 'foobar'
		options: #( #'match-kind' 'all' #'search-kind' 'leftmost' )
		matches: #( #( 0 #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustLeftmostAllTest >> testDotall [

	self
		check: 'leftmost-all/dotall'
		patterns: #( '(?s:.)' )
		on: 'foobar'
		options: #( #'match-kind' 'all' #'search-kind' 'leftmost' )
		matches: #( #( 0 #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustLeftmostAllTest >> testMulti [

	self
		check: 'leftmost-all/multi'
		patterns: #( 'foo' 'foobar' )
		on: 'foobar'
		options: #( #'match-kind' 'all' #'search-kind' 'leftmost' )
		matches: #( #( 1 #( 0 6 ) ) )
]
