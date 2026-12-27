"
I hold the cases of `testdata/bytes.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustBytesTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustBytesTest >> testCaseClassAscii [

	self
		check: 'bytes/case-class-ascii'
		patterns: #( '[a-z]+' )
		on: 'aAKaA'
		options: #( #'case-insensitive' true #unicode false #utf8 false )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testCaseClassSimpleAscii [

	self
		check: 'bytes/case-class-simple-ascii'
		patterns: #( '[a-z]+' )
		on: 'AaAaA'
		options: #( #'case-insensitive' true #unicode false #utf8 false )
		matches: #( #( 0 #( 0 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testCaseClassUnicode [

	self
		check: 'bytes/case-class-unicode'
		patterns: #( '[a-z]+' )
		on: 'aAKaA'
		options: #( #'case-insensitive' true #unicode true #utf8 false )
		matches: #( #( 0 #( 0 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testCaseOneAscii [

	self
		check: 'bytes/case-one-ascii'
		patterns: #( 'a' )
		on: 'A'
		options: #( #'case-insensitive' true #unicode false #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testCaseOneUnicode [

	self
		check: 'bytes/case-one-unicode'
		patterns: #( 'a' )
		on: 'A'
		options: #( #'case-insensitive' true #unicode true #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testDotstarPrefixAscii [

	self
		check: 'bytes/dotstar-prefix-ascii'
		patterns: #( 'a' )
		on: #[255 97]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testDotstarPrefixUnicode [

	self
		check: 'bytes/dotstar-prefix-unicode'
		patterns: #( 'a' )
		on: #[255 97]
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testInvalidUtf8Anchor100 [

	self
		check: 'bytes/invalid-utf8-anchor-100'
		patterns: #( '\xCC?^' )
		on: #[141 35 59 26 164 115 51 5 102 111 111 98 97 114 88 92 15 48 116 228 155 164]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testInvalidUtf8Anchor200 [

	self
		check: 'bytes/invalid-utf8-anchor-200'
		patterns: #( '^\xf7|4\xff\d\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a##########[] d\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a\x8a##########\[] #####\x80\S7|$' )
		on: #[141 35 59 26 164 115 51 5 102 111 111 98 97 114 88 92 15 48 116 228 155 164]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 22 22 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testInvalidUtf8Anchor300 [

	self
		check: 'bytes/invalid-utf8-anchor-300'
		patterns: #( '^|ddp\xff\xffdddddlQd@\x80' )
		on: #[141 35 59 26 164 115 51 5 102 111 111 98 97 114 88 92 15 48 116 228 155 164]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testMixedDot [

	self
		check: 'bytes/mixed-dot'
		patterns: #( '(.+)(?-u)(.+)' )
		on: #[206 147 206 148 255]
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 5 ) #( 0 4 ) #( 4 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testNegateAscii [

	self
		check: 'bytes/negate-ascii'
		patterns: #( '[^a]' )
		on: 'δ'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testNegateUnicode [

	self
		check: 'bytes/negate-unicode'
		patterns: #( '[^a]' )
		on: 'δ'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testNullBytes [

	self
		check: 'bytes/null-bytes'
		patterns: #( '(?P<cstr>[^\x00]+)\x00' )
		on: #[102 111 111 0]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 4 ) #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testPerlDecimalAscii [

	self
		check: 'bytes/perl-decimal-ascii'
		patterns: #( '\d+' )
		on: '1२३9'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testPerlDecimalUnicode [

	self
		check: 'bytes/perl-decimal-unicode'
		patterns: #( '\d+' )
		on: '1२३9'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testPerlWhitespaceAscii [

	self
		check: 'bytes/perl-whitespace-ascii'
		patterns: #( '\s+' )
		on: '  '
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testPerlWhitespaceUnicode [

	self
		check: 'bytes/perl-whitespace-unicode'
		patterns: #( '\s+' )
		on: '  '
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testPerlWordAscii [

	self
		check: 'bytes/perl-word-ascii'
		patterns: #( '\w+' )
		on: 'aδ'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testPerlWordUnicode [

	self
		check: 'bytes/perl-word-unicode'
		patterns: #( '\w+' )
		on: 'aδ'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testWordBoundaryAscii [

	self
		check: 'bytes/word-boundary-ascii'
		patterns: #( ' \b' )
		on: ' δ'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testWordBoundaryAscii100 [

	self
		check: 'bytes/word-boundary-ascii-100'
		patterns: #( '\Bx\B' )
		on: 'áxβ'
		options: #( #unicode false #utf8 false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testWordBoundaryAscii200 [

	self
		check: 'bytes/word-boundary-ascii-200'
		patterns: #( '\B' )
		on: '0񾽞'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testWordBoundaryAsciiNot [

	self
		check: 'bytes/word-boundary-ascii-not'
		patterns: #( ' \B' )
		on: ' δ'
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testWordBoundaryUnicode [

	self
		check: 'bytes/word-boundary-unicode'
		patterns: #( ' \b' )
		on: ' δ'
		options: #( #unicode true #utf8 false )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBytesTest >> testWordBoundaryUnicodeNot [

	self
		check: 'bytes/word-boundary-unicode-not'
		patterns: #( ' \B' )
		on: ' δ'
		options: #( #unicode true #utf8 false )
		matches: #( )
]
