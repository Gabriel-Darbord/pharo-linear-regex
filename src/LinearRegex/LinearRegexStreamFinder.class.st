"
I find all matches in a stream, and hold only the part of it that a match can still need.

```smalltalk
'\d+' asLinearRegex matchesOnStream: '10 20' readStream do: [ :each | Transcript show: each; cr ]
```

I read the stream in blocks and use a `LinearRegexFinder` on each. When the part stops before the next match is certain, I forget what comes before the first place where a match can still begin, and read as much again as is left.

A match that needs the whole stream makes me hold the whole stream: `a.*` with the flag `s` does so.
"
Class {
	#name : 'LinearRegexStreamFinder',
	#superclass : 'Object',
	#instVars : [
		'regex',
		'engine',
		'stream',
		'groupCount',
		'isAnchored',
		'finder',
		'text',
		'offset',
		'isFinished',
		'forgetBlock'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'accessing' }
LinearRegexStreamFinder class >> blockSize [
	"How many elements I read at once."

	^ 4096
]

{ #category : 'instance creation' }
LinearRegexStreamFinder class >> on: aStream for: aRegex engine: anEngine groups: aNumber [

	^ self new setRegex: aRegex engine: anEngine stream: aStream groups: aNumber
]

{ #category : 'initialization' }
LinearRegexStreamFinder >> beforeForgetting: aBlock [
	"Evaluate the block before I forget a part of the text, with the place in the stream from where I still know it."

	forgetBlock := aBlock
]

{ #category : 'initialization' }
LinearRegexStreamFinder >> beginAfter: aCollection [
	"These elements came before the place where the stream stands. No match begins in them, but `^` and `\b` look at them."

	| place |
	place := aCollection size + 1.
	self
		readAtLeast: self class blockSize
		after: aCollection
		from: place
		lastEnd: nil
]

{ #category : 'finding' }
LinearRegexStreamFinder >> do: aBlock [
	"Evaluate the block with the places of each match that is left."

	| places |
	[ (places := self next) isNil ] whileFalse: [ aBlock value: places ]
]

{ #category : 'initialization' }
LinearRegexStreamFinder >> initialize [

	super initialize.
	isAnchored := false.
	isFinished := false.
	offset := 0.
	forgetBlock := [ :place |  ]
]

{ #category : 'initialization' }
LinearRegexStreamFinder >> isAnchored: aBoolean [
	"If I am anchored, the match must begin where the stream stands."

	isAnchored := aBoolean
]

{ #category : 'finding' }
LinearRegexStreamFinder >> next [
	"Answer the places of the next match and of its groups, counted in the text that I have now, or nil if there is none. When the finder would read the same characters again and again, I give it the whole rest of the stream: it can deal with that only when it sees the end."

	[ true ] whileTrue: [
			(isFinished or: [ finder hasReadTooMuch not ]) ifTrue: [
					finder next ifNotNil: [ :places | ^ places ].
					(isFinished or: [ finder isFinished ]) ifTrue: [ ^ nil ] ].
			self readMore ]
]

{ #category : 'accessing' }
LinearRegexStreamFinder >> offset [
	"How many elements came before the part of the stream that I hold now."

	^ offset
]

{ #category : 'private' }
LinearRegexStreamFinder >> readAtLeast: aNumber after: aCollection from: aPlace lastEnd: anotherPlace [

	| more |
	more := aNumber = SmallInteger maxVal
		        ifTrue: [ stream upToEnd ]
		        ifFalse: [ stream next: aNumber ].
	isFinished := more size < aNumber or: [ stream atEnd ].
	text := (aCollection ifEmpty: [ more ] ifNotEmpty: [ aCollection , more ]) asLinearRegexTextFor: regex isPartial: isFinished not.
	finder := LinearRegexFinder new
		          setEngine: engine
		          text: text
		          from: aPlace
		          groups: groupCount;
		          isAnchored: isAnchored;
		          lastEnd: anotherPlace;
		          yourself
]

{ #category : 'private' }
LinearRegexStreamFinder >> readMore [
	"Forget the text before the first place that a match can still begin at, and read as much again as is left. So a long match is not read more than a few times. A few elements stay before it, because the place of a match depends on the character before."

	| needed kept count dropped |
	needed := finder neededPlace.
	forgetBlock value: offset + needed.
	dropped := needed - 5 max: 0.
	kept := text contents copyFrom: dropped + 1 to: text contents size.
	count := finder hasReadTooMuch
		         ifTrue: [ SmallInteger maxVal ]
		         ifFalse: [ kept size max: self class blockSize ].
	offset := offset + dropped.
	self
		readAtLeast: count
		after: kept
		from: needed - dropped
		lastEnd: (finder lastEnd ifNotNil: [ :end | end - dropped ])
]

{ #category : 'initialization' }
LinearRegexStreamFinder >> setRegex: aRegex engine: anEngine stream: aStream groups: aNumber [

	regex := aRegex.
	engine := anEngine.
	stream := aStream.
	groupCount := aNumber
]

{ #category : 'accessing' }
LinearRegexStreamFinder >> text [
	"The part of the stream that I hold now."

	^ text
]
