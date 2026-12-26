"
I am a state of an automaton. My indexed part has the next state for each class of characters, or nil where nobody went yet.

My kernel says which instructions of the program I stand for. My kind says what the character beside me is: the edge of the text, a new line, a letter of a word, or another one. The conditions `^`, `$` and `\b` need that.

I am dead if nothing that comes can change the answer.
"
Class {
	#name : 'LinearRegexState',
	#superclass : 'Object',
	#type : 'variable',
	#instVars : [
		'kernel',
		'kind',
		'isMatch',
		'isDead',
		'isSpecial',
		'steps'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'testing' }
LinearRegexState >> isDead [

	^ isDead
]

{ #category : 'testing' }
LinearRegexState >> isMatch [

	^ isMatch
]

{ #category : 'testing' }
LinearRegexState >> isSpecial [
	"Answer whether a scan must stop and look: I say that something matched, or I am dead."

	^ isSpecial
]

{ #category : 'accessing' }
LinearRegexState >> kernel [

	^ kernel
]

{ #category : 'accessing' }
LinearRegexState >> kind [

	^ kind
]

{ #category : 'initialization' }
LinearRegexState >> setKernel: aCollection kind: aKind isMatch: aBoolean isDead: anotherBoolean [

	kernel := aCollection.
	kind := aKind.
	isMatch := aBoolean.
	isDead := anotherBoolean.
	isSpecial := isMatch or: [ isDead ]
]

{ #category : 'accessing' }
LinearRegexState >> steps [
	"What LinearRegexBackwardAutomaton found when it walked forward from here."

	^ steps
]

{ #category : 'accessing' }
LinearRegexState >> steps: aCollection [

	^ steps := aCollection
]
