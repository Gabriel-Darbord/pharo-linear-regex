"
I read a pattern as Pharo's own engine does, and write one for `LinearRegex` that means the same. I collect a `LinearRegexDifference` for each part that has another meaning here.

```smalltalk
| reader |
reader := LinearRegexPharoReader on: '\w+.'.
reader read.
reader translation. ""'[\pL\p{Nd}_]+[^\x00]'""
reader differences size. ""2""
```

I expect a pattern that Pharo's engine accepts. `LinearRegexMigration` asks it first.
"
Class {
	#name : 'LinearRegexPharoReader',
	#superclass : 'Object',
	#instVars : [
		'pattern',
		'position',
		'output',
		'differences',
		'plain'
	],
	#category : 'LinearRegex-Migration-Migration',
	#package : 'LinearRegex-Migration',
	#tag : 'Migration'
}

{ #category : 'tables' }
LinearRegexPharoReader class >> messageSets [
	"The messages that people send in patterns such as `:isVowel:`, and what to write between brackets here."

	^ Dictionary newFromPairs:
		  #( 'isAlphaNumeric' '\pL\p{Nd}' 'isDigit' '\p{Nd}' 'isLetter' '\pL' 'isLowercase' '\p{Ll}' 'isSeparator' '\s' 'isUppercase'
		     '\p{Lu}' )
]

{ #category : 'tables' }
LinearRegexPharoReader class >> namedSets [
	"What the names such as `[:alpha:]` stand for in Pharo's engine."

	^ Dictionary newFromPairs:
		  #( 'alnum' '\pL\p{Nd}' 'alpha' '\pL' 'cntrl' '\x00-\x1F' 'digit' '\p{Nd}' 'graph' '\x20-\x{10FFFF}' 'lower' '\p{Ll}' 'print'
		     '\x20-\x{10FFFF}' 'punct' '.,!?;:"''\-()`' 'space' '\s' 'upper' '\p{Lu}' 'xdigit' '\p{Nd}a-fA-F' )
]

{ #category : 'instance creation' }
LinearRegexPharoReader class >> on: aString [

	^ self new setPattern: aString
]

{ #category : 'private' }
LinearRegexPharoReader >> atEnd [

	^ position > pattern size
]

{ #category : 'accessing' }
LinearRegexPharoReader >> differences [

	^ differences
]

{ #category : 'reading' }
LinearRegexPharoReader >> faultOfCount: aString after: isGroup from: minimum to: maximum [
	"Answer what Pharo's engine does wrong with a number of times, or nil if it does what it says."

	isGroup ifTrue: [ ^ 'There, a number of times after a group can match something else, or never end.' ].
	maximum = 0 ifTrue: [ ^ 'There, zero times still matches one time.' ].
	(maximum isNil and: [ minimum > 2 ]) ifFalse: [ ^ nil ].
	^ 'There, `\{{1}\}` can match fewer times than it says.' format: { aString }
]

{ #category : 'reading' }
LinearRegexPharoReader >> isCount: aString [
	"Answer whether these characters between braces are a number of times here."

	^ '(?:0|[1-9]\d*)(?:,(?:0|[1-9]\d*)?)?' asLinearRegex matches: aString
]

{ #category : 'private' }
LinearRegexPharoReader >> next [

	position := position + 1.
	^ pattern at: position - 1
]

{ #category : 'reading sets' }
LinearRegexPharoReader >> nextSetText [
	"Pharo's engine counts the brackets inside of brackets. A closing one that comes first is a plain character."

	| begin depth |
	begin := position.
	self peekFor: $^.
	self peekFor: $].
	depth := 1.
	[ depth = 0 ] whileFalse: [
			| character |
			character := self next.
			character = $[ ifTrue: [ depth := depth + 1 ].
			character = $] ifTrue: [ depth := depth - 1 ] ].
	^ pattern copyFrom: begin to: position - 2
]

{ #category : 'private' }
LinearRegexPharoReader >> note: aString at: anInteger isTranslated: aBoolean isInPlainText: anotherBoolean [

	differences add: (LinearRegexDifference
			 at: anInteger
			 explanation: aString
			 isTranslated: aBoolean
			 isInPlainText: anotherBoolean)
]

{ #category : 'reading' }
LinearRegexPharoReader >> noteClass: aCharacter at: begin [

	self
		note: ('There, `\\{1}` knows the {2} of Unicode. Here it only knows those of ASCII.' format: {
					 aCharacter.
					 (aCharacter asLowercase = $d
						  ifTrue: [ 'digits' ]
						  ifFalse: [ 'letters and digits' ]) })
		at: begin
		isTranslated: true
		isInPlainText: false
]

{ #category : 'reading' }
LinearRegexPharoReader >> noteCount: aString after: isGroup from: minimum to: maximum at: begin [

	| isCount |
	isCount := self isCount: aString.
	isCount ifFalse: [
			self
				note: 'Here, `{' , aString , '}` is no number of times, but plain characters.'
				at: begin
				isTranslated: true
				isInPlainText: true ].
	(self
		 faultOfCount: aString
		 after: isGroup
		 from: minimum
		 to: maximum) ifNotNil: [ :fault |
			self
				note: (isCount
						 ifTrue: [ fault , ' Here it does what it says.' ]
						 ifFalse: [ fault ])
				at: begin
				isTranslated: false
				isInPlainText: true ]
]

{ #category : 'private' }
LinearRegexPharoReader >> peek [

	^ pattern at: position
]

{ #category : 'private' }
LinearRegexPharoReader >> peekFor: aCharacter [

	(self atEnd or: [ self peek ~= aCharacter ]) ifTrue: [ ^ false ].
	position := position + 1.
	^ true
]

{ #category : 'accessing' }
LinearRegexPharoReader >> plainPattern [
	"Answer the pattern as it must be read here so that nothing else than my differences changes its meaning."

	^ plain contents
]

{ #category : 'reading' }
LinearRegexPharoReader >> read [

	self readAlternatives
]

{ #category : 'reading' }
LinearRegexPharoReader >> readAlternatives [

	[
		[ self atEnd or: [ '|)' includes: self peek ] ] whileFalse: [ self readPiece ].
		self peekFor: $| ] whileTrue: [ self write: '|' ]
]

{ #category : 'reading' }
LinearRegexPharoReader >> readAnyFrom: begin [

	self
		note: 'There, `.` matches each character but the one with the code 0. Here it matches each character but the line feed.'
		at: begin
		isTranslated: true
		isInPlainText: false.
	self write: '[^\x00]' here: '.'
]

{ #category : 'reading' }
LinearRegexPharoReader >> readAtom [

	| begin character |
	begin := position.
	character := self next.
	character = $( ifTrue: [
			self write: '('.
			self readAlternatives.
			self next.
			^ self write: ')' ].
	character = $[ ifTrue: [ ^ self readSetFrom: begin ].
	character = $: ifTrue: [ ^ self readMessageFrom: begin ].
	character = $. ifTrue: [ ^ self readAnyFrom: begin ].
	('^$' includes: character) ifTrue: [ ^ self readLineBorder: character from: begin ].
	character = $\ ifTrue: [ ^ self readEscapeFrom: begin ].
	self writeCharacter: character
]

{ #category : 'reading' }
LinearRegexPharoReader >> readClass: aCharacter from: begin [

	| set |
	self noteClass: aCharacter at: begin.
	set := (Dictionary newFromPairs: { $w. '[\pL\p{Nd}_]'. $W. '[^\pL\p{Nd}_]'. $d. '\p{Nd}'. $D. '\P{Nd}' }) at: aCharacter.
	self write: set here: '\' , aCharacter asString
]

{ #category : 'reading' }
LinearRegexPharoReader >> readCountAfterGroup: isGroup from: begin [
	"Pharo's engine reads the numbers with `asUnsignedInteger`."

	| text comma minimum maximum |
	text := pattern copyFrom: position + 1 to: (pattern indexOf: $} startingAt: position) - 1.
	comma := text indexOf: $,.
	minimum := (comma = 0
		            ifTrue: [ text ]
		            ifFalse: [ text first: comma - 1 ]) asUnsignedInteger ifNil: [ 0 ].
	maximum := comma = 0
		           ifTrue: [ minimum ]
		           ifFalse: [ (text allButFirst: comma) asUnsignedInteger ].
	position := position + text size + 2.
	self
		noteCount: text
		after: isGroup
		from: minimum
		to: maximum
		at: begin.
	self write: '{' , minimum printString , (minimum = maximum
			 ifTrue: [ '' ]
			 ifFalse: [ ',' , (maximum ifNil: [ '' ] ifNotNil: [ maximum printString ]) ]) , '}'
]

{ #category : 'reading' }
LinearRegexPharoReader >> readEscapeFrom: begin [

	| character |
	character := self next.
	('wWdD' includes: character) ifTrue: [ ^ self readClass: character from: begin ].
	('sSnrft' includes: character) ifTrue: [ ^ self write: '\' , character asString ].
	('bB<>' includes: character) ifTrue: [ ^ self readWordBorder: character from: begin ].
	character = $e ifTrue: [
			self
				note: 'There, `\e` is the character with the code 27. Here it is not known.'
				at: begin
				isTranslated: true
				isInPlainText: true.
			^ self write: '\x1B' ].
	character isAlphaNumeric ifTrue: [
			self
				note: ('There, `\\{1}` is the plain character `{1}`.' format: { character })
				at: begin
				isTranslated: true
				isInPlainText: true ].
	self writeCharacter: character
]

{ #category : 'reading' }
LinearRegexPharoReader >> readLineBorder: aCharacter from: begin [

	self
		note: (aCharacter = $^
				 ifTrue: [
					 'There, `^` matches where each line begins, and a carriage return ends a line too. Here it matches where the text begins, or with `(?m)` after each line feed.' ]
				 ifFalse: [
					 'There, `$` matches where each line ends, and a carriage return ends a line too. Here it matches where the text ends, or with `(?m)` before each line feed.' ])
		at: begin
		isTranslated: false
		isInPlainText: false.
	self write: aCharacter asString
]

{ #category : 'reading sets' }
LinearRegexPharoReader >> readLonelyWordSet: aStream from: begin [
	"`[\W]` can be written with the opposite set. `[\Wa]` cannot."

	aStream upToEnd = '\W' ifFalse: [
			aStream position: (output contents last = $^
					 ifTrue: [ 1 ]
					 ifFalse: [ 0 ]).
			^ false ].
	self noteClass: $W at: begin.
	output contents last = $^
		ifTrue: [ output skip: -1 ]
		ifFalse: [ output nextPut: $^ ].
	output << '\pL\p{Nd}_'.
	^ true
]

{ #category : 'reading' }
LinearRegexPharoReader >> readLookAround [
	"Pharo's engine takes `?!` and `?=` for looking around wherever a part can begin."

	self
		note: 'There, `?!` and `?=` look ahead without taking the characters. This engine cannot do that in linear time.'
		at: position
		isTranslated: false
		isInPlainText: true.
	position := position + 2.
	self write: '(?:'.
	self readAlternatives.
	self write: ')'
]

{ #category : 'reading' }
LinearRegexPharoReader >> readMessageFrom: begin [

	| name isNegated set |
	name := pattern copyFrom: position to: (pattern indexOf: $: startingAt: position) - 1.
	position := position + name size + 1.
	isNegated := name beginsWith: '^'.
	set := self class messageSets
		       at: (isNegated
				        ifTrue: [ name allButFirst ]
				        ifFalse: [ name ])
		       ifAbsent: [ nil ].
	self
		note: 'There, `:' , name , ':` sends a message to the character. Here it is plain text.'
		at: begin
		isTranslated: set isNotNil
		isInPlainText: true.
	self
		write: (isNegated
				 ifTrue: [ '[^' ]
				 ifFalse: [ '[' ]);
		write: (set ifNil: [ '\x00-\x{10FFFF}' ]);
		write: ']'
]

{ #category : 'reading sets' }
LinearRegexPharoReader >> readNamedSetOf: aStream from: begin [

	| name |
	name := aStream upTo: $:.
	aStream next.
	self write: (self class namedSets at: name) here: '[:' , name , ':]'.
	self
		note: (name = 'space'
				 ifTrue: [ 'There, `[:space:]` leaves out the vertical tab, the character with the code 11. Here it has it, as in POSIX.' ]
				 ifFalse: [ '`[:' , name , ':]` has other characters there. Here it is as in POSIX, for ASCII.' ])
		at: begin
		isTranslated: true
		isInPlainText: (#( 'punct' 'graph' ) includes: name)
]

{ #category : 'reading sets' }
LinearRegexPharoReader >> readPartOf: aStream from: begin [

	| character |
	character := aStream next.
	character = $\ ifTrue: [ ^ self readSetEscape: aStream next from: begin ].
	character = $[ ifTrue: [
			(aStream peekFor: $:) ifTrue: [ ^ self readNamedSetOf: aStream from: begin ].
			self
				note: 'There, a `[` in brackets needs a `]` of its own. Here the first `]` ends the brackets.'
				at: begin
				isTranslated: true
				isInPlainText: true ].
	self writeCharacterOfSet: character.
	(aStream peekFor: $-) ifFalse: [ ^ self ].
	aStream atEnd ifTrue: [ ^ self write: '\-' ].
	self write: '-'.
	self writeCharacterOfSet: aStream next
]

{ #category : 'reading' }
LinearRegexPharoReader >> readPiece [

	| begin isGroup |
	begin := position.
	self peek = $? ifTrue: [ ^ self readLookAround ].
	isGroup := self peek = $(.
	self readAtom.
	self atEnd ifTrue: [ ^ self ].
	('*+?' includes: self peek) ifTrue: [ ^ self write: self next asString ].
	self peek = ${ ifTrue: [ self readCountAfterGroup: isGroup from: begin ]
]

{ #category : 'reading sets' }
LinearRegexPharoReader >> readSetEscape: aCharacter from: begin [

	| set |
	('sS' includes: aCharacter) ifTrue: [ ^ self write: '\' , aCharacter asString ].
	('wWdD' includes: aCharacter) ifFalse: [ ^ self writeCharacterOfSet: aCharacter ].
	aCharacter = $W ifTrue: [
			self
				note: 'There, `\W` leaves out the letters and digits of Unicode. Here it only leaves out those of ASCII.'
				at: begin
				isTranslated: false
				isInPlainText: false.
			^ self write: '\W' ].
	self noteClass: aCharacter at: begin.
	set := (Dictionary newFromPairs: { $w. '\pL\p{Nd}_'. $d. '\p{Nd}'. $D. '\P{Nd}' }) at: aCharacter.
	self write: set here: '\' , aCharacter asString
]

{ #category : 'reading sets' }
LinearRegexPharoReader >> readSetFrom: begin [
	"`[\W]` can be written with the opposite set. `[\Wa]` cannot."

	| text isNegated set |
	text := self nextSetText.
	(#( '\W' '^\W' ) includes: text) ifTrue: [
			self noteClass: $W at: begin.
			^ self
				  write: (text first = $^
						   ifTrue: [ '[\pL\p{Nd}_]' ]
						   ifFalse: [ '[^\pL\p{Nd}_]' ])
				  here: '[' , text , ']' ].
	set := text readStream.
	isNegated := set peekFor: $^.
	self write: (isNegated
			 ifTrue: [ '[^' ]
			 ifFalse: [ '[' ]).
	(set peekFor: $-) ifTrue: [ self write: '\-' ].
	[ set atEnd ] whileFalse: [ self readPartOf: set from: begin ].
	self write: ']'
]

{ #category : 'reading' }
LinearRegexPharoReader >> readWordBorder: aCharacter from: begin [

	| isKnown |
	isKnown := 'bB' includes: aCharacter.
	self
		note: ((isKnown
				  ifTrue: [
				  'There, a word for `\\{1}` has the letters and digits of Unicode, and no `_`. Here it has those of ASCII, and `_`.' ]
				  ifFalse: [ 'Here is no `\\{1}`. `\\b` matches at both ends of a word.' ]) format: { aCharacter })
		at: begin
		isTranslated: false
		isInPlainText: true.
	self write: (isKnown
			 ifTrue: [ '\' , aCharacter asString ]
			 ifFalse: [ '\b' ])
]

{ #category : 'initialization' }
LinearRegexPharoReader >> setPattern: aString [

	pattern := aString.
	position := 1.
	output := WriteStream on: String new.
	plain := WriteStream on: String new.
	differences := OrderedCollection new
]

{ #category : 'accessing' }
LinearRegexPharoReader >> translation [
	"Answer the pattern for LinearRegex. It means the same as the first one only if each difference is translated."

	^ output contents
]

{ #category : 'private' }
LinearRegexPharoReader >> write: aString [

	self write: aString here: aString
]

{ #category : 'private' }
LinearRegexPharoReader >> write: aString here: anotherString [
	"The second text is what LinearRegex reads when nobody translates the pattern."

	output nextPutAll: aString.
	plain nextPutAll: anotherString
]

{ #category : 'private' }
LinearRegexPharoReader >> writeCharacter: aCharacter [

	self write: (LinearRegex escape: (String with: aCharacter))
]

{ #category : 'reading sets' }
LinearRegexPharoReader >> writeCharacterOfSet: aCharacter [

	self write: (('[]^-\&~' includes: aCharacter)
			 ifTrue: [ '\' ]
			 ifFalse: [ '' ]) , aCharacter asString
]
