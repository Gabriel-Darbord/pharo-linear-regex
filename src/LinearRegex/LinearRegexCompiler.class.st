"
I turn the tree of a pattern into a LinearRegexProgram. The nodes of the tree call me to add their instructions, from the end of the pattern to its beginning: so each one knows where a match goes on after it.

```smalltalk
| tree |
tree := (LinearRegexParser on: 'a+b') parse.
(LinearRegexCompiler on: 'a+b' options: LinearRegexOptions new) compile: tree. ""a LinearRegexProgram""
```

First I ask the tree for a simpler one that does the same. A repetition such as `{1000}` compiles its part a thousand times, so all work that can be done once is done there, and every node that is left adds an instruction.

I refuse a pattern that needs more instructions than the options allow. Numbers in a pattern multiply: `(?:a{30}){30}` needs 900 instructions.

A LinearRegex asks me for a second program when it is first asked whether a whole text matches. That program has one instruction more. My `reserve` keeps this one free in the first program, so both are refused or none, and a pattern that was accepted gives no error later.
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
		'arguments',
		'unitedRanges',
		'reserve'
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

	kinds size + reserve >= options maximumInstructions ifTrue: [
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
	"Answer the program that matches the node at any end. It keeps one instruction free, the one that compileWhole: adds."

	reserve := 1.
	^ self programFrom: { (self compile: aNode before: (self addMatch: 1)) }
]

{ #category : 'compiling' }
LinearRegexCompiler >> compile: aNode before: anInteger [

	^ (aNode simplifiedIn: self) compileIn: self before: anInteger
]

{ #category : 'compiling' }
LinearRegexCompiler >> compileAll: someRegexes [
	"Answer the program that knows which of the patterns match. The match of each one has its number."

	^ self programFrom: (someRegexes withIndexCollect: [ :each :index |
				   pattern := each pattern.
				   self compile: each tree before: (self addMatch: index) ]) asArray
]

{ #category : 'compiling' }
LinearRegexCompiler >> compileWhole: aNode [
	"Answer the program that matches the node only if it ends with the text. It has room for each node that compile: accepts."

	| end |
	end := self
		       addKind: #condition
		       next: (self addMatch: 1)
		       other: 0
		       argument: #endOfText.
	^ self programFrom: { (self compile: aNode before: end) }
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
	arguments := OrderedCollection new.
	unitedRanges := reserve := 0
]

{ #category : 'accessing' }
LinearRegexCompiler >> unionOf: someSets [
	"A short name such as `\pL` stands for hundreds of ranges, so a pattern can ask for many large unions. I count what they are made of."

	someSets asIdentitySet do: [ :each | unitedRanges := unitedRanges + (each ranges size // 2) ].
	self checkMemory: unitedRanges * 16.
	^ LinearRegexCharacterSet unionOf: someSets
]
