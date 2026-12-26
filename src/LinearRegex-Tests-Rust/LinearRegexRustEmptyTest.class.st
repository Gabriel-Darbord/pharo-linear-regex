"
I hold the cases of `testdata/empty.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustEmptyTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test100 [

	self
		check: 'empty/100'
		patterns: #( '|b' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test110 [

	self
		check: 'empty/110'
		patterns: #( 'b|' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test120 [

	self
		check: 'empty/120'
		patterns: #( '|z' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test130 [

	self
		check: 'empty/130'
		patterns: #( 'z|' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test200 [

	self
		check: 'empty/200'
		patterns: #( '|' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test210 [

	self
		check: 'empty/210'
		patterns: #( '||' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test220 [

	self
		check: 'empty/220'
		patterns: #( '||b' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test230 [

	self
		check: 'empty/230'
		patterns: #( 'b||' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test240 [

	self
		check: 'empty/240'
		patterns: #( '||z' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test300 [

	self
		check: 'empty/300'
		patterns: #( '(?:)|b' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test310 [

	self
		check: 'empty/310'
		patterns: #( 'b|(?:)' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test320 [

	self
		check: 'empty/320'
		patterns: #( '(?:|)' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test330 [

	self
		check: 'empty/330'
		patterns: #( '(?:|)|z' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test400 [

	self
		check: 'empty/400'
		patterns: #( 'a(?:)|b' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test500 [

	self
		check: 'empty/500'
		patterns: #( '' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test510 [

	self
		check: 'empty/510'
		patterns: #( '' )
		on: 'a'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test520 [

	self
		check: 'empty/520'
		patterns: #( '' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test600 [

	self
		check: 'empty/600'
		patterns: #( '(?:|a)*' )
		on: 'aaa'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustEmptyTest >> test610 [

	self
		check: 'empty/610'
		patterns: #( '(?:|a)+' )
		on: 'aaa'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]
