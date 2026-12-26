"
I find all matches in a text, one after the other.

```smalltalk
| regex |
regex := 'a+' asLinearRegex.
(LinearRegexFinder on: ('abaa' asLinearRegexTextFor: regex isPartial: false) engine: regex engine groups: 0)
	do: [ :places | Transcript show: places; cr ]
```

An empty match right after the match before does not count, as in Go.

To know that a match is the first one, the engine can have to read far beyond its end: `.*b|a` reads to the end of the line to look for a `b`. To do that again for each match takes the square of the length. So I count what was read in vain. When it is more than twice the text, I read the rest of the text backward once, and know for each place whether a match begins there.
"
Class {
	#name : 'LinearRegexFinder',
	#superclass : 'Object',
	#instVars : [
		'engine',
		'text',
		'groupCount',
		'isAnchored',
		'place',
		'lastEnd',
		'overshoot',
		'trace',
		'undecided',
		'isFinished'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'instance creation' }
LinearRegexFinder class >> on: aText engine: anEngine groups: aNumber [

	^ self new setEngine: anEngine text: aText from: 1 groups: aNumber
]

{ #category : 'finding' }
LinearRegexFinder >> do: aBlock [
	"Evaluate the block with the places of each match that is left."

	| places |
	[ (places := self next) isNil ] whileFalse: [ aBlock value: places ]
]

{ #category : 'testing' }
LinearRegexFinder >> hasReadTooMuch [

	^ overshoot > (text size * 2 + 1000)
]

{ #category : 'initialization' }
LinearRegexFinder >> initialize [

	super initialize.
	isAnchored := false.
	isFinished := false.
	overshoot := 0
]

{ #category : 'initialization' }
LinearRegexFinder >> isAnchored: aBoolean [
	"If I am anchored, the first match must begin at the place where I start, and nobody asks for a second one."

	isAnchored := aBoolean
]

{ #category : 'testing' }
LinearRegexFinder >> isFinished [
	"Answer whether no other match can come, whatever text follows. Only an anchored search can know that before the text ends."

	^ isFinished
]

{ #category : 'testing' }
LinearRegexFinder >> isUndecided [
	"Answer whether the text stopped before I knew the next match."

	^ undecided isNotNil
]

{ #category : 'accessing' }
LinearRegexFinder >> lastEnd [

	^ lastEnd
]

{ #category : 'accessing' }
LinearRegexFinder >> lastEnd: aPlace [

	lastEnd := aPlace
]

{ #category : 'accessing' }
LinearRegexFinder >> neededPlace [
	"Answer the place from where I still need the text, if more comes."

	^ (undecided isNil or: [ isAnchored ])
		  ifTrue: [ place ]
		  ifFalse: [ engine startIn: text of: undecided downTo: place ]
]

{ #category : 'finding' }
LinearRegexFinder >> next [
	"Answer the places of the next match and of its groups, or nil if there is none. An empty match right after the match before is no match, as in Go."

	[ place <= (text size + 1) and: [ self isUndecided not ] ] whileTrue: [
			| slots start end |
			slots := (trace ifNil: [ self scanNext ] ifNotNil: [ self walkNext ]) ifNil: [ ^ nil ].
			start := slots at: 1.
			end := slots at: 2.
			place := start = end
				         ifTrue: [ self placeAfter: end ]
				         ifFalse: [ end ].
			start = end & (end = lastEnd) ifFalse: [
					lastEnd := end.
					^ slots ] ].
	^ nil
]

{ #category : 'private' }
LinearRegexFinder >> placeAfter: aPlace [

	^ aPlace > text size
		  ifTrue: [ aPlace + 1 ]
		  ifFalse: [ text placeAfter: aPlace ]
]

{ #category : 'private' }
LinearRegexFinder >> scanNext [
	"To know that a match is the first one, a scan can have to read far beyond its end, and the next scan reads that again: `.*b|a` does so. When all this is more than twice the text, I read the rest of the text backward once instead."

	| scan slots |
	scan := engine scan: text from: place anchored: isAnchored.
	scan isUndecided ifTrue: [
			undecided := scan.
			^ nil ].
	scan end ifNil: [
			isFinished := true.
			^ nil ].
	slots := engine
		         matchIn: text
		         from: place
		         to: scan end
		         anchored: isAnchored
		         groups: groupCount.
	overshoot := overshoot + scan stop - scan end.
	(self hasReadTooMuch and: [ text isPartial not ]) ifTrue: [ trace := engine traceOf: text downTo: scan end ].
	^ slots
]

{ #category : 'initialization' }
LinearRegexFinder >> setEngine: anEngine text: aText from: aPlace groups: aNumber [

	engine := anEngine.
	text := aText.
	place := aPlace.
	groupCount := aNumber
]

{ #category : 'private' }
LinearRegexFinder >> walkNext [

	[ place <= (text size + 1) ] whileTrue: [
			(engine
				 walk: trace
				 in: text
				 from: place
				 groups: groupCount) ifNotNil: [ :slots | ^ slots ].
			place := self placeAfter: place ].
	^ nil
]
