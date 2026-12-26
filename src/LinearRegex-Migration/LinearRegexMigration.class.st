"
I tell whether a pattern of Pharo's own engine means the same in `LinearRegex`.

```smalltalk
(LinearRegexMigration on: '[a-z]+=[0-9]*') isSame. ""true""

(LinearRegexMigration on: '\w+') isSame. ""false""
(LinearRegexMigration on: '\w+') isSameInPlainText. ""true""
(LinearRegexMigration on: '\w+') translation. ""'[\pL\p{Nd}_]+'""

(LinearRegexMigration on: 'a|ab') report.
```

- `isSame`: each text gives the same matches and groups.
- `isSameInPlainText`: each text that is one line of ASCII without control characters does.
- `differences`: what differs, each as a `LinearRegexDifference`.
- `translation`: a pattern for `LinearRegex` with the meaning that the first one has in Pharo's engine, or nil if I know of none.
- `report`: all this as text, for a person.

I speak about `asRegex`. The page `docs/migration.md` also compares the messages of both.
"
Class {
	#name : 'LinearRegexMigration',
	#superclass : 'Object',
	#instVars : [
		'pattern',
		'differences',
		'translation',
		'isAccepted'
	],
	#category : 'LinearRegex-Migration-Migration',
	#package : 'LinearRegex-Migration',
	#tag : 'Migration'
}

{ #category : 'instance creation' }
LinearRegexMigration class >> on: aString [

	^ self new setPattern: aString
]

{ #category : 'initialization' }
LinearRegexMigration >> compare [

	| reader |
	reader := LinearRegexPharoReader on: pattern.
	reader read.
	differences := reader differences.
	self noteOtherReadingOf: reader plainPattern.
	translation := [ LinearRegex on: reader translation ]
		               on: LinearRegexSyntaxError
		               do: [ :error | ^ self note: 'Here the pattern is refused: ' , error messageText isTranslated: false ].
	self noteLongerMatch.
	self noteEmptyMatch
]

{ #category : 'accessing' }
LinearRegexMigration >> differences [
	"Answer a LinearRegexDifference for each part with another meaning, in the order of the pattern."

	^ differences
]

{ #category : 'testing' }
LinearRegexMigration >> isAccepted [
	"Answer whether Pharo's engine accepts the pattern."

	^ isAccepted
]

{ #category : 'testing' }
LinearRegexMigration >> isSame [
	"Answer whether each text gives the same matches and groups here."

	"(LinearRegexMigration on: '[a-z]+') isSame >>> true"

	^ differences isEmpty
]

{ #category : 'testing' }
LinearRegexMigration >> isSameInPlainText [
	"Answer whether each text that is one line of ASCII without control characters gives the same matches and groups here."

	"(LinearRegexMigration on: '\w+') isSameInPlainText >>> true"

	^ differences noneSatisfy: [ :each | each isInPlainText ]
]

{ #category : 'initialization' }
LinearRegexMigration >> note: aString isTranslated: aBoolean [

	differences add: (LinearRegexDifference
			 at: nil
			 explanation: aString
			 isTranslated: aBoolean
			 isInPlainText: true)
]

{ #category : 'initialization' }
LinearRegexMigration >> noteEmptyMatch [

	translation tree isNullable ifTrue: [
			self
				note: 'The pattern can match the empty text. There, some empty matches are left out, and some come right after another match.'
				isTranslated: false ]
]

{ #category : 'initialization' }
LinearRegexMigration >> noteLongerMatch [

	| search |
	search := LinearRegexLongerMatch on: translation.
	search find ifNotNil: [ :text | self noteLongerMatchIn: text ] ifNil: [
			search isUnknown ifTrue: [
					self
						note:
						'There, the longest match wins. Here, the first way that matches wins. The pattern is too big to say whether that matters.'
						isTranslated: false ] ]
]

{ #category : 'initialization' }
LinearRegexMigration >> noteLongerMatchIn: aString [

	self
		note: ('There, the longest match wins. Here, the first way that matches wins. In {1}, the match here is {2}.' format: {
					 aString printString.
					 (translation matchIn: aString) contents printString })
		isTranslated: false
]

{ #category : 'initialization' }
LinearRegexMigration >> noteOtherReadingOf: aPattern [
	"The reader names each difference that it knows. If the pattern has yet another meaning here, say at least that."

	self isSameInPlainText ifFalse: [ ^ self ].
	([ (LinearRegex on: pattern) tree means: (LinearRegex on: aPattern) tree ]
		 on: LinearRegexSyntaxError
		 do: [ :error | false ]) ifFalse: [ self note: 'Here the pattern is read in another way, or not at all.' isTranslated: true ]
]

{ #category : 'accessing' }
LinearRegexMigration >> pattern [

	^ pattern
]

{ #category : 'printing' }
LinearRegexMigration >> printOn: aStream [

	super printOn: aStream.
	aStream << '(' << pattern << ')'
]

{ #category : 'initialization' }
LinearRegexMigration >> refuseWith: aString [

	isAccepted := false.
	self note: 'Pharo''s engine refuses the pattern: ' , aString trim isTranslated: false
]

{ #category : 'reporting' }
LinearRegexMigration >> report [
	"Answer all that I found, for a person to read."

	^ String streamContents: [ :stream | self reportOn: stream ]
]

{ #category : 'reporting' }
LinearRegexMigration >> reportOn: aStream [

	aStream << self verdict.
	differences do: [ :each |
			aStream
				cr;
				<< '- '.
			each place ifNotNil: [ :place | aStream << 'At ' << place asString << ': ' ].
			aStream << each explanation ].
	self isSame ifTrue: [ ^ self ].
	self translation ifNotNil: [ :text |
			aStream
				cr;
				<< 'With the meaning of Pharo''s engine, it is: ';
				<< text ]
]

{ #category : 'initialization' }
LinearRegexMigration >> setPattern: aString [
	"Some damaged patterns make Pharo's engine fail with an error of another class."

	pattern := aString.
	differences := OrderedCollection new.
	isAccepted := true.
	[ RxParser parse: pattern ] on: Error do: [ :error | ^ self refuseWith: error messageText ].
	self compare
]

{ #category : 'accessing' }
LinearRegexMigration >> translation [
	"Answer a pattern for LinearRegex that means what mine means in Pharo's engine, or nil if I know of none. Unicode is that of LinearRegex: newer letters count too."

	"(LinearRegexMigration on: '.') translation >>> '[^\x00]'"

	self isSame ifTrue: [ ^ pattern ].
	^ (differences allSatisfy: [ :each | each isTranslated ]) ifTrue: [ translation pattern ]
]

{ #category : 'reporting' }
LinearRegexMigration >> verdict [

	isAccepted ifFalse: [ ^ 'There is nothing to move over.' ].
	self isSame ifTrue: [ ^ 'The pattern means the same here.' ].
	^ self isSameInPlainText
		  ifTrue: [ 'The pattern means the same here for one line of plain ASCII, and not for each text.' ]
		  ifFalse: [ 'The pattern does not mean the same here.' ]
]
