"
I hold the cases of `testdata/utf8.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustUtf8Test',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8no [

	self
		check: 'utf8/empty-utf8no'
		patterns: #( '' )
		on: '☃'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noAnchored [

	self
		check: 'utf8/empty-utf8no-anchored'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noAnchoredBounds [

	self
		check: 'utf8/empty-utf8no-anchored-bounds'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 1 3 ) #unicode true #utf8 false )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noAnchoredBoundsOverlapping [

	self
		check: 'utf8/empty-utf8no-anchored-bounds-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 1 3 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 false )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noAnchoredEndbound [

	self
		check: 'utf8/empty-utf8no-anchored-endbound'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 4 4 ) #unicode true #utf8 false )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noAnchoredEndboundOverlapping [

	self
		check: 'utf8/empty-utf8no-anchored-endbound-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 4 4 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 false )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noAnchoredOverlapping [

	self
		check: 'utf8/empty-utf8no-anchored-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noAnchoredStartbound [

	self
		check: 'utf8/empty-utf8no-anchored-startbound'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 1 4 ) #unicode true #utf8 false )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noAnchoredStartboundOverlapping [

	self
		check: 'utf8/empty-utf8no-anchored-startbound-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 1 4 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 false )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noBounds [

	self
		check: 'utf8/empty-utf8no-bounds'
		patterns: #( '' )
		on: '𝛃'
		options: #( #bounds #( 1 3 ) #unicode true #utf8 false )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noBoundsOverlapping [

	self
		check: 'utf8/empty-utf8no-bounds-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #bounds #( 1 3 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 false )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noOverlapping [

	self
		check: 'utf8/empty-utf8no-overlapping'
		patterns: #( '' )
		on: '☃'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noStartbound [

	self
		check: 'utf8/empty-utf8no-startbound'
		patterns: #( '' )
		on: '𝛃'
		options: #( #bounds #( 1 4 ) #unicode true #utf8 false )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8noStartboundOverlapping [

	self
		check: 'utf8/empty-utf8no-startbound-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #bounds #( 1 4 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 false )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yes [

	self
		check: 'utf8/empty-utf8yes'
		patterns: #( '' )
		on: '☃'
		options: #( #unicode true #utf8 true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesAnchored [

	self
		check: 'utf8/empty-utf8yes-anchored'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #unicode true #utf8 true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesAnchoredBounds [

	self
		check: 'utf8/empty-utf8yes-anchored-bounds'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 1 3 ) #unicode true #utf8 true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesAnchoredBoundsOverlapping [

	self
		check: 'utf8/empty-utf8yes-anchored-bounds-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 1 3 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesAnchoredEndbound [

	self
		check: 'utf8/empty-utf8yes-anchored-endbound'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 4 4 ) #unicode true #utf8 true )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesAnchoredEndboundOverlapping [

	self
		check: 'utf8/empty-utf8yes-anchored-endbound-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 4 4 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 true )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesAnchoredOverlapping [

	self
		check: 'utf8/empty-utf8yes-anchored-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesAnchoredStartbound [

	self
		check: 'utf8/empty-utf8yes-anchored-startbound'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 1 4 ) #unicode true #utf8 true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesAnchoredStartboundOverlapping [

	self
		check: 'utf8/empty-utf8yes-anchored-startbound-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #anchored true #bounds #( 1 4 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesBounds [

	self
		check: 'utf8/empty-utf8yes-bounds'
		patterns: #( '' )
		on: '𝛃'
		options: #( #bounds #( 1 3 ) #unicode true #utf8 true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesBoundsOverlapping [

	self
		check: 'utf8/empty-utf8yes-bounds-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #bounds #( 1 3 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesOverlapping [

	self
		check: 'utf8/empty-utf8yes-overlapping'
		patterns: #( '' )
		on: '☃'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesStartbound [

	self
		check: 'utf8/empty-utf8yes-startbound'
		patterns: #( '' )
		on: '𝛃'
		options: #( #bounds #( 1 4 ) #unicode true #utf8 true )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUtf8Test >> testEmptyUtf8yesStartboundOverlapping [

	self
		check: 'utf8/empty-utf8yes-startbound-overlapping'
		patterns: #( '' )
		on: '𝛃'
		options: #( #bounds #( 1 4 ) #'match-kind' 'all' #'search-kind' 'overlapping' #unicode true #utf8 true )
		matches: #( #( 0 #( 4 4 ) ) )
]
