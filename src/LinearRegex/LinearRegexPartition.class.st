"
I put all characters into classes, so that two characters are in one class if and only if the same sets have them.

I cut the characters into intervals. `starts` has the first character of each interval, and `classes` its class. Classes have numbers from 1, in the order in which they first come.

To make me for many sets, I make one of my kind for each set and join two at a time, until one is left. So each end of a range is looked at once for each halving of the number of sets. To go over all intervals for each set would take the square of that, and a pattern of a stranger can have thousands of sets.

```smalltalk
| partition |
partition := LinearRegexPartition of: {
		             LinearRegexCharacterSet from: $a to: $m.
		             LinearRegexCharacterSet from: $k to: $z }.
partition size. ""4""
partition classOf: $l asInteger. ""3""
```
"
Class {
	#name : 'LinearRegexPartition',
	#superclass : 'Object',
	#instVars : [
		'starts',
		'classes',
		'firsts'
	],
	#category : 'LinearRegex-Programs',
	#package : 'LinearRegex',
	#tag : 'Programs'
}

{ #category : 'instance creation' }
LinearRegexPartition class >> of: someSets [

	| parts |
	someSets ifEmpty: [ ^ self ofSet: LinearRegexCharacterSet all ].
	parts := someSets collect: [ :each | self ofSet: each ] as: Array.
	[ parts size > 1 ] whileTrue: [ parts := self pairsOf: parts ].
	^ parts first
]

{ #category : 'instance creation' }
LinearRegexPartition class >> ofSet: aSet [
	"The ranges of a set never touch, so its characters and the others take turns."

	| starts |
	starts := OrderedCollection with: 0.
	aSet ranges pairsDo: [ :first :last |
			first > 0 ifTrue: [ starts add: first ].
			last < LinearRegexCharacterSet maximumCodePoint ifTrue: [ starts add: last + 1 ] ].
	^ self new setStarts: starts asArray classes: ((1 to: starts size) collect: [ :index | 2 - (index \\ 2) ] as: Array)
]

{ #category : 'private' }
LinearRegexPartition class >> pairsOf: somePartitions [
	"Join each one with its neighbour. The last one can stay alone."

	^ (1 to: somePartitions size by: 2)
		  collect: [ :index |
				  index = somePartitions size
					  ifTrue: [ somePartitions last ]
					  ifFalse: [ (somePartitions at: index) joinedWith: (somePartitions at: index + 1) ] ]
		  as: Array
]

{ #category : 'accessing' }
LinearRegexPartition >> classOf: aCodePoint [

	^ classes at: (self count: starts upTo: aCodePoint)
]

{ #category : 'private' }
LinearRegexPartition >> classes [

	^ classes
]

{ #category : 'accessing' }
LinearRegexPartition >> classesIn: aSet do: aBlock [
	"Evaluate the block with the first and the last number of classes that are in the set, for each range that begins some. I must be made for the set. A class is in it if its first character is."

	aSet ranges pairsDo: [ :first :last |
			| from to |
			from := (self count: firsts upTo: first - 1) + 1.
			to := self count: firsts upTo: last.
			from <= to ifTrue: [ aBlock value: from value: to ] ]
]

{ #category : 'initialization' }
LinearRegexPartition >> collectFirsts [
	"Answer the first character of each class. The classes have their numbers in the order of these characters."

	^ Array streamContents: [ :stream |
		  classes with: starts do: [ :class :start | class > stream position ifTrue: [ stream nextPut: start ] ] ]
]

{ #category : 'private' }
LinearRegexPartition >> count: aSortedArray upTo: aCodePoint [
	"Answer how many of these characters are not greater than this one."

	| low high |
	low := 0.
	high := aSortedArray size.
	[ low < high ] whileTrue: [
			| middle |
			middle := low + high + 1 // 2.
			(aSortedArray at: middle) <= aCodePoint
				ifTrue: [ low := middle ]
				ifFalse: [ high := middle - 1 ] ].
	^ low
]

{ #category : 'testing' }
LinearRegexPartition >> hasOneClassFrom: aCodePoint to: anotherCodePoint [
	"Answer whether no interval begins after the first of these characters."

	^ (self count: starts upTo: aCodePoint) = (self count: starts upTo: anotherCodePoint)
]

{ #category : 'operations' }
LinearRegexPartition >> joinedWith: aPartition [
	"Answer a partition where two characters are in one class only if they are so in both of us. Go over the intervals of both together, and give a number to each new pair of classes."

	| otherStarts otherClasses newStarts newClasses numbers index otherIndex start end |
	otherStarts := aPartition starts.
	otherClasses := aPartition classes.
	newStarts := OrderedCollection new.
	newClasses := OrderedCollection new.
	numbers := Dictionary new.
	index := otherIndex := 1.
	start := 0.
	end := LinearRegexCharacterSet maximumCodePoint + 1.
	[ start < end ] whileTrue: [
			| next otherNext |
			newStarts add: start.
			newClasses add:
				(numbers at: (classes at: index) * (aPartition size + 1) + (otherClasses at: otherIndex) ifAbsentPut: [ numbers size + 1 ]).
			next := starts at: index + 1 ifAbsent: [ end ].
			otherNext := otherStarts at: otherIndex + 1 ifAbsent: [ end ].
			start := next min: otherNext.
			next = start ifTrue: [ index := index + 1 ].
			otherNext = start ifTrue: [ otherIndex := otherIndex + 1 ] ].
	^ self class new setStarts: newStarts asArray classes: newClasses asArray
]

{ #category : 'initialization' }
LinearRegexPartition >> setStarts: anArray classes: anotherArray [

	starts := anArray.
	classes := anotherArray.
	firsts := self collectFirsts
]

{ #category : 'accessing' }
LinearRegexPartition >> size [
	"The number of my classes."

	^ firsts size
]

{ #category : 'private' }
LinearRegexPartition >> starts [

	^ starts
]
