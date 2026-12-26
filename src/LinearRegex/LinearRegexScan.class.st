"
I am what `LinearRegexForwardAutomaton` found out about a text: where the first match ends, where the automaton had to read to before it knew that, and the state it was in there.

A part of a stream can end before the automaton knows. Then I am undecided.

```smalltalk
| regex |
regex := 'a+' asLinearRegex.
(regex engine scan: ('baac' asLinearRegexTextFor: regex isPartial: false) from: 1 anchored: false) end. ""4""
```
"
Class {
	#name : 'LinearRegexScan',
	#superclass : 'Object',
	#instVars : [
		'end',
		'stop',
		'state',
		'isUndecided'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'instance creation' }
LinearRegexScan class >> end: anInteger stop: anotherInteger state: aState isUndecided: aBoolean [

	^ self basicNew
		  setEnd: anInteger
		  stop: anotherInteger
		  state: aState
		  isUndecided: aBoolean
]

{ #category : 'accessing' }
LinearRegexScan >> end [
	"The place where the first match ends, or nil if there is none."

	^ end
]

{ #category : 'testing' }
LinearRegexScan >> isUndecided [
	"Answer whether the text stopped before I knew the end."

	^ isUndecided
]

{ #category : 'initialization' }
LinearRegexScan >> setEnd: anInteger stop: anotherInteger state: aState isUndecided: aBoolean [

	end := anInteger.
	stop := anotherInteger.
	state := aState.
	isUndecided := aBoolean
]

{ #category : 'accessing' }
LinearRegexScan >> state [
	"The state where I stopped."

	^ state
]

{ #category : 'accessing' }
LinearRegexScan >> stop [
	"The place where I had to read to before I knew that."

	^ stop
]
