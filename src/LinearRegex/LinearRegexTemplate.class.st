"
I am the replacement for a match, with references to its groups. `$1` or `${1}` is a group by its number, `${name}` one by its name, `$0` the whole match, and `$$` a dollar.

```smalltalk
'(\w+) (\w+)' asLinearRegex copy: 'ann lee' replacingMatchesWithTemplate: '$2, $1'. ""'lee, ann'""
```

A reference to a group that the pattern does not have is a `LinearRegexTemplateError` as soon as somebody makes me. A group that took no part in the match gives nothing.
"
Class {
	#name : 'LinearRegexTemplate',
	#superclass : 'Object',
	#instVars : [
		'parts'
	],
	#category : 'LinearRegex-Core',
	#package : 'LinearRegex',
	#tag : 'Core'
}

{ #category : 'instance creation' }
LinearRegexTemplate class >> on: aString groupNames: someNames [
	"Read the template. A name or a number without a group is an error at once, not only when something matches."

	^ self new setTemplate: aString groupNames: someNames
]

{ #category : 'expanding' }
LinearRegexTemplate >> expand: aMatch in: aLinearRegexText [
	"Answer the replacement for the match."

	^ aLinearRegexText contents species streamContents: [ :stream |
		  parts do: [ :each |
			  (each isInteger
				   ifTrue: [ aMatch group: each ]
				   ifFalse: [ aLinearRegexText elementsOf: each ]) ifNotNil: [ :part | stream nextPutAll: part ] ] ]
]

{ #category : 'initialization' }
LinearRegexTemplate >> readReferenceAt: aPosition in: aString groupNames: someNames [
	"A dollar is at this position. Answer the position after what it begins."

	| stream name number |
	stream := aString readStream.
	stream position: aPosition.
	(stream peekFor: $$) ifTrue: [
			parts add: '$'.
			^ stream position + 1 ].
	name := (stream peekFor: ${)
		        ifTrue: [ stream upTo: $} ]
		        ifFalse: [
			        String streamContents: [ :digits |
				        [ stream atEnd not and: [ stream peek isDigit ] ] whileTrue: [ digits nextPut: stream next ] ] ].
	name ifEmpty: [ self signal: 'After $ comes $, a number, or a name between braces' at: aPosition in: aString ].
	number := (name allSatisfy: [ :each | each isDigit ])
		          ifTrue: [ name asInteger ]
		          ifFalse: [ someNames indexOf: name ifAbsent: [ -1 ] ].
	(number between: 0 and: someNames size) ifFalse: [
		self signal: ('The pattern has no group {1}' format: { name }) at: aPosition in: aString ].
	parts add: number.
	^ stream position + 1
]

{ #category : 'initialization' }
LinearRegexTemplate >> setTemplate: aString groupNames: someNames [

	| position dollar |
	parts := OrderedCollection new.
	position := 1.
	[ (dollar := aString indexOf: $$ startingAt: position) = 0 ] whileFalse: [
			parts add: (aString copyFrom: position to: dollar - 1).
			position := self readReferenceAt: dollar in: aString groupNames: someNames ].
	parts add: (aString copyFrom: position to: aString size)
]

{ #category : 'errors' }
LinearRegexTemplate >> signal: aReason at: aPosition in: aString [

	LinearRegexTemplateError new
		pattern: aString position: aPosition reason: aReason;
		signal
]
