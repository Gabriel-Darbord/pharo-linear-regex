"
I hold the cases of `testdata/word-boundary-special.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustWordBoundarySpecialTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii010 [

	self
		check: 'word-boundary-special/word-end-ascii-010'
		patterns: #( '\b{end}' )
		on: 'a'
		options: #( #unicode false )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii020 [

	self
		check: 'word-boundary-special/word-end-ascii-020'
		patterns: #( '\b{end}' )
		on: 'a '
		options: #( #unicode false )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii030 [

	self
		check: 'word-boundary-special/word-end-ascii-030'
		patterns: #( '\b{end}' )
		on: ' a '
		options: #( #unicode false )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii040 [

	self
		check: 'word-boundary-special/word-end-ascii-040'
		patterns: #( '\b{end}' )
		on: ''
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii050 [

	self
		check: 'word-boundary-special/word-end-ascii-050'
		patterns: #( '\b{end}' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii060 [

	self
		check: 'word-boundary-special/word-end-ascii-060'
		patterns: #( '\b{end}' )
		on: '𝛃'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii060Bounds [

	self
		check: 'word-boundary-special/word-end-ascii-060-bounds'
		patterns: #( '\b{end}' )
		on: '𝛃'
		options: #( #bounds #( 2 3 ) #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii070 [

	self
		check: 'word-boundary-special/word-end-ascii-070'
		patterns: #( '\b{end}' )
		on: ' 𝛃 '
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii080 [

	self
		check: 'word-boundary-special/word-end-ascii-080'
		patterns: #( '\b{end}' )
		on: '𝛃𐆀'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii090 [

	self
		check: 'word-boundary-special/word-end-ascii-090'
		patterns: #( '\b{end}' )
		on: '𝛃b'
		options: #( #unicode false )
		matches: #( #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndAscii110 [

	self
		check: 'word-boundary-special/word-end-ascii-110'
		patterns: #( '\b{end}' )
		on: 'b𝛃'
		options: #( #unicode false )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii010 [

	self
		check: 'word-boundary-special/word-end-half-ascii-010'
		patterns: #( '\b{end-half}' )
		on: 'a'
		options: #( #unicode false )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii020 [

	self
		check: 'word-boundary-special/word-end-half-ascii-020'
		patterns: #( '\b{end-half}' )
		on: 'a '
		options: #( #unicode false )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii030 [

	self
		check: 'word-boundary-special/word-end-half-ascii-030'
		patterns: #( '\b{end-half}' )
		on: ' a '
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii040 [

	self
		check: 'word-boundary-special/word-end-half-ascii-040'
		patterns: #( '\b{end-half}' )
		on: ''
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii050 [

	self
		check: 'word-boundary-special/word-end-half-ascii-050'
		patterns: #( '\b{end-half}' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii060 [

	self
		check: 'word-boundary-special/word-end-half-ascii-060'
		patterns: #( '\b{end-half}' )
		on: '𝛃'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii060Bounds [

	self
		check: 'word-boundary-special/word-end-half-ascii-060-bounds'
		patterns: #( '\b{end-half}' )
		on: '𝛃'
		options: #( #bounds #( 2 3 ) #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii070 [

	self
		check: 'word-boundary-special/word-end-half-ascii-070'
		patterns: #( '\b{end-half}' )
		on: ' 𝛃 '
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii080 [

	self
		check: 'word-boundary-special/word-end-half-ascii-080'
		patterns: #( '\b{end-half}' )
		on: '𝛃𐆀'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) #( 0 #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii090 [

	self
		check: 'word-boundary-special/word-end-half-ascii-090'
		patterns: #( '\b{end-half}' )
		on: '𝛃b'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfAscii110 [

	self
		check: 'word-boundary-special/word-end-half-ascii-110'
		patterns: #( '\b{end-half}' )
		on: 'b𝛃'
		options: #( #unicode false )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode010 [

	self
		check: 'word-boundary-special/word-end-half-unicode-010'
		patterns: #( '\b{end-half}' )
		on: 'a'
		options: #( #unicode true )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode020 [

	self
		check: 'word-boundary-special/word-end-half-unicode-020'
		patterns: #( '\b{end-half}' )
		on: 'a '
		options: #( #unicode true )
		matches: #( #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode030 [

	self
		check: 'word-boundary-special/word-end-half-unicode-030'
		patterns: #( '\b{end-half}' )
		on: ' a '
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode040 [

	self
		check: 'word-boundary-special/word-end-half-unicode-040'
		patterns: #( '\b{end-half}' )
		on: ''
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode050 [

	self
		check: 'word-boundary-special/word-end-half-unicode-050'
		patterns: #( '\b{end-half}' )
		on: 'ab'
		options: #( #unicode true )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode060 [

	self
		check: 'word-boundary-special/word-end-half-unicode-060'
		patterns: #( '\b{end-half}' )
		on: '𝛃'
		options: #( #unicode true )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode060Bounds [

	self
		check: 'word-boundary-special/word-end-half-unicode-060-bounds'
		patterns: #( '\b{end-half}' )
		on: '𝛃'
		options: #( #bounds #( 2 3 ) #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode070 [

	self
		check: 'word-boundary-special/word-end-half-unicode-070'
		patterns: #( '\b{end-half}' )
		on: ' 𝛃 '
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode080 [

	self
		check: 'word-boundary-special/word-end-half-unicode-080'
		patterns: #( '\b{end-half}' )
		on: '𝛃𐆀'
		options: #( #unicode true )
		matches: #( #( 0 #( 4 4 ) ) #( 0 #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode090 [

	self
		check: 'word-boundary-special/word-end-half-unicode-090'
		patterns: #( '\b{end-half}' )
		on: '𝛃b'
		options: #( #unicode true )
		matches: #( #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndHalfUnicode110 [

	self
		check: 'word-boundary-special/word-end-half-unicode-110'
		patterns: #( '\b{end-half}' )
		on: 'b𝛃'
		options: #( #unicode true )
		matches: #( #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode010 [

	self
		check: 'word-boundary-special/word-end-unicode-010'
		patterns: #( '\b{end}' )
		on: 'a'
		options: #( #unicode true )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode020 [

	self
		check: 'word-boundary-special/word-end-unicode-020'
		patterns: #( '\b{end}' )
		on: 'a '
		options: #( #unicode true )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode030 [

	self
		check: 'word-boundary-special/word-end-unicode-030'
		patterns: #( '\b{end}' )
		on: ' a '
		options: #( #unicode true )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode040 [

	self
		check: 'word-boundary-special/word-end-unicode-040'
		patterns: #( '\b{end}' )
		on: ''
		options: #( #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode050 [

	self
		check: 'word-boundary-special/word-end-unicode-050'
		patterns: #( '\b{end}' )
		on: 'ab'
		options: #( #unicode true )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode060 [

	self
		check: 'word-boundary-special/word-end-unicode-060'
		patterns: #( '\b{end}' )
		on: '𝛃'
		options: #( #unicode true )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode060Bounds [

	self
		check: 'word-boundary-special/word-end-unicode-060-bounds'
		patterns: #( '\b{end}' )
		on: '𝛃'
		options: #( #bounds #( 2 3 ) #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode070 [

	self
		check: 'word-boundary-special/word-end-unicode-070'
		patterns: #( '\b{end}' )
		on: ' 𝛃 '
		options: #( #unicode true )
		matches: #( #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode080 [

	self
		check: 'word-boundary-special/word-end-unicode-080'
		patterns: #( '\b{end}' )
		on: '𝛃𐆀'
		options: #( #unicode true )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode090 [

	self
		check: 'word-boundary-special/word-end-unicode-090'
		patterns: #( '\b{end}' )
		on: '𝛃b'
		options: #( #unicode true )
		matches: #( #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordEndUnicode110 [

	self
		check: 'word-boundary-special/word-end-unicode-110'
		patterns: #( '\b{end}' )
		on: 'b𝛃'
		options: #( #unicode true )
		matches: #( #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii010 [

	self
		check: 'word-boundary-special/word-start-ascii-010'
		patterns: #( '\b{start}' )
		on: 'a'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii020 [

	self
		check: 'word-boundary-special/word-start-ascii-020'
		patterns: #( '\b{start}' )
		on: 'a '
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii030 [

	self
		check: 'word-boundary-special/word-start-ascii-030'
		patterns: #( '\b{start}' )
		on: ' a '
		options: #( #unicode false )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii040 [

	self
		check: 'word-boundary-special/word-start-ascii-040'
		patterns: #( '\b{start}' )
		on: ''
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii050 [

	self
		check: 'word-boundary-special/word-start-ascii-050'
		patterns: #( '\b{start}' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii060 [

	self
		check: 'word-boundary-special/word-start-ascii-060'
		patterns: #( '\b{start}' )
		on: '𝛃'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii060Bounds [

	self
		check: 'word-boundary-special/word-start-ascii-060-bounds'
		patterns: #( '\b{start}' )
		on: '𝛃'
		options: #( #bounds #( 2 3 ) #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii070 [

	self
		check: 'word-boundary-special/word-start-ascii-070'
		patterns: #( '\b{start}' )
		on: ' 𝛃 '
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii080 [

	self
		check: 'word-boundary-special/word-start-ascii-080'
		patterns: #( '\b{start}' )
		on: '𝛃𐆀'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii090 [

	self
		check: 'word-boundary-special/word-start-ascii-090'
		patterns: #( '\b{start}' )
		on: '𝛃b'
		options: #( #unicode false )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartAscii110 [

	self
		check: 'word-boundary-special/word-start-ascii-110'
		patterns: #( '\b{start}' )
		on: 'b𝛃'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii010 [

	self
		check: 'word-boundary-special/word-start-half-ascii-010'
		patterns: #( '\b{start-half}' )
		on: 'a'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii020 [

	self
		check: 'word-boundary-special/word-start-half-ascii-020'
		patterns: #( '\b{start-half}' )
		on: 'a '
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii030 [

	self
		check: 'word-boundary-special/word-start-half-ascii-030'
		patterns: #( '\b{start-half}' )
		on: ' a '
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii040 [

	self
		check: 'word-boundary-special/word-start-half-ascii-040'
		patterns: #( '\b{start-half}' )
		on: ''
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii050 [

	self
		check: 'word-boundary-special/word-start-half-ascii-050'
		patterns: #( '\b{start-half}' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii060 [

	self
		check: 'word-boundary-special/word-start-half-ascii-060'
		patterns: #( '\b{start-half}' )
		on: '𝛃'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii060Bounds [

	self
		check: 'word-boundary-special/word-start-half-ascii-060-bounds'
		patterns: #( '\b{start-half}' )
		on: '𝛃'
		options: #( #bounds #( 2 3 ) #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii060Noutf8 [

	self
		check: 'word-boundary-special/word-start-half-ascii-060-noutf8'
		patterns: #( '\b{start-half}' )
		on: '𝛃'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii070 [

	self
		check: 'word-boundary-special/word-start-half-ascii-070'
		patterns: #( '\b{start-half}' )
		on: ' 𝛃 '
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii080 [

	self
		check: 'word-boundary-special/word-start-half-ascii-080'
		patterns: #( '\b{start-half}' )
		on: '𝛃𐆀'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) #( 0 #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii090 [

	self
		check: 'word-boundary-special/word-start-half-ascii-090'
		patterns: #( '\b{start-half}' )
		on: '𝛃b'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAscii110 [

	self
		check: 'word-boundary-special/word-start-half-ascii-110'
		patterns: #( '\b{start-half}' )
		on: 'b𝛃'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAsciiCarriage [

	self
		check: 'word-boundary-special/word-start-half-ascii-carriage'
		patterns: #( '\b{start-half}[a-z]+' )
		on: #[65 66 67 13 97 98 99]
		options: #( #bounds #( 4 7 ) )
		matches: #( #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAsciiCustomlineterm [

	self
		check: 'word-boundary-special/word-start-half-ascii-customlineterm'
		patterns: #( '\b{start-half}[a-z]+' )
		on: 'ABC!abc'
		options: #( #bounds #( 4 7 ) #'line-terminator' '!' )
		matches: #( #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfAsciiLinefeed [

	self
		check: 'word-boundary-special/word-start-half-ascii-linefeed'
		patterns: #( '\b{start-half}[a-z]+' )
		on: #[65 66 67 10 97 98 99]
		options: #( #bounds #( 4 7 ) )
		matches: #( #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode010 [

	self
		check: 'word-boundary-special/word-start-half-unicode-010'
		patterns: #( '\b{start-half}' )
		on: 'a'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode020 [

	self
		check: 'word-boundary-special/word-start-half-unicode-020'
		patterns: #( '\b{start-half}' )
		on: 'a '
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode030 [

	self
		check: 'word-boundary-special/word-start-half-unicode-030'
		patterns: #( '\b{start-half}' )
		on: ' a '
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode040 [

	self
		check: 'word-boundary-special/word-start-half-unicode-040'
		patterns: #( '\b{start-half}' )
		on: ''
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode050 [

	self
		check: 'word-boundary-special/word-start-half-unicode-050'
		patterns: #( '\b{start-half}' )
		on: 'ab'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode060 [

	self
		check: 'word-boundary-special/word-start-half-unicode-060'
		patterns: #( '\b{start-half}' )
		on: '𝛃'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode060Bounds [

	self
		check: 'word-boundary-special/word-start-half-unicode-060-bounds'
		patterns: #( '\b{start-half}' )
		on: '𝛃'
		options: #( #bounds #( 2 3 ) #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode070 [

	self
		check: 'word-boundary-special/word-start-half-unicode-070'
		patterns: #( '\b{start-half}' )
		on: ' 𝛃 '
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode080 [

	self
		check: 'word-boundary-special/word-start-half-unicode-080'
		patterns: #( '\b{start-half}' )
		on: '𝛃𐆀'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode090 [

	self
		check: 'word-boundary-special/word-start-half-unicode-090'
		patterns: #( '\b{start-half}' )
		on: '𝛃b'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartHalfUnicode110 [

	self
		check: 'word-boundary-special/word-start-half-unicode-110'
		patterns: #( '\b{start-half}' )
		on: 'b𝛃'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode010 [

	self
		check: 'word-boundary-special/word-start-unicode-010'
		patterns: #( '\b{start}' )
		on: 'a'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode020 [

	self
		check: 'word-boundary-special/word-start-unicode-020'
		patterns: #( '\b{start}' )
		on: 'a '
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode030 [

	self
		check: 'word-boundary-special/word-start-unicode-030'
		patterns: #( '\b{start}' )
		on: ' a '
		options: #( #unicode true )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode040 [

	self
		check: 'word-boundary-special/word-start-unicode-040'
		patterns: #( '\b{start}' )
		on: ''
		options: #( #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode050 [

	self
		check: 'word-boundary-special/word-start-unicode-050'
		patterns: #( '\b{start}' )
		on: 'ab'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode060 [

	self
		check: 'word-boundary-special/word-start-unicode-060'
		patterns: #( '\b{start}' )
		on: '𝛃'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode060Bounds [

	self
		check: 'word-boundary-special/word-start-unicode-060-bounds'
		patterns: #( '\b{start}' )
		on: '𝛃'
		options: #( #bounds #( 2 3 ) #unicode true )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode070 [

	self
		check: 'word-boundary-special/word-start-unicode-070'
		patterns: #( '\b{start}' )
		on: ' 𝛃 '
		options: #( #unicode true )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode080 [

	self
		check: 'word-boundary-special/word-start-unicode-080'
		patterns: #( '\b{start}' )
		on: '𝛃𐆀'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode090 [

	self
		check: 'word-boundary-special/word-start-unicode-090'
		patterns: #( '\b{start}' )
		on: '𝛃b'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundarySpecialTest >> testWordStartUnicode110 [

	self
		check: 'word-boundary-special/word-start-unicode-110'
		patterns: #( '\b{start}' )
		on: 'b𝛃'
		options: #( #unicode true )
		matches: #( #( 0 #( 0 0 ) ) )
]
