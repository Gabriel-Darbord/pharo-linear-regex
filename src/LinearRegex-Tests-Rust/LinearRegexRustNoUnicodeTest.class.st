"
I hold the cases of `testdata/no-unicode.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustNoUnicodeTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testAnchoredIterEmptyUtf8 [

	self
		check: 'no-unicode/anchored-iter-empty-utf8'
		patterns: #( '' )
		on: 'a☃z'
		options: #( #anchored true #utf8 true )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testCase1 [

	self
		check: 'no-unicode/case1'
		patterns: #( 'a' )
		on: 'A'
		options: #( #'case-insensitive' true #unicode false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testCase2 [

	self
		check: 'no-unicode/case2'
		patterns: #( '[a-z]+' )
		on: 'AaAaA'
		options: #( #'case-insensitive' true #unicode false )
		matches: #( #( 0 #( 0 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testCase3 [

	self
		check: 'no-unicode/case3'
		patterns: #( '[a-z]+' )
		on: 'aAKaA'
		options: #( #'case-insensitive' true )
		matches: #( #( 0 #( 0 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testCase4 [

	self
		check: 'no-unicode/case4'
		patterns: #( '[a-z]+' )
		on: 'aAKaA'
		options: #( #'case-insensitive' true #unicode false )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testDecimalAscii [

	self
		check: 'no-unicode/decimal-ascii'
		patterns: #( '\d+' )
		on: '1२३9'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testDecimalUnicode [

	self
		check: 'no-unicode/decimal-unicode'
		patterns: #( '\d+' )
		on: '1२३9'
		options: #( )
		matches: #( #( 0 #( 0 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testDotstarPrefix1 [

	self
		check: 'no-unicode/dotstar-prefix1'
		patterns: #( 'a' )
		on: #[255 97]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testDotstarPrefix2 [

	self
		check: 'no-unicode/dotstar-prefix2'
		patterns: #( 'a' )
		on: #[255 97]
		options: #( #utf8 false )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testInvalidUtf8Literal1 [

	self
		check: 'no-unicode/invalid-utf8-literal1'
		patterns: #( '\xFF' )
		on: #[255]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testIter1Bytes [

	self
		check: 'no-unicode/iter1-bytes'
		patterns: #( '' )
		on: '☃'
		options: #( #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testIter1Utf8 [

	self
		check: 'no-unicode/iter1-utf8'
		patterns: #( '' )
		on: '☃'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testIter2Bytes [

	self
		check: 'no-unicode/iter2-bytes'
		patterns: #( '' )
		on: #[98 255 114]
		options: #( #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testMixed [

	self
		check: 'no-unicode/mixed'
		patterns: #( '(?:.+)(?-u)(?:.+)' )
		on: #[206 147 206 148 255]
		options: #( #utf8 false )
		matches: #( #( 0 #( 0 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testNegate1 [

	self
		check: 'no-unicode/negate1'
		patterns: #( '[^a]' )
		on: 'δ'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testNegate2 [

	self
		check: 'no-unicode/negate2'
		patterns: #( '[^a]' )
		on: 'δ'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testNullBytes1 [

	self
		check: 'no-unicode/null-bytes1'
		patterns: #( '[^\x00]+\x00' )
		on: #[102 111 111 0]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testSpaceAscii [

	self
		check: 'no-unicode/space-ascii'
		patterns: #( '\s+' )
		on: '  '
		options: #( #unicode false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testSpaceUnicode [

	self
		check: 'no-unicode/space-unicode'
		patterns: #( '\s+' )
		on: '  '
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testUnanchoredInvalidUtf8Match100 [

	self
		check: 'no-unicode/unanchored-invalid-utf8-match-100'
		patterns: #( '[a-z]' )
		on: #[255 97 255]
		options: #( #utf8 false )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testUnanchoredInvalidUtf8Nomatch [

	self
		check: 'no-unicode/unanchored-invalid-utf8-nomatch'
		patterns: #( '^(?s:.)*?[a-z]' )
		on: #[255 97 255]
		options: #( #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testWordAscii [

	self
		check: 'no-unicode/word-ascii'
		patterns: #( '\w+' )
		on: 'aδ'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNoUnicodeTest >> testWordUnicode [

	self
		check: 'no-unicode/word-unicode'
		patterns: #( '\w+' )
		on: 'aδ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]
