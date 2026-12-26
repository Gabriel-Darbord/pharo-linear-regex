Class {
	#name : 'LinearRegexSetTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexSetTest >> testBytes [

	self
		assert: ((LinearRegexSet on: #( '\p{Greek}' 'a' '\p{Han}' )) matchingIndicesIn:
				 (String with: $a with: (Character value: 16r3B1)) utf8Encoded)
		equals: #( 1 2 )
]

{ #category : 'tests' }
LinearRegexSetTest >> testManyPatterns [

	| set |
	set := LinearRegexSet on: ((1 to: 500) collect: [ :each | 'key' , each printString , '=\w+' ]).
	self assert: (set matchingIndicesIn: 'a key499=x and key7=y, key8') equals: #( 7 499 )
]

{ #category : 'tests' }
LinearRegexSetTest >> testMatchingPatterns [

	| set |
	set := LinearRegexSet on: #( 'error|fatal' 'disk \w+' 'user=(\w+)' '^x' '$' ).
	self assert: set size equals: 5.
	self assert: (set matchingIndicesIn: 'fatal: disk full') equals: #( 1 2 5 ).
	self assert: (set matchingPatternsIn: 'xuser=ann') equals: #( 'user=(\w+)' '^x' '$' ).
	self assert: ((set matchingRegexesIn: 'user=ann') first matchIn: 'user=ann') groups equals: #( 'ann' )
]

{ #category : 'tests' }
LinearRegexSetTest >> testMistakeNamesItsPattern [

	[
		LinearRegexSet on: #( 'a' 'b(' ).
		self fail ]
		on: LinearRegexSyntaxError
		do: [ :error |
				self assert: error pattern equals: 'b('.
				self assert: error position equals: 2 ]
]

{ #category : 'tests' }
LinearRegexSetTest >> testNoPattern [

	| set |
	set := LinearRegexSet on: #(  ).
	self assertEmpty: (set matchingIndicesIn: 'a').
	self deny: (set search: 'a')
]

{ #category : 'tests' }
LinearRegexSetTest >> testPatternsShareTheLimit [

	| options |
	options := LinearRegexOptions new maximumInstructions: 100.
	self assert: ((LinearRegexSet on: #( 'a{40}' 'b{40}' ) options: options) search: (String new: 40 withAll: $b)).
	[
		LinearRegexSet on: #( 'a{40}' 'b{40}' 'c{40}' ) options: options.
		self fail ]
		on: LinearRegexLimitError
		do: [ :error | self assert: error pattern equals: 'c{40}' ]
]

{ #category : 'tests' }
LinearRegexSetTest >> testSameAnswersAsOneByOne [

	| maker |
	maker := LinearRegexCaseMaker seed: 11.
	200 timesRepeat: [
			| patterns set |
			patterns := OrderedCollection new.
			[ patterns size = 5 ] whileFalse: [
					| pattern |
					pattern := maker nextPattern.
					[
						pattern asLinearRegex.
						patterns add: pattern ]
						on: LinearRegexSyntaxError
						do: [ :error | "Take another one." ] ].
			set := LinearRegexSet on: patterns.
			3 timesRepeat: [
					| text expected |
					text := maker nextText.
					expected := (1 to: 5) select: [ :each | (patterns at: each) asLinearRegex search: text ].
					self assert: patterns -> (set matchingIndicesIn: text) equals: patterns -> expected.
					self assert: (set search: text) equals: expected isNotEmpty ] ]
]

{ #category : 'tests' }
LinearRegexSetTest >> testSearch [

	| set |
	set := LinearRegexSet on: #( 'a+b' 'c' ).
	self assert: (set search: 'xaab').
	self assert: (set search: 'xc').
	self deny: (set search: 'xaa').
	self deny: (set search: '')
]
