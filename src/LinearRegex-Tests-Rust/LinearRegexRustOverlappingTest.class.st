"
I hold the cases of `testdata/overlapping.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustOverlappingTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testAltAll100 [

	self
		check: 'overlapping/alt-all-100'
		patterns: #( 'abc|a' )
		on: 'zzabcazzaabc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 2 3 ) ) #( 0 #( 2 5 ) ) #( 0 #( 5 6 ) ) #( 0 #( 8 9 ) ) #( 0 #( 9 10 ) ) #( 0 #( 9 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testAltLeftmostFirst100 [

	self
		check: 'overlapping/alt-leftmost-first-100'
		patterns: #( 'abc|a' )
		on: 'zzabcazzaabc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 2 3 ) ) #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testEmpty000 [

	self
		check: 'overlapping/empty-000'
		patterns: #( '' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testEmptyAlt000 [

	self
		check: 'overlapping/empty-alt-000'
		patterns: #( '|b' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testEmptyAlt010 [

	self
		check: 'overlapping/empty-alt-010'
		patterns: #( 'b|' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testGreedyDotstarMatchesEverything100 [

	self
		check: 'overlapping/greedy-dotstar-matches-everything-100'
		patterns: #( '.*' )
		on: 'zzz'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 0 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testIter1Bytes [

	self
		check: 'overlapping/iter1-bytes'
		patterns: #( '' )
		on: '☃'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testIter1IncompleteUtf8 [

	self
		check: 'overlapping/iter1-incomplete-utf8'
		patterns: #( '' )
		on: #[226 152]
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testIter1Utf8 [

	self
		check: 'overlapping/iter1-utf8'
		patterns: #( '' )
		on: '☃'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionPlusAll100 [

	self
		check: 'overlapping/repetition-plus-all-100'
		patterns: #( 'a+' )
		on: 'aaa'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionPlusAll110 [

	self
		check: 'overlapping/repetition-plus-all-110'
		patterns: #( '☃+' )
		on: '☃☃☃'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 3 6 ) ) #( 0 #( 0 6 ) ) #( 0 #( 6 9 ) ) #( 0 #( 3 9 ) ) #( 0 #( 0 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionPlusAll200 [

	self
		check: 'overlapping/repetition-plus-all-200'
		patterns: #( '(abc)+' )
		on: 'zzabcabczzabc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 2 5 ) #( 2 5 ) ) #( 0 #( 5 8 ) #( 5 8 ) ) #( 0 #( 2 8 ) #( 5 8 ) ) #( 0 #( 10 13 ) #( 10 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionPlusLeftmostFirst100 [

	self
		check: 'overlapping/repetition-plus-leftmost-first-100'
		patterns: #( 'a+' )
		on: 'aaa'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionPlusLeftmostFirst110 [

	self
		check: 'overlapping/repetition-plus-leftmost-first-110'
		patterns: #( '☃+' )
		on: '☃☃☃'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 3 6 ) ) #( 0 #( 0 6 ) ) #( 0 #( 6 9 ) ) #( 0 #( 3 9 ) ) #( 0 #( 0 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionPlusLeftmostFirst200 [

	self
		check: 'overlapping/repetition-plus-leftmost-first-200'
		patterns: #( '(abc)+' )
		on: 'zzabcabczzabc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 2 5 ) #( 2 5 ) ) #( 0 #( 5 8 ) #( 5 8 ) ) #( 0 #( 2 8 ) #( 5 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionStarAll100 [

	self
		check: 'overlapping/repetition-star-all-100'
		patterns: #( 'a*' )
		on: 'aaa'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 0 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionStarAll200 [

	self
		check: 'overlapping/repetition-star-all-200'
		patterns: #( '(abc)*' )
		on: 'zzabcabczzabc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) nil ) #( 0 #( 1 1 ) nil ) #( 0 #( 2 2 ) nil ) #( 0 #( 3 3 ) nil ) #( 0 #( 4 4 ) nil ) #( 0 #( 5 5 ) nil ) #( 0 #( 2 5 ) #( 2 5 ) ) #( 0 #( 6 6 ) nil ) #( 0 #( 7 7 ) nil ) #( 0 #( 8 8 ) nil ) #( 0 #( 5 8 ) #( 5 8 ) ) #( 0 #( 2 8 ) #( 5 8 ) ) #( 0 #( 9 9 ) nil ) #( 0 #( 10 10 ) nil ) #( 0 #( 11 11 ) nil ) #( 0 #( 12 12 ) nil ) #( 0 #( 13 13 ) nil ) #( 0 #( 10 13 ) #( 10 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionStarLeftmostFirst100 [

	self
		check: 'overlapping/repetition-star-leftmost-first-100'
		patterns: #( 'a*' )
		on: 'aaa'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 0 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testRepetitionStarLeftmostFirst200 [

	self
		check: 'overlapping/repetition-star-leftmost-first-200'
		patterns: #( '(abc)*' )
		on: 'zzabcabczzabc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testScratch [

	self
		check: 'overlapping/scratch'
		patterns: #( 'sam' 'samwise' )
		on: 'samwise'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testStartEndRepAll [

	self
		check: 'overlapping/start-end-rep-all'
		patterns: #( '(^$)*' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) nil ) #( 0 #( 1 1 ) nil ) #( 0 #( 2 2 ) nil ) #( 0 #( 3 3 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testStartEndRepLeftmostFirst [

	self
		check: 'overlapping/start-end-rep-leftmost-first'
		patterns: #( '(^$)*' )
		on: 'abc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustOverlappingTest >> testUngreedyDotstarMatchesEverything100 [

	self
		check: 'overlapping/ungreedy-dotstar-matches-everything-100'
		patterns: #( '.*?' )
		on: 'zzz'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 0 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) )
]
