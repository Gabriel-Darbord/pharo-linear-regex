"
I look for a text where the match that a pattern prefers is not the longest one. I run two automata side by side, one for each choice, over all texts at once: a pair of states that I saw before brings nothing new. So I find a shortest such text, or know that there is none.

```smalltalk
(LinearRegexLongerMatch on: 'a|ab' asLinearRegex) find. ""'ab'""
(LinearRegexLongerMatch on: 'a+b' asLinearRegex) find. ""nil""
```

A pattern can have too many pairs. After `maximum` of them I give up, and `isUnknown` answers true.
"
Class {
	#name : 'LinearRegexLongerMatch',
	#superclass : 'Object',
	#instVars : [
		'preferred',
		'longest',
		'alphabet',
		'queue',
		'seen',
		'maximum'
	],
	#category : 'LinearRegex-Migration-Migration',
	#package : 'LinearRegex-Migration',
	#tag : 'Migration'
}

{ #category : 'instance creation' }
LinearRegexLongerMatch class >> on: aLinearRegex [

	^ self new setRegex: aLinearRegex
]

{ #category : 'private' }
LinearRegexLongerMatch >> add: aPair [

	| others |
	others := seen at: aPair first ifAbsentPut: [ IdentitySet new ].
	(others includes: aPair second) ifTrue: [ ^ self ].
	others add: aPair second.
	queue addLast: aPair
]

{ #category : 'private' }
LinearRegexLongerMatch >> characterFor: aClass [
	"Answer a character of the class, one that is easy to read if I can."

	| easy |
	easy := 'abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ .,;:!?-_=+*/#@&%$''"`()<>[]{}|~^\'.
	^ easy
		  detect: [ :each | (alphabet classOf: each asInteger) = aClass ]
		  ifNone: [
		  Character value: ((0 to: LinearRegexCharacterSet maximumCodePoint) detect: [ :each | (alphabet classOf: each) = aClass ]) ]
]

{ #category : 'running' }
LinearRegexLongerMatch >> find [
	"Answer a text, or nil if there is none or if I gave up."

	queue := OrderedCollection new.
	seen := IdentityDictionary new.
	self add: {
			(preferred startStateAfter: alphabet edge anchored: true).
			(longest startStateAfter: alphabet edge anchored: true).
			nil.
			nil }.
	[ queue isEmpty or: [ self isUnknown ] ] whileFalse: [
			| pair |
			pair := queue removeFirst.
			alphabet edge to: 1 by: -1 do: [ :class |
					| one another next |
					one := preferred from: pair first with: class.
					another := longest from: pair second with: class.
					next := {
						        one.
						        another.
						        pair.
						        class }.
					(another isMatch and: [ one isMatch not ]) ifTrue: [ ^ self textOf: next ].
					(another isDead or: [ class = alphabet edge ]) ifFalse: [ self add: next ] ] ].
	^ nil
]

{ #category : 'testing' }
LinearRegexLongerMatch >> isUnknown [
	"Answer whether I gave up."

	^ seen size > maximum or: [ longest steps > (maximum * 1000) ]
]

{ #category : 'accessing' }
LinearRegexLongerMatch >> maximum: anInteger [

	maximum := anInteger
]

{ #category : 'initialization' }
LinearRegexLongerMatch >> setRegex: aLinearRegex [

	| program |
	program := aLinearRegex program.
	maximum := 2000.
	alphabet := program alphabet.
	preferred := LinearRegexForwardAutomaton on: program maximumMemory: SmallInteger maxVal.
	longest := LinearRegexLongestAutomaton on: program maximumMemory: SmallInteger maxVal
]

{ #category : 'private' }
LinearRegexLongerMatch >> textOf: aPair [

	| pair characters |
	characters := OrderedCollection new.
	pair := aPair.
	[ pair third isNil ] whileFalse: [
			pair last = alphabet edge ifFalse: [ characters addFirst: (self characterFor: pair last) ].
			pair := pair third ].
	^ String withAll: characters
]
