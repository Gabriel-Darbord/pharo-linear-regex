"
I hold the cases of `testdata/earliest.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustEarliestTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustEarliestTest >> testIsUngreedy [

	self
		check: 'earliest/is-ungreedy'
		patterns: #( 'a+?' )
		on: 'aaa'
		options: #( #'search-kind' 'earliest' )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEarliestTest >> testLookEndTest [

	self
		check: 'earliest/look-end-test'
		patterns: #( '(abc|a)$' )
		on: 'abc'
		options: #( #'search-kind' 'earliest' )
		matches: #( #( 0 #( 0 3 ) #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEarliestTest >> testLookStartTest [

	self
		check: 'earliest/look-start-test'
		patterns: #( '^(abc|a)' )
		on: 'abc'
		options: #( #'search-kind' 'earliest' )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEarliestTest >> testNoGreedy100 [

	self
		check: 'earliest/no-greedy-100'
		patterns: #( 'a+' )
		on: 'aaa'
		options: #( #'search-kind' 'earliest' )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEarliestTest >> testNoGreedy200 [

	self
		check: 'earliest/no-greedy-200'
		patterns: #( 'abc+' )
		on: 'zzzabccc'
		options: #( #'search-kind' 'earliest' )
		matches: #( #( 0 #( 3 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEarliestTest >> testNoLeftmostFirst100 [

	self
		check: 'earliest/no-leftmost-first-100'
		patterns: #( 'abc|a' )
		on: 'abc'
		options: #( #'search-kind' 'earliest' )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEarliestTest >> testNoLeftmostFirst200 [

	self
		check: 'earliest/no-leftmost-first-200'
		patterns: #( 'aba|a' )
		on: 'aba'
		options: #( #'search-kind' 'earliest' )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 2 3 ) ) )
]
