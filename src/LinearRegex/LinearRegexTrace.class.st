"
I keep the states of a `LinearRegexBackwardAutomaton` for the places of a text, so that the walk forward can ask for them.

A long match has many places. I keep the states of one block of them, and only the first state of each other block. When the walk comes to the next block, I run over that one again. So each place is read twice at most, and I need little memory.
"
Class {
	#name : 'LinearRegexTrace',
	#superclass : 'Object',
	#instVars : [
		'automaton',
		'text',
		'lowest',
		'blockSize',
		'checkpoints',
		'states',
		'offset',
		'highest',
		'firstStart',
		'below'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'instance creation' }
LinearRegexTrace class >> on: aText automaton: aBackwardAutomaton [

	^ self new setAutomaton: aBackwardAutomaton text: aText blockSize: aBackwardAutomaton blockSize
]

{ #category : 'accessing' }
LinearRegexTrace >> automaton [

	^ automaton
]

{ #category : 'private' }
LinearRegexTrace >> fillBlockFrom: aPlace state: aState [
	"Keep the states of one block, from its last place backward. Answer the state at the place before the block, or nil if nothing before can lead to a match."

	| alphabet direct contents limit place state |
	alphabet := automaton alphabet.
	direct := alphabet direct.
	contents := text contents.
	limit := text directLimit.
	place := aPlace.
	state := aState.
	highest := aPlace.
	states ifNil: [ states := Array new: (blockSize min: aPlace - lowest + 1) ].
	offset := aPlace - states size.
	[ place > offset ] whileTrue: [
			| code class next before |
			states at: place - offset put: state.
			before := place - 1.
			class := (before > 0 and: [ (code := (contents at: before) asInteger) < limit ])
				         ifTrue: [ direct at: code + 1 ]
				         ifFalse: [
						         before > 0 ifTrue: [ before := text placeBefore: place ].
						         text classBefore: place in: alphabet ].
			next := (state at: class) ifNil: [ automaton from: state with: class ].
			next isMatch ifTrue: [ firstStart := place ].
			(next isDead or: [ place <= lowest ]) ifTrue: [
					automaton countSteps: aPlace - place + 1.
					^ nil ].
			state := next.
			place := before ].
	automaton countSteps: aPlace - place.
	below := place.
	^ state
]

{ #category : 'private' }
LinearRegexTrace >> fillNextBlock [
	"Run again over the block after this one."

	| checkpoint first |
	automaton makeRoom.
	checkpoint := checkpoints removeLast.
	first := firstStart.
	self fillBlockFrom: checkpoint first state: (automaton
			 stateFor: checkpoint second
			 kind: checkpoint third
			 isMatch: checkpoint fourth
			 isDead: false).
	firstStart := first
]

{ #category : 'accessing' }
LinearRegexTrace >> firstStart [
	"The first place where a match begins, or nil."

	^ firstStart
]

{ #category : 'running' }
LinearRegexTrace >> runFrom: aPlace downTo: anotherPlace [
	"Read the text backward, and keep the states of the last block that I come to, which is the first one that somebody asks for. Of the other blocks I keep how they begin."

	| place state next |
	automaton makeRoom.
	lowest := anotherPlace.
	place := aPlace.
	state := automaton stateBefore: (text classAt: place in: automaton alphabet).
	[ (next := self fillBlockFrom: place state: state) isNil ] whileFalse: [
			checkpoints ifNil: [ checkpoints := OrderedCollection new ].
			checkpoints addLast: {
					place.
					state kernel.
					state kind.
					state isMatch }.
			place := below.
			state := next ]
]

{ #category : 'initialization' }
LinearRegexTrace >> setAutomaton: aBackwardAutomaton text: aText blockSize: anInteger [

	automaton := aBackwardAutomaton.
	text := aText.
	blockSize := anInteger
]

{ #category : 'accessing' }
LinearRegexTrace >> stateAt: aPlace [
	"Answer the state at a place. Nobody may ask for a place before one that I was asked for already."

	[ aPlace > highest ] whileTrue: [ self fillNextBlock ].
	^ states at: aPlace - offset
]
