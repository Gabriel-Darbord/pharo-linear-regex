"
I am one step of the walk that finds the groups: the instruction that reads the next character, and the slots where the present place must be written on the way to it. Without a next instruction, the match ends here.

A state of `LinearRegexBackwardAutomaton` remembers me, so that the same step is worked out only once.
"
Class {
	#name : 'LinearRegexStep',
	#superclass : 'Object',
	#instVars : [
		'next',
		'slots'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'instance creation' }
LinearRegexStep class >> next: anInteger slots: anArray [

	^ self new setNext: anInteger slots: anArray
]

{ #category : 'accessing' }
LinearRegexStep >> next [
	"Answer nil if the match ends here."

	^ next
]

{ #category : 'initialization' }
LinearRegexStep >> setNext: anInteger slots: anArray [

	next := anInteger.
	slots := anArray
]

{ #category : 'accessing' }
LinearRegexStep >> slots [
	"Answer nil if there is nothing to remember."

	^ slots
]
