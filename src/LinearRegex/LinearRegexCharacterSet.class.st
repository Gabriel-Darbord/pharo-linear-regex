"
I am a set of characters, such as the one of `[a-z\d]`. I never change: each operation answers another set.

My ranges are one array of code points: the first and the last character of the first range, then those of the next one. They are sorted, and two ranges never touch. I keep the set without case and the negation once somebody asked for them, because a pattern can name the same large set of Unicode many times.

```smalltalk
((LinearRegexCharacterSet from: $a to: $f) includes: $c). ""true""
(LinearRegexCharacterSet with: $a) negated includes: $b. ""true""
```
"
Class {
	#name : 'LinearRegexCharacterSet',
	#superclass : 'Object',
	#instVars : [
		'ranges',
		'folded',
		'negation'
	],
	#category : 'LinearRegex-Characters',
	#package : 'LinearRegex',
	#tag : 'Characters'
}

{ #category : 'instance creation' }
LinearRegexCharacterSet class >> all [
	"Answer the set of every character."

	^ self new setRanges: {
			  0.
			  self maximumCodePoint }
]

{ #category : 'instance creation' }
LinearRegexCharacterSet class >> empty [

	^ self new setRanges: #(  )
]

{ #category : 'instance creation' }
LinearRegexCharacterSet class >> from: aCharacter to: anotherCharacter [
	"Two code points do as well."

	^ self new setRanges: {
			  aCharacter asInteger.
			  anotherCharacter asInteger }
]

{ #category : 'accessing' }
LinearRegexCharacterSet class >> maximumCodePoint [

	^ 16r10FFFF
]

{ #category : 'instance creation' }
LinearRegexCharacterSet class >> ranges: anArray [
	"The array has the first and the last code point of each range. The ranges can come in any order, and overlap."

	| pairs merged |
	pairs := Array new: anArray size // 2.
	1 to: pairs size do: [ :index | pairs at: index put: (anArray at: index * 2 - 1) -> (anArray at: index * 2) ].
	pairs sort: [ :one :other | one key <= other key ].
	merged := OrderedCollection new.
	pairs do: [ :pair |
			(merged isNotEmpty and: [ pair key <= (merged last + 1) ])
				ifTrue: [ merged at: merged size put: (merged last max: pair value) ]
				ifFalse: [
						merged
							add: pair key;
							add: pair value ] ].
	^ self new setRanges: merged asArray
]

{ #category : 'instance creation' }
LinearRegexCharacterSet class >> unionOf: aCollection [
	"A set that comes several times counts once, so that a pattern cannot make a large set by naming one again and again."

	| sets |
	sets := aCollection asIdentitySet.
	sets size = 1 ifTrue: [ ^ sets anyOne ].
	^ self ranges: (Array streamContents: [ :stream | sets do: [ :each | stream nextPutAll: each ranges ] ])
]

{ #category : 'instance creation' }
LinearRegexCharacterSet class >> with: aCharacter [

	^ self from: aCharacter to: aCharacter
]

{ #category : 'comparing' }
LinearRegexCharacterSet >> = anObject [

	self == anObject ifTrue: [ ^ true ].
	^ self class = anObject class and: [ ranges = anObject ranges ]
]

{ #category : 'private' }
LinearRegexCharacterSet >> computeFolded [

	| added |
	added := OrderedCollection new.
	self size <= 64
		ifTrue: [
				self do: [ :code |
						(LinearRegexUnicode caseVariantsOf: code) do: [ :each |
								added
									add: each;
									add: each ] ] ]
		ifFalse: [
				LinearRegexUnicode caseVariantsDo: [ :code :variants |
						(self includes: code) ifTrue: [
								variants do: [ :each |
										added
											add: each;
											add: each ] ] ] ].
	added ifEmpty: [ ^ self ].
	^ self class ranges: ranges , added
]

{ #category : 'private' }
LinearRegexCharacterSet >> computeNegation [

	| result next |
	result := OrderedCollection new.
	next := 0.
	ranges pairsDo: [ :first :last |
			first > next ifTrue: [
					result
						add: next;
						add: first - 1 ].
			next := last + 1 ].
	next <= self class maximumCodePoint ifTrue: [
			result
				add: next;
				add: self class maximumCodePoint ].
	^ self class new setRanges: result asArray
]

{ #category : 'enumerating' }
LinearRegexCharacterSet >> do: aBlock [
	"Evaluate the block with each of my code points."

	ranges pairsDo: [ :first :last | first to: last do: aBlock ]
]

{ #category : 'comparing' }
LinearRegexCharacterSet >> hash [

	^ ranges hash
]

{ #category : 'operations' }
LinearRegexCharacterSet >> ignoringCase [
	"Answer the set with every character that differs from one of mine only by its case."

	^ folded ifNil: [ folded := self computeFolded ]
]

{ #category : 'testing' }
LinearRegexCharacterSet >> includes: aCharacter [
	"A code point does as well."

	| code low high middle |
	code := aCharacter asInteger.
	low := 1.
	high := ranges size // 2.
	[ low <= high ] whileTrue: [
			middle := low + high // 2.
			code < (ranges at: middle * 2 - 1)
				ifTrue: [ high := middle - 1 ]
				ifFalse: [
						code <= (ranges at: middle * 2) ifTrue: [ ^ true ].
						low := middle + 1 ] ].
	^ false
]

{ #category : 'testing' }
LinearRegexCharacterSet >> isEmpty [

	^ ranges isEmpty
]

{ #category : 'operations' }
LinearRegexCharacterSet >> negated [

	^ negation ifNil: [ negation := self computeNegation ]
]

{ #category : 'private' }
LinearRegexCharacterSet >> printCodePoint: anInteger on: aStream [

	| character |
	character := Character value: anInteger.
	(anInteger between: 33 and: 126) ifFalse: [
			aStream << '\x{'.
			anInteger printOn: aStream base: 16.
			^ aStream nextPut: $} ].
	('[]^-\' includes: character) ifTrue: [ aStream nextPut: $\ ].
	aStream nextPut: character
]

{ #category : 'printing' }
LinearRegexCharacterSet >> printOn: aStream [

	self printPatternOn: aStream
]

{ #category : 'printing' }
LinearRegexCharacterSet >> printPatternOn: aStream [
	"Write me as a pattern reads me."

	aStream nextPut: $[.
	ranges pairsDo: [ :first :last |
			self printCodePoint: first on: aStream.
			last > first ifTrue: [
					last > (first + 1) ifTrue: [ aStream nextPut: $- ].
					self printCodePoint: last on: aStream ] ].
	aStream nextPut: $]
]

{ #category : 'accessing' }
LinearRegexCharacterSet >> ranges [

	^ ranges
]

{ #category : 'initialization' }
LinearRegexCharacterSet >> setRanges: anArray [

	ranges := anArray
]

{ #category : 'accessing' }
LinearRegexCharacterSet >> size [
	"The number of my characters."

	| size |
	size := 0.
	ranges pairsDo: [ :first :last | size := size + last - first + 1 ].
	^ size
]
