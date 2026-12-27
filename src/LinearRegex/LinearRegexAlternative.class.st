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

	| first |
	first := parts last compileIn: aCompiler before: anInteger.
	parts allButLast reverseDo: [ :each |
		first := aCompiler addSplit: (each compileIn: aCompiler before: anInteger) or: first for: self ].
	^ first
]

{ #category : 'private' }
LinearRegexAlternative >> computeIsNullable [

	^ parts anySatisfy: [ :each | each isNullable ]
]

{ #category : 'accessing' }
LinearRegexAlternative >> parts [

	^ parts
]

{ #category : 'accessing' }
LinearRegexAlternative >> parts: anArray [

	parts := anArray
]

{ #category : 'compiling' }
LinearRegexAlternative >> simplifiedIn: aCompiler [
	"Sets of characters that stand side by side are one set: `a|b|c` does the same as `[abc]`, and needs no choice. I unite all neighbours at once, because one after the other would copy the growing set each time."

	| simple neighbours |
	simple := OrderedCollection new.
	neighbours := OrderedCollection new.
	parts do: [ :each |
			each set ifNotNil: [ neighbours add: each ] ifNil: [
					self unite: neighbours into: simple in: aCompiler.
					neighbours := OrderedCollection new.
					simple add: (each simplifiedIn: aCompiler) ] ].
	self unite: neighbours into: simple in: aCompiler.
	simple size = 1 ifTrue: [ ^ simple first ].
	^ self class new
		  parts: simple asArray;
		  from: start to: stop
]

{ #category : 'printing' }
LinearRegexAlternative >> title [

	^ 'the first that leads to a match'
]

{ #category : 'private' }
LinearRegexAlternative >> unite: someNodes into: aCollection in: aCompiler [
	"Add one node for all these nodes of characters."

	someNodes size <= 1 ifTrue: [
			aCollection addAll: someNodes.
			^ self ].
	aCollection add: (LinearRegexCharacters new
			 set: (aCompiler unionOf: (someNodes collect: [ :each | each set ]));
			 from: someNodes first start to: someNodes last stop)
]
