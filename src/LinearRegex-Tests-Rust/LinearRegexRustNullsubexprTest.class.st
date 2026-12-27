"
I hold the cases of `testdata/fowler/nullsubexpr.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustNullsubexprTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr10 [

	self
		check: 'nullsubexpr/nullsubexpr10'
		patterns: #( '(a*)+' )
		on: 'aaaaaax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr11 [

	self
		check: 'nullsubexpr/nullsubexpr11'
		patterns: #( '(a+)*' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr12 [

	self
		check: 'nullsubexpr/nullsubexpr12'
		patterns: #( '(a+)*' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr13 [

	self
		check: 'nullsubexpr/nullsubexpr13'
		patterns: #( '(a+)*' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr14 [

	self
		check: 'nullsubexpr/nullsubexpr14'
		patterns: #( '(a+)*' )
		on: 'aaaaaax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr15 [

	self
		check: 'nullsubexpr/nullsubexpr15'
		patterns: #( '(a+)+' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr16 [

	self
		check: 'nullsubexpr/nullsubexpr16'
		patterns: #( '(a+)+' )
		on: 'x'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr17 [

	self
		check: 'nullsubexpr/nullsubexpr17'
		patterns: #( '(a+)+' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr18 [

	self
		check: 'nullsubexpr/nullsubexpr18'
		patterns: #( '(a+)+' )
		on: 'aaaaaax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr20 [

	self
		check: 'nullsubexpr/nullsubexpr20'
		patterns: #( '([a]*)*' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr21 [

	self
		check: 'nullsubexpr/nullsubexpr21'
		patterns: #( '([a]*)*' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr22 [

	self
		check: 'nullsubexpr/nullsubexpr22'
		patterns: #( '([a]*)*' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr23 [

	self
		check: 'nullsubexpr/nullsubexpr23'
		patterns: #( '([a]*)*' )
		on: 'aaaaaax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr24 [

	self
		check: 'nullsubexpr/nullsubexpr24'
		patterns: #( '([a]*)+' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr25 [

	self
		check: 'nullsubexpr/nullsubexpr25'
		patterns: #( '([a]*)+' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr26 [

	self
		check: 'nullsubexpr/nullsubexpr26'
		patterns: #( '([a]*)+' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr27 [

	self
		check: 'nullsubexpr/nullsubexpr27'
		patterns: #( '([a]*)+' )
		on: 'aaaaaax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr28 [

	self
		check: 'nullsubexpr/nullsubexpr28'
		patterns: #( '([^b]*)*' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr29 [

	self
		check: 'nullsubexpr/nullsubexpr29'
		patterns: #( '([^b]*)*' )
		on: 'b'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr3 [

	self
		check: 'nullsubexpr/nullsubexpr3'
		patterns: #( '(a*)*' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr30 [

	self
		check: 'nullsubexpr/nullsubexpr30'
		patterns: #( '([^b]*)*' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr31 [

	self
		check: 'nullsubexpr/nullsubexpr31'
		patterns: #( '([^b]*)*' )
		on: 'aaaaaab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr32 [

	self
		check: 'nullsubexpr/nullsubexpr32'
		patterns: #( '([ab]*)*' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr33 [

	self
		check: 'nullsubexpr/nullsubexpr33'
		patterns: #( '([ab]*)*' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr34 [

	self
		check: 'nullsubexpr/nullsubexpr34'
		patterns: #( '([ab]*)*' )
		on: 'ababab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr35 [

	self
		check: 'nullsubexpr/nullsubexpr35'
		patterns: #( '([ab]*)*' )
		on: 'bababa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr36 [

	self
		check: 'nullsubexpr/nullsubexpr36'
		patterns: #( '([ab]*)*' )
		on: 'b'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr37 [

	self
		check: 'nullsubexpr/nullsubexpr37'
		patterns: #( '([ab]*)*' )
		on: 'bbbbbb'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr38 [

	self
		check: 'nullsubexpr/nullsubexpr38'
		patterns: #( '([ab]*)*' )
		on: 'aaaabcde'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 5 ) #( 0 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr39 [

	self
		check: 'nullsubexpr/nullsubexpr39'
		patterns: #( '([^a]*)*' )
		on: 'b'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr4 [

	self
		check: 'nullsubexpr/nullsubexpr4'
		patterns: #( '(a*)*' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr40 [

	self
		check: 'nullsubexpr/nullsubexpr40'
		patterns: #( '([^a]*)*' )
		on: 'bbbbbb'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr41 [

	self
		check: 'nullsubexpr/nullsubexpr41'
		patterns: #( '([^a]*)*' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr42 [

	self
		check: 'nullsubexpr/nullsubexpr42'
		patterns: #( '([^ab]*)*' )
		on: 'ccccxx'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr43 [

	self
		check: 'nullsubexpr/nullsubexpr43'
		patterns: #( '([^ab]*)*' )
		on: 'ababab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr46 [

	self
		check: 'nullsubexpr/nullsubexpr46'
		patterns: #( '((z)+|a)*' )
		on: 'zabcde'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 1 2 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr5 [

	self
		check: 'nullsubexpr/nullsubexpr5'
		patterns: #( '(a*)*' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr6 [

	self
		check: 'nullsubexpr/nullsubexpr6'
		patterns: #( '(a*)*' )
		on: 'aaaaaax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr64 [

	self
		check: 'nullsubexpr/nullsubexpr64'
		patterns: #( '(a*)*(x)' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 0 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr65 [

	self
		check: 'nullsubexpr/nullsubexpr65'
		patterns: #( '(a*)*(x)' )
		on: 'ax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 1 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr66 [

	self
		check: 'nullsubexpr/nullsubexpr66'
		patterns: #( '(a*)*(x)' )
		on: 'axa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 1 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr68 [

	self
		check: 'nullsubexpr/nullsubexpr68'
		patterns: #( '(a*)+(x)' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 0 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr69 [

	self
		check: 'nullsubexpr/nullsubexpr69'
		patterns: #( '(a*)+(x)' )
		on: 'ax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 1 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr7 [

	self
		check: 'nullsubexpr/nullsubexpr7'
		patterns: #( '(a*)+' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr70 [

	self
		check: 'nullsubexpr/nullsubexpr70'
		patterns: #( '(a*)+(x)' )
		on: 'axa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 1 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr72 [

	self
		check: 'nullsubexpr/nullsubexpr72'
		patterns: #( '(a*){2}(x)' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 0 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr73 [

	self
		check: 'nullsubexpr/nullsubexpr73'
		patterns: #( '(a*){2}(x)' )
		on: 'ax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 1 1 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr74 [

	self
		check: 'nullsubexpr/nullsubexpr74'
		patterns: #( '(a*){2}(x)' )
		on: 'axa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 1 1 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr8 [

	self
		check: 'nullsubexpr/nullsubexpr8'
		patterns: #( '(a*)+' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustNullsubexprTest >> testNullsubexpr9 [

	self
		check: 'nullsubexpr/nullsubexpr9'
		patterns: #( '(a*)+' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 6 ) ) )
]
