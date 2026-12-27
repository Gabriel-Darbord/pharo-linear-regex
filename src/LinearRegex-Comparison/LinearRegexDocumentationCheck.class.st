"
I run the examples in the README and the pages of `docs`, and look whether they do what they say.

```smalltalk
| check |
check := LinearRegexDocumentationCheck new.
check checkFolder: 'pharo-linear-regex' asFileReference.
check faults. ""an OrderedCollection()""
check count. ""how many values I compared""
```

I read each block of code that is marked as Smalltalk. A statement ends with a period at the end of a line, and the next one begins at the left margin. When a comment follows a statement on its last line, it must be what the value prints. For an error, it is the name of the class, a colon and the message. A statement without a comment only has to run without an error. I leave out blocks that load a project or need a file.
"
Class {
	#name : 'LinearRegexDocumentationCheck',
	#superclass : 'Object',
	#instVars : [
		'faults',
		'count'
	],
	#category : 'LinearRegex-Comparison',
	#package : 'LinearRegex-Comparison'
}

{ #category : 'private' }
LinearRegexDocumentationCheck >> blocksIn: aString [

	| parts |
	parts := aString withUnixLineEndings splitOn: '```'.
	^ parts select: [ :each | each beginsWith: 'smalltalk' ] thenCollect: [ :each | (each allButFirst: 9) trim ]
]

{ #category : 'checking' }
LinearRegexDocumentationCheck >> check: aStatement after: aString in: aName [

	| found |
	found := self valueOf: (self codeOf: aStatement) after: aString.
	(self commentOf: aStatement)
		ifNil: [ (found includesSubstring: 'Error: ') ifFalse: [ ^ self ] ]
		ifNotNil: [ :expected |
				count := count + 1.
				found = expected ifTrue: [ ^ self ] ].
	faults add: {
			aName.
			aStatement.
			found }
]

{ #category : 'checking' }
LinearRegexDocumentationCheck >> checkBlock: aString in: aName [

	| before |
	(#( 'Metacello' 'asFileReference' ) anySatisfy: [ :each | aString includesSubstring: each ]) ifTrue: [ ^ self ].
	before := ''.
	(self statementsIn: aString) do: [ :each |
			self check: each after: before in: aName.
			before := before , each , String lf ]
]

{ #category : 'checking' }
LinearRegexDocumentationCheck >> checkFile: aFileReference [

	(self blocksIn: aFileReference contents) do: [ :each | self checkBlock: each in: aFileReference basename ]
]

{ #category : 'checking' }
LinearRegexDocumentationCheck >> checkFolder: aFileReference [

	self checkFile: aFileReference / 'README.md'.
	(aFileReference / 'docs') files select: [ :each | each extension = 'md' ] thenDo: [ :each | self checkFile: each ]
]

{ #category : 'private' }
LinearRegexDocumentationCheck >> codeOf: aString [
	"Answer the text without the comment at its end."

	| place |
	place := aString findString: '. "' startingAt: 1.
	^ (place > 0 and: [ aString endsWith: '"' ])
		  ifTrue: [ aString first: place ]
		  ifFalse: [ aString ]
]

{ #category : 'private' }
LinearRegexDocumentationCheck >> commentOf: aString [
	"A quote in a comment is written twice."

	| code |
	code := self codeOf: aString.
	code size = aString size ifTrue: [ ^ nil ].
	^ (aString allButFirst: code size + 2) allButLast copyReplaceAll: '""' with: '"'
]

{ #category : 'accessing' }
LinearRegexDocumentationCheck >> count [
	"How many values I compared with what the text says."

	^ count
]

{ #category : 'private' }
LinearRegexDocumentationCheck >> endsStatement: someLines [

	someLines ifEmpty: [ ^ false ].
	^ (self codeOf: someLines last) endsWith: '.'
]

{ #category : 'accessing' }
LinearRegexDocumentationCheck >> faults [

	^ faults
]

{ #category : 'initialization' }
LinearRegexDocumentationCheck >> initialize [

	super initialize.
	faults := OrderedCollection new.
	count := 0
]

{ #category : 'private' }
LinearRegexDocumentationCheck >> statementsIn: aString [
	"Answer the statements, each with the comment behind it. A declaration of variables stays with the first one."

	| statements lines |
	statements := OrderedCollection new.
	lines := OrderedCollection new.
	aString lines do: [ :line |
			((self endsStatement: lines) and: [ line isEmpty or: [ line first isSeparator not ] ]) ifTrue: [
					statements add: (String lf join: lines).
					lines := OrderedCollection new ].
			line ifNotEmpty: [ lines add: line ] ].
	lines ifNotEmpty: [ statements add: (String lf join: lines) ].
	^ statements
]

{ #category : 'private' }
LinearRegexDocumentationCheck >> valueOf: aString after: anotherString [
	"Run all that comes before as well, because the statement can use its variables."

	| declaration statement |
	declaration := ''.
	statement := aString.
	(aString beginsWith: '|') ifTrue: [
			declaration := aString lines first.
			statement := aString allButFirst: declaration size ].
	^ [ (self class compiler evaluate: anotherString , declaration , String lf , '^ ' , statement trim) printString ]
		  on: Error
		  do: [ :error | error class name , ': ' , error messageText ]
]
