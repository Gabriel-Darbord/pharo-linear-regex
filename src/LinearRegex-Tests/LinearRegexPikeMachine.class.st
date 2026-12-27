"
I run a LinearRegexProgram over a text and follow all ways through it at the same time, as Rob Pike and Ken Thompson did. The article https://swtch.com/~rsc/regexp/regexp2.html describes the idea.

At each place I have a list of threads, the preferred one first. A thread is the number of an instruction, and an array with the places of its groups. No instruction is in the list twice, so one character never costs more than the size of the program. My memory does not depend on the text.

```smalltalk
| regex |
regex := LinearRegex on: '(a+)b'.
(LinearRegexPikeMachine on: regex program) matchIn: (LinearRegexText on: 'xaab') from: 1 anchored: false groups: 1. ""#(2 5 2 4)""
```

I am made for one run at a time.
"
Class {
	#name : 'LinearRegexPikeMachine',
	#superclass : 'Object',
	#instVars : [
		'program',
		'visited',
		'queued',
		'pcs',
		'captures',
		'count',
		'nextPcs',
		'nextCaptures',
		'nextCount',
		'generation',
		'result',
		'slotCount',
		'steps'
	],
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'instance creation' }
LinearRegexPikeMachine class >> on: aProgram [

	^ self new setProgram: aProgram
]

{ #category : 'private' }
LinearRegexPikeMachine >> addThreadAt: aPlace [
	"A match that begins here is worth less than all that began before."

	| slots |
	slots := Array new: slotCount.
	slots at: 1 put: aPlace.
	count := count + 1.
	pcs at: count put: program start.
	captures at: count put: slots
]

{ #category : 'matching' }
LinearRegexPikeMachine >> allMatchesIn: aText groups: aNumber [
	"Answer the places of each match, one after the other. An empty match right after the match before is no match."

	| results place lastEnd |
	results := OrderedCollection new.
	place := 1.
	lastEnd := 0.
	[ place <= (aText size + 1) ] whileTrue: [
			| slots |
			slots := (self
				          matchIn: aText
				          from: place
				          anchored: false
				          groups: aNumber) ifNil: [ ^ results asArray ].
			slots first = slots second
				ifFalse: [ results add: slots ]
				ifTrue: [ slots second = lastEnd ifFalse: [ results add: slots ] ].
			lastEnd := slots second.
			place := slots first = slots second
				         ifTrue: [ aText placeAfter: lastEnd ]
				         ifFalse: [ lastEnd ] ].
	^ results asArray
]

{ #category : 'private' }
LinearRegexPikeMachine >> follow: anInteger captures: someSlots at: aPlace class: aClass kinds: aBit [
	"Follow the instructions until each way reads a character or stops. Answer whether one of them matched."

	| kinds arguments nexts pc slots stack |
	kinds := program kinds.
	arguments := program arguments.
	nexts := program nexts.
	stack := OrderedCollection new.
	pc := anInteger.
	slots := someSlots.
	[
		[ pc isNotNil and: [ (visited at: pc) < generation ] ] whileTrue: [
				| kind next |
				visited at: pc put: generation.
				steps := steps + 1.
				kind := kinds at: pc.
				next := nil.
				kind == #character ifTrue: [ (arguments at: pc) = aClass ifTrue: [ self queue: (nexts at: pc) captures: slots ] ].
				kind == #characters ifTrue: [ ((arguments at: pc) at: aClass) = 1 ifTrue: [ self queue: (nexts at: pc) captures: slots ] ].
				kind == #split ifTrue: [
						next := nexts at: pc.
						stack
							addLast: (program others at: pc);
							addLast: slots ].
				kind == #condition ifTrue: [ ((arguments at: pc) bitAt: aBit) = 1 ifTrue: [ next := nexts at: pc ] ].
				kind == #save ifTrue: [
						(arguments at: pc) <= slotCount ifTrue: [
								slots := slots copy.
								slots at: (arguments at: pc) put: aPlace ].
						next := nexts at: pc ].
				kind == #match ifTrue: [
						result := slots copy.
						result at: 2 put: aPlace.
						^ true ].
				pc := next ].
		stack isEmpty ] whileFalse: [
			slots := stack removeLast.
			pc := stack removeLast ].
	^ false
]

{ #category : 'matching' }
LinearRegexPikeMachine >> matchIn: aText from: anInteger anchored: isAnchored groups: aNumber [
	"Answer an array with the place where the first match begins and the one where it ends, then the same for each of so many groups. A group that took no part has nil. Answer nil if there is no match. An anchored match begins at the given place."

	| alphabet place before class kind |
	alphabet := program alphabet.
	place := anInteger.
	before := program kindOf: (aText classBefore: place in: alphabet).
	result := nil.
	count := 0.
	slotCount := aNumber * 2 + 2.
	[
		(result isNil and: [ place = anInteger or: [ isAnchored not ] ]) ifTrue: [ self addThreadAt: place ].
		count = 0 ifTrue: [ ^ result ].
		class := aText classAt: place in: alphabet.
		kind := program kindOf: class.
		self stepAt: place class: class kinds: before * 4 + kind + 1.
		class = alphabet edge ] whileFalse: [
			before := kind.
			place := aText placeAfter: place ].
	^ result
]

{ #category : 'private' }
LinearRegexPikeMachine >> queue: anInteger captures: someSlots [

	(queued at: anInteger) = generation ifTrue: [ ^ self ].
	queued at: anInteger put: generation.
	nextCount := nextCount + 1.
	nextPcs at: nextCount put: anInteger.
	nextCaptures at: nextCount put: someSlots
]

{ #category : 'initialization' }
LinearRegexPikeMachine >> setProgram: aProgram [

	program := aProgram.
	steps := 0.
	generation := 0.
	visited := Array new: aProgram size withAll: 0.
	queued := Array new: aProgram size withAll: 0.
	pcs := Array new: aProgram size + 1.
	nextPcs := Array new: aProgram size + 1.
	captures := Array new: aProgram size + 1.
	nextCaptures := Array new: aProgram size + 1
]

{ #category : 'private' }
LinearRegexPikeMachine >> stepAt: aPlace class: aClass kinds: aBit [
	"Move each thread over the character here. A thread that matches ends all that come after it."

	generation := generation + 1.
	nextCount := 0.
	1 to: count do: [ :index |
			(self
				 follow: (pcs at: index)
				 captures: (captures at: index)
				 at: aPlace
				 class: aClass
				 kinds: aBit) ifTrue: [ ^ self swapLists ] ].
	self swapLists
]

{ #category : 'accessing' }
LinearRegexPikeMachine >> steps [
	"How many instructions I followed. It says how much work a match was, without a clock."

	^ steps
]

{ #category : 'private' }
LinearRegexPikeMachine >> swapLists [

	| list |
	list := pcs.
	pcs := nextPcs.
	nextPcs := list.
	list := captures.
	captures := nextCaptures.
	nextCaptures := list.
	count := nextCount
]
