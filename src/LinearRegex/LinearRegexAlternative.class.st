"
I match one of my parts, and prefer the first one that leads to a match.

```smalltalk
((LinearRegex on: 'a|ab') matchIn: 'ab') contents. ""'a'""
```
"
Class {
	#name : 'LinearRegexAlternative',
	#superclass : 'LinearRegexNode',
	#instVars : [
		'parts'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'compiling' }
LinearRegexAlternative >> compileIn: aCompiler before: anInteger [

	| nodes first |
	nodes := self mergedParts.
	first := nodes last compileIn: aCompiler before: anInteger.
	nodes allButLast reverseDo: [ :each |
		first := aCompiler addSplit: (each compileIn: aCompiler before: anInteger) or: first for: self ].
	^ first
]

{ #category : 'private' }
LinearRegexAlternative >> computeIsNullable [

	^ parts anySatisfy: [ :each | each isNullable ]
]

{ #category : 'compiling' }
LinearRegexAlternative >> mergedParts [
	"Two sets of characters that stand side by side are one set: `a|b` does the same as `[ab]`, and needs no choice."

	| merged |
	merged := OrderedCollection new.
	parts do: [ :each |
		(merged isEmpty ifFalse: [ merged last mergedWith: each ])
			ifNil: [ merged add: each ]
			ifNotNil: [ :node | merged at: merged size put: node ] ].
	^ merged
]

{ #category : 'accessing' }
LinearRegexAlternative >> parts [

	^ parts
]

{ #category : 'accessing' }
LinearRegexAlternative >> parts: anArray [

	parts := anArray
]

{ #category : 'printing' }
LinearRegexAlternative >> title [

	^ 'the first that leads to a match'
]
