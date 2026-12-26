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
