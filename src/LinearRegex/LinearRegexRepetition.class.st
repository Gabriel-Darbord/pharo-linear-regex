"
I match my part several times: `a*`, `a+?`, `a{2,5}`. My maximum is nil if there is none. I prefer many times, unless I am lazy.

```smalltalk
((LinearRegex on: 'a{2,}?') matchIn: 'aaaa') contents. ""'aa'""
```
"
Class {
	#name : 'LinearRegexRepetition',
	#superclass : 'LinearRegexNode',
	#instVars : [
		'part',
		'minimum',
		'maximum',
		'isGreedy',
		'greatestCount'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'compiling' }
LinearRegexRepetition >> choose: anInteger or: anotherInteger in: aCompiler [
	"The first number is the way into my part."

	^ isGreedy
		  ifTrue: [ aCompiler addSplit: anInteger or: anotherInteger for: self ]
		  ifFalse: [ aCompiler addSplit: anotherInteger or: anInteger for: self ]
]

{ #category : 'compiling' }
LinearRegexRepetition >> compile: aNumber in: aCompiler before: anInteger [
	"Add my part so many times, one after the other."

	| first |
	first := anInteger.
	aNumber timesRepeat: [ first := part compileIn: aCompiler before: first ].
	^ first
]

{ #category : 'compiling' }
LinearRegexRepetition >> compileIn: aCompiler before: anInteger [

	maximum ifNil: [
		minimum = 0 ifTrue: [ ^ self compileStarIn: aCompiler before: anInteger ].
		^ self compile: minimum - 1 in: aCompiler before: (self compilePlusIn: aCompiler before: anInteger) ].
	^ self compile: minimum in: aCompiler before: (self compileOptional: maximum - minimum in: aCompiler before: anInteger)
]

{ #category : 'compiling' }
LinearRegexRepetition >> compileOptional: aNumber in: aCompiler before: anInteger [
	"`a{0,3}` is `(?:a(?:a(?:a)?)?)?`."

	| first |
	first := anInteger.
	aNumber timesRepeat: [ first := self choose: (part compileIn: aCompiler before: first) or: anInteger in: aCompiler ].
	^ first
]

{ #category : 'compiling' }
LinearRegexRepetition >> compilePlusIn: aCompiler before: anInteger [

	| loop body |
	loop := aCompiler addSplit: anInteger or: anInteger for: self.
	body := part compileIn: aCompiler before: loop.
	self connect: loop to: body or: anInteger in: aCompiler.
	^ body
]

{ #category : 'compiling' }
LinearRegexRepetition >> compileStarIn: aCompiler before: anInteger [
	"If my part can be empty, `a*` is compiled as `(?:a+)?`. Else the first round could end before it tried its later alternatives."

	| loop |
	part isNullable ifTrue: [ ^ self choose: (self compilePlusIn: aCompiler before: anInteger) or: anInteger in: aCompiler ].
	loop := aCompiler addSplit: anInteger or: anInteger for: self.
	self connect: loop to: (part compileIn: aCompiler before: loop) or: anInteger in: aCompiler.
	^ loop
]

{ #category : 'private' }
LinearRegexRepetition >> computeIsNullable [

	^ minimum = 0 or: [ part isNullable ]
]

{ #category : 'compiling' }
LinearRegexRepetition >> connect: aLoop to: anInteger or: anotherInteger in: aCompiler [

	isGreedy
		ifTrue: [ aCompiler connect: aLoop to: anInteger or: anotherInteger ]
		ifFalse: [ aCompiler connect: aLoop to: anotherInteger or: anInteger ]
]

{ #category : 'private' }
LinearRegexRepetition >> countOf: aNumber [

	^ aNumber = 1
		  ifTrue: [ '1 time' ]
		  ifFalse: [ '{1} times' format: { aNumber } ]
]

{ #category : 'compiling' }
LinearRegexRepetition >> greatestCount [

	^ greatestCount ifNil: [
		  greatestCount := maximum = 0
			                   ifTrue: [ 1 ]
			                   ifFalse: [ ((maximum ifNil: [ minimum ]) max: 1) * part greatestCount ] ]
]

{ #category : 'testing' }
LinearRegexRepetition >> isGreedy [

	^ isGreedy
]

{ #category : 'accessing' }
LinearRegexRepetition >> isGreedy: aBoolean [

	isGreedy := aBoolean
]

{ #category : 'accessing' }
LinearRegexRepetition >> maximum [
	"Answer nil if there is no limit."

	^ maximum
]

{ #category : 'accessing' }
LinearRegexRepetition >> maximum: anInteger [

	maximum := anInteger
]

{ #category : 'accessing' }
LinearRegexRepetition >> minimum [

	^ minimum
]

{ #category : 'accessing' }
LinearRegexRepetition >> minimum: anInteger [

	minimum := anInteger
]

{ #category : 'accessing' }
LinearRegexRepetition >> part [

	^ part
]

{ #category : 'accessing' }
LinearRegexRepetition >> part: aNode [

	part := aNode
]

{ #category : 'accessing' }
LinearRegexRepetition >> parts [

	^ { part }
]

{ #category : 'compiling' }
LinearRegexRepetition >> simplifiedIn: aCompiler [

	| simple |
	maximum = 0 ifTrue: [
			^ LinearRegexSequence new
				  parts: #(  );
				  from: start to: stop ].
	simple := part simplifiedIn: aCompiler.
	(simple isEmpty or: [ minimum = 1 and: [ maximum = 1 ] ]) ifTrue: [ ^ simple ].
	^ self copy part: simple
]

{ #category : 'printing' }
LinearRegexRepetition >> title [

	| times |
	times := maximum ifNil: [ '{1} or more' format: { (self countOf: minimum) } ] ifNotNil: [
			         minimum = maximum
				         ifTrue: [ ^ self countOf: minimum ]
				         ifFalse: [
						         '{1} to {2}' format: {
								         minimum.
								         (self countOf: maximum) } ] ].
	^ times , (isGreedy
		   ifTrue: [ ', as many as possible' ]
		   ifFalse: [ ', as few as possible' ])
]
