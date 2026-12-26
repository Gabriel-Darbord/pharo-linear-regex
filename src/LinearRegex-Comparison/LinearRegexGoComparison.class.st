"
I compare `LinearRegex` with the package `regexp` of Go on random patterns and texts. Go is only for this comparison: I write the questions to a file, the program in `comparison/go` answers them, and I read its answers.

```smalltalk
| comparison |
LinearRegexGoComparison writeCases: 50000 seed: 1 to: 'cases.jsonl' asFileReference.
""go run . < cases.jsonl > answers.jsonl, in the folder comparison/go""
comparison := LinearRegexGoComparison new.
comparison compare: 'cases.jsonl' asFileReference with: 'answers.jsonl' asFileReference.
comparison differences. ""an OrderedCollection()""
```

Each pattern comes with two texts. For each text I compare all matches and all groups, once on the string and once on its bytes in UTF-8, and whether the whole text matches. A pattern that Go refuses must be refused here too.

`regexClass:` takes another class, such as one with a fault, to see that I find it.
"
Class {
	#name : 'LinearRegexGoComparison',
	#superclass : 'Object',
	#instVars : [
		'differences',
		'refusedCount',
		'matchCount',
		'regexClass',
		'maximumCount'
	],
	#category : 'LinearRegex-Comparison',
	#package : 'LinearRegex-Comparison'
}

{ #category : 'comparing' }
LinearRegexGoComparison class >> compare: aFileReference with: anotherFileReference [
	"Answer me with the differences between the answers of Go and mine."

	^ self new
		  compare: aFileReference with: anotherFileReference;
		  yourself
]

{ #category : 'comparing' }
LinearRegexGoComparison class >> writeCases: aNumber seed: anInteger to: aFileReference [

	self new write: aNumber cases: (LinearRegexCaseMaker seed: anInteger) to: aFileReference
]

{ #category : 'private' }
LinearRegexGoComparison >> add: aKind of: aPattern with: anObject [

	differences add: {
			aKind.
			aPattern.
			anObject }
]

{ #category : 'comparing' }
LinearRegexGoComparison >> compare: aRegex on: aString with: someMatches whole: aBoolean [
	"The answers of Go count bytes from 0, and have -1 for a group that took no part."

	| bytes expected found places |
	bytes := aString utf8Encoded.
	expected := someMatches collect: [ :match | match collect: [ :each | each < 0 ifFalse: [ each + 1 ] ] ].
	matchCount := matchCount + expected size.
	found := self placesOf: aRegex in: bytes.
	found = expected ifFalse: [
			self add: 'bytes' of: aRegex pattern with: {
					aString.
					expected.
					found } ].
	places := self stringPlacesIn: bytes.
	expected := expected collect: [ :match | match collect: [ :each | each ifNotNil: [ places at: each ] ] ].
	found := self placesOf: aRegex in: aString.
	found = expected ifFalse: [
			self add: 'string' of: aRegex pattern with: {
					aString.
					expected.
					found } ].
	(aRegex matches: aString) = aBoolean ifFalse: [
			self add: 'whole' of: aRegex pattern with: {
					aString.
					aBoolean } ].
	(aRegex search: aString) = expected isNotEmpty ifFalse: [ self add: 'search' of: aRegex pattern with: aString ]
]

{ #category : 'comparing' }
LinearRegexGoComparison >> compare: aFileReference with: anotherFileReference [

	self assert: anotherFileReference size > 0.
	aFileReference readStreamDo: [ :questions |
			anotherFileReference readStreamDo: [ :answers |
					| count |
					count := 0.
					[ questions atEnd or: [ count = maximumCount ] ] whileFalse: [
							count := count + 1.
							self compareQuestion: (STONJSON fromString: questions nextLine) with: (STONJSON fromString: answers nextLine) ] ] ]
]

{ #category : 'comparing' }
LinearRegexGoComparison >> compareQuestion: aQuestion with: anAnswer [

	| pattern regex |
	pattern := aQuestion at: 'pattern'.
	regex := [ regexClass on: pattern ]
		         on: LinearRegexSyntaxError
		         do: [ :error |
				         refusedCount := refusedCount + 1.
				         (anAnswer includesKey: 'error') ifFalse: [ self add: 'refused here only' of: pattern with: error messageText ].
				         ^ self ].
	(anAnswer includesKey: 'error') ifTrue: [ ^ self add: 'refused by Go only' of: pattern with: (anAnswer at: 'error') ].
	(aQuestion at: 'texts') withIndexDo: [ :text :index |
			self
				compare: regex
				on: text
				with: ((anAnswer at: 'matches') at: index)
				whole: ((anAnswer at: 'whole') at: index) ]
]

{ #category : 'accessing' }
LinearRegexGoComparison >> differences [

	^ differences
]

{ #category : 'initialization' }
LinearRegexGoComparison >> initialize [

	super initialize.
	regexClass := LinearRegex.
	differences := OrderedCollection new.
	refusedCount := 0.
	matchCount := 0
]

{ #category : 'accessing' }
LinearRegexGoComparison >> matchCount [
	"How many matches Go found."

	^ matchCount
]

{ #category : 'accessing' }
LinearRegexGoComparison >> maximumCount: aNumber [
	"Compare only so many patterns, the first ones."

	maximumCount := aNumber
]

{ #category : 'private' }
LinearRegexGoComparison >> placesOf: aRegex in: aStringOrBytes [

	| found |
	found := OrderedCollection new.
	aRegex allMatchesIn: aStringOrBytes do: [ :match | found add: match places ].
	^ found asArray
]

{ #category : 'accessing' }
LinearRegexGoComparison >> refusedCount [
	"How many patterns cannot be read."

	^ refusedCount
]

{ #category : 'accessing' }
LinearRegexGoComparison >> regexClass: aClass [

	regexClass := aClass
]

{ #category : 'private' }
LinearRegexGoComparison >> stringPlacesIn: someBytes [
	"Answer which character of the string begins at each byte."

	| count |
	count := 0.
	^ (someBytes
		   collect: [ :byte |
				   (byte between: 128 and: 191) ifFalse: [ count := count + 1 ].
				   count ]
		   as: Array) copyWith: count + 1
]

{ #category : 'comparing' }
LinearRegexGoComparison >> write: aNumber cases: aCaseMaker to: aFileReference [

	self writeQuestionsTo: aFileReference with: [ :write |
			aNumber timesRepeat: [
					| pattern |
					pattern := aCaseMaker nextPattern.
					write value: pattern value: {
							aCaseMaker nextText.
							aCaseMaker nextText } ] ]
]

{ #category : 'comparing' }
LinearRegexGoComparison >> writeQuestionsTo: aFileReference with: aBlock [
	"The block gets another one, and evaluates it with each pattern and its texts."

	aFileReference ensureDelete.
	aFileReference writeStreamDo: [ :stream |
			aBlock value: [ :pattern :texts |
					stream
						nextPutAll: (STONJSON toString: {
										 ('pattern' -> pattern).
										 ('texts' -> texts) } asDictionary);
						nextPut: Character lf ] ]
]
