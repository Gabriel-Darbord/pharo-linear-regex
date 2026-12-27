Class {
	#name : 'LinearRegexReadingTimeTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'asserting' }
LinearRegexReadingTimeTest >> assertQuick: aString within: aDuration [
	"The computer can be busy, so one good try of three is enough. A pattern may also be refused, if that is quick."

	self
		assert: ((1 to: 3) anySatisfy: [ :each |
					 [
						 self read: aString.
						 true ] valueWithin: aDuration onTimeout: [ false ] ])
		description: [
				'{1} needs more than {2} ms' format: {
						(aString truncateTo: 60).
						aDuration asMilliSeconds } ]
]

{ #category : 'support' }
LinearRegexReadingTimeTest >> hostilePatterns [
	"Patterns within the usual limits. Each one makes one step of the work large and asks for it many times."

	| large |
	large := self many: 40000 of: [ :each | each ].
	^ {
		  (self put: (self many: 40 of: [ :each | '\p{L}|\p{M}|' ]) in: '(?:#a){1000}').
		  (self put: (self many: 800 of: [ :each | each , '|' ]) in: '(?:#a){1000}').
		  (self put: (self many: 20000 of: [ :each | each , '|' ]) in: '#a').
		  (self many: 9000 of: [ :each |
				   '[{1}-{2}]' format: {
						   each.
						   (Character value: each first asInteger + 18000) asString } ]).
		  (self put: large in: '[#]' , (self many: 2500 of: [ :each | '[^{1}]' format: { each } ])).
		  (self put: large in: '[#]{1000}').
		  (self put: (self many: 9000 of: [ :each | '[!-{1}]' format: { each } ]) in: '(?i)#') }
]

{ #category : 'support' }
LinearRegexReadingTimeTest >> many: aNumber of: aBlock [
	"Join so many texts. The block makes each one from a Chinese character, which is another one each time."

	^ String streamContents: [ :stream |
		  1 to: aNumber do: [ :index | stream nextPutAll: (aBlock value: (Character value: 16r3400 + (index * 2)) asString) ] ]
]

{ #category : 'support' }
LinearRegexReadingTimeTest >> put: aString in: aPattern [

	^ aPattern copyReplaceAll: '#' with: aString
]

{ #category : 'support' }
LinearRegexReadingTimeTest >> read: aString [

	[ aString asLinearRegex search: '' ]
		on: LinearRegexLimitError
		do: [ :error | self assert: error position isNotNil ]
]

{ #category : 'tests' }
LinearRegexReadingTimeTest >> testHostilePatternsAreReadQuickly [
	"I compare with an ordinary pattern that has as many instructions as the limit allows, so that a slow machine changes nothing. A step whose work grows with the square of the pattern needs hundreds of times as long."

	| usual |
	usual := ((1 to: 3) collect: [ :each |
		          LinearRegexHardCase microsecondsToRun: [ self read: (self many: 9900 of: [ :character | '[ab]' ]) ] ]) min.
	self hostilePatterns do: [ :each | self assertQuick: each within: (usual * 60 // 1000) milliSeconds ]
]

{ #category : 'tests' }
LinearRegexReadingTimeTest >> testLargeUnionsAreCounted [
	"Each of these is short and becomes a small set or one that others have too, but is made of more than a thousand ranges."

	#( '[\pL\PL]' '(?:\pL|\pM)' '(?:\PL|\pL)' ) do: [ :each |
			(self many: 50 of: [ :character | each ]) asLinearRegex.
			self should: [ (self many: 9000 of: [ :character | each ]) asLinearRegex ] raise: LinearRegexLimitError ]
]

{ #category : 'tests' }
LinearRegexReadingTimeTest >> testPartsWithoutWorkAreCompiledOnce [
	"A repetition compiles its part again each time, so what adds no instruction must not be in it."

	#( '(?:a(?:)(?:b){0}(?:(?:)(?:)){3}){5}' 'a{5}' '(?:a|b|c){9}' '[abc]{9}' '(?:a(?:)){1}b' 'ab' '(?:)*x' 'x' '(?:(?:){1000}){0,1}x'
	   'x' ) pairsDo: [ :pattern :simpler |
		self assert: pattern -> pattern asLinearRegex program size equals: pattern -> simpler asLinearRegex program size ]
]
