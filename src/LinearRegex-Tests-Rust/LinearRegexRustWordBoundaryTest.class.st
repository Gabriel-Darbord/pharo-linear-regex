"
I hold the cases of `testdata/word-boundary.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustWordBoundaryTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testAltWithAssertionRepetition [

	self
		check: 'word-boundary/alt-with-assertion-repetition'
		patterns: #( '(?:\b|%)+' )
		on: 'z%'
		options: #( #anchored true #bounds #( 1 2 ) )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb1 [

	self
		check: 'word-boundary/nb1'
		patterns: #( '\Bfoo\B' )
		on: 'n foo xfoox that'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 7 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb10 [

	self
		check: 'word-boundary/nb10'
		patterns: #( '\B' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb11 [

	self
		check: 'word-boundary/nb11'
		patterns: #( '\B(?:foo|bar|[A-Z])' )
		on: 'foo'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb12 [

	self
		check: 'word-boundary/nb12'
		patterns: #( '\B(?:foo|bar|[A-Z])\B' )
		on: 'xXy'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb13 [

	self
		check: 'word-boundary/nb13'
		patterns: #( '\B(?:foo|bar|[A-Z])\B' )
		on: 'XY'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb14 [

	self
		check: 'word-boundary/nb14'
		patterns: #( '\B(?:foo|bar|[A-Z])\B' )
		on: 'XYZ'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb15 [

	self
		check: 'word-boundary/nb15'
		patterns: #( '\B(?:foo|bar|[A-Z])\B' )
		on: 'abara'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb16 [

	self
		check: 'word-boundary/nb16'
		patterns: #( '\B(?:foo|bar|[A-Z])\B' )
		on: 'xfoo_'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb17 [

	self
		check: 'word-boundary/nb17'
		patterns: #( '\B(?:foo|bar|[A-Z])\B' )
		on: #[120 102 111 111 10]
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb18 [

	self
		check: 'word-boundary/nb18'
		patterns: #( '\B(?:foo|bar|[A-Z])\B' )
		on: 'foo bar vNX'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 9 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb19 [

	self
		check: 'word-boundary/nb19'
		patterns: #( '\B(?:fo|foo)\B' )
		on: 'xfoo'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb2 [

	self
		check: 'word-boundary/nb2'
		patterns: #( 'a\B' )
		on: 'faoa x'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb20 [

	self
		check: 'word-boundary/nb20'
		patterns: #( '\B(?:foo|fo)\B' )
		on: 'xfooo'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb21 [

	self
		check: 'word-boundary/nb21'
		patterns: #( '\B\B' )
		on: ''
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb22 [

	self
		check: 'word-boundary/nb22'
		patterns: #( '\B\B' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb23 [

	self
		check: 'word-boundary/nb23'
		patterns: #( '\B$' )
		on: ''
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb24 [

	self
		check: 'word-boundary/nb24'
		patterns: #( '\B$' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb25 [

	self
		check: 'word-boundary/nb25'
		patterns: #( '\B$' )
		on: 'y x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb26 [

	self
		check: 'word-boundary/nb26'
		patterns: #( '\B.$' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb27 [

	self
		check: 'word-boundary/nb27'
		patterns: #( '^\B(?:fo|foo)\B' )
		on: 'fo'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb28 [

	self
		check: 'word-boundary/nb28'
		patterns: #( '^\B(?:fo|foo)\B' )
		on: 'fo'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb29 [

	self
		check: 'word-boundary/nb29'
		patterns: #( '^\B' )
		on: ''
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb3 [

	self
		check: 'word-boundary/nb3'
		patterns: #( '\Bbar' )
		on: 'bar x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb30 [

	self
		check: 'word-boundary/nb30'
		patterns: #( '^\B' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb31 [

	self
		check: 'word-boundary/nb31'
		patterns: #( '^\B\B' )
		on: ''
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb32 [

	self
		check: 'word-boundary/nb32'
		patterns: #( '^\B\B' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb33 [

	self
		check: 'word-boundary/nb33'
		patterns: #( '^\B$' )
		on: ''
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb34 [

	self
		check: 'word-boundary/nb34'
		patterns: #( '^\B$' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb35 [

	self
		check: 'word-boundary/nb35'
		patterns: #( '^\B.$' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb36 [

	self
		check: 'word-boundary/nb36'
		patterns: #( '^\B.\B$' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb37 [

	self
		check: 'word-boundary/nb37'
		patterns: #( '^^^^^\B$$$$$' )
		on: ''
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb38 [

	self
		check: 'word-boundary/nb38'
		patterns: #( '^^^^^\B.$$$$$' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb39 [

	self
		check: 'word-boundary/nb39'
		patterns: #( '^^^^^\B$$$$$' )
		on: 'x'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb4 [

	self
		check: 'word-boundary/nb4'
		patterns: #( '\Bbar' )
		on: #[102 111 111 10 98 97 114 32 120]
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb5 [

	self
		check: 'word-boundary/nb5'
		patterns: #( 'bar\B' )
		on: 'foobar'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb6 [

	self
		check: 'word-boundary/nb6'
		patterns: #( 'bar\B' )
		on: #[102 111 111 98 97 114 10 120 120 120]
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb7 [

	self
		check: 'word-boundary/nb7'
		patterns: #( '(?:foo|bar|[A-Z])\B' )
		on: 'foox'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb8 [

	self
		check: 'word-boundary/nb8'
		patterns: #( '(?:foo|bar|[A-Z])\B' )
		on: #[102 111 111 10]
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testNb9 [

	self
		check: 'word-boundary/nb9'
		patterns: #( '\B' )
		on: ''
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode1 [

	self
		check: 'word-boundary/unicode1'
		patterns: #( '\bx\b' )
		on: '«x'
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode1OnlyAscii [

	self
		check: 'word-boundary/unicode1-only-ascii'
		patterns: #( '\bx\b' )
		on: '«x'
		options: #( #unicode false )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode2 [

	self
		check: 'word-boundary/unicode2'
		patterns: #( '\bx\b' )
		on: 'x»'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode2OnlyAscii [

	self
		check: 'word-boundary/unicode2-only-ascii'
		patterns: #( '\bx\b' )
		on: 'x»'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode3 [

	self
		check: 'word-boundary/unicode3'
		patterns: #( '\bx\b' )
		on: 'áxβ'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode3OnlyAscii [

	self
		check: 'word-boundary/unicode3-only-ascii'
		patterns: #( '\bx\b' )
		on: 'áxβ'
		options: #( #unicode false )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode4 [

	self
		check: 'word-boundary/unicode4'
		patterns: #( '\Bx\B' )
		on: 'áxβ'
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode4OnlyAscii [

	self
		check: 'word-boundary/unicode4-only-ascii'
		patterns: #( '\Bx\B' )
		on: 'áxβ'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode5 [

	self
		check: 'word-boundary/unicode5'
		patterns: #( '\b' )
		on: '0񾽞'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode5Not [

	self
		check: 'word-boundary/unicode5-not'
		patterns: #( '\B' )
		on: '0񾽞'
		options: #( )
		matches: #( #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode5NotNoutf8 [

	self
		check: 'word-boundary/unicode5-not-noutf8'
		patterns: #( '\B' )
		on: #[48 255 255 255 255]
		options: #( #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode5NotNoutf8OnlyAscii [

	self
		check: 'word-boundary/unicode5-not-noutf8-only-ascii'
		patterns: #( '\B' )
		on: #[48 255 255 255 255]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode5NotOnlyAscii [

	self
		check: 'word-boundary/unicode5-not-only-ascii'
		patterns: #( '\B' )
		on: '0񾽞'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode5Noutf8 [

	self
		check: 'word-boundary/unicode5-noutf8'
		patterns: #( '\b' )
		on: #[48 255 255 255 255]
		options: #( #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode5Noutf8OnlyAscii [

	self
		check: 'word-boundary/unicode5-noutf8-only-ascii'
		patterns: #( '\b' )
		on: #[48 255 255 255 255]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode5OnlyAscii [

	self
		check: 'word-boundary/unicode5-only-ascii'
		patterns: #( '\b' )
		on: '0񾽞'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode6 [

	self
		check: 'word-boundary/unicode6'
		patterns: #( '\b[0-9]+\b' )
		on: 'foo 123 bar 456 quux 789'
		options: #( )
		matches: #( #( 0 #( 4 7 ) ) #( 0 #( 12 15 ) ) #( 0 #( 21 24 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode7 [

	self
		check: 'word-boundary/unicode7'
		patterns: #( '\b[0-9]+\b' )
		on: 'foo 123 bar a456 quux 789'
		options: #( )
		matches: #( #( 0 #( 4 7 ) ) #( 0 #( 22 25 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testUnicode8 [

	self
		check: 'word-boundary/unicode8'
		patterns: #( '\b[0-9]+\b' )
		on: 'foo 123 bar 456a quux 789'
		options: #( )
		matches: #( #( 0 #( 4 7 ) ) #( 0 #( 22 25 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb1 [

	self
		check: 'word-boundary/wb1'
		patterns: #( '\b' )
		on: ''
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb10 [

	self
		check: 'word-boundary/wb10'
		patterns: #( '\bbar' )
		on: #[102 111 111 10 98 97 114 32 120]
		options: #( #unicode false )
		matches: #( #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb11 [

	self
		check: 'word-boundary/wb11'
		patterns: #( 'bar\b' )
		on: 'foobar'
		options: #( #unicode false )
		matches: #( #( 0 #( 3 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb12 [

	self
		check: 'word-boundary/wb12'
		patterns: #( 'bar\b' )
		on: #[102 111 111 98 97 114 10 120 120 120]
		options: #( #unicode false )
		matches: #( #( 0 #( 3 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb13 [

	self
		check: 'word-boundary/wb13'
		patterns: #( '(?:foo|bar|[A-Z])\b' )
		on: 'foo'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb14 [

	self
		check: 'word-boundary/wb14'
		patterns: #( '(?:foo|bar|[A-Z])\b' )
		on: #[102 111 111 10]
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb15 [

	self
		check: 'word-boundary/wb15'
		patterns: #( '\b(?:foo|bar|[A-Z])' )
		on: 'foo'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb16 [

	self
		check: 'word-boundary/wb16'
		patterns: #( '\b(?:foo|bar|[A-Z])\b' )
		on: 'X'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb17 [

	self
		check: 'word-boundary/wb17'
		patterns: #( '\b(?:foo|bar|[A-Z])\b' )
		on: 'XY'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb18 [

	self
		check: 'word-boundary/wb18'
		patterns: #( '\b(?:foo|bar|[A-Z])\b' )
		on: 'bar'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb19 [

	self
		check: 'word-boundary/wb19'
		patterns: #( '\b(?:foo|bar|[A-Z])\b' )
		on: 'foo'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb2 [

	self
		check: 'word-boundary/wb2'
		patterns: #( '\b' )
		on: 'a'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb20 [

	self
		check: 'word-boundary/wb20'
		patterns: #( '\b(?:foo|bar|[A-Z])\b' )
		on: #[102 111 111 10]
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb21 [

	self
		check: 'word-boundary/wb21'
		patterns: #( '\b(?:foo|bar|[A-Z])\b' )
		on: 'ffoo bbar N x'
		options: #( #unicode false )
		matches: #( #( 0 #( 10 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb22 [

	self
		check: 'word-boundary/wb22'
		patterns: #( '\b(?:fo|foo)\b' )
		on: 'fo'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb23 [

	self
		check: 'word-boundary/wb23'
		patterns: #( '\b(?:fo|foo)\b' )
		on: 'foo'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb24 [

	self
		check: 'word-boundary/wb24'
		patterns: #( '\b\b' )
		on: ''
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb25 [

	self
		check: 'word-boundary/wb25'
		patterns: #( '\b\b' )
		on: 'a'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb26 [

	self
		check: 'word-boundary/wb26'
		patterns: #( '\b$' )
		on: ''
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb27 [

	self
		check: 'word-boundary/wb27'
		patterns: #( '\b$' )
		on: 'x'
		options: #( #unicode false )
		matches: #( #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb28 [

	self
		check: 'word-boundary/wb28'
		patterns: #( '\b$' )
		on: 'y x'
		options: #( #unicode false )
		matches: #( #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb29 [

	self
		check: 'word-boundary/wb29'
		patterns: #( '(?-u:\b).$' )
		on: 'x'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb3 [

	self
		check: 'word-boundary/wb3'
		patterns: #( '\b' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb30 [

	self
		check: 'word-boundary/wb30'
		patterns: #( '^\b(?:fo|foo)\b' )
		on: 'fo'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb31 [

	self
		check: 'word-boundary/wb31'
		patterns: #( '^\b(?:fo|foo)\b' )
		on: 'foo'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb32 [

	self
		check: 'word-boundary/wb32'
		patterns: #( '^\b$' )
		on: ''
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb33 [

	self
		check: 'word-boundary/wb33'
		patterns: #( '^\b$' )
		on: 'x'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb34 [

	self
		check: 'word-boundary/wb34'
		patterns: #( '^(?-u:\b).$' )
		on: 'x'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb35 [

	self
		check: 'word-boundary/wb35'
		patterns: #( '^(?-u:\b).(?-u:\b)$' )
		on: 'x'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb36 [

	self
		check: 'word-boundary/wb36'
		patterns: #( '^^^^^\b$$$$$' )
		on: ''
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb37 [

	self
		check: 'word-boundary/wb37'
		patterns: #( '^^^^^(?-u:\b).$$$$$' )
		on: 'x'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb38 [

	self
		check: 'word-boundary/wb38'
		patterns: #( '^^^^^\b$$$$$' )
		on: 'x'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb39 [

	self
		check: 'word-boundary/wb39'
		patterns: #( '^^^^^(?-u:\b\b\b).(?-u:\b\b\b)$$$$$' )
		on: 'x'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb4 [

	self
		check: 'word-boundary/wb4'
		patterns: #( '^\b' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb40 [

	self
		check: 'word-boundary/wb40'
		patterns: #( '(?-u:\b).+(?-u:\b)' )
		on: '$$abc$$'
		options: #( )
		matches: #( #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb41 [

	self
		check: 'word-boundary/wb41'
		patterns: #( '\b' )
		on: 'a b c'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb42 [

	self
		check: 'word-boundary/wb42'
		patterns: #( '\bfoo\b' )
		on: 'zzz foo zzz'
		options: #( #unicode false )
		matches: #( #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb43 [

	self
		check: 'word-boundary/wb43'
		patterns: #( '\b^' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb44 [

	self
		check: 'word-boundary/wb44'
		patterns: #( '$\b' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb5 [

	self
		check: 'word-boundary/wb5'
		patterns: #( '\b$' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( #( 0 #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb6 [

	self
		check: 'word-boundary/wb6'
		patterns: #( '^\b$' )
		on: 'ab'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb7 [

	self
		check: 'word-boundary/wb7'
		patterns: #( '\bbar\b' )
		on: 'nobar bar foo bar'
		options: #( #unicode false )
		matches: #( #( 0 #( 6 9 ) ) #( 0 #( 14 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb8 [

	self
		check: 'word-boundary/wb8'
		patterns: #( 'a\b' )
		on: 'faoa x'
		options: #( #unicode false )
		matches: #( #( 0 #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustWordBoundaryTest >> testWb9 [

	self
		check: 'word-boundary/wb9'
		patterns: #( '\bbar' )
		on: 'bar x'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 3 ) ) )
]
