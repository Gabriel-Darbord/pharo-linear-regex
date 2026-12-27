"
I am a place in a text where a `LinearRegex` matched, with its groups.

```smalltalk
| match |
match := '(\d+)-(?P<end>\d+)?' asLinearRegex matchIn: 'pages 10-'.
match contents. ""'10-'""
match range. ""(7 to: 9)""
match group: 1. ""'10'""
match group: 'end'. ""nil, because the group took no part""
```

All places count from 1, as in any Pharo collection. An empty match stops before it starts.
"
Class {
	#name : 'LinearRegexMatch',
	#superclass : 'Object',
	#instVars : [
		'groupNames',
		'text',
		'offset',
		'places'
	],
	#category : 'LinearRegex-Core',
	#package : 'LinearRegex',
	#tag : 'Core'
}

{ #category : 'instance creation' }
LinearRegexMatch class >> text: aCollection offset: anInteger places: anArray groupNames: someNames [
	"The first element of the text is at the place after the offset. The places count from the beginning of the whole text."

	^ self new setText: aCollection offset: anInteger places: anArray groupNames: someNames
]

{ #category : 'accessing' }
LinearRegexMatch >> contents [
	"The part of the text that matched."

	^ self contentsAt: 1
]

{ #category : 'private' }
LinearRegexMatch >> contentsAt: anInteger [

	^ (places at: anInteger) ifNotNil: [ :start | text copyFrom: start - offset to: (places at: anInteger + 1) - offset - 1 ]
]

{ #category : 'groups' }
LinearRegexMatch >> group: aNumberOrName [
	"Answer what a group matched, or nil if it took no part. Group 0 is the whole match, and the others count from 1. If several groups have the name, the first one of them answers."

	^ self contentsAt: (self indexOfGroup: aNumberOrName)
]

{ #category : 'accessing' }
LinearRegexMatch >> groupCount [
	"How many groups the pattern has, without the whole match."

	^ groupNames size
]

{ #category : 'accessing' }
LinearRegexMatch >> groupNames [
	"The names of the groups in their order, with nil for a group without a name."

	^ groupNames
]

{ #category : 'groups' }
LinearRegexMatch >> groups [
	"Answer an array with what each group matched, without the whole match."

	^ (1 to: self groupCount) collect: [ :each | self group: each ]
]

{ #category : 'private' }
LinearRegexMatch >> indexOfGroup: aNumberOrName [

	| number |
	number := aNumberOrName isString
		          ifTrue: [ groupNames indexOf: aNumberOrName asString ifAbsent: [ KeyNotFound signalFor: aNumberOrName ] ]
		          ifFalse: [ aNumberOrName ].
	(number between: 0 and: groupNames size) ifFalse: [ SubscriptOutOfBounds signalFor: number lowerBound: 0 upperBound: groupNames size in: self ].
	^ number * 2 + 1
]

{ #category : 'testing' }
LinearRegexMatch >> isEmpty [

	^ self size = 0
]

{ #category : 'groups' }
LinearRegexMatch >> namedGroups [
	"Answer a dictionary with what each group with a name matched."

	| groups |
	groups := OrderedDictionary new.
	groupNames do: [ :name | name ifNotNil: [ groups at: name ifAbsentPut: [ self group: name ] ] ].
	^ groups
]

{ #category : 'accessing' }
LinearRegexMatch >> places [
	"Answer an array for tools: where the match begins, the place after its end, then the same for each group, with nil for a group that took no part."

	^ places
]

{ #category : 'printing' }
LinearRegexMatch >> printOn: aStream [

	super printOn: aStream.
	aStream nextPut: $(.
	self range printOn: aStream.
	aStream << ' '.
	self contents printOn: aStream.
	aStream nextPut: $)
]

{ #category : 'accessing' }
LinearRegexMatch >> range [

	^ self start to: self stop
]

{ #category : 'groups' }
LinearRegexMatch >> rangeOfGroup: aNumberOrName [
	"Answer the interval of a group in the text, or nil if it took no part."

	| index |
	index := self indexOfGroup: aNumberOrName.
	^ (places at: index) ifNotNil: [ :start | start to: (places at: index + 1) - 1 ]
]

{ #category : 'initialization' }
LinearRegexMatch >> setText: aCollection offset: anInteger places: anArray groupNames: someNames [

	text := aCollection.
	offset := anInteger.
	places := anArray.
	groupNames := someNames
]

{ #category : 'accessing' }
LinearRegexMatch >> size [

	^ (places at: 2) - (places at: 1)
]

{ #category : 'accessing' }
LinearRegexMatch >> start [
	"The place of my first element in the text."

	^ places at: 1
]

{ #category : 'accessing' }
LinearRegexMatch >> stop [
	"The place of my last element in the text. It is before my start if I am empty."

	^ (places at: 2) - 1
]

{ #category : 'groups - like Regex-Core' }
LinearRegexMatch >> subexpression: anInteger [
	"The same as RxMatcher answers: 1 is the whole match, and 2 is the first group."

	^ self group: anInteger - 1
]

{ #category : 'groups - like Regex-Core' }
LinearRegexMatch >> subexpressionCount [
	"The same as RxMatcher answers. The whole match counts too."

	^ self groupCount + 1
]
