"
I match my part and remember where it was: `(a)`, `(?<name>a)`. My number counts the opening parentheses, from 1. A group that remembers nothing, such as `(?:a)`, leaves no node.

```smalltalk
(LinearRegex on: '(?<year>\d+)') tree name. ""'year'""
```
"
Class {
	#name : 'LinearRegexGroup',
	#superclass : 'LinearRegexNode',
	#instVars : [
		'part',
		'number',
		'name'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'compiling' }
LinearRegexGroup >> compileIn: aCompiler before: anInteger [

	| close |
	close := aCompiler addSave: number * 2 + 2 before: anInteger for: self.
	^ aCompiler addSave: number * 2 + 1 before: (part compileIn: aCompiler before: close) for: self
]

{ #category : 'private' }
LinearRegexGroup >> computeIsNullable [

	^ part isNullable
]

{ #category : 'accessing' }
LinearRegexGroup >> name [
	"Answer nil if I have no name."

	^ name
]

{ #category : 'accessing' }
LinearRegexGroup >> name: aString [

	name := aString
]

{ #category : 'accessing' }
LinearRegexGroup >> number [

	^ number
]

{ #category : 'accessing' }
LinearRegexGroup >> number: anInteger [

	number := anInteger
]

{ #category : 'accessing' }
LinearRegexGroup >> part [

	^ part
]

{ #category : 'accessing' }
LinearRegexGroup >> part: aNode [

	part := aNode
]

{ #category : 'accessing' }
LinearRegexGroup >> parts [

	^ { part }
]

{ #category : 'compiling' }
LinearRegexGroup >> simplifiedIn: aCompiler [

	^ self copy part: (part simplifiedIn: aCompiler)
]

{ #category : 'printing' }
LinearRegexGroup >> title [

	^ name
		  ifNil: [ 'group {1}' format: { number } ]
		  ifNotNil: [ 'group {1}, {2}' format: {
					  number.
					  name } ]
]
