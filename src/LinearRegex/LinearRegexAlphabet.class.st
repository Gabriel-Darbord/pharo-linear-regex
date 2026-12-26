"
I put the characters that a pattern cannot tell apart into one class, so that the tables of an automaton have few columns. For `[a-z]+\d`, I have three classes: letters, digits, and the rest.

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
		'starts',
		'classes',
		'size',
		'kinds'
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

	^ self basicNew
		  initialize;
		  setSets: someSets splitsLines: aBoolean splitsWords: anotherBoolean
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
LinearRegexAlphabet >> classesOf: aSet [
	"Answer the classes that the set is made of. The set must be one of those that I was made for."

	^ (self intervalsIn: aSet) collect: [ :index | classes at: index ] as: Set
]

{ #category : 'initialization' }
LinearRegexAlphabet >> collectKindsWithLines: splitsLines words: splitsWords [

	kinds := Array new: size + 1 withAll: self class otherKind.
	kinds at: self edge put: self class edgeKind.
	splitsLines ifTrue: [ (self classesOf: self class newlines) do: [ :each | kinds at: each put: self class newlineKind ] ].
	splitsWords ifTrue: [ (self classesOf: self class wordCharacters) do: [ :each | kinds at: each put: self class wordKind ] ]
]

{ #category : 'initialization' }
LinearRegexAlphabet >> collectStartsOf: someSets [
	"Between two starts, every character is in the same sets."

	| found |
	found := Set with: 0.
	someSets do: [ :set |
			set ranges pairsDo: [ :first :last |
					found add: first.
					last < LinearRegexCharacterSet maximumCodePoint ifTrue: [ found add: last + 1 ] ] ].
	starts := found asArray sort
]

{ #category : 'private' }
LinearRegexAlphabet >> countIntervalsIn: aSet [

	| count |
	count := 0.
	aSet ranges pairsDo: [ :first :last | count := count + (self intervalOf: last) - (self intervalOf: first) + 1 ].
	^ count
]

{ #category : 'accessing' }
LinearRegexAlphabet >> direct [
	"The classes of the characters from 0 to 255."

	^ direct
]

{ #category : 'accessing' }
LinearRegexAlphabet >> edge [
	"Before the first and after the last character of a text, there is this class. It has no characters."

	^ size + 1
]

{ #category : 'private' }
LinearRegexAlphabet >> fillPage: aNumber [
	"Pages where all characters are in one class are the same object for the same class."

	| first page |
	first := (aNumber - 1) * 256.
	page := (self intervalOf: first) = (self intervalOf: first + 255)
		        ifTrue: [ self uniformPageFor: (self searchClassOf: first) ]
		        ifFalse: [ (first to: first + 255) collect: [ :code | self searchClassOf: code ] as: Array ].
	^ pages at: aNumber put: page
]

{ #category : 'initialization' }
LinearRegexAlphabet >> initialize [

	super initialize.
	size := 0
]

{ #category : 'private' }
LinearRegexAlphabet >> intervalOf: aCodePoint [

	| low high middle |
	low := 1.
	high := starts size.
	[ low < high ] whileTrue: [
			middle := low + high + 1 // 2.
			(starts at: middle) <= aCodePoint
				ifTrue: [ low := middle ]
				ifFalse: [ high := middle - 1 ] ].
	^ low
]

{ #category : 'private' }
LinearRegexAlphabet >> intervalsIn: aSet [

	^ Array streamContents: [ :stream |
		  aSet ranges pairsDo: [ :first :last |
			  (self intervalOf: first) to: (self intervalOf: last) do: [ :index | stream nextPut: index ] ] ]
]

{ #category : 'accessing' }
LinearRegexAlphabet >> kinds [
	"The kind of each class, for `^`, `$` and `\b`."

	^ kinds
]

{ #category : 'initialization' }
LinearRegexAlphabet >> numberClasses [
	"Number the classes from 1, without holes."

	| numbers |
	numbers := Dictionary new.
	classes := classes collect: [ :each | numbers at: each ifAbsentPut: [ numbers size + 1 ] ].
	size := numbers size
]

{ #category : 'private' }
LinearRegexAlphabet >> searchClassOf: aCodePoint [

	^ classes at: (self intervalOf: aCodePoint)
]

{ #category : 'initialization' }
LinearRegexAlphabet >> setSets: someSets splitsLines: splitsLines splitsWords: splitsWords [

	| splitters |
	splitters := OrderedCollection withAll: someSets.
	splitsLines ifTrue: [ splitters add: self class newlines ].
	splitsWords ifTrue: [ splitters add: self class wordCharacters ].
	self collectStartsOf: splitters.
	classes := Array new: starts size withAll: 0.
	splitters withIndexDo: [ :each :index | self splitBy: each mark: index ].
	self numberClasses.
	self collectKindsWithLines: splitsLines words: splitsWords.
	direct := (0 to: 255) collect: [ :code | self searchClassOf: code ] as: Array
]

{ #category : 'accessing' }
LinearRegexAlphabet >> size [
	"The number of my classes, without the edge."

	^ size
]

{ #category : 'initialization' }
LinearRegexAlphabet >> splitBy: aSet mark: anInteger [
	"Give another class to the intervals in the set, or to those outside if they are fewer. Intervals that were in one class and are on the same side stay in one class. I list only the smaller side, so that a pattern with thousands of different characters is read quickly."

	| smaller fresh |
	smaller := (self countIntervalsIn: aSet) * 2 <= starts size
		           ifTrue: [ aSet ]
		           ifFalse: [ aSet negated ].
	fresh := Dictionary new.
	(self intervalsIn: smaller) do: [ :index |
		classes at: index put: (fresh at: (classes at: index) ifAbsentPut: [ size := size + 1 ]) ]
]

{ #category : 'private' }
LinearRegexAlphabet >> uniformPageFor: aClass [

	^ pages
		  detect: [ :each | each isNotNil and: [ each first = aClass and: [ each allSatisfy: [ :other | other = aClass ] ] ] ]
		  ifNone: [ Array new: 256 withAll: aClass ]
]
