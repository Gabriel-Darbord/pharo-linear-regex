"
I read a text once and find out which patterns of a `LinearRegexSet` match somewhere in it.

The kernel of my states has one place for each pattern: the instructions where its threads are, or nil once the pattern was found. A pattern that was found costs nothing more. When all are found, I stop.
"
Class {
	#name : 'LinearRegexSetAutomaton',
	#superclass : 'LinearRegexForwardAutomaton',
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'states' }
LinearRegexSetAutomaton >> computeFrom: aState with: aClass [
	"A pattern that is not found yet can begin at each place. No pattern is better than another here, so I sort the instructions: this gives fewer states."

	| bit kind kernel isFound |
	generation := generation + 1.
	kind := program kindOf: aClass.
	bit := aState kind * 4 + kind + 1.
	isFound := false.
	kernel := program starts with: aState kernel collect: [ :start :threads |
			          threads ifNotNil: [
					          | next |
					          next := OrderedCollection new.
					          ((threads anySatisfy: [ :each |
							            self
								            follow: each
								            with: aClass
								            kinds: bit
								            into: next ]) or: [
							           self
								           follow: start
								           with: aClass
								           kinds: bit
								           into: next ])
						          ifTrue: [
								          isFound := true.
								          nil ]
						          ifFalse: [ next asArray sort ] ] ].
	^ self
		  stateFor: kernel
		  kind: kind
		  isMatch: isFound
		  isDead: (aClass = program alphabet edge or: [ kernel allSatisfy: [ :each | each isNil ] ])
]

{ #category : 'matching' }
LinearRegexSetAutomaton >> indicesIn: aText [
	"Answer the numbers of the patterns that match somewhere in the text."

	| kernel |
	kernel := (self
		           scan: aText
		           from: 1
		           anchored: false
		           earliest: false) state kernel.
	^ (1 to: kernel size) select: [ :each | (kernel at: each) isNil ]
]

{ #category : 'states' }
LinearRegexSetAutomaton >> sizeOfKernel: anArray [

	^ anArray inject: anArray size * 8 into: [ :sum :each | sum + (each ifNil: [ 0 ] ifNotNil: [ each size * 8 + 16 ]) ]
]

{ #category : 'states' }
LinearRegexSetAutomaton >> startKernelAnchored: aBoolean [

	^ Array new: program starts size withAll: #(  )
]
