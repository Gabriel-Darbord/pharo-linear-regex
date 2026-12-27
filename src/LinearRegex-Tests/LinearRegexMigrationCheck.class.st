"
I check what `LinearRegexMigration` says, with random patterns and texts. Where it says that a pattern means the same here, or gives a translation, I ask Pharo's own engine too and compare the matches and groups.

```smalltalk
| check |
check := LinearRegexMigrationCheck seed: 1.
check run: 200.
check differences isEmpty. ""true""
check counts. ""how many patterns were the same, translated, refused, and so on""
```

Pharo's engine can need very long for some patterns, so the texts are short.
"
Class {
	#name : 'LinearRegexMigrationCheck',
	#superclass : 'Object',
	#instVars : [
		'random',
		'differences',
		'counts'
	],
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'instance creation' }
LinearRegexMigrationCheck class >> seed: anInteger [

	^ self new setSeed: anInteger
]

{ #category : 'random' }
LinearRegexMigrationCheck >> characters [

	^ 'abc1_-  .Q{}]\:/' , (String withAll: (#( 0 9 10 11 12 13 27 127 160 233 945 1635 ) collect: [ :each | Character value: each ]))
]

{ #category : 'running' }
LinearRegexMigrationCheck >> check: aPattern [

	| migration |
	migration := LinearRegexMigration on: aPattern.
	migration isAccepted ifFalse: [ ^ self count: #refused ].
	migration isSame ifTrue: [
			^ self
				  compare: aPattern
				  with: aPattern
				  as: #same
				  characters: self characters ].
	migration isSameInPlainText ifTrue: [
			self
				compare: aPattern
				with: aPattern
				as: #sameInPlainText
				characters: (self characters select: [ :each | each asInteger between: 32 and: 126 ]) ].
	migration translation ifNil: [ self count: #other ] ifNotNil: [ :translation |
			self
				compare: aPattern
				with: translation
				as: #translated
				characters: self characters ]
]

{ #category : 'running' }
LinearRegexMigrationCheck >> compare: aPattern with: anotherPattern as: aSymbol characters: aString [

	| there here |
	self count: aSymbol.
	there := aPattern asRegex.
	here := LinearRegex on: anotherPattern.
	10 timesRepeat: [
			| text one other |
			text := self textFrom: aString.
			one := self matchesOf: there in: text.
			other := (here allMatchesIn: text) collect: [ :match | match groups copyWithFirst: match contents ] as: Array.
			(one = other and: [ (there matches: text) = (here matches: text) ]) ifFalse: [
					differences add: {
							aPattern.
							aSymbol.
							text.
							one.
							other } ] ]
]

{ #category : 'private' }
LinearRegexMigrationCheck >> count: aSymbol [

	counts at: aSymbol put: (counts at: aSymbol ifAbsent: [ 0 ]) + 1
]

{ #category : 'accessing' }
LinearRegexMigrationCheck >> counts [

	^ counts
]

{ #category : 'random' }
LinearRegexMigrationCheck >> counts: aRandom [

	^ #( '' '' '' '' '' '*' '+' '?' '{2}' '{1,2}' '{,2}' '{1,}' '{2,}' '{3,}' '{0,1}' '{0}' '{01}' '{1,02}' ) atRandom: aRandom
]

{ #category : 'accessing' }
LinearRegexMigrationCheck >> differences [
	"Answer an array for each text where the migration was wrong: the pattern, what it was said to be, the text, and what Pharo's engine and LinearRegex find."

	^ differences
]

{ #category : 'running' }
LinearRegexMigrationCheck >> matchesOf: aRxMatcher in: aString [
	"Answer the text of each match and of its groups. Pharo's engine only knows them while it stands at the match."

	^ Array streamContents: [ :stream |
			  aRxMatcher
				  matchesIn: aString
				  do: [ :match |
				  stream nextPut: ((1 to: aRxMatcher subexpressionCount) collect: [ :index | aRxMatcher subexpression: index ]) ] ]
]

{ #category : 'random' }
LinearRegexMigrationCheck >> parts [

	^ #( 'a' 'b' 'c' 'ab' '.' '\w' '\d' '\s' '\W' '\D' '\S' '[abc]' '[^ab]' '[a-c_]' '[\w-]' '[^\W]' '[\W]' '[\Wa]' '[^\Wa]' '[[:alpha:]1]'
	     '[[:punct:]]' '[[:digit:]]' '[[:graph:]]' '[[:xdigit:]]' '[^[:upper:]]' '[[:print:]]' '[[:cntrl:]]' '[[:space:]]' '[^[:space:]]' '[[:space:]a]' '[[:alnum:]]' '[[:lower:]]' '[]a]' '[a[b]]' '^' '$'
	     '\b' '\<' '\>' '\B' '\e' '\.' '\-' '\Q' '1' '_' '-' '}' '{' ']' ':isLetter:' ':^isDigit:' ' ' '|' '|' '|' '|' '(' '(' ')'
	     ')' '(' ')' '\n' '\r' '[a-]' '[-a]' '[\\a]' '[a&&b]' '/' '(?=a)' )
]

{ #category : 'random' }
LinearRegexMigrationCheck >> pattern [
	"Answer a few parts of patterns, one after the other. Many of these patterns are damaged."

	^ String streamContents: [ :stream |
			  (random nextInteger: 6) timesRepeat: [
					  stream nextPutAll: (self parts atRandom: random).
					  stream nextPutAll: (self counts: random) ] ]
]

{ #category : 'running' }
LinearRegexMigrationCheck >> run: aNumber [

	aNumber timesRepeat: [ self check: self pattern ]
]

{ #category : 'initialization' }
LinearRegexMigrationCheck >> setSeed: anInteger [

	random := Random seed: anInteger.
	differences := OrderedCollection new.
	counts := Dictionary new
]

{ #category : 'random' }
LinearRegexMigrationCheck >> textFrom: aString [

	^ String
		  new: 12
		  streamContents: [ :stream | (random nextInteger: 9) - 1 timesRepeat: [ stream nextPut: (aString atRandom: random) ] ]
]
