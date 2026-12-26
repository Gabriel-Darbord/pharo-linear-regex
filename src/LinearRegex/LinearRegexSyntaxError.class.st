"
A pattern cannot be read. I know the reason, and the place in the pattern where the trouble begins, counted from 1.

```smalltalk
[ LinearRegex on: 'a|*' ] on: LinearRegexSyntaxError do: [ :error | error position ]. ""3""
```
"
Class {
	#name : 'LinearRegexSyntaxError',
	#superclass : 'LinearRegexError',
	#instVars : [
		'pattern',
		'position',
		'reason'
	],
	#category : 'LinearRegex-Errors',
	#package : 'LinearRegex',
	#tag : 'Errors'
}

{ #category : 'accessing' }
LinearRegexSyntaxError >> messageText [

	^ '{1}, at {2} in the {3} {4}' format: { reason. position. self subject. pattern truncateWithElipsisTo: 80 }
]

{ #category : 'accessing' }
LinearRegexSyntaxError >> pattern [

	^ pattern
]

{ #category : 'initialization' }
LinearRegexSyntaxError >> pattern: aString position: anInteger reason: anotherString [

	pattern := aString.
	position := anInteger.
	reason := anotherString
]

{ #category : 'accessing' }
LinearRegexSyntaxError >> position [
	"The place in the pattern, counted from 1. It is after the last character if something is missing there."

	^ position
]

{ #category : 'accessing' }
LinearRegexSyntaxError >> reason [
	"What is wrong, without the place."

	^ reason
]

{ #category : 'private' }
LinearRegexSyntaxError >> subject [
	"What the position is in."

	^ 'pattern'
]
