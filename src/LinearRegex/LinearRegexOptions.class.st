"
I say how a pattern is read, and how much a stranger may ask for. Each of my limits has a value that is good for a server.

```smalltalk
LinearRegex on: 'hello' options: LinearRegexOptions new ignoreCase.
LinearRegex on: 'a{500}' options: (LinearRegexOptions new maximumInstructions: 1000).
```

- `flags`: the letters of `(?ims)`, as if the pattern began with them.
- `maximumPatternSize`: how many characters a pattern may have.
- `maximumDepth`: how many groups may be in each other.
- `maximumInstructions`: how large the program of a pattern may be. The time for one character of a text can grow with it.
- `maximumMemory`: how many bytes the tables of one automaton may take. When they are full, they are made again.
- `readsBytesAsCharacters`: whether each byte of a byte array is one character. If not, a byte array is text in UTF-8.
"
Class {
	#name : 'LinearRegexOptions',
	#superclass : 'Object',
	#instVars : [
		'flags',
		'maximumPatternSize',
		'maximumDepth',
		'maximumInstructions',
		'maximumMemory',
		'readsBytesAsCharacters'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'flags' }
LinearRegexOptions >> dotMatchesNewLine [
	"The same as a pattern that begins with `(?s)`."

	flags := flags , 's'
]

{ #category : 'accessing' }
LinearRegexOptions >> flags [

	^ flags
]

{ #category : 'accessing' }
LinearRegexOptions >> flags: aString [

	flags := aString
]

{ #category : 'flags' }
LinearRegexOptions >> ignoreCase [
	"The same as a pattern that begins with `(?i)`."

	flags := flags , 'i'
]

{ #category : 'initialization' }
LinearRegexOptions >> initialize [

	super initialize.
	flags := ''.
	maximumPatternSize := 100000.
	maximumDepth := 1000.
	maximumInstructions := 10000.
	maximumMemory := 8 * 1024 * 1024.
	readsBytesAsCharacters := false
]

{ #category : 'accessing' }
LinearRegexOptions >> maximumDepth [

	^ maximumDepth
]

{ #category : 'accessing' }
LinearRegexOptions >> maximumDepth: anInteger [

	maximumDepth := anInteger
]

{ #category : 'accessing' }
LinearRegexOptions >> maximumInstructions [

	^ maximumInstructions
]

{ #category : 'accessing' }
LinearRegexOptions >> maximumInstructions: anInteger [

	maximumInstructions := anInteger
]

{ #category : 'accessing' }
LinearRegexOptions >> maximumMemory [

	^ maximumMemory
]

{ #category : 'accessing' }
LinearRegexOptions >> maximumMemory: anInteger [

	maximumMemory := anInteger
]

{ #category : 'accessing' }
LinearRegexOptions >> maximumPatternSize [

	^ maximumPatternSize
]

{ #category : 'accessing' }
LinearRegexOptions >> maximumPatternSize: anInteger [

	maximumPatternSize := anInteger
]

{ #category : 'flags' }
LinearRegexOptions >> multiline [
	"The same as a pattern that begins with `(?m)`."

	flags := flags , 'm'
]

{ #category : 'flags' }
LinearRegexOptions >> preferLazy [
	"The same as a pattern that begins with `(?U)`."

	flags := flags , 'U'
]

{ #category : 'testing' }
LinearRegexOptions >> readsBytesAsCharacters [

	^ readsBytesAsCharacters
]

{ #category : 'accessing' }
LinearRegexOptions >> readsBytesAsCharacters: aBoolean [

	readsBytesAsCharacters := aBoolean
]
