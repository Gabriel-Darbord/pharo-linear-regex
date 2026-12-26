"
I read a text forward and find where the first match ends.

The kernel of my states has the instructions where the threads of a Pike machine would be, the preferred one first. When one of them matches, all that come after it end.

```smalltalk
| regex |
regex := 'a+' asLinearRegex.
((LinearRegexForwardAutomaton on: regex program maximumMemory: 100000)
	 scan: ('baac' asLinearRegexTextFor: regex isPartial: false)
	 from: 1
	 anchored: false
	 earliest: false) end. ""4""
```
"
Class {
	#name : 'LinearRegexForwardAutomaton',
	#superclass : 'LinearRegexAutomaton',
	#instVars : [
		'queued'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'states' }
LinearRegexForwardAutomaton >> computeFrom: aState with: aClass [
	"The kernel of a state has the instructions where the threads of a Pike machine would be, the preferred one first. A thread that matches ends all after it."

	| kind bit kernel isMatch |
	generation := generation + 1.
	kind := program kindOf: aClass.
	bit := aState kind * 4 + kind + 1.
	kernel := OrderedCollection new.
	isMatch := aState kernel anySatisfy: [ :each | self follow: each with: aClass kinds: bit into: kernel ].
	^ self stateFor: kernel asArray kind: kind isMatch: isMatch isDead: kernel isEmpty
]

{ #category : 'matching' }
LinearRegexForwardAutomaton >> finishFrom: aPlace end: anotherPlace stop: aStop state: aState isUndecided: aBoolean [

	self countSteps: aStop - aPlace + 1.
	^ LinearRegexScan
		  end: anotherPlace
		  stop: aStop
		  state: aState
		  isUndecided: aBoolean
]

{ #category : 'states' }
LinearRegexForwardAutomaton >> follow: anInteger with: aClass kinds: aBit into: aKernel [
	"Follow the instructions until each way reads a character or stops. Answer whether one of them matched."

	| kinds arguments nexts pc |
	kinds := program kinds.
	arguments := program arguments.
	nexts := program nexts.
	self emptyStack.
	pc := anInteger.
	[
		[ pc isNotNil and: [ (visited at: pc) < generation ] ] whileTrue: [
				| kind next |
				visited at: pc put: generation.
				steps := steps + 1.
				kind := kinds at: pc.
				next := nil.
				kind == #character ifTrue: [ (arguments at: pc) = aClass ifTrue: [ self queue: (nexts at: pc) into: aKernel ] ].
				kind == #characters ifTrue: [ ((arguments at: pc) at: aClass) = 1 ifTrue: [ self queue: (nexts at: pc) into: aKernel ] ].
				kind == #split ifTrue: [
						next := nexts at: pc.
						stack addLast: (program others at: pc) ].
				kind == #condition ifTrue: [ ((arguments at: pc) bitAt: aBit) = 1 ifTrue: [ next := nexts at: pc ] ].
				kind == #save ifTrue: [ next := nexts at: pc ].
				kind == #match ifTrue: [ ^ true ].
				pc := next ].
		stack isEmpty ] whileFalse: [ pc := stack removeLast ].
	^ false
]

{ #category : 'states' }
LinearRegexForwardAutomaton >> queue: anInteger into: aKernel [

	(queued at: anInteger) = generation ifTrue: [ ^ self ].
	queued at: anInteger put: generation.
	aKernel addLast: anInteger
]

{ #category : 'matching' }
LinearRegexForwardAutomaton >> scan: aText from: aPlace anchored: isAnchored earliest: isEarliest [
	"Look for the end of the first match, and answer a LinearRegexScan. If the earliest end is enough, stop as soon as any match ends, even if the preferred one is longer."

	| contents limit direct alphabet edge size place state last |
	alphabet := program alphabet.
	edge := alphabet edge.
	direct := alphabet direct.
	contents := aText contents.
	size := aText size.
	limit := aText directLimit.
	place := aPlace.
	state := self startStateAfter: (aText classBefore: place in: alphabet) anchored: isAnchored.
	[
		| code class next after |
		after := place + 1.
		place > size
			ifTrue: [
				aText isPartial ifTrue: [ ^ self finishFrom: aPlace end: last stop: place state: state isUndecided: true ].
				class := edge ]
			ifFalse: [
				(code := (contents at: place) asInteger) < limit
					ifTrue: [ class := direct at: code + 1 ]
					ifFalse: [
						after := aText placeAfter: place.
						class := aText classAt: place in: alphabet ] ].
		next := (state at: class) ifNil: [ self from: state with: class ].
		next isSpecial ifTrue: [
			next isMatch ifTrue: [ last := place ].
			(next isDead or: [ isEarliest and: [ last isNotNil ] ]) ifTrue: [ ^ self finishFrom: aPlace end: last stop: place state: next isUndecided: false ] ].
		state := next.
		place := after ] repeat
]

{ #category : 'initialization' }
LinearRegexForwardAutomaton >> setProgram: aProgram maximumMemory: aSize [

	super setProgram: aProgram maximumMemory: aSize.
	queued := Array new: aProgram size withAll: 0
]

{ #category : 'states' }
LinearRegexForwardAutomaton >> sizeOfKernel: anArray [

	^ anArray size * 8
]

{ #category : 'states' }
LinearRegexForwardAutomaton >> startKernelAnchored: aBoolean [

	^ { (aBoolean
		   ifTrue: [ program start ]
		   ifFalse: [ program searchStart ]) }
]

{ #category : 'states' }
LinearRegexForwardAutomaton >> startStateAfter: aClass anchored: aBoolean [
	"Answer the state before the first character, when a character of the class came before."

	| kind index |
	kind := program kindOf: aClass.
	index := kind + (aBoolean
			         ifTrue: [ 1 ]
			         ifFalse: [ 5 ]).
	^ (startStates at: index) ifNil: [
		  mutex critical: [
			  | state |
			  state := self
				           stateFor: (self startKernelAnchored: aBoolean)
				           kind: kind
				           isMatch: false
				           isDead: false.
			  startStates at: index put: state ] ]
]
