"
I hold the cases of `testdata/expensive.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustExpensiveTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustExpensiveTest >> testBacktrackBlowVisitedCapacity [

	self
		check: 'expensive/backtrack-blow-visited-capacity'
		patterns: #( '\pL{50}' )
		on: 'abcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyZZ'
		options: #( )
		matches: #( #( 0 #( 0 50 ) ) #( 0 #( 50 100 ) ) #( 0 #( 100 150 ) ) )
]

{ #category : 'tests' }
LinearRegexRustExpensiveTest >> testRegressionManyRepeatNoStackOverflow [

	self
		check: 'expensive/regression-many-repeat-no-stack-overflow'
		patterns: #( '^.{1,2500}' )
		on: 'a'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]
