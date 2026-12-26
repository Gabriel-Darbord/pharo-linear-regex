Class {
	#name : 'LinearRegexMemoryTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'accessing' }
LinearRegexMemoryTest >> bytesOf: anObject except: someObjects [
	"Follow the references and add up what each object takes."

	| seen todo total |
	seen := someObjects asIdentitySet.
	todo := OrderedCollection with: anObject.
	total := 0.
	[ todo isEmpty ] whileFalse: [
			| object |
			object := todo removeLast.
			(object isImmediateObject or: [ object isBehavior or: [ seen includes: object ] ]) ifFalse: [
					seen add: object.
					total := total + object sizeInMemory.
					1 to: object class instSize do: [ :index | todo add: (object instVarAt: index) ].
					object class isPointers ifTrue: [ 1 to: object basicSize do: [ :index | todo add: (object basicAt: index) ] ] ] ].
	^ total
]

{ #category : 'tests' }
LinearRegexMemoryTest >> testHugeAutomatonStaysInItsLimit [
	"This pattern has more than 2 ** 1000 states."

	| maximum regex text |
	maximum := 1024 * 1024.
	regex := LinearRegex on: '(a|b)*a(a|b){1000}' options: (LinearRegexOptions new maximumMemory: maximum).
	text := self textOfSize: 5000.
	self assert: (regex search: text).
	self assert: (regex matchIn: text) size > 4000.
	self assert: regex engine memory < (maximum * 5 / 2)
]

{ #category : 'tests' }
LinearRegexMemoryTest >> testMemoryIsCountedHonestly [
	"What an automaton says about its memory must be near to what its states take."

	| regex |
	regex := '([ab]*a)[ab]{12}(b?)' asLinearRegex.
	regex matchIn: (self textOfSize: 3000).
	#( forward backward ) do: [ :name |
			| automaton measured |
			automaton := regex engine instVarNamed: name.
			measured := self bytesOf: (automaton instVarNamed: 'states') except: {
					            regex program.
					            nil.
					            true.
					            false }.
			self assert: (automaton memory between: measured * 2 / 3 and: measured * 3 / 2) ]
]

{ #category : 'tests' }
LinearRegexMemoryTest >> testSetStaysInItsLimit [

	| maximum set text |
	maximum := 200000.
	set := LinearRegexSet on: #( 'a[ab]{50}c' 'b[ab]{60}c' 'a[ab]{70}b' ) options: (LinearRegexOptions new maximumMemory: maximum).
	text := self textOfSize: 5000.
	self assert: (set matchingIndicesIn: text) equals: #( 3 ).
	self assert: set automaton memory < (maximum + 10000)
]

{ #category : 'tests' }
LinearRegexMemoryTest >> testSmallMemoryGivesTheSameAnswers [

	| patterns text |
	patterns := #( '([ab]*a)[ab]{8}(b?)' '(a|b)a[ab]{10}' '(?:(a)|(b)){9}ab' ).
	text := self textOfSize: 2000.
	patterns do: [ :each |
			| small large |
			small := LinearRegex on: each options: (LinearRegexOptions new maximumMemory: 3000).
			large := LinearRegex on: each.
			self
				assert: ((small allMatchesIn: text) collect: [ :match | match places ])
				equals: ((large allMatchesIn: text) collect: [ :match | match places ]).
			self assert: small engine memory < 30000 ]
]

{ #category : 'accessing' }
LinearRegexMemoryTest >> textOfSize: aNumber [
	"Letters without any order, so that an automaton needs a new state at nearly each of them."

	| random |
	random := Random seed: 4.
	^ String new: aNumber streamContents: [ :stream | aNumber timesRepeat: [ stream nextPut: ('ab' at: (random nextInteger: 2)) ] ]
]
