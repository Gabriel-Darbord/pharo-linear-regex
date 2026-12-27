Class {
	#name : 'LinearRegexBytesTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexBytesTest >> testBytesAsCharacters [

	| regex |
	regex := LinearRegex on: '[\x80-\xFF]+' options: (LinearRegexOptions new readsBytesAsCharacters: true).
	self assert: (regex matchingRangesIn: #[ 1 128 255 2 ]) asArray equals: { (2 to: 3) }
]

{ #category : 'tests' }
LinearRegexBytesTest >> testDamagedUtf8 [
	"A byte that belongs to no character counts as U+FFFD, as in Go."

	| bytes |
	bytes := #[ 97 255 98 206 99 ].
	self assert: ('.' asLinearRegex matchingRangesIn: bytes) size equals: 5.
	self assert: ('\x{FFFD}' asLinearRegex matchingRangesIn: bytes) asArray equals: {
			(2 to: 2).
			(4 to: 4) }.
	self deny: ('\xFF' asLinearRegex search: bytes)
]

{ #category : 'tests' }
LinearRegexBytesTest >> testReplaceAndSplit [

	| bytes |
	bytes := 'a1b22' asByteArray.
	self assert: ('\d+' asLinearRegex copy: bytes replacingMatchesWith: '#') equals: 'a#b#' asByteArray.
	self assert: ('\d+' asLinearRegex copy: bytes replacingMatchesWith: #[ 0 ]) equals: #[ 97 0 98 0 ].
	self assert: ('(\d)+' asLinearRegex copy: bytes replacingMatchesWithTemplate: '<$1>') equals: 'a<1>b<2>' asByteArray.
	self assert: ('\d+' asLinearRegex split: bytes) asArray equals: {
			#[ 97 ].
			#[ 98 ].
			#[  ] }
]

{ #category : 'tests' }
LinearRegexBytesTest >> testSameAnswersAsOnStrings [

	| maker |
	maker := LinearRegexCaseMaker seed: 21.
	300 timesRepeat: [
			| pattern text |
			pattern := maker nextPattern.
			text := maker nextText.
			[
				| regex |
				regex := pattern asLinearRegex.
				self
					assert: ((regex matchesIn: text utf8Encoded) collect: [ :each | each utf8Decoded ] as: Array)
					equals: (regex matchesIn: text) asArray ]
				on: LinearRegexSyntaxError
				do: [ :error | "Other tests look at these." ] ]
]

{ #category : 'tests' }
LinearRegexBytesTest >> testTextInUtf8 [
	"Places count bytes, and a character is never split."

	| bytes regex |
	bytes := (String withAll: (#( 97 16r3B1 16r4E2D 16r1F600 98 ) collect: [ :each | Character value: each ])) utf8Encoded.
	self assert: bytes size equals: 11.
	self assert: ('.' asLinearRegex matchingRangesIn: bytes) asArray equals: {
			(1 to: 1).
			(2 to: 3).
			(4 to: 6).
			(7 to: 10).
			(11 to: 11) }.
	regex := '\p{Greek}' asLinearRegex.
	self assert: (regex matchIn: bytes) contents equals: #[ 206 177 ].
	self assert: ('' asLinearRegex matchingRangesIn: bytes) size equals: 6
]
