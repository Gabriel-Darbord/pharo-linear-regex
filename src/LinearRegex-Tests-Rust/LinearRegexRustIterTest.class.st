"
I hold the cases of `testdata/iter.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustIterTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustIterTest >> test1 [

	self
		check: 'iter/1'
		patterns: #( 'a' )
		on: 'aaa'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> test2 [

	self
		check: 'iter/2'
		patterns: #( 'a' )
		on: 'aba'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testAnchored1 [

	self
		check: 'iter/anchored1'
		patterns: #( 'a' )
		on: 'a'
		options: #( #anchored true )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testAnchored2 [

	self
		check: 'iter/anchored2'
		patterns: #( 'a' )
		on: 'aa'
		options: #( #anchored true )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testAnchored3 [

	self
		check: 'iter/anchored3'
		patterns: #( 'a' )
		on: 'aaba'
		options: #( #anchored true )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty1 [

	self
		check: 'iter/empty1'
		patterns: #( '' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty10 [

	self
		check: 'iter/empty10'
		patterns: #( '(?:)+|b' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty11 [

	self
		check: 'iter/empty11'
		patterns: #( 'b|(?:)+' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty2 [

	self
		check: 'iter/empty2'
		patterns: #( '' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty3 [

	self
		check: 'iter/empty3'
		patterns: #( '(?:)' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty4 [

	self
		check: 'iter/empty4'
		patterns: #( '(?:)*' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty5 [

	self
		check: 'iter/empty5'
		patterns: #( '(?:)+' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty6 [

	self
		check: 'iter/empty6'
		patterns: #( '(?:)?' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty7 [

	self
		check: 'iter/empty7'
		patterns: #( '(?:)(?:)' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty8 [

	self
		check: 'iter/empty8'
		patterns: #( '(?:)+|z' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testEmpty9 [

	self
		check: 'iter/empty9'
		patterns: #( 'z|(?:)+' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testNonemptyFollowedbyEmpty [

	self
		check: 'iter/nonempty-followedby-empty'
		patterns: #( 'abc|.*?' )
		on: 'abczzz'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testNonemptyFollowedbyOneempty [

	self
		check: 'iter/nonempty-followedby-oneempty'
		patterns: #( 'abc|.*?' )
		on: 'abcz'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testNonemptyFollowedbyOnemixed [

	self
		check: 'iter/nonempty-followedby-onemixed'
		patterns: #( 'abc|.*?' )
		on: 'abczabc'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testNonemptyFollowedbyTwomixed [

	self
		check: 'iter/nonempty-followedby-twomixed'
		patterns: #( 'abc|.*?' )
		on: 'abczzabc'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testStart1 [

	self
		check: 'iter/start1'
		patterns: #( '^a' )
		on: 'a'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustIterTest >> testStart2 [

	self
		check: 'iter/start2'
		patterns: #( '^a' )
		on: 'aa'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]
