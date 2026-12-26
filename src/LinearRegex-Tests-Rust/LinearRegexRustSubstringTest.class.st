"
I hold the cases of `testdata/substring.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustSubstringTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustSubstringTest >> testAsciiWordEnd [

	self
		check: 'substring/ascii-word-end'
		patterns: #( '\b[0-9]+\b' )
		on: '123β'
		options: #( #bounds #( 0 3 ) #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSubstringTest >> testAsciiWordStart [

	self
		check: 'substring/ascii-word-start'
		patterns: #( '\b[0-9]+\b' )
		on: 'β123'
		options: #( #bounds #( 2 5 ) #unicode false )
		matches: #( #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSubstringTest >> testUnicodeWordEnd [

	self
		check: 'substring/unicode-word-end'
		patterns: #( '\b[0-9]+\b' )
		on: '123β'
		options: #( #bounds #( 0 3 ) )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustSubstringTest >> testUnicodeWordStart [

	self
		check: 'substring/unicode-word-start'
		patterns: #( '\b[0-9]+\b' )
		on: 'β123'
		options: #( #bounds #( 2 5 ) )
		matches: #( )
]
