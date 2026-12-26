"
I hold the cases of `testdata/flags.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustFlagsTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test1 [

	self
		check: 'flags/1'
		patterns: #( '(?i)abc' )
		on: 'ABC'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test10 [

	self
		check: 'flags/10'
		patterns: #( '(?U)(?-U)a+' )
		on: 'aa'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test11 [

	self
		check: 'flags/11'
		patterns: #( '(?m)(?:^\d+$\n?)+' )
		on: #[49 50 51 10 52 53 54 10 55 56 57]
		options: #( #unicode false )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test2 [

	self
		check: 'flags/2'
		patterns: #( '(?i)a(?-i)bc' )
		on: 'Abc'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test3 [

	self
		check: 'flags/3'
		patterns: #( '(?i)a(?-i)bc' )
		on: 'ABC'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test4 [

	self
		check: 'flags/4'
		patterns: #( '(?is)a.' )
		on: #[65 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test5 [

	self
		check: 'flags/5'
		patterns: #( '(?is)a.(?-is)a.' )
		on: #[65 10 97 98]
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test6 [

	self
		check: 'flags/6'
		patterns: #( '(?is)a.(?-is)a.' )
		on: #[65 10 97 10]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test7 [

	self
		check: 'flags/7'
		patterns: #( '(?is)a.(?-is:a.)?' )
		on: #[65 10 97 10]
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test8 [

	self
		check: 'flags/8'
		patterns: #( '(?U)a+' )
		on: 'aa'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustFlagsTest >> test9 [

	self
		check: 'flags/9'
		patterns: #( '(?U)a+?' )
		on: 'aa'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]
