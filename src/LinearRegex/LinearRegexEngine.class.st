"
I find matches with two automata. `LinearRegexForwardAutomaton` reads forward and finds where the first match ends. `LinearRegexBackwardAutomaton` reads backward from there and finds where it begins. If somebody asks for groups, I walk once more over the match, guided by the states of the second one.

So a character is read a fixed number of times, whatever the pattern is.

```smalltalk
| regex |
regex := '(a)(b)?' asLinearRegex.
regex engine
	matchIn: ('xab' asLinearRegexTextFor: regex isPartial: false)
	from: 1
	anchored: false
	groups: 2. ""#(2 4 2 3 3 4)""
```

`steps` counts my work and `memory` the size of my states. The tests use both.
"
Class {
	#name : 'LinearRegexEngine',
	#superclass : 'Object',
	#instVars : [
		'program',
		'forward',
		'backward',
		'openBackward',
		'maximumMemory'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'instance creation' }
LinearRegexEngine class >> on: aProgram maximumMemory: aSize [

	^ self new setProgram: aProgram maximumMemory: aSize
]

{ #category : 'matching' }
LinearRegexEngine >> matchIn: aText from: aPlace anchored: isAnchored groups: aNumber [
	"Answer an array with the place where the first match begins and the one where it ends, then the same for each of so many groups. A group that took no part has nil. Answer nil if there is no match. An anchored match begins at the given place."

	^ (forward
		   scan: aText
		   from: aPlace
		   anchored: isAnchored
		   earliest: false) end ifNotNil: [ :end |
			  self
				  matchIn: aText
				  from: aPlace
				  to: end
				  anchored: isAnchored
				  groups: aNumber ]
]

{ #category : 'matching' }
LinearRegexEngine >> matchIn: aText from: aPlace to: anEnd anchored: isAnchored groups: aNumber [
	"The first match ends at this place. Read backward to find where it begins, then go forward along the way that it took."

	| trace |
	aNumber = 0 ifTrue: [
			^ {
				  (isAnchored
					   ifTrue: [ aPlace ]
					   ifFalse: [ backward startIn: aText from: anEnd downTo: aPlace ]).
				  anEnd } ].
	trace := LinearRegexTrace on: aText automaton: backward.
	trace runFrom: anEnd downTo: aPlace.
	^ self
		  walk: trace
		  in: aText
		  from: (isAnchored
				   ifTrue: [ aPlace ]
				   ifFalse: [ trace firstStart ])
		  groups: aNumber
]

{ #category : 'matching' }
LinearRegexEngine >> matches: aText from: aPlace anchored: isAnchored [
	"Answer whether there is a match. I stop at the first place that says so."

	^ (forward
		   scan: aText
		   from: aPlace
		   anchored: isAnchored
		   earliest: true) end isNotNil
]

{ #category : 'accessing' }
LinearRegexEngine >> memory [
	"About how many bytes the states of my automata take."

	^ forward memory + backward memory + (openBackward ifNil: [ 0 ] ifNotNil: [ :automaton | automaton memory ])
]

{ #category : 'accessing' }
LinearRegexEngine >> openBackward [
	"The automaton that reads a whole text backward and knows where any match can begin. Few texts need it."

	^ openBackward ifNil: [ openBackward := LinearRegexBackwardAutomaton on: program maximumMemory: maximumMemory isOpen: true ]
]

{ #category : 'accessing' }
LinearRegexEngine >> program [

	^ program
]

{ #category : 'matching' }
LinearRegexEngine >> scan: aText from: aPlace anchored: isAnchored [
	"Answer a LinearRegexScan with the end of the first match."

	^ forward
		  scan: aText
		  from: aPlace
		  anchored: isAnchored
		  earliest: false
]

{ #category : 'initialization' }
LinearRegexEngine >> setProgram: aProgram maximumMemory: aSize [

	program := aProgram.
	maximumMemory := aSize.
	forward := LinearRegexForwardAutomaton on: aProgram maximumMemory: aSize.
	backward := LinearRegexBackwardAutomaton on: aProgram maximumMemory: aSize isOpen: false
]

{ #category : 'matching' }
LinearRegexEngine >> startIn: aText of: aScan downTo: aPlace [
	"The text stopped before the scan could decide. Answer the place from where the text is still needed."

	^ (backward
		   startIn: aText
		   of: aScan state
		   at: aScan stop
		   downTo: aPlace) ifNil: [ aScan stop ]
]

{ #category : 'accessing' }
LinearRegexEngine >> steps [
	"How much work I did until now, without a clock."

	^ forward steps + backward steps + (openBackward ifNil: [ 0 ] ifNotNil: [ :automaton | automaton steps ])
]

{ #category : 'matching' }
LinearRegexEngine >> traceOf: aText downTo: aPlace [
	"Answer a trace that knows of each place, from the given one to the end, whether a match begins there."

	^ (LinearRegexTrace on: aText automaton: self openBackward) runFrom: aText size + 1 downTo: aPlace
]

{ #category : 'matching' }
LinearRegexEngine >> walk: aTrace in: aText from: aPlace groups: aNumber [
	"Go forward along the preferred way that the states of the trace say leads to a match. Answer nil if there is none from this place."

	| result pc place kind count |
	pc := program start.
	place := aPlace.
	kind := program kindOf: (aText classBefore: place in: program alphabet).
	count := 1.
	[ pc isNil ] whileFalse: [
			| state step |
			state := aTrace stateAt: place.
			step := aTrace automaton stepFrom: pc in: state after: kind.
			step == #none ifTrue: [
					aTrace automaton countSteps: count.
					^ nil ].
			result ifNil: [
					result := Array new: aNumber * 2 + 2.
					result at: 1 put: place ].
			step slots ifNotNil: [ :slots |
					count := count + slots size.
					slots do: [ :each | each <= result size ifTrue: [ result at: each put: place ] ] ].
			pc := step next.
			kind := state kind.
			pc ifNil: [ result at: 2 put: place ] ifNotNil: [
					count := count + 1.
					place := aText placeAfter: place ] ].
	aTrace automaton countSteps: count.
	^ result
]
