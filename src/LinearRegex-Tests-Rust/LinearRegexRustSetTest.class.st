"
I hold the cases of `testdata/set.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustSetTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic10 [

	self
		check: 'set/basic10'
		patterns: #( 'a' 'a' )
		on: 'a'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 1 ) ) #( 1 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic100 [

	self
		check: 'set/basic100'
		patterns: #( '.*?' 'a' )
		on: 'zzza'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 0 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 3 4 ) ) #( 0 #( 2 4 ) ) #( 0 #( 1 4 ) ) #( 0 #( 0 4 ) ) #( 1 #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic101 [

	self
		check: 'set/basic101'
		patterns: #( '.*' 'a' )
		on: 'zzza'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 0 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 3 4 ) ) #( 0 #( 2 4 ) ) #( 0 #( 1 4 ) ) #( 0 #( 0 4 ) ) #( 1 #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic102 [

	self
		check: 'set/basic102'
		patterns: #( '.*' 'a' )
		on: 'zzz'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 0 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 1 2 ) ) #( 0 #( 0 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 2 3 ) ) #( 0 #( 1 3 ) ) #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic10LeftmostFirst [

	self
		check: 'set/basic10-leftmost-first'
		patterns: #( 'a' 'a' )
		on: 'a'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic110 [

	self
		check: 'set/basic110'
		patterns: #( '\ba\b' )
		on: 'hello a bye'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 6 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic111 [

	self
		check: 'set/basic111'
		patterns: #( '\ba\b' '\be\b' )
		on: 'hello a bye e'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 6 7 ) ) #( 1 #( 12 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic120 [

	self
		check: 'set/basic120'
		patterns: #( 'a' )
		on: 'a'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic121 [

	self
		check: 'set/basic121'
		patterns: #( '.*a' )
		on: 'a'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic122 [

	self
		check: 'set/basic122'
		patterns: #( '.*a' 'β' )
		on: 'β'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic130 [

	self
		check: 'set/basic130'
		patterns: #( 'ab' 'b' )
		on: 'ba'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic20 [

	self
		check: 'set/basic20'
		patterns: #( 'a' 'a' )
		on: 'ba'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 1 2 ) ) #( 1 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic30 [

	self
		check: 'set/basic30'
		patterns: #( 'a' 'b' )
		on: 'a'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic40 [

	self
		check: 'set/basic40'
		patterns: #( 'a' 'b' )
		on: 'b'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic50 [

	self
		check: 'set/basic50'
		patterns: #( 'a|b' 'b|a' )
		on: 'b'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 1 ) ) #( 1 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic60 [

	self
		check: 'set/basic60'
		patterns: #( 'foo' 'oo' )
		on: 'foo'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 3 ) ) #( 1 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic60LeftmostFirst [

	self
		check: 'set/basic60-leftmost-first'
		patterns: #( 'foo' 'oo' )
		on: 'foo'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic61 [

	self
		check: 'set/basic61'
		patterns: #( 'oo' 'foo' )
		on: 'foo'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 3 ) ) #( 0 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic61LeftmostFirst [

	self
		check: 'set/basic61-leftmost-first'
		patterns: #( 'oo' 'foo' )
		on: 'foo'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 1 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic70 [

	self
		check: 'set/basic70'
		patterns: #( 'abcd' 'bcd' 'cd' 'd' )
		on: 'abcd'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 4 ) ) #( 1 #( 1 4 ) ) #( 2 #( 2 4 ) ) #( 3 #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic71 [

	self
		check: 'set/basic71'
		patterns: #( 'bcd' 'cd' 'd' 'abcd' )
		on: 'abcd'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 3 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic80 [

	self
		check: 'set/basic80'
		patterns: #( '^foo' 'bar$' )
		on: 'foo'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic81 [

	self
		check: 'set/basic81'
		patterns: #( '^foo' 'bar$' )
		on: 'foo bar'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 3 ) ) #( 1 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic82 [

	self
		check: 'set/basic82'
		patterns: #( '^foo' 'bar$' )
		on: 'bar'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic90 [

	self
		check: 'set/basic90'
		patterns: #( '[a-z]+$' 'foo' )
		on: '01234 foo'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 8 9 ) ) #( 0 #( 7 9 ) ) #( 0 #( 6 9 ) ) #( 1 #( 6 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testBasic91 [

	self
		check: 'set/basic91'
		patterns: #( '[a-z]+$' 'foo' )
		on: 'foo 01234'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testCaps010 [

	self
		check: 'set/caps-010'
		patterns: #( '^(\w+) (\w+)$' '^(\S+) (\S+)$' )
		on: 'Bruce Springsteen'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #unicode false #utf8 false )
		matches: #( #( 0 #( 0 17 ) #( 0 5 ) #( 6 17 ) ) #( 1 #( 0 17 ) #( 0 5 ) #( 6 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testCaps020 [

	self
		check: 'set/caps-020'
		patterns: #( '^(\w+) (\w+)$' '^[A-Z](\S+) [A-Z](\S+)$' )
		on: 'Bruce Springsteen'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #unicode false #utf8 false )
		matches: #( #( 0 #( 0 17 ) #( 0 5 ) #( 6 17 ) ) #( 1 #( 0 17 ) #( 1 5 ) #( 7 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testCaps030 [

	self
		check: 'set/caps-030'
		patterns: #( '^(\w+) (\w+)$' '^([A-Z])(\S+) ([A-Z])(\S+)$' )
		on: 'Bruce Springsteen'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' #unicode false #utf8 false )
		matches: #( #( 0 #( 0 17 ) #( 0 5 ) #( 6 17 ) ) #( 1 #( 0 17 ) #( 0 1 ) #( 1 5 ) #( 6 7 ) #( 7 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testCaps110 [

	self
		check: 'set/caps-110'
		patterns: #( '(\w+) (\w+)' '(\S+) (\S+)' )
		on: 'Bruce Springsteen'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' #unicode false #utf8 false )
		matches: #( #( 0 #( 0 17 ) #( 0 5 ) #( 6 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testCaps120 [

	self
		check: 'set/caps-120'
		patterns: #( '(\w+) (\w+)' '(\S+) (\S+)' )
		on: '&ruce $pringsteen'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' #unicode false #utf8 false )
		matches: #( #( 1 #( 0 17 ) #( 0 5 ) #( 6 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testCaps121 [

	self
		check: 'set/caps-121'
		patterns: #( '(\w+) (\w+)' '(\S+) (\S+)' )
		on: '&ruce $pringsteen Foo Bar'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' #unicode false #utf8 false )
		matches: #( #( 1 #( 0 17 ) #( 0 5 ) #( 6 17 ) ) #( 0 #( 18 25 ) #( 18 21 ) #( 22 25 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty10 [

	self
		check: 'set/empty10'
		patterns: #( '' 'a' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 1 #( 0 1 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty10LeftmostFirst [

	self
		check: 'set/empty10-leftmost-first'
		patterns: #( '' 'a' )
		on: 'abc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty11 [

	self
		check: 'set/empty11'
		patterns: #( 'a' '' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 0 ) ) #( 0 #( 0 1 ) ) #( 1 #( 1 1 ) ) #( 1 #( 2 2 ) ) #( 1 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty11LeftmostFirst [

	self
		check: 'set/empty11-leftmost-first'
		patterns: #( 'a' '' )
		on: 'abc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 0 #( 0 1 ) ) #( 1 #( 2 2 ) ) #( 1 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty20 [

	self
		check: 'set/empty20'
		patterns: #( '' 'b' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 1 #( 1 2 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty20LeftmostFirst [

	self
		check: 'set/empty20-leftmost-first'
		patterns: #( '' 'b' )
		on: 'abc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty21 [

	self
		check: 'set/empty21'
		patterns: #( 'b' '' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 0 ) ) #( 1 #( 1 1 ) ) #( 0 #( 1 2 ) ) #( 1 #( 2 2 ) ) #( 1 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty21LeftmostFirst [

	self
		check: 'set/empty21-leftmost-first'
		patterns: #( 'b' '' )
		on: 'abc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 1 #( 0 0 ) ) #( 0 #( 1 2 ) ) #( 1 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty22 [

	self
		check: 'set/empty22'
		patterns: #( '(?:)' 'b' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 1 #( 1 2 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty23 [

	self
		check: 'set/empty23'
		patterns: #( 'b' '(?:)' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 0 ) ) #( 1 #( 1 1 ) ) #( 0 #( 1 2 ) ) #( 1 #( 2 2 ) ) #( 1 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty30 [

	self
		check: 'set/empty30'
		patterns: #( '' 'z' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty30LeftmostFirst [

	self
		check: 'set/empty30-leftmost-first'
		patterns: #( '' 'z' )
		on: 'abc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty31 [

	self
		check: 'set/empty31'
		patterns: #( 'z' '' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 0 0 ) ) #( 1 #( 1 1 ) ) #( 1 #( 2 2 ) ) #( 1 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty31LeftmostFirst [

	self
		check: 'set/empty31-leftmost-first'
		patterns: #( 'z' '' )
		on: 'abc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 1 #( 0 0 ) ) #( 1 #( 1 1 ) ) #( 1 #( 2 2 ) ) #( 1 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty40 [

	self
		check: 'set/empty40'
		patterns: #( 'c(?:)' 'b' )
		on: 'abc'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( #( 1 #( 1 2 ) ) #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testEmpty40LeftmostFirst [

	self
		check: 'set/empty40-leftmost-first'
		patterns: #( 'c(?:)' 'b' )
		on: 'abc'
		options: #( #'match-kind' 'leftmost-first' #'search-kind' 'leftmost' )
		matches: #( #( 1 #( 1 2 ) ) #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testNomatch10 [

	self
		check: 'set/nomatch10'
		patterns: #( 'a' 'a' )
		on: 'b'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testNomatch20 [

	self
		check: 'set/nomatch20'
		patterns: #( '^foo' 'bar$' )
		on: 'bar foo'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testNomatch30 [

	self
		check: 'set/nomatch30'
		patterns: #( )
		on: 'a'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustSetTest >> testNomatch40 [

	self
		check: 'set/nomatch40'
		patterns: #( '^rooted$' '\.log$' )
		on: 'notrooted'
		options: #( #'match-kind' 'all' #'search-kind' 'overlapping' )
		matches: #( )
]
