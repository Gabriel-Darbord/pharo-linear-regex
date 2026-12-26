"
I read a text backward from the end of a match. At each place I know which instructions can read the next character and still reach that end.

That gives two answers. The first place in the text where the beginning of the program can reach the end is where the match begins. And `LinearRegexEngine` can walk forward from there without ever going back: at each choice it takes the first way that my state says will reach the end. This gives the groups.

I am open if a match may end anywhere, not only at the place where I started. Then one run over a text tells for every place whether a match begins there.

The kernel of my states is a byte array with a bit for each instruction.

My states remember the steps of that walk. A step can name all groups of the pattern, so it can be as large as the program. When my tables are full, I still work out each step, but remember no more of them until the next walk begins.

"
Class {
	#name : 'LinearRegexBackwardAutomaton',
	#superclass : 'LinearRegexAutomaton',
	#instVars : [
		'isOpen',
		'predecessors',
		'readers',
		'matches',
		'hasConditions',
		'isLarge'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'instance creation' }
LinearRegexBackwardAutomaton class >> on: aProgram maximumMemory: aSize isOpen: aBoolean [

	^ self basicNew
		  setIsOpen: aBoolean;
		  setProgram: aProgram maximumMemory: aSize
]

{ #category : 'private' }
LinearRegexBackwardAutomaton >> add: anInteger to: aKernel [

	| index |
	index := anInteger + 7 // 8.
	aKernel at: index put: ((aKernel at: index) bitOr: (1 bitShift: (anInteger bitAnd: 7)))
]

{ #category : 'walking' }
LinearRegexBackwardAutomaton >> addStepsTo: aState [
	"A small program has room for all steps of a state. A large one would need too much memory, because most states know few of them."

	| size |
	isLarge ifTrue: [ ^ aState steps: IdentityDictionary new ].
	size := self stepKeyCount.
	memory := memory + (size * 8).
	^ aState steps: (Array new: size)
]

{ #category : 'accessing' }
LinearRegexBackwardAutomaton >> blockSize [
	"How many states a trace may keep, so that they fit in the memory even if all are different."

	^ maximumMemory // (program alphabet edge * 8 + (program size // 8) + 160) min: 65536 max: 256
]

{ #category : 'states' }
LinearRegexBackwardAutomaton >> computeFrom: aState with: aClass [
	"The kernel of a state has the instructions that can read the character after this place, or match here, and lead to the end of a match. I go from them backward to every instruction that leads to one of them without reading. The new kernel has those that read a character of the class and go on there."

	| kind kernel isDead arguments kinds nexts |
	kind := program kindOf: aClass.
	self markBefore: aState kinds: kind * 4 + aState kind + 1.
	kernel := self newKernel.
	isDead := isOpen not.
	isOpen ifTrue: [ matches do: [ :each | self add: each to: kernel ] ].
	arguments := program arguments.
	kinds := program kinds.
	nexts := program nexts.
	steps := steps + readers size.
	readers do: [ :each |
			((visited at: (nexts at: each)) = generation and: [
					 (kinds at: each) == #character
						 ifTrue: [ (arguments at: each) = aClass ]
						 ifFalse: [ ((arguments at: each) at: aClass) = 1 ] ]) ifTrue: [
					isDead := false.
					self add: each to: kernel ] ].
	^ self
		  stateFor: kernel
		  kind: kind
		  isMatch: (visited at: program start) = generation
		  isDead: isDead
]

{ #category : 'walking' }
LinearRegexBackwardAutomaton >> computeStepFrom: anInteger in: aState after: aKind [
	"The slots are those on the way to the present instruction. When I go back to another way, I drop those that came after it. To copy them for each way would cost the square of their number."

	| kernel bit slots |
	kernel := aState kernel.
	bit := aKind * 4 + aState kind + 1.
	generation := generation + 1.
	slots := OrderedCollection new.
	self emptyStack.
	stack
		addLast: anInteger;
		addLast: 0.
	[ stack isEmpty ] whileFalse: [
			| count pc kind |
			count := stack removeLast.
			pc := stack removeLast.
			(visited at: pc) = generation ifFalse: [
					visited at: pc put: generation.
					steps := steps + 1.
					[ slots size > count ] whileTrue: [ slots removeLast ].
					kind := program kinds at: pc.
					(self does: kernel include: pc) ifTrue: [
							steps := steps + count.
							^ LinearRegexStep
								  next: (kind == #match ifFalse: [ program nexts at: pc ])
								  slots: (slots ifNotEmpty: [ slots asArray ] ifEmpty: [ nil ]) ].
					kind == #split ifTrue: [
							stack
								addLast: (program others at: pc);
								addLast: count ].
					kind == #save ifTrue: [ slots addLast: (program arguments at: pc) ].
					(kind == #split or: [ kind == #save or: [ kind == #condition and: [ ((program arguments at: pc) bitAt: bit) = 1 ] ] ])
						ifTrue: [
								stack
									addLast: (program nexts at: pc);
									addLast: slots size ] ] ].
	^ #none
]

{ #category : 'private' }
LinearRegexBackwardAutomaton >> does: aKernel include: anInteger [

	^ ((aKernel at: anInteger + 7 // 8) bitAnd: (1 bitShift: (anInteger bitAnd: 7))) ~= 0
]

{ #category : 'walking' }
LinearRegexBackwardAutomaton >> keepStep: aStep at: anInteger in: aState [

	aState steps ifNil: [ self addStepsTo: aState ].
	memory := memory + (self sizeOfStep: aStep).
	aState steps at: anInteger put: aStep
]

{ #category : 'private' }
LinearRegexBackwardAutomaton >> mark: anInteger [

	(visited at: anInteger) = generation ifTrue: [ ^ self ].
	steps := steps + 1.
	visited at: anInteger put: generation.
	stack addLast: anInteger
]

{ #category : 'private' }
LinearRegexBackwardAutomaton >> markBefore: aState kinds: aBit [

	| kinds arguments kernel |
	kinds := program kinds.
	arguments := program arguments.
	kernel := aState kernel.
	generation := generation + 1.
	self emptyStack.
	kernel withIndexDo: [ :byte :index |
			byte = 0 ifFalse: [
				index * 8 - 7 to: (index * 8 min: program size) do: [ :each | (self does: kernel include: each) ifTrue: [ self mark: each ] ] ] ].
	[ stack isEmpty ] whileFalse: [
			(predecessors at: stack removeLast) do: [ :each |
				((kinds at: each) ~~ #condition or: [ ((arguments at: each) bitAt: aBit) = 1 ]) ifTrue: [ self mark: each ] ] ]
]

{ #category : 'private' }
LinearRegexBackwardAutomaton >> newKernel [
	"One bit for each instruction."

	^ ByteArray new: program size + 7 // 8
]

{ #category : 'initialization' }
LinearRegexBackwardAutomaton >> setIsOpen: aBoolean [

	isOpen := aBoolean
]

{ #category : 'initialization' }
LinearRegexBackwardAutomaton >> setProgram: aProgram maximumMemory: aSize [
	"The two instructions that skip characters before a match are not for me: I would follow them back to the beginning of every text."

	| kinds others indices |
	super setProgram: aProgram maximumMemory: aSize.
	hasConditions := aProgram hasConditions.
	isLarge := self stepKeyCount > 512.
	kinds := aProgram kinds.
	others := aProgram others.
	indices := (1 to: aProgram size) copyWithoutAll: {
			           aProgram searchStart.
			           (others at: aProgram searchStart) }.
	readers := indices select: [ :each | #( #character #characters ) includes: (kinds at: each) ].
	matches := indices select: [ :each | (kinds at: each) == #match ].
	predecessors := (1 to: aProgram size) collect: [ :each | OrderedCollection new ].
	indices do: [ :index |
			(#( #split #condition #save ) includes: (kinds at: index)) ifTrue: [
					(predecessors at: (aProgram nexts at: index)) add: index.
					(kinds at: index) == #split ifTrue: [ (predecessors at: (others at: index)) add: index ] ] ]
]

{ #category : 'states' }
LinearRegexBackwardAutomaton >> sizeOfKernel: aByteArray [

	^ aByteArray size
]

{ #category : 'walking' }
LinearRegexBackwardAutomaton >> sizeOfStep: aStep [

	^ 100 + ((aStep == #none or: [ aStep slots isNil ])
		   ifTrue: [ 0 ]
		   ifFalse: [ aStep slots size * 8 ])
]

{ #category : 'matching' }
LinearRegexBackwardAutomaton >> startIn: aText from: aPlace downTo: anotherPlace [
	"Answer the first place where a match begins that ends at the given place. No place before the last argument counts."

	^ self
		  startIn: aText
		  from: aPlace
		  state: (self stateBefore: (aText classAt: aPlace in: program alphabet))
		  downTo: anotherPlace
]

{ #category : 'matching' }
LinearRegexBackwardAutomaton >> startIn: aText from: aPlace state: aState downTo: anotherPlace [

	| alphabet direct contents limit place state first |
	alphabet := program alphabet.
	direct := alphabet direct.
	contents := aText contents.
	limit := aText directLimit.
	place := aPlace.
	state := aState.
	[
		| code class next before |
		before := place - 1.
		class := (before > 0 and: [ (code := (contents at: before) asInteger) < limit ])
			         ifTrue: [ direct at: code + 1 ]
			         ifFalse: [
					         before > 0 ifTrue: [ before := aText placeBefore: place ].
					         aText classBefore: place in: alphabet ].
		next := (state at: class) ifNil: [ self from: state with: class ].
		next isMatch ifTrue: [ first := place ].
		(next isDead or: [ place <= anotherPlace ]) ifTrue: [
				self countSteps: aPlace - place + 1.
				^ first ].
		state := next.
		place := before ] repeat
]

{ #category : 'matching' }
LinearRegexBackwardAutomaton >> startIn: aText of: aForwardState at: aPlace downTo: anotherPlace [
	"The text stops here, and a match may still come from the threads of a state. Answer the first place where one of them began, or nil if none began."

	| kernel |
	kernel := self newKernel.
	aForwardState kernel do: [ :each | each = program searchStart ifFalse: [ self add: each to: kernel ] ].
	^ self
		  startIn: aText
		  from: aPlace
		  state: (mutex critical: [
					   self
						   stateFor: kernel
						   kind: aForwardState kind
						   isMatch: false
						   isDead: false ])
		  downTo: anotherPlace
]

{ #category : 'states' }
LinearRegexBackwardAutomaton >> stateBefore: aClass [
	"Answer the state at the end of a match, when a character of the class comes after it."

	| kind kernel |
	kind := program kindOf: aClass.
	^ (startStates at: kind + 1) ifNil: [
			  mutex critical: [
					  kernel := self newKernel.
					  matches do: [ :each | self add: each to: kernel ].
					  startStates at: kind + 1 put: (self
							   stateFor: kernel
							   kind: kind
							   isMatch: false
							   isDead: false) ] ]
]

{ #category : 'walking' }
LinearRegexBackwardAutomaton >> stepFrom: anInteger in: aState after: aKind [
	"Answer how the preferred way goes on from an instruction: the first one in the state that it leads to. Answer #none if there is none. The state remembers the answer, unless my tables are full. A dictionary can grow while another process adds to it, so only an array is read without waiting."

	| key |
	key := hasConditions
		       ifTrue: [ anInteger * 4 - 3 + aKind ]
		       ifFalse: [ anInteger ].
	isLarge ifFalse: [ aState steps ifNotNil: [ :known | (known at: key) ifNotNil: [ :step | ^ step ] ] ].
	^ mutex critical: [
			  (aState steps ifNotNil: [ :known | known at: key ifAbsent: nil ]) ifNil: [
					  | step |
					  step := self computeStepFrom: anInteger in: aState after: aKind.
					  self isFull ifFalse: [ self keepStep: step at: key in: aState ].
					  step ] ]
]

{ #category : 'walking' }
LinearRegexBackwardAutomaton >> stepKeyCount [
	"How many different steps a state can have. A condition also depends on the character before."

	^ hasConditions
		  ifTrue: [ program size * 4 ]
		  ifFalse: [ program size ]
]
