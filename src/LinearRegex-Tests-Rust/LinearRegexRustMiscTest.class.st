"
I hold the cases of `testdata/misc.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustMiscTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustMiscTest >> testAnchorStartEndLine [

	self
		check: 'misc/anchor-start-end-line'
		patterns: #( '(?m)^bar$' )
		on: #[102 111 111 10 98 97 114 10 98 97 122]
		options: #( )
		matches: #( #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testAsciiLiteral [

	self
		check: 'misc/ascii-literal'
		patterns: #( 'a' )
		on: 'a'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testAsciiLiteralAnchored [

	self
		check: 'misc/ascii-literal-anchored'
		patterns: #( 'a' )
		on: 'a'
		options: #( #anchored true )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testAsciiLiteralAnchoredNot [

	self
		check: 'misc/ascii-literal-anchored-not'
		patterns: #( 'a' )
		on: 'z'
		options: #( #anchored true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testAsciiLiteralNot [

	self
		check: 'misc/ascii-literal-not'
		patterns: #( 'a' )
		on: 'z'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testOneLiteralEdge [

	self
		check: 'misc/one-literal-edge'
		patterns: #( 'abc' )
		on: 'xxxxxab'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testPrefixLiteralMatch [

	self
		check: 'misc/prefix-literal-match'
		patterns: #( '^abc' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testPrefixLiteralMatchAscii [

	self
		check: 'misc/prefix-literal-match-ascii'
		patterns: #( '^abc' )
		on: 'abc'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testPrefixLiteralNoMatch [

	self
		check: 'misc/prefix-literal-no-match'
		patterns: #( '^abc' )
		on: 'zabc'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testSuffix100 [

	self
		check: 'misc/suffix-100'
		patterns: #( '.*abcd' )
		on: 'abcd'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testSuffix200 [

	self
		check: 'misc/suffix-200'
		patterns: #( '.*(?:abcd)+' )
		on: 'abcd'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testSuffix300 [

	self
		check: 'misc/suffix-300'
		patterns: #( '.*(?:abcd)+' )
		on: 'abcdabcd'
		options: #( )
		matches: #( #( 0 #( 0 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testSuffix400 [

	self
		check: 'misc/suffix-400'
		patterns: #( '.*(?:abcd)+' )
		on: 'abcdxabcd'
		options: #( )
		matches: #( #( 0 #( 0 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testSuffix500 [

	self
		check: 'misc/suffix-500'
		patterns: #( '.*x(?:abcd)+' )
		on: 'abcdxabcd'
		options: #( )
		matches: #( #( 0 #( 0 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testSuffix600 [

	self
		check: 'misc/suffix-600'
		patterns: #( '[^abcd]*x(?:abcd)+' )
		on: 'abcdxabcd'
		options: #( )
		matches: #( #( 0 #( 4 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMiscTest >> testTerminates [

	self
		check: 'misc/terminates'
		patterns: #( 'a$' )
		on: 'a'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]
