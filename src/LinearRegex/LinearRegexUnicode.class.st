"
I know what `\p{...}` stands for, and which characters differ only by their case. The tables come from LinearRegexUnicodeData, and I unpack them when somebody first asks.

```smalltalk
(LinearRegexUnicode setNamed: 'Greek') includes: 16r3B1. ""true""
LinearRegexUnicode setNamed: 'Klingon'. ""nil""
Array streamContents: [ :stream |
	LinearRegexUnicode
		caseVariantsFrom: $k asInteger
		to: $k asInteger
		do: [ :each | stream nextPut: each ] ]. ""K, and the sign of Kelvin""
```
"
Class {
	#name : 'LinearRegexUnicode',
	#superclass : 'Object',
	#classInstVars : [
		'categories',
		'scripts',
		'caseVariants'
	],
	#category : 'LinearRegex-Characters',
	#package : 'LinearRegex',
	#tag : 'Characters'
}

{ #category : 'private' }
LinearRegexUnicode class >> caseVariants [
	"Answer an array with an association from each character that has variants to an array of them, sorted by the character."

	^ caseVariants ifNil: [ caseVariants := self readCaseVariants ]
]

{ #category : 'accessing' }
LinearRegexUnicode class >> caseVariantsFrom: aCodePoint to: anotherCodePoint do: aBlock [
	"Evaluate the block with each character that differs only by its case from one between these two, and is not between them itself. There can be more than one: `s`, `S` and the long s of old texts go together. A wide range often has all its variants in it, so that not one of them comes."

	| variants index |
	variants := self caseVariants.
	index := variants findBinaryIndex: [ :each | aCodePoint - each key ] do: [ :found | found ] ifNone: [ :low :high | high ].
	[ index <= variants size and: [ (variants at: index) key <= anotherCodePoint ] ] whileTrue: [
			(variants at: index) value do: [ :each | (each between: aCodePoint and: anotherCodePoint) ifFalse: [ aBlock value: each ] ].
			index := index + 1 ]
]

{ #category : 'accessing' }
LinearRegexUnicode class >> categories [
	"Answer a dictionary from each name of a category, in the form of #normalizedName:, to its set."

	^ categories ifNil: [ categories := self readCategories ]
]

{ #category : 'initialization' }
LinearRegexUnicode class >> forgetTables [
	"I read them again when somebody asks for them."

	categories := scripts := caseVariants := nil
]

{ #category : 'private' }
LinearRegexUnicode class >> normalizedName: aString [
	"The case of a name, its spaces, its hyphens and its underscores do not matter."

	^ (aString reject: [ :each | ' _-' includes: each ]) asLowercase
]

{ #category : 'private' }
LinearRegexUnicode class >> readCaseVariants [

	| groups result |
	groups := Dictionary new.
	LinearRegexUnicodeData caseFolding linesDo: [ :line |
			| numbers |
			numbers := line substrings collect: [ :each | Integer readFrom: each base: 16 ].
			numbers first to: numbers second by: numbers third do: [ :code |
					| folded |
					folded := code + numbers fourth.
					(groups at: folded ifAbsentPut: [ OrderedCollection with: folded ]) add: code ] ].
	result := OrderedCollection new.
	groups do: [ :group | group do: [ :code | result add: code -> (group copyWithout: code) asArray ] ].
	^ result asArray sort: [ :one :other | one key <= other key ]
]

{ #category : 'private' }
LinearRegexUnicode class >> readCategories [
	"The tables have the categories of two letters. The others are made of them."

	| result assigned |
	result := self readSets: LinearRegexUnicodeData categories.
	assigned := LinearRegexCharacterSet unionOf: result values.
	result at: 'cn' put: assigned negated.
	#( c l m n p s z ) do: [ :major |
			result at: major asString put: (LinearRegexCharacterSet unionOf: (result associations
						  select: [ :each | each key size = 2 and: [ each key first = major first ] ]
						  thenCollect: [ :each | each value ])) ].
	result at: 'lc' put: (LinearRegexCharacterSet unionOf: (#( 'lu' 'll' 'lt' ) collect: [ :each | result at: each ])).
	LinearRegexUnicodeData categoryNames linesDo: [ :line |
			| names |
			names := line substrings collect: [ :each | self normalizedName: each ].
			names allButFirstDo: [ :each | result at: each put: (result at: names first) ] ].
	result
		at: 'any' put: LinearRegexCharacterSet all;
		at: 'ascii' put: (LinearRegexCharacterSet from: 0 to: 127);
		at: 'assigned' put: assigned.
	^ result
]

{ #category : 'private' }
LinearRegexUnicode class >> readSets: aString [

	| result |
	result := Dictionary new.
	aString linesDo: [ :line |
			| words position ranges |
			words := line substrings.
			position := 0.
			ranges := Array new: words size - 1.
			2 to: words size do: [ :index |
					position := position + (Integer readFrom: (words at: index) base: 16).
					ranges at: index - 1 put: position ].
			result at: (self normalizedName: words first) put: (LinearRegexCharacterSet new setRanges: ranges) ].
	^ result
]

{ #category : 'accessing' }
LinearRegexUnicode class >> scripts [
	"Answer a dictionary from each name of a script, in the form of #normalizedName:, to its set."

	^ scripts ifNil: [ scripts := self readSets: LinearRegexUnicodeData scripts ]
]

{ #category : 'accessing' }
LinearRegexUnicode class >> setNamed: aString [
	"Answer the set of a category such as `Lu` or `Letter`, or of a script such as `Greek`. Answer nil if there is none."

	| normalized |
	normalized := self normalizedName: aString.
	^ self categories at: normalized ifAbsent: [ self scripts at: normalized ifAbsent: [ nil ] ]
]

{ #category : 'accessing' }
LinearRegexUnicode class >> version [

	^ LinearRegexUnicodeData version
]
