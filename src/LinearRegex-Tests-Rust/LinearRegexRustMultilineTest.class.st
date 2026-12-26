"
I hold the cases of `testdata/multiline.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustMultilineTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic1 [

	self
		check: 'multiline/basic1'
		patterns: #( '(?m)^[a-z]+$' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 4 7 ) ) #( 0 #( 8 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic1Crlf [

	self
		check: 'multiline/basic1-crlf'
		patterns: #( '(?Rm)^[a-z]+$' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 4 7 ) ) #( 0 #( 8 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic1CrlfCr [

	self
		check: 'multiline/basic1-crlf-cr'
		patterns: #( '(?Rm)^[a-z]+$' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) #( 0 #( 4 7 ) ) #( 0 #( 8 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic2 [

	self
		check: 'multiline/basic2'
		patterns: #( '(?m)^$' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic2Crlf [

	self
		check: 'multiline/basic2-crlf'
		patterns: #( '(?Rm)^$' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic2CrlfCr [

	self
		check: 'multiline/basic2-crlf-cr'
		patterns: #( '(?Rm)^$' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic3 [

	self
		check: 'multiline/basic3'
		patterns: #( '(?m)^' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) #( 0 #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic3Crlf [

	self
		check: 'multiline/basic3-crlf'
		patterns: #( '(?Rm)^' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) #( 0 #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic3CrlfCr [

	self
		check: 'multiline/basic3-crlf-cr'
		patterns: #( '(?Rm)^' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 4 4 ) ) #( 0 #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic4 [

	self
		check: 'multiline/basic4'
		patterns: #( '(?m)$' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 3 3 ) ) #( 0 #( 7 7 ) ) #( 0 #( 11 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic4Crlf [

	self
		check: 'multiline/basic4-crlf'
		patterns: #( '(?Rm)$' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 3 3 ) ) #( 0 #( 7 7 ) ) #( 0 #( 11 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic4CrlfCr [

	self
		check: 'multiline/basic4-crlf-cr'
		patterns: #( '(?Rm)$' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 3 3 ) ) #( 0 #( 7 7 ) ) #( 0 #( 11 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic5 [

	self
		check: 'multiline/basic5'
		patterns: #( '(?m)^[a-z]' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 4 5 ) ) #( 0 #( 8 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic5Crlf [

	self
		check: 'multiline/basic5-crlf'
		patterns: #( '(?Rm)^[a-z]' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 4 5 ) ) #( 0 #( 8 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic5CrlfCr [

	self
		check: 'multiline/basic5-crlf-cr'
		patterns: #( '(?Rm)^[a-z]' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 4 5 ) ) #( 0 #( 8 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic6 [

	self
		check: 'multiline/basic6'
		patterns: #( '(?m)[a-z]^' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic6Crlf [

	self
		check: 'multiline/basic6-crlf'
		patterns: #( '(?Rm)[a-z]^' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic6CrlfCr [

	self
		check: 'multiline/basic6-crlf-cr'
		patterns: #( '(?Rm)[a-z]^' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic7 [

	self
		check: 'multiline/basic7'
		patterns: #( '(?m)[a-z]$' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) #( 0 #( 6 7 ) ) #( 0 #( 10 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic7Crlf [

	self
		check: 'multiline/basic7-crlf'
		patterns: #( '(?Rm)[a-z]$' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) #( 0 #( 6 7 ) ) #( 0 #( 10 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic7CrlfCr [

	self
		check: 'multiline/basic7-crlf-cr'
		patterns: #( '(?Rm)[a-z]$' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) #( 0 #( 6 7 ) ) #( 0 #( 10 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic8 [

	self
		check: 'multiline/basic8'
		patterns: #( '(?m)$[a-z]' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic8Crlf [

	self
		check: 'multiline/basic8-crlf'
		patterns: #( '(?Rm)$[a-z]' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic8CrlfCr [

	self
		check: 'multiline/basic8-crlf-cr'
		patterns: #( '(?Rm)$[a-z]' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic9 [

	self
		check: 'multiline/basic9'
		patterns: #( '(?m)^$' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testBasic9Crlf [

	self
		check: 'multiline/basic9-crlf'
		patterns: #( '(?Rm)^$' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testMatchLine100 [

	self
		check: 'multiline/match-line-100'
		patterns: #( '(?m)^.+$' )
		on: #[97 97 10 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 22 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testMatchLine100Crlf [

	self
		check: 'multiline/match-line-100-crlf'
		patterns: #( '(?Rm)^.+$' )
		on: #[97 97 10 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 22 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testMatchLine100CrlfCr [

	self
		check: 'multiline/match-line-100-crlf-cr'
		patterns: #( '(?Rm)^.+$' )
		on: #[97 97 13 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 22 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testMatchLine200 [

	self
		check: 'multiline/match-line-200'
		patterns: #( '(?m)^.+$' )
		on: #[97 97 10 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 10]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 22 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testMatchLine200Crlf [

	self
		check: 'multiline/match-line-200-crlf'
		patterns: #( '(?Rm)^.+$' )
		on: #[97 97 10 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 10]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 22 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testMatchLine200CrlfCr [

	self
		check: 'multiline/match-line-200-crlf-cr'
		patterns: #( '(?Rm)^.+$' )
		on: #[97 97 13 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 97 13]
		options: #( #unicode false #utf8 false )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 22 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat1 [

	self
		check: 'multiline/repeat1'
		patterns: #( '(?m)(?:^$)*' )
		on: #[97 10 98 10 99]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat10 [

	self
		check: 'multiline/repeat10'
		patterns: #( '(?m)(?:\n?[a-z]{3}$)*' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat10Crlf [

	self
		check: 'multiline/repeat10-crlf'
		patterns: #( '(?Rm)(?:\n?[a-z]{3}$)*' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat10CrlfCr [

	self
		check: 'multiline/repeat10-crlf-cr'
		patterns: #( '(?Rm)(?:\r?[a-z]{3}$)*' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat10NoMulti [

	self
		check: 'multiline/repeat10-no-multi'
		patterns: #( '(?:\n?[a-z]{3}$)*' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat10NoMultiCrlf [

	self
		check: 'multiline/repeat10-no-multi-crlf'
		patterns: #( '(?R)(?:\n?[a-z]{3}$)*' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat10NoMultiCrlfCr [

	self
		check: 'multiline/repeat10-no-multi-crlf-cr'
		patterns: #( '(?R)(?:\r?[a-z]{3}$)*' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat11 [

	self
		check: 'multiline/repeat11'
		patterns: #( '(?m)^*' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat11Crlf [

	self
		check: 'multiline/repeat11-crlf'
		patterns: #( '(?Rm)^*' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat11CrlfCr [

	self
		check: 'multiline/repeat11-crlf-cr'
		patterns: #( '(?Rm)^*' )
		on: #[13 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat11NoMulti [

	self
		check: 'multiline/repeat11-no-multi'
		patterns: #( '^*' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat11NoMultiCrlf [

	self
		check: 'multiline/repeat11-no-multi-crlf'
		patterns: #( '(?R)^*' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat11NoMultiCrlfCr [

	self
		check: 'multiline/repeat11-no-multi-crlf-cr'
		patterns: #( '(?R)^*' )
		on: #[13 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat12 [

	self
		check: 'multiline/repeat12'
		patterns: #( '(?m)^+' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat12Crlf [

	self
		check: 'multiline/repeat12-crlf'
		patterns: #( '(?Rm)^+' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat12CrlfCr [

	self
		check: 'multiline/repeat12-crlf-cr'
		patterns: #( '(?Rm)^+' )
		on: #[13 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat12NoMulti [

	self
		check: 'multiline/repeat12-no-multi'
		patterns: #( '^+' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat12NoMultiCrlf [

	self
		check: 'multiline/repeat12-no-multi-crlf'
		patterns: #( '(?R)^+' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat12NoMultiCrlfCr [

	self
		check: 'multiline/repeat12-no-multi-crlf-cr'
		patterns: #( '(?R)^+' )
		on: #[13 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat13 [

	self
		check: 'multiline/repeat13'
		patterns: #( '(?m)$*' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat13Crlf [

	self
		check: 'multiline/repeat13-crlf'
		patterns: #( '(?Rm)$*' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat13CrlfCr [

	self
		check: 'multiline/repeat13-crlf-cr'
		patterns: #( '(?Rm)$*' )
		on: #[13 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat13NoMulti [

	self
		check: 'multiline/repeat13-no-multi'
		patterns: #( '$*' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat13NoMultiCrlf [

	self
		check: 'multiline/repeat13-no-multi-crlf'
		patterns: #( '(?R)$*' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat13NoMultiCrlfCr [

	self
		check: 'multiline/repeat13-no-multi-crlf-cr'
		patterns: #( '(?R)$*' )
		on: #[13 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat14 [

	self
		check: 'multiline/repeat14'
		patterns: #( '(?m)$+' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat14Crlf [

	self
		check: 'multiline/repeat14-crlf'
		patterns: #( '(?Rm)$+' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat14CrlfCr [

	self
		check: 'multiline/repeat14-crlf-cr'
		patterns: #( '(?Rm)$+' )
		on: #[13 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat14NoMulti [

	self
		check: 'multiline/repeat14-no-multi'
		patterns: #( '$+' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat14NoMultiCrlf [

	self
		check: 'multiline/repeat14-no-multi-crlf'
		patterns: #( '(?R)$+' )
		on: #[10 97 97 10]
		options: #( )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat14NoMultiCrlfCr [

	self
		check: 'multiline/repeat14-no-multi-crlf-cr'
		patterns: #( '(?R)$+' )
		on: #[13 97 97 13]
		options: #( )
		matches: #( #( 0 #( 4 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat15 [

	self
		check: 'multiline/repeat15'
		patterns: #( '(?m)(?:$\n)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat15Crlf [

	self
		check: 'multiline/repeat15-crlf'
		patterns: #( '(?Rm)(?:$\n)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat15CrlfCr [

	self
		check: 'multiline/repeat15-crlf-cr'
		patterns: #( '(?Rm)(?:$\r)+' )
		on: #[13 13 97 97 97 13 13]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat15NoMulti [

	self
		check: 'multiline/repeat15-no-multi'
		patterns: #( '(?:$\n)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat15NoMultiCrlf [

	self
		check: 'multiline/repeat15-no-multi-crlf'
		patterns: #( '(?R)(?:$\n)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat15NoMultiCrlfCr [

	self
		check: 'multiline/repeat15-no-multi-crlf-cr'
		patterns: #( '(?R)(?:$\r)+' )
		on: #[13 13 97 97 97 13 13]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat16 [

	self
		check: 'multiline/repeat16'
		patterns: #( '(?m)(?:$\n)*' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat16Crlf [

	self
		check: 'multiline/repeat16-crlf'
		patterns: #( '(?Rm)(?:$\n)*' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat16CrlfCr [

	self
		check: 'multiline/repeat16-crlf-cr'
		patterns: #( '(?Rm)(?:$\r)*' )
		on: #[13 13 97 97 97 13 13]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat16NoMulti [

	self
		check: 'multiline/repeat16-no-multi'
		patterns: #( '(?:$\n)*' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat16NoMultiCrlf [

	self
		check: 'multiline/repeat16-no-multi-crlf'
		patterns: #( '(?R)(?:$\n)*' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat16NoMultiCrlfCr [

	self
		check: 'multiline/repeat16-no-multi-crlf-cr'
		patterns: #( '(?R)(?:$\r)*' )
		on: #[13 13 97 97 97 13 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat17 [

	self
		check: 'multiline/repeat17'
		patterns: #( '(?m)(?:$\n^)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat17Crlf [

	self
		check: 'multiline/repeat17-crlf'
		patterns: #( '(?Rm)(?:$\n^)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat17CrlfCr [

	self
		check: 'multiline/repeat17-crlf-cr'
		patterns: #( '(?Rm)(?:$\r^)+' )
		on: #[13 13 97 97 97 13 13]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) #( 0 #( 5 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat17NoMulti [

	self
		check: 'multiline/repeat17-no-multi'
		patterns: #( '(?:$\n^)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat17NoMultiCrlf [

	self
		check: 'multiline/repeat17-no-multi-crlf'
		patterns: #( '(?R)(?:$\n^)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat17NoMultiCrlfCr [

	self
		check: 'multiline/repeat17-no-multi-crlf-cr'
		patterns: #( '(?R)(?:$\r^)+' )
		on: #[13 13 97 97 97 13 13]
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat18 [

	self
		check: 'multiline/repeat18'
		patterns: #( '(?m)(?:^|$)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat18Crlf [

	self
		check: 'multiline/repeat18-crlf'
		patterns: #( '(?Rm)(?:^|$)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat18CrlfCr [

	self
		check: 'multiline/repeat18-crlf-cr'
		patterns: #( '(?Rm)(?:^|$)+' )
		on: #[13 13 97 97 97 13 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat18NoMulti [

	self
		check: 'multiline/repeat18-no-multi'
		patterns: #( '(?:^|$)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat18NoMultiCrlf [

	self
		check: 'multiline/repeat18-no-multi-crlf'
		patterns: #( '(?R)(?:^|$)+' )
		on: #[10 10 97 97 97 10 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat18NoMultiCrlfCr [

	self
		check: 'multiline/repeat18-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^|$)+' )
		on: #[13 13 97 97 97 13 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 7 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat1Crlf [

	self
		check: 'multiline/repeat1-crlf'
		patterns: #( '(?Rm)(?:^$)*' )
		on: #[97 10 98 10 99]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat1CrlfCr [

	self
		check: 'multiline/repeat1-crlf-cr'
		patterns: #( '(?Rm)(?:^$)*' )
		on: #[97 13 98 13 99]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat1NoMulti [

	self
		check: 'multiline/repeat1-no-multi'
		patterns: #( '(?:^$)*' )
		on: #[97 10 98 10 99]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat1NoMultiCrlf [

	self
		check: 'multiline/repeat1-no-multi-crlf'
		patterns: #( '(?R)(?:^$)*' )
		on: #[97 10 98 10 99]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat1NoMultiCrlfCr [

	self
		check: 'multiline/repeat1-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^$)*' )
		on: #[97 13 98 13 99]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat2 [

	self
		check: 'multiline/repeat2'
		patterns: #( '(?m)(?:^|a)+' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat2Crlf [

	self
		check: 'multiline/repeat2-crlf'
		patterns: #( '(?Rm)(?:^|a)+' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat2CrlfCr [

	self
		check: 'multiline/repeat2-crlf-cr'
		patterns: #( '(?Rm)(?:^|a)+' )
		on: #[97 13 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat2NoMulti [

	self
		check: 'multiline/repeat2-no-multi'
		patterns: #( '(?:^|a)+' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat2NoMultiCrlf [

	self
		check: 'multiline/repeat2-no-multi-crlf'
		patterns: #( '(?R)(?:^|a)+' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat2NoMultiCrlfCr [

	self
		check: 'multiline/repeat2-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^|a)+' )
		on: #[97 13 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat3 [

	self
		check: 'multiline/repeat3'
		patterns: #( '(?m)(?:^|a)*' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat3Crlf [

	self
		check: 'multiline/repeat3-crlf'
		patterns: #( '(?Rm)(?:^|a)*' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat3CrlfCr [

	self
		check: 'multiline/repeat3-crlf-cr'
		patterns: #( '(?Rm)(?:^|a)*' )
		on: #[97 13 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat3NoMulti [

	self
		check: 'multiline/repeat3-no-multi'
		patterns: #( '(?:^|a)*' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat3NoMultiCrlf [

	self
		check: 'multiline/repeat3-no-multi-crlf'
		patterns: #( '(?R)(?:^|a)*' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat3NoMultiCrlfCr [

	self
		check: 'multiline/repeat3-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^|a)*' )
		on: #[97 13 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat4 [

	self
		check: 'multiline/repeat4'
		patterns: #( '(?m)(?:^|a+)' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat4Crlf [

	self
		check: 'multiline/repeat4-crlf'
		patterns: #( '(?Rm)(?:^|a+)' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat4CrlfCr [

	self
		check: 'multiline/repeat4-crlf-cr'
		patterns: #( '(?Rm)(?:^|a+)' )
		on: #[97 13 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat4NoMulti [

	self
		check: 'multiline/repeat4-no-multi'
		patterns: #( '(?:^|a+)' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat4NoMultiCrlf [

	self
		check: 'multiline/repeat4-no-multi-crlf'
		patterns: #( '(?R)(?:^|a+)' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat4NoMultiCrlfCr [

	self
		check: 'multiline/repeat4-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^|a+)' )
		on: #[97 13 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat5 [

	self
		check: 'multiline/repeat5'
		patterns: #( '(?m)(?:^|a*)' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat5Crlf [

	self
		check: 'multiline/repeat5-crlf'
		patterns: #( '(?Rm)(?:^|a*)' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat5CrlfCr [

	self
		check: 'multiline/repeat5-crlf-cr'
		patterns: #( '(?Rm)(?:^|a*)' )
		on: #[97 13 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat5NoMulti [

	self
		check: 'multiline/repeat5-no-multi'
		patterns: #( '(?:^|a*)' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat5NoMultiCrlf [

	self
		check: 'multiline/repeat5-no-multi-crlf'
		patterns: #( '(?R)(?:^|a*)' )
		on: #[97 10 97 97 97 10]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat5NoMultiCrlfCr [

	self
		check: 'multiline/repeat5-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^|a*)' )
		on: #[97 13 97 97 97 13]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 5 ) ) #( 0 #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat6 [

	self
		check: 'multiline/repeat6'
		patterns: #( '(?m)(?:^[a-z])+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 4 5 ) ) #( 0 #( 8 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat6Crlf [

	self
		check: 'multiline/repeat6-crlf'
		patterns: #( '(?Rm)(?:^[a-z])+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 4 5 ) ) #( 0 #( 8 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat6CrlfCr [

	self
		check: 'multiline/repeat6-crlf-cr'
		patterns: #( '(?Rm)(?:^[a-z])+' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) #( 0 #( 4 5 ) ) #( 0 #( 8 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat6NoMulti [

	self
		check: 'multiline/repeat6-no-multi'
		patterns: #( '(?:^[a-z])+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat6NoMultiCrlf [

	self
		check: 'multiline/repeat6-no-multi-crlf'
		patterns: #( '(?R)(?:^[a-z])+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat6NoMultiCrlfCr [

	self
		check: 'multiline/repeat6-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^[a-z])+' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat7 [

	self
		check: 'multiline/repeat7'
		patterns: #( '(?m)(?:^[a-z]{3}\n?)+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat7Crlf [

	self
		check: 'multiline/repeat7-crlf'
		patterns: #( '(?Rm)(?:^[a-z]{3}\n?)+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat7CrlfCr [

	self
		check: 'multiline/repeat7-crlf-cr'
		patterns: #( '(?Rm)(?:^[a-z]{3}\r?)+' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat7NoMulti [

	self
		check: 'multiline/repeat7-no-multi'
		patterns: #( '(?:^[a-z]{3}\n?)+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat7NoMultiCrlf [

	self
		check: 'multiline/repeat7-no-multi-crlf'
		patterns: #( '(?R)(?:^[a-z]{3}\n?)+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat7NoMultiCrlfCr [

	self
		check: 'multiline/repeat7-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^[a-z]{3}\r?)+' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat8 [

	self
		check: 'multiline/repeat8'
		patterns: #( '(?m)(?:^[a-z]{3}\n?)*' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat8Crlf [

	self
		check: 'multiline/repeat8-crlf'
		patterns: #( '(?Rm)(?:^[a-z]{3}\n?)*' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat8CrlfCr [

	self
		check: 'multiline/repeat8-crlf-cr'
		patterns: #( '(?Rm)(?:^[a-z]{3}\r?)*' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat8NoMulti [

	self
		check: 'multiline/repeat8-no-multi'
		patterns: #( '(?:^[a-z]{3}\n?)*' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) #( 0 #( 8 8 ) ) #( 0 #( 9 9 ) ) #( 0 #( 10 10 ) ) #( 0 #( 11 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat8NoMultiCrlf [

	self
		check: 'multiline/repeat8-no-multi-crlf'
		patterns: #( '(?R)(?:^[a-z]{3}\n?)*' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) #( 0 #( 8 8 ) ) #( 0 #( 9 9 ) ) #( 0 #( 10 10 ) ) #( 0 #( 11 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat8NoMultiCrlfCr [

	self
		check: 'multiline/repeat8-no-multi-crlf-cr'
		patterns: #( '(?R)(?:^[a-z]{3}\r?)*' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) #( 0 #( 5 5 ) ) #( 0 #( 6 6 ) ) #( 0 #( 7 7 ) ) #( 0 #( 8 8 ) ) #( 0 #( 9 9 ) ) #( 0 #( 10 10 ) ) #( 0 #( 11 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat9 [

	self
		check: 'multiline/repeat9'
		patterns: #( '(?m)(?:\n?[a-z]{3}$)+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat9Crlf [

	self
		check: 'multiline/repeat9-crlf'
		patterns: #( '(?Rm)(?:\n?[a-z]{3}$)+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat9CrlfCr [

	self
		check: 'multiline/repeat9-crlf-cr'
		patterns: #( '(?Rm)(?:\r?[a-z]{3}$)+' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 0 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat9NoMulti [

	self
		check: 'multiline/repeat9-no-multi'
		patterns: #( '(?:\n?[a-z]{3}$)+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 7 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat9NoMultiCrlf [

	self
		check: 'multiline/repeat9-no-multi-crlf'
		patterns: #( '(?R)(?:\n?[a-z]{3}$)+' )
		on: #[97 98 99 10 100 101 102 10 120 121 122]
		options: #( )
		matches: #( #( 0 #( 7 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustMultilineTest >> testRepeat9NoMultiCrlfCr [

	self
		check: 'multiline/repeat9-no-multi-crlf-cr'
		patterns: #( '(?R)(?:\r?[a-z]{3}$)+' )
		on: #[97 98 99 13 100 101 102 13 120 121 122]
		options: #( )
		matches: #( #( 0 #( 7 11 ) ) )
]
