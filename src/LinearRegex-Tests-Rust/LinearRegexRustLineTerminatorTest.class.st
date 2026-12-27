"
I hold the cases of `testdata/line-terminator.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustLineTerminatorTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testCarriage [

	self
		check: 'line-terminator/carriage'
		patterns: #( '(?m)^[a-z]+' )
		on: #[65 66 67 13 97 98 99]
		options: #( #bounds #( 4 7 ) #'line-terminator' '\r' )
		matches: #( #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testDotChangesWithLineTerminator [

	self
		check: 'line-terminator/dot-changes-with-line-terminator'
		patterns: #( '.' )
		on: #[0 10]
		options: #( #'line-terminator' '\x00' )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testNonAscii [

	self
		check: 'line-terminator/non-ascii'
		patterns: #( '(?m)^[a-z]+$' )
		on: #[255 97 98 99 255]
		options: #( #'line-terminator' '\xFF' #utf8 false )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testNonWordByte [

	self
		check: 'line-terminator/non-word-byte'
		patterns: #( '(?m)^[a-z]+$' )
		on: '%abc%'
		options: #( #'line-terminator' '%' )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testNotLineFeed [

	self
		check: 'line-terminator/not-line-feed'
		patterns: #( '(?m)^[a-z]+$' )
		on: #[10 97 98 99 10]
		options: #( #'line-terminator' '\x00' )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testNotWordBoundaryAt [

	self
		check: 'line-terminator/not-word-boundary-at'
		patterns: #( '(?m)^\B[a-z]+\B$' )
		on: 'ZabcZ'
		options: #( #anchored true #bounds #( 1 4 ) #'line-terminator' 'Z' )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testNul [

	self
		check: 'line-terminator/nul'
		patterns: #( '(?m)^[a-z]+$' )
		on: #[0 97 98 99 0]
		options: #( #'line-terminator' '\x00' )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testWordBoundary [

	self
		check: 'line-terminator/word-boundary'
		patterns: #( '(?m)^\b[a-z]+\b$' )
		on: 'ZabcZ'
		options: #( #'line-terminator' 'Z' )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testWordBoundaryAt [

	self
		check: 'line-terminator/word-boundary-at'
		patterns: #( '(?m)^\b[a-z]+\b$' )
		on: 'ZabcZ'
		options: #( #anchored true #bounds #( 1 4 ) #'line-terminator' 'Z' )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustLineTerminatorTest >> testWordByte [

	self
		check: 'line-terminator/word-byte'
		patterns: #( '(?m)^[a-z]+$' )
		on: 'ZabcZ'
		options: #( #'line-terminator' 'Z' )
		matches: #( #( 0 #( 1 4 ) ) )
]
