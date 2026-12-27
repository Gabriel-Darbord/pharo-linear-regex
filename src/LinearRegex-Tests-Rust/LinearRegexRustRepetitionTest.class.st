"
I hold the cases of `testdata/fowler/repetition.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustRepetitionTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition10 [

	self
		check: 'repetition/repetition10'
		patterns: #( '((..)|(.))' )
		on: ''
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition11 [

	self
		check: 'repetition/repetition11'
		patterns: #( '((..)|(.))((..)|(.))' )
		on: ''
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition12 [

	self
		check: 'repetition/repetition12'
		patterns: #( '((..)|(.))((..)|(.))((..)|(.))' )
		on: ''
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition14 [

	self
		check: 'repetition/repetition14'
		patterns: #( '((..)|(.)){1}' )
		on: ''
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition15 [

	self
		check: 'repetition/repetition15'
		patterns: #( '((..)|(.)){2}' )
		on: ''
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition16 [

	self
		check: 'repetition/repetition16'
		patterns: #( '((..)|(.)){3}' )
		on: ''
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition18 [

	self
		check: 'repetition/repetition18'
		patterns: #( '((..)|(.))*' )
		on: ''
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) nil nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition20 [

	self
		check: 'repetition/repetition20'
		patterns: #( '((..)|(.))' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) nil #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition21 [

	self
		check: 'repetition/repetition21'
		patterns: #( '((..)|(.))((..)|(.))' )
		on: 'a'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition22 [

	self
		check: 'repetition/repetition22'
		patterns: #( '((..)|(.))((..)|(.))((..)|(.))' )
		on: 'a'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition24 [

	self
		check: 'repetition/repetition24'
		patterns: #( '((..)|(.)){1}' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) nil #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition25 [

	self
		check: 'repetition/repetition25'
		patterns: #( '((..)|(.)){2}' )
		on: 'a'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition26 [

	self
		check: 'repetition/repetition26'
		patterns: #( '((..)|(.)){3}' )
		on: 'a'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition28 [

	self
		check: 'repetition/repetition28'
		patterns: #( '((..)|(.))*' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) nil #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition30 [

	self
		check: 'repetition/repetition30'
		patterns: #( '((..)|(.))' )
		on: 'aa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition31 [

	self
		check: 'repetition/repetition31'
		patterns: #( '((..)|(.))((..)|(.))' )
		on: 'aa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 1 ) nil #( 0 1 ) #( 1 2 ) nil #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition32 [

	self
		check: 'repetition/repetition32'
		patterns: #( '((..)|(.))((..)|(.))((..)|(.))' )
		on: 'aa'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition34 [

	self
		check: 'repetition/repetition34'
		patterns: #( '((..)|(.)){1}' )
		on: 'aa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition35 [

	self
		check: 'repetition/repetition35'
		patterns: #( '((..)|(.)){2}' )
		on: 'aa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 1 2 ) nil #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition36 [

	self
		check: 'repetition/repetition36'
		patterns: #( '((..)|(.)){3}' )
		on: 'aa'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition38 [

	self
		check: 'repetition/repetition38'
		patterns: #( '((..)|(.))*' )
		on: 'aa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition40 [

	self
		check: 'repetition/repetition40'
		patterns: #( '((..)|(.))' )
		on: 'aaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition41 [

	self
		check: 'repetition/repetition41'
		patterns: #( '((..)|(.))((..)|(.))' )
		on: 'aaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 2 ) #( 0 2 ) nil #( 2 3 ) nil #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition42 [

	self
		check: 'repetition/repetition42'
		patterns: #( '((..)|(.))((..)|(.))((..)|(.))' )
		on: 'aaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 1 ) nil #( 0 1 ) #( 1 2 ) nil #( 1 2 ) #( 2 3 ) nil #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition44 [

	self
		check: 'repetition/repetition44'
		patterns: #( '((..)|(.)){1}' )
		on: 'aaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition46 [

	self
		check: 'repetition/repetition46'
		patterns: #( '((..)|(.)){2}' )
		on: 'aaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 2 3 ) #( 0 2 ) #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition47 [

	self
		check: 'repetition/repetition47'
		patterns: #( '((..)|(.)){3}' )
		on: 'aaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 2 3 ) nil #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition50 [

	self
		check: 'repetition/repetition50'
		patterns: #( '((..)|(.))*' )
		on: 'aaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 2 3 ) #( 0 2 ) #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition52 [

	self
		check: 'repetition/repetition52'
		patterns: #( '((..)|(.))' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition53 [

	self
		check: 'repetition/repetition53'
		patterns: #( '((..)|(.))((..)|(.))' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 2 ) #( 0 2 ) nil #( 2 4 ) #( 2 4 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition54 [

	self
		check: 'repetition/repetition54'
		patterns: #( '((..)|(.))((..)|(.))((..)|(.))' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 2 ) #( 0 2 ) nil #( 2 3 ) nil #( 2 3 ) #( 3 4 ) nil #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition56 [

	self
		check: 'repetition/repetition56'
		patterns: #( '((..)|(.)){1}' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition57 [

	self
		check: 'repetition/repetition57'
		patterns: #( '((..)|(.)){2}' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 2 4 ) #( 2 4 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition59 [

	self
		check: 'repetition/repetition59'
		patterns: #( '((..)|(.)){3}' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 3 4 ) #( 0 2 ) #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition61 [

	self
		check: 'repetition/repetition61'
		patterns: #( '((..)|(.))*' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 2 4 ) #( 2 4 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition63 [

	self
		check: 'repetition/repetition63'
		patterns: #( '((..)|(.))' )
		on: 'aaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition64 [

	self
		check: 'repetition/repetition64'
		patterns: #( '((..)|(.))((..)|(.))' )
		on: 'aaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 2 ) #( 0 2 ) nil #( 2 4 ) #( 2 4 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition65 [

	self
		check: 'repetition/repetition65'
		patterns: #( '((..)|(.))((..)|(.))((..)|(.))' )
		on: 'aaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 5 ) #( 0 2 ) #( 0 2 ) nil #( 2 4 ) #( 2 4 ) nil #( 4 5 ) nil #( 4 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition67 [

	self
		check: 'repetition/repetition67'
		patterns: #( '((..)|(.)){1}' )
		on: 'aaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition68 [

	self
		check: 'repetition/repetition68'
		patterns: #( '((..)|(.)){2}' )
		on: 'aaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 2 4 ) #( 2 4 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition70 [

	self
		check: 'repetition/repetition70'
		patterns: #( '((..)|(.)){3}' )
		on: 'aaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 5 ) #( 4 5 ) #( 2 4 ) #( 4 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition73 [

	self
		check: 'repetition/repetition73'
		patterns: #( '((..)|(.))*' )
		on: 'aaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 5 ) #( 4 5 ) #( 2 4 ) #( 4 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition75 [

	self
		check: 'repetition/repetition75'
		patterns: #( '((..)|(.))' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition76 [

	self
		check: 'repetition/repetition76'
		patterns: #( '((..)|(.))((..)|(.))' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 2 ) #( 0 2 ) nil #( 2 4 ) #( 2 4 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition77 [

	self
		check: 'repetition/repetition77'
		patterns: #( '((..)|(.))((..)|(.))((..)|(.))' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 0 2 ) #( 0 2 ) nil #( 2 4 ) #( 2 4 ) nil #( 4 6 ) #( 4 6 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition79 [

	self
		check: 'repetition/repetition79'
		patterns: #( '((..)|(.)){1}' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition80 [

	self
		check: 'repetition/repetition80'
		patterns: #( '((..)|(.)){2}' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 2 4 ) #( 2 4 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition81 [

	self
		check: 'repetition/repetition81'
		patterns: #( '((..)|(.)){3}' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 6 ) #( 4 6 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetition83 [

	self
		check: 'repetition/repetition83'
		patterns: #( '((..)|(.))*' )
		on: 'aaaaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 6 ) #( 4 6 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive100 [

	self
		check: 'repetition/repetition-expensive100'
		patterns: #( 'X(.?){0,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive102 [

	self
		check: 'repetition/repetition-expensive102'
		patterns: #( 'X(.?){1,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive104 [

	self
		check: 'repetition/repetition-expensive104'
		patterns: #( 'X(.?){2,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive106 [

	self
		check: 'repetition/repetition-expensive106'
		patterns: #( 'X(.?){3,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive108 [

	self
		check: 'repetition/repetition-expensive108'
		patterns: #( 'X(.?){4,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive110 [

	self
		check: 'repetition/repetition-expensive110'
		patterns: #( 'X(.?){5,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive112 [

	self
		check: 'repetition/repetition-expensive112'
		patterns: #( 'X(.?){6,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive114 [

	self
		check: 'repetition/repetition-expensive114'
		patterns: #( 'X(.?){7,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive115 [

	self
		check: 'repetition/repetition-expensive115'
		patterns: #( 'X(.?){8,8}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive127 [

	self
		check: 'repetition/repetition-expensive127'
		patterns: #( '(a|ab|c|bcd){0,}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive129 [

	self
		check: 'repetition/repetition-expensive129'
		patterns: #( '(a|ab|c|bcd){1,}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive130 [

	self
		check: 'repetition/repetition-expensive130'
		patterns: #( '(a|ab|c|bcd){2,}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 3 6 ) #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive131 [

	self
		check: 'repetition/repetition-expensive131'
		patterns: #( '(a|ab|c|bcd){3,}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 3 6 ) #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive132 [

	self
		check: 'repetition/repetition-expensive132'
		patterns: #( '(a|ab|c|bcd){4,}(d*)' )
		on: 'ababcd'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive134 [

	self
		check: 'repetition/repetition-expensive134'
		patterns: #( '(a|ab|c|bcd){0,10}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive136 [

	self
		check: 'repetition/repetition-expensive136'
		patterns: #( '(a|ab|c|bcd){1,10}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive137 [

	self
		check: 'repetition/repetition-expensive137'
		patterns: #( '(a|ab|c|bcd){2,10}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 3 6 ) #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive138 [

	self
		check: 'repetition/repetition-expensive138'
		patterns: #( '(a|ab|c|bcd){3,10}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 3 6 ) #( 6 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive139 [

	self
		check: 'repetition/repetition-expensive139'
		patterns: #( '(a|ab|c|bcd){4,10}(d*)' )
		on: 'ababcd'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive141 [

	self
		check: 'repetition/repetition-expensive141'
		patterns: #( '(a|ab|c|bcd)*(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive143 [

	self
		check: 'repetition/repetition-expensive143'
		patterns: #( '(a|ab|c|bcd)+(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 1 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive149 [

	self
		check: 'repetition/repetition-expensive149'
		patterns: #( '(ab|a|c|bcd){0,}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive151 [

	self
		check: 'repetition/repetition-expensive151'
		patterns: #( '(ab|a|c|bcd){1,}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive153 [

	self
		check: 'repetition/repetition-expensive153'
		patterns: #( '(ab|a|c|bcd){2,}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive155 [

	self
		check: 'repetition/repetition-expensive155'
		patterns: #( '(ab|a|c|bcd){3,}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive156 [

	self
		check: 'repetition/repetition-expensive156'
		patterns: #( '(ab|a|c|bcd){4,}(d*)' )
		on: 'ababcd'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive158 [

	self
		check: 'repetition/repetition-expensive158'
		patterns: #( '(ab|a|c|bcd){0,10}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive160 [

	self
		check: 'repetition/repetition-expensive160'
		patterns: #( '(ab|a|c|bcd){1,10}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive162 [

	self
		check: 'repetition/repetition-expensive162'
		patterns: #( '(ab|a|c|bcd){2,10}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive164 [

	self
		check: 'repetition/repetition-expensive164'
		patterns: #( '(ab|a|c|bcd){3,10}(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive165 [

	self
		check: 'repetition/repetition-expensive165'
		patterns: #( '(ab|a|c|bcd){4,10}(d*)' )
		on: 'ababcd'
		options: #( #'match-limit' 1 )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive167 [

	self
		check: 'repetition/repetition-expensive167'
		patterns: #( '(ab|a|c|bcd)*(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive169 [

	self
		check: 'repetition/repetition-expensive169'
		patterns: #( '(ab|a|c|bcd)+(d*)' )
		on: 'ababcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) #( 5 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive90 [

	self
		check: 'repetition/repetition-expensive90'
		patterns: #( 'X(.?){0,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive91 [

	self
		check: 'repetition/repetition-expensive91'
		patterns: #( 'X(.?){1,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive92 [

	self
		check: 'repetition/repetition-expensive92'
		patterns: #( 'X(.?){2,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive93 [

	self
		check: 'repetition/repetition-expensive93'
		patterns: #( 'X(.?){3,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive94 [

	self
		check: 'repetition/repetition-expensive94'
		patterns: #( 'X(.?){4,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive95 [

	self
		check: 'repetition/repetition-expensive95'
		patterns: #( 'X(.?){5,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive96 [

	self
		check: 'repetition/repetition-expensive96'
		patterns: #( 'X(.?){6,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive97 [

	self
		check: 'repetition/repetition-expensive97'
		patterns: #( 'X(.?){7,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 7 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustRepetitionTest >> testRepetitionExpensive98 [

	self
		check: 'repetition/repetition-expensive98'
		patterns: #( 'X(.?){8,}Y' )
		on: 'X1234567Y'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 9 ) #( 8 8 ) ) )
]
