"
I am a pattern as a list of instructions. The engines read me, and I never change.

My instructions are in four arrays, one place for each of them. The kinds are:

- `#character`: read one character of the class in `arguments`, and go to `nexts`.
- `#characters`: the same for several classes. The argument has 1 at the place of each class that fits.
- `#split`: try `nexts` first, then `others`.
- `#condition`: go to `nexts` if the characters before and after this place fit the argument, which has one bit for each pair of kinds.
- `#save`: remember this place as the beginning or the end of a group, and go to `nexts`. The argument is its place in the array of a match.
- `#match`: the pattern matches here. The argument is its number, when there are several patterns.

A match begins at `start`. `searchStart` does the same, or skips one character first, so a match can begin later.

```smalltalk
(LinearRegex on: 'a|bc') program size.
```
"
Class {
	#name : 'LinearRegexProgram',
	#superclass : 'Object',
	#instVars : [
		'kinds',
		'nexts',
		'others',
		'arguments',
		'alphabet',
		'start',
		'searchStart',
		'hasConditions',
		'starts'
	],
	#category : 'LinearRegex-Programs',
	#package : 'LinearRegex',
	#tag : 'Programs'
}

{ #category : 'initialization' }
LinearRegexProgram >> acceptorFor: aSet [
	"Answer the class that the set is, or an array with 1 at the place of each of its classes."

	| count class acceptor |
	count := class := 0.
	alphabet classesIn: aSet do: [ :first :last |
			count := count + last - first + 1.
			class := first ].
	count = 1 ifTrue: [ ^ class ].
	acceptor := ByteArray new: alphabet edge.
	alphabet classesIn: aSet do: [ :first :last | acceptor from: first to: last put: 1 ].
	^ acceptor
]

{ #category : 'accessing' }
LinearRegexProgram >> alphabet [

	^ alphabet
]

{ #category : 'accessing' }
LinearRegexProgram >> arguments [

	^ arguments
]

{ #category : 'testing' }
LinearRegexProgram >> hasConditions [
	"Answer whether the characters around a place matter."

	^ hasConditions
]

{ #category : 'initialization' }
LinearRegexProgram >> is: aSymbol between: aKind and: anotherKind [

	| word edge newline |
	word := LinearRegexAlphabet wordKind.
	edge := LinearRegexAlphabet edgeKind.
	newline := LinearRegexAlphabet newlineKind.
	aSymbol = #beginOfText ifTrue: [ ^ aKind = edge ].
	aSymbol = #endOfText ifTrue: [ ^ anotherKind = edge ].
	aSymbol = #beginOfLine ifTrue: [ ^ aKind = edge or: [ aKind = newline ] ].
	aSymbol = #endOfLine ifTrue: [ ^ anotherKind = edge or: [ anotherKind = newline ] ].
	aSymbol = #wordBorder ifTrue: [ ^ aKind = word ~= (anotherKind = word) ].
	aSymbol = #noWordBorder ifTrue: [ ^ aKind = word = (anotherKind = word) ].
	^ self error: 'Unknown condition ' , aSymbol
]

{ #category : 'accessing' }
LinearRegexProgram >> kindOf: aClass [
	"Answer the kind of a class of characters. Without conditions, all are the same, so that an automaton needs fewer states."

	^ hasConditions
		  ifTrue: [ alphabet kinds at: aClass ]
		  ifFalse: [ LinearRegexAlphabet otherKind ]
]

{ #category : 'accessing' }
LinearRegexProgram >> kinds [

	^ kinds
]

{ #category : 'initialization' }
LinearRegexProgram >> maskFor: aSymbol [
	"Answer an integer with a bit for each pair of kinds, one before and one after a place, that fits the condition."

	| mask |
	mask := 0.
	0 to: 3 do: [ :before |
			0 to: 3 do: [ :after |
			(self is: aSymbol between: before and: after) ifTrue: [ mask := mask bitAt: before * 4 + after + 1 put: 1 ] ] ].
	^ mask
]

{ #category : 'accessing' }
LinearRegexProgram >> nexts [

	^ nexts
]

{ #category : 'accessing' }
LinearRegexProgram >> others [

	^ others
]

{ #category : 'initialization' }
LinearRegexProgram >> resolveConditions [

	| masks |
	masks := Dictionary new.
	kinds withIndexDo: [ :kind :index |
			kind == #condition ifTrue: [
				arguments at: index put: (masks at: (arguments at: index) ifAbsentPut: [ self maskFor: (arguments at: index) ]) ] ]
]

{ #category : 'initialization' }
LinearRegexProgram >> resolveSetsFor: aCompiler [
	"Replace each set of characters by the classes of the alphabet that are in it. A large set can be in a thousand instructions, so I look at its ranges once and not for each of them."

	| objects acceptors conditions needed |
	objects := IdentityDictionary new.
	conditions := Set new.
	kinds withIndexDo: [ :kind :index |
			kind == #characters ifTrue: [ objects at: (arguments at: index) put: nil ].
			kind == #condition ifTrue: [ conditions add: (arguments at: index) ] ].
	hasConditions := conditions isNotEmpty.
	acceptors := Dictionary new.
	objects keysDo: [ :set | acceptors at: set put: nil ].
	alphabet := LinearRegexAlphabet
		            for: acceptors keys
		            splitsLines: (conditions includesAny: #( #beginOfLine #endOfLine ))
		            splitsWords: (conditions includesAny: #( #wordBorder #noWordBorder )).
	needed := 0.
	acceptors keysDo: [ :set |
			| acceptor |
			acceptor := self acceptorFor: set.
			acceptor isInteger ifFalse: [
					needed := needed + acceptor size.
					aCompiler checkMemory: needed ].
			acceptors at: set put: acceptor ].
	objects keysDo: [ :set | objects at: set put: (acceptors at: set) ].
	kinds withIndexDo: [ :kind :index |
			kind == #characters ifTrue: [
					| acceptor |
					acceptor := objects at: (arguments at: index).
					arguments at: index put: acceptor.
					acceptor isInteger ifTrue: [ kinds at: index put: #character ] ] ]
]

{ #category : 'accessing' }
LinearRegexProgram >> searchStart [

	^ searchStart
]

{ #category : 'initialization' }
LinearRegexProgram >> setKinds: someKinds nexts: someNexts others: someOthers arguments: someArguments starts: anArray searchStart: anotherInteger compiler: aCompiler [

	kinds := someKinds.
	nexts := someNexts.
	others := someOthers.
	arguments := someArguments.
	starts := anArray.
	start := anArray first.
	searchStart := anotherInteger.
	self resolveSetsFor: aCompiler.
	self resolveConditions
]

{ #category : 'accessing' }
LinearRegexProgram >> size [
	"The number of my instructions."

	^ kinds size
]

{ #category : 'accessing' }
LinearRegexProgram >> start [

	^ start
]

{ #category : 'accessing' }
LinearRegexProgram >> starts [
	"Where each of my patterns begins. Only a set has several."

	^ starts
]
