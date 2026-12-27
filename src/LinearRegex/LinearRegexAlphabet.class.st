"
I put the characters that a pattern cannot tell apart into one class, so that the tables of an automaton have few columns. For `[a-z]+\d`, I have three classes: letters, digits, and the rest. A LinearRegexPartition finds them.

Classes have numbers from 1. One more number, my `edge`, stands for the place before the first and after the last character of a text.

Each class has a kind, which `^`, `$` and `\b` ask for: an edge, a newline, a character of a word, or another one. A pattern without these has no use for the difference, and then I do not make it.

```smalltalk
| alphabet |
alphabet := LinearRegexAlphabet for: { LinearRegexCharacterSet from: $a to: $z } splitsLines: false splitsWords: false.
alphabet size. ""2""
(alphabet classOf: $a asInteger) = (alphabet classOf: $b asInteger). ""true""
```
"
Class {
	#name : 'LinearRegexAlphabet',
	#superclass : 'Object',
	#instVars : [
		'direct',
		'pages',
		'kinds',
		'partition',
		'uniformPages'
	],
	#category : 'LinearRegex-Programs',
	#package : 'LinearRegex',
	#tag : 'Programs'
}

{ #category : 'kinds' }
LinearRegexAlphabet class >> edgeKind [

	^ 0
]

{ #category : 'instance creation' }
LinearRegexAlphabet class >> for: someSets splitsLines: aBoolean splitsWords: anotherBoolean [

	^ self new setSets: someSets splitsLines: aBoolean splitsWords: anotherBoolean
]

{ #category : 'kinds' }
LinearRegexAlphabet class >> newlineKind [

	^ 1
]

{ #category : 'sets' }
LinearRegexAlphabet class >> newlines [

	^ LinearRegexCharacterSet with: Character lf
]

{ #category : 'kinds' }
LinearRegexAlphabet class >> otherKind [

	^ 3
]

{ #category : 'sets' }
LinearRegexAlphabet class >> wordCharacters [
	"What `\w` matches: letters and digits of ASCII, and `_`."

	^ LinearRegexParser namedSets at: 'word'
]

{ #category : 'kinds' }
LinearRegexAlphabet class >> wordKind [

	^ 2
]

{ #category : 'accessing' }
LinearRegexAlphabet >> classOf: aCodePoint [
	"Answer the class of a character. I keep the classes of 256 characters together, once one of them was asked for."

	| page number |
	aCodePoint < 256 ifTrue: [ ^ direct at: aCodePoint + 1 ].
	aCodePoint > LinearRegexCharacterSet maximumCodePoint ifTrue: [ ^ self classOf: LinearRegexCharacterSet maximumCodePoint ].
	number := (aCodePoint bitShift: -8) + 1.
	pages ifNil: [ pages := Array new: 4352 ].
	page := (pages at: number) ifNil: [ self fillPage: number ].
	^ page at: (aCodePoint bitAnd: 255) + 1
]

{ #category : 'accessing' }
LinearRegexAlphabet >> classesIn: aSet do: aBlock [
	"Evaluate the block with the first and the last number of some classes that the set is made of, until it had all of them. The set must be one of those that I was made for."

	partition classesIn: aSet do: aBlock
]

{ #category : 'initialization' }
LinearRegexAlphabet >> collectKindsWithLines: splitsLines words: splitsWords [

	kinds := Array new: self edge withAll: self class otherKind.
	kinds at: self edge put: self class edgeKind.
	splitsLines ifTrue: [ self markClassesIn: self class newlines as: self class newlineKind ].
	splitsWords ifTrue: [ self markClassesIn: self class wordCharacters as: self class wordKind ]
]

{ #category : 'accessing' }
LinearRegexAlphabet >> direct [
	"The classes of the characters from 0 to 255."

	^ direct
]

{ #category : 'accessing' }
LinearRegexAlphabet >> edge [
	"Before the first and after the last character of a text, there is this class. It has no characters."

	^ partition size + 1
]

{ #category : 'private' }
LinearRegexAlphabet >> fillPage: aNumber [
	"Pages where all characters are in one class are the same object for the same class."

	| first page |
	first := (aNumber - 1) * 256.
	page := (partition hasOneClassFrom: first to: first + 255)
		        ifTrue: [ self uniformPageFor: (partition classOf: first) ]
		        ifFalse: [ (first to: first + 255) collect: [ :code | partition classOf: code ] as: Array ].
	^ pages at: aNumber put: page
]

{ #category : 'accessing' }
LinearRegexAlphabet >> kinds [
	"The kind of each class, for `^`, `$` and `\b`."

	^ kinds
]

{ #category : 'initialization' }
LinearRegexAlphabet >> markClassesIn: aSet as: aKind [

	partition classesIn: aSet do: [ :first :last | kinds from: first to: last put: aKind ]
]

{ #category : 'initialization' }
LinearRegexAlphabet >> setSets: someSets splitsLines: splitsLines splitsWords: splitsWords [

	| splitters |
	splitters := OrderedCollection withAll: someSets.
	splitsLines ifTrue: [ splitters add: self class newlines ].
	splitsWords ifTrue: [ splitters add: self class wordCharacters ].
	partition := LinearRegexPartition of: splitters.
	self collectKindsWithLines: splitsLines words: splitsWords.
	direct := (0 to: 255) collect: [ :code | partition classOf: code ] as: Array
]

{ #category : 'accessing' }
LinearRegexAlphabet >> size [
	"The number of my classes, without the edge."

	^ partition size
]

{ #category : 'private' }
LinearRegexAlphabet >> uniformPageFor: aClass [

	uniformPages ifNil: [ uniformPages := Array new: self size ].
	^ (uniformPages at: aClass) ifNil: [ uniformPages at: aClass put: (Array new: 256 withAll: aClass) ]
]
