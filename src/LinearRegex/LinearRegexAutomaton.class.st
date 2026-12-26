"
I am an automaton that makes its states when a text needs them.

A state stands for all the ways that a match could go at one place. So I read each character once, however many ways there are. Most often the next state is there already and a step is one lookup. Else I follow the instructions of the program, each one at most once.

The number of states can be huge. When those that I have take more memory than the maximum, I forget them all and begin again. A text then costs more, but never more than its length times the size of the program.

Processes can share me. They read the states without waiting, and only one at a time makes a new one.

Subclasses say what the kernel of a state is and how to compute the next one: `computeFrom:with:` and `sizeOfKernel:`.
"
Class {
	#name : 'LinearRegexAutomaton',
	#superclass : 'Object',
	#instVars : [
		'program',
		'maximumMemory',
		'states',
		'startStates',
		'memory',
		'mutex',
		'visited',
		'generation',
		'stack',
		'steps'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'instance creation' }
LinearRegexAutomaton class >> on: aProgram maximumMemory: aSize [

	^ self basicNew setProgram: aProgram maximumMemory: aSize
]

{ #category : 'accessing' }
LinearRegexAutomaton >> alphabet [

	^ program alphabet
]

{ #category : 'states' }
LinearRegexAutomaton >> computeFrom: aState with: aClass [

	^ self subclassResponsibility
]

{ #category : 'accessing' }
LinearRegexAutomaton >> countSteps: anInteger [

	steps := steps + anInteger
]

{ #category : 'private' }
LinearRegexAutomaton >> emptyStack [
	"`removeAll` makes a new array as large as the stack ever was. That would cost the size of the program for each thread."

	[ stack isEmpty ] whileFalse: [ stack removeLast ]
]

{ #category : 'initialization' }
LinearRegexAutomaton >> forgetStates [
	"Begin with empty tables again. A scan that still holds an old state can go on: the old states die with it."

	states := Dictionary new.
	startStates := Array new: 8.
	memory := 0
]

{ #category : 'states' }
LinearRegexAutomaton >> from: aState with: aClass [
	"Answer the state after a character of the class. Only here one process at a time works: the others read what is there."

	^ mutex critical: [
		  (aState at: aClass) ifNil: [
			  | next |
			  next := self computeFrom: aState with: aClass.
			  aState at: aClass put: next.
			  next ] ]
]

{ #category : 'testing' }
LinearRegexAutomaton >> isFull [
	"Answer whether my tables take all the memory that they may have."

	^ memory >= maximumMemory
]

{ #category : 'states' }
LinearRegexAutomaton >> makeRoom [
	"A new walk begins, and nobody needs the states of the last one. If my tables are full, begin again."

	self isFull ifTrue: [ mutex critical: [ self forgetStates ] ]
]

{ #category : 'accessing' }
LinearRegexAutomaton >> memory [
	"About how many bytes my states take."

	^ memory
]

{ #category : 'accessing' }
LinearRegexAutomaton >> program [

	^ program
]

{ #category : 'initialization' }
LinearRegexAutomaton >> setProgram: aProgram maximumMemory: aSize [

	program := aProgram.
	maximumMemory := aSize.
	mutex := Mutex new.
	visited := Array new: aProgram size withAll: 0.
	generation := 0.
	steps := 0.
	stack := OrderedCollection new.
	self forgetStates
]

{ #category : 'states' }
LinearRegexAutomaton >> sizeOfKernel: aCollection [

	^ self subclassResponsibility
]

{ #category : 'states' }
LinearRegexAutomaton >> stateFor: aKernel kind: aKind isMatch: aBoolean isDead: anotherBoolean [
	"Answer the state with these values, and make it if there is none. When the tables are full, begin again."

	| key |
	key := {
		       aKernel.
		       aKind.
		       aBoolean.
		       anotherBoolean }.
	^ mutex critical: [
			  states at: key ifAbsent: [
					  | state |
					  self isFull ifTrue: [ self forgetStates ].
					  state := LinearRegexState new: program alphabet edge.
					  state
						  setKernel: aKernel
						  kind: aKind
						  isMatch: aBoolean
						  isDead: anotherBoolean.
					  memory := memory + (program alphabet edge * 8) + (self sizeOfKernel: aKernel) + 160.
					  states at: key put: state ] ]
]

{ #category : 'accessing' }
LinearRegexAutomaton >> steps [
	"How many characters I read, and how many instructions I followed to make states. It says how much work a match was, without a clock."

	^ steps
]
