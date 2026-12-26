"
I test what `LinearRegexMigration` says about patterns of Pharo's own engine. `testRandomPatterns` asks that engine whether it is true.
"
Class {
	#name : 'LinearRegexMigrationTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'support' }
LinearRegexMigrationTest >> deny: aPattern saying: aString [
	"The pattern has another meaning here, and the report says why."

	| migration |
	migration := self migrate: aPattern.
	self deny: migration isSame.
	self assert: (migration report includesSubstring: aString) description: migration report
]

{ #category : 'support' }
LinearRegexMigrationTest >> migrate: aPattern [

	^ LinearRegexMigration on: aPattern
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testDamagedPatternForPharo [
	"Pharo's engine fails with a MessageNotUnderstood here."

	self deny: (self migrate: 'a{x}') isSame
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testDifferencesKnowTheirPlace [

	self assert: ((self migrate: '^a\w.') differences collect: [ :each | each place ]) asArray equals: #( 1 3 5 )
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testEachCharacterOfEachSet [
	"For each set, both engines are asked about each character of ASCII and some more."

	| patterns |
	patterns := (LinearRegexPharoReader namedSets keys flatCollect: [ :each |
			             {
				             ('[[:' , each , ':]]').
				             ('[^[:' , each , ':]]').
				             ('[[:' , each , ':]a]') } ]) , (LinearRegexPharoReader messageSets keys collect: [ :each | ':' , each , ':' ])
	            , #( '.' '\w' '\W' '\s' '\S' '\d' '\D' '[^\W]' '[\s_]' '[^\S]' '[^a]' '\n' '\r' '\t' '\f' '\e' ).
	patterns do: [ :pattern |
			| migration there |
			migration := self migrate: pattern.
			there := pattern asRegex.
			{ migration translation } , (migration isSame
				 ifTrue: [ { pattern } ]
				 ifFalse: [ #(  ) ]) do: [ :each |
					| here |
					here := each asLinearRegex.
					0 to: 255 do: [ :code |
							| text |
							text := String with: (Character value: code).
							self assert: pattern -> code -> (here matches: text) equals: pattern -> code -> (there matches: text) ] ] ]
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testEachDifferenceIsExplained [

	self deny: '(?=a)b' saying: 'look ahead'.
	self deny: 'a$' saying: '`$` matches where each line ends'.
	self deny: 'x\b' saying: 'a word for `\b`'.
	self deny: '\<x' saying: 'no `\<`'.
	self deny: '\Ax' saying: '`\A` is the plain character `A`'.
	self deny: '\ex' saying: 'code 27'.
	self deny: '(ab){2}' saying: 'after a group'.
	self deny: 'a{0}b' saying: 'zero times'.
	self deny: 'a{3,}' saying: 'fewer times'.
	self deny: 'a*' saying: 'empty text'.
	self deny: 'a:foo:' saying: 'sends a message'
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testLongestMatch [
	"The report shows a text where it matters."

	self deny: 'a|ab' saying: 'In ''ab'', the match here is ''a'''.
	self deny: 'a?(ab)?' saying: 'In ''ab'', the match here is ''a'''.
	self assert: (self migrate: '(a|ab)(c|bcd)') isSame
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testLongestMatchOfHugePattern [

	self deny: '[ab]*a[ab][ab][ab][ab][ab][ab][ab][ab][ab][ab][ab][ab]' saying: 'too big'
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testNumbersWithAZeroBefore [

	self deny: 'a{01}' saying: 'plain characters'.
	self assert: (self migrate: 'a{01}') translation equals: 'a{1}'.
	self assert: (self migrate: 'a{1,02}') translation equals: 'a{1,2}'.
	self assert: (self migrate: 'a{10,20}') isSame.
	self deny: 'a{00}' saying: 'zero times'
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testRandomPatterns [

	| check |
	check := LinearRegexMigrationCheck seed: 13.
	check run: 2000.
	self assertEmpty: check differences.
	self assert: (check counts at: #same) > 50.
	self assert: (check counts at: #translated) > 50
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testRefusedByPharo [

	| migration |
	migration := self migrate: '(a*)*'.
	self deny: migration isAccepted.
	self deny: migration isSame.
	self assert: migration translation equals: nil.
	self assert: (migration report includesSubstring: 'nothing to move over')
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testSame [

	#( '[a-z]+=[0-9]+' 'a\.b' 'aa|a' '(ab)?c' '[^]a-]' 'x{2,5}y' '\s\S' 'a]b}' ) do: [ :each |
			self assert: (self migrate: each) differences asArray equals: #(  ).
			self assert: (self migrate: each) translation equals: each ]
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testSameInPlainText [

	#( '\w+' '^a.b$' '\d\D\W' '[\w.]+' '[[:alpha:]]' ) do: [ :each |
			self deny: (self migrate: each) isSame.
			self assert: (self migrate: each) isSameInPlainText ].
	#( 'a|ab' '\ba' '\<a' '\Q' ':isLetter:' 'a{3,}' ) do: [ :each | self deny: (self migrate: each) isSameInPlainText ]
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testSets [

	self deny: '[[:space:]]' saying: 'vertical tab'.
	self deny: '[^[:space:]]' saying: 'vertical tab'.
	self assert: (self migrate: '[[:space:]a]') translation equals: '[\sa]'.
	self assert: (self migrate: '[[:space:]a]') isSameInPlainText
]

{ #category : 'tests' }
LinearRegexMigrationTest >> testTranslation [

	self assert: (self migrate: '\w+') translation equals: '[\pL\p{Nd}_]+'.
	self assert: (self migrate: '[^\W]') translation equals: '[\pL\p{Nd}_]'.
	self assert: (self migrate: 'a.') translation equals: 'a[^\x00]'.
	self assert: (self migrate: ':^isDigit:') translation equals: '[^\p{Nd}]'.
	self assert: (self migrate: 'ab{,3}') translation equals: 'ab{0,3}'.
	self assert: (self migrate: '[a[b]]') translation equals: '[a\[b\]]'.
	self assert: (self migrate: 'a{2}{3}') translation equals: 'a{2}\{3\}'.
	self assert: (self migrate: '^a') translation equals: nil
]
