Class {
	#name : 'LinearRegexRandomTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'asserting' }
LinearRegexRandomTest >> differencesOf: aRegexClass in: aNumber [

	^ (LinearRegexRandomCheck seed: 5)
		  regexClass: aRegexClass;
		  run: aNumber;
		  differences
]

{ #category : 'tests - faults' }
LinearRegexRandomTest >> testFindsEmptyMatchReportedTwice [

	self denyEmpty: (self differencesOf: LinearRegexEmptyTwiceFault in: 200)
]

{ #category : 'tests - faults' }
LinearRegexRandomTest >> testFindsLazyRepetitionThatTakesTooMuch [

	self denyEmpty: (self differencesOf: LinearRegexGreedyFault in: 200)
]

{ #category : 'tests - faults' }
LinearRegexRandomTest >> testFindsWrongAlternative [

	self denyEmpty: (self differencesOf: LinearRegexLastAlternativeFault in: 200)
]

{ #category : 'tests' }
LinearRegexRandomTest >> testSameSeedGivesSameCases [

	| one other |
	one := LinearRegexCaseMaker seed: 3.
	other := LinearRegexCaseMaker seed: 3.
	100 timesRepeat: [
			self assert: one nextPattern equals: other nextPattern.
			self assert: one nextText equals: other nextText ]
]

{ #category : 'tests' }
LinearRegexRandomTest >> testTwoWaysGiveTheSameAnswers [

	| check |
	check := LinearRegexRandomCheck seed: 5.
	check run: 5000.
	self assertEmpty: check differences.
	self assert: check matchCount > 20000.
	self assert: check refusedCount < 1000
]
