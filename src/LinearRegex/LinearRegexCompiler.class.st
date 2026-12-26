"
I turn the tree of a pattern into a LinearRegexProgram. The nodes of the tree call me to add their instructions, from the end of the pattern to its beginning: so each one knows where a match goes on after it.

```smalltalk
| tree |
tree := (LinearRegexParser on: 'a+b') parse.
(LinearRegexCompiler on: 'a+b' options: LinearRegexOptions new) compile: tree. ""a LinearRegexProgram""
```

I refuse a pattern that needs more instructions than the options allow. Numbers in a pattern multiply: `(?:a{30}){30}` needs 900 instructions.
"
Class {
	#name : 'LinearRegexCompiler',
	#superclass : 'Object',
	#instVars : [
		'options',
		'pattern',
		'kinds',
		'nexts',
		'others',
		'arguments'
	],
	#category : 'LinearRegex-Programs',
	#package : 'LinearRegex',
	#tag : 'Programs'
}

{ #category : 'instance creation' }
LinearRegexCompiler class >> on: aString options: someOptions [
	"The text of the pattern is only for the messages of errors."

	^ self new setPattern: aString options: someOptions
]

{ #category : 'adding' }
LinearRegexCompiler >> addCharacters: aSet before: anInteger for: aNode [

	^ self
		  addKind: #characters
		  next: anInteger
		  other: 0
		  argument: aSet
		  for: aNode
]

{ #category : 'adding' }
LinearRegexCompiler >> addCondition: aSymbol before: anInteger for: aNode [

	^ self
		  addKind: #condition
		  next: anInteger
		  other: 0
		  argument: aSymbol
		  for: aNode
]

{ #category : 'private' }
LinearRegexCompiler >> addKind: aSymbol next: anInteger other: anotherInteger argument: anObject [

	kinds add: aSymbol.
	nexts add: anInteger.
	others add: anotherInteger.
	arguments add: anObject.
	^ kinds size
]

{ #category : 'private' }
LinearRegexCompiler >> addKind: aSymbol next: anInteger other: anotherInteger argument: anObject for: aNode [

	kinds size >= options maximumInstructions ifTrue: [
			LinearRegexLimitError new
				pattern: pattern
				position: aNode start
				reason: ('The pattern needs more than {1} instructions' format: { options maximumInstructions });
				signal ].
	^ self
		  addKind: aSymbol
		  next: anInteger
		  other: anotherInteger
		  argument: anObject
]

{ #category : 'adding' }
LinearRegexCompiler >> addMatch: aNumber [

	^ self
		  addKind: #match
		  next: 0
		  other: 0
		  argument: aNumber
]

{ #category : 'adding' }
LinearRegexCompiler >> addSave: aSlot before: anInteger for: aNode [

	^ self
		  addKind: #save
		  next: anInteger
		  other: 0
		  argument: aSlot
		  for: aNode
]

{ #category : 'adding' }
LinearRegexCompiler >> addSplit: anInteger or: anotherInteger for: aNode [
	"The first way is tried first."

	^ self
		  addKind: #split
		  next: anInteger
		  other: anotherInteger
		  argument: nil
		  for: aNode
]

{ #category : 'accessing' }
LinearRegexCompiler >> checkMemory: aSize [
	"A program that needs so many bytes for its tables must fit in the options."

	aSize > options maximumMemory ifTrue: [
		LinearRegexLimitError new
			pattern: pattern position: 1 reason: 'The sets of characters in the pattern need too much memory';
			signal ]
]

{ #category : 'compiling' }
LinearRegexCompiler >> compile: aNode [
	"Answer the program that matches the node at any end."

	^ self programFrom: { (aNode compileIn: self before: (self addMatch: 1)) }
]

{ #category : 'compiling' }
LinearRegexCompiler >> compileAll: someRegexes [
	"Answer the program that knows which of the patterns match. The match of each one has its number."

	^ self programFrom: (someRegexes withIndexCollect: [ :each :index |
			   pattern := each pattern.
			   each tree compileIn: self before: (self addMatch: index) ]) asArray
]

{ #category : 'compiling' }
LinearRegexCompiler >> compileWhole: aNode [
	"Answer the program that matches the node only if it ends with the text."

	^ self programFrom: { (aNode compileIn: self before: (self addCondition: #endOfText before: (self addMatch: 1) for: aNode)) }
]

{ #category : 'adding' }
LinearRegexCompiler >> connect: aLoop to: anInteger or: anotherInteger [
	"Say where a loop goes, now that its part is there."

	nexts at: aLoop put: anInteger.
	others at: aLoop put: anotherInteger
]

{ #category : 'private' }
LinearRegexCompiler >> programFrom: anArray [
	"These are the places where the patterns begin. Add the loop that skips characters until a match begins, and answer the program."

	| any search |
	any := self
		       addKind: #characters
		       next: 0
		       other: 0
		       argument: LinearRegexCharacterSet all.
	search := self
		          addKind: #split
		          next: anArray first
		          other: any
		          argument: nil.
	nexts at: any put: search.
	^ LinearRegexProgram new
		  setKinds: kinds asArray
		  nexts: nexts asArray
		  others: others asArray
		  arguments: arguments asArray
		  starts: anArray
		  searchStart: search
		  compiler: self
]

{ #category : 'initialization' }
LinearRegexCompiler >> setPattern: aString options: someOptions [

	pattern := aString.
	options := someOptions.
	kinds := OrderedCollection new.
	nexts := OrderedCollection new.
	others := OrderedCollection new.
	arguments := OrderedCollection new
]
