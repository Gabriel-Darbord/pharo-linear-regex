"
I am a part of a pattern, as LinearRegexParser read it. I know from where to where I am in the pattern, and what I compile to.

A node compiles itself from its end: it gets the number of the instruction that comes after it, and answers the number of its own first instruction. My subclasses say how.

```smalltalk
(LinearRegex on: 'a(b|c)*') tree. ""a LinearRegexSequence""
```
"
Class {
	#name : 'LinearRegexNode',
	#superclass : 'Object',
	#instVars : [
		'start',
		'stop',
		'isNullable'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'compiling' }
LinearRegexNode >> compileIn: aCompiler before: anInteger [
	"Add my instructions, so that a match of me goes on at the instruction with this number. Answer the number of my first instruction."

	^ self subclassResponsibility
]

{ #category : 'private' }
LinearRegexNode >> computeIsNullable [

	^ self subclassResponsibility
]

{ #category : 'initialization' }
LinearRegexNode >> from: anInteger to: anotherInteger [

	start := anInteger.
	stop := anotherInteger
]

{ #category : 'compiling' }
LinearRegexNode >> greatestCount [
	"Answer how often a character in me can be repeated by numbers such as `{2,5}`. Repetitions in repetitions multiply."

	^ self parts inject: 1 into: [ :count :each | count max: each greatestCount ]
]

{ #category : 'testing' }
LinearRegexNode >> isNullable [
	"Answer whether I can match the empty text. I remember the answer, because every repetition around me asks."

	^ isNullable ifNil: [ isNullable := self computeIsNullable ]
]

{ #category : 'compiling' }
LinearRegexNode >> mergedWith: aNode [
	"Answer one node that does the same as this alternative of two, or nil if there is none."

	^ nil
]

{ #category : 'compiling' }
LinearRegexNode >> mergedWithSet: aCharacterSet [

	^ nil
]

{ #category : 'accessing' }
LinearRegexNode >> parts [
	"The nodes in me."

	^ #(  )
]

{ #category : 'accessing' }
LinearRegexNode >> start [
	"My first place in the pattern."

	^ start
]

{ #category : 'accessing' }
LinearRegexNode >> stop [
	"My last place in the pattern. It is before my start if I am empty."

	^ stop
]
