"
I match my parts one after the other. Without a part, I match the empty text.

```smalltalk
(LinearRegex on: 'abc') tree parts size. ""3""
```
"
Class {
	#name : 'LinearRegexSequence',
	#superclass : 'LinearRegexNode',
	#instVars : [
		'parts'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'compiling' }
LinearRegexSequence >> compileIn: aCompiler before: anInteger [

	^ parts reversed inject: anInteger into: [ :next :each | each compileIn: aCompiler before: next ]
]

{ #category : 'private' }
LinearRegexSequence >> computeIsNullable [

	^ parts allSatisfy: [ :each | each isNullable ]
]

{ #category : 'testing' }
LinearRegexSequence >> isEmpty [

	^ parts isEmpty
]

{ #category : 'accessing' }
LinearRegexSequence >> parts [

	^ parts
]

{ #category : 'accessing' }
LinearRegexSequence >> parts: anArray [

	parts := anArray
]

{ #category : 'compiling' }
LinearRegexSequence >> simplifiedIn: aCompiler [

	| solid |
	solid := parts collect: [ :each | each simplifiedIn: aCompiler ] thenReject: [ :each | each isEmpty ].
	solid size = 1 ifTrue: [ ^ solid first ].
	^ self class new
		  parts: solid;
		  from: start to: stop
]

{ #category : 'printing' }
LinearRegexSequence >> title [

	^ parts
		  ifEmpty: [ 'nothing' ]
		  ifNotEmpty: [ 'one after the other' ]
]
