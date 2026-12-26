"
I match one character of a set: `a`, `.`, `[a-z]`, `\d`, `\p{Greek}`.

```smalltalk
(LinearRegex on: '[a-c]') tree set size. ""3""
```
"
Class {
	#name : 'LinearRegexCharacters',
	#superclass : 'LinearRegexNode',
	#instVars : [
		'set'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'compiling' }
LinearRegexCharacters >> compileIn: aCompiler before: anInteger [

	^ aCompiler addCharacters: set before: anInteger for: self
]

{ #category : 'private' }
LinearRegexCharacters >> computeIsNullable [

	^ false
]

{ #category : 'comparing' }
LinearRegexCharacters >> means: aNode [
	"My title can leave out characters."

	^ (super means: aNode) and: [ set = aNode set ]
]

{ #category : 'compiling' }
LinearRegexCharacters >> mergedWith: aNode [

	^ aNode mergedWithSet: set
]

{ #category : 'compiling' }
LinearRegexCharacters >> mergedWithSet: aCharacterSet [

	^ self class new
		  set: (LinearRegexCharacterSet unionOf: { aCharacterSet. set });
		  from: start to: stop
]

{ #category : 'accessing' }
LinearRegexCharacters >> set [

	^ set
]

{ #category : 'accessing' }
LinearRegexCharacters >> set: aCharacterSet [

	set := aCharacterSet
]

{ #category : 'printing' }
LinearRegexCharacters >> title [

	| text |
	text := set printString.
	^ text size > 60
		  ifTrue: [ 'one of {1}…], {2} characters' format: {
					  (text first: 50).
					  set size } ]
		  ifFalse: [ 'one of ' , text ]
]
