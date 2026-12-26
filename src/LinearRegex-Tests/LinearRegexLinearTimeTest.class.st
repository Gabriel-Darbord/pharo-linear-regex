Class {
	#name : 'LinearRegexLinearTimeTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'asserting' }
LinearRegexLinearTimeTest >> assertLinear: aCase [
	"I count steps, not seconds, so that a slow machine changes nothing. Ten times the text may cost ten times the steps. It is a bit more when only the longer text makes the finder read it backward as well, so I allow sixteen. Work that grows with the square of the text would give a hundred. The states are made once, so each more letter may cost no more than twelve steps."

	| short long |
	short := aCase stepsFor: 10000.
	long := aCase stepsFor: 100000.
	self assert: long <= (short * 16) description: [
			'{1} needs {2} steps, then {3}' format: {
					aCase pattern.
					short.
					long } ].
	self assert: long - short <= (90000 * 12) description: [
			'{1} needs {2} more steps' format: {
					aCase pattern.
					(long - short) } ]
]

{ #category : 'support' }
LinearRegexLinearTimeTest >> nanosecondsPerStepWith: aString before: anotherString [
	"Answer how long one counted step takes in a large pattern with many of these parts. I take the best of three, because the computer can be busy."

	| pattern random text |
	pattern := String streamContents: [ :stream |
			           stream nextPutAll: '[ab]{14}a(?:'.
			           4900 timesRepeat: [ stream nextPutAll: aString ].
			           stream nextPutAll: anotherString ].
	random := Random seed: 4.
	text := String new: 60 streamContents: [ :stream | 60 timesRepeat: [ stream nextPut: ('ab' at: (random nextInteger: 2)) ] ].
	^ ((1 to: 3) collect: [ :each |
			   | regex time |
			   regex := pattern asLinearRegex.
			   time := LinearRegexHardCase microsecondsToRun: [ regex matchIn: text ].
			   time * 1000 / regex engine steps ]) min
]

{ #category : 'tests' }
LinearRegexLinearTimeTest >> testKnownBadPatterns [

	self assert: LinearRegexHardCase known size >= 30.
	LinearRegexHardCase known do: [ :each | self assertLinear: each ]
]

{ #category : 'tests' }
LinearRegexLinearTimeTest >> testRandomPatterns [

	(LinearRegexHardCase random: 200 seed: 9) do: [ :each | self assertLinear: each ]
]

{ #category : 'tests' }
LinearRegexLinearTimeTest >> testSet [

	| steps |
	steps := { 10000. 100000 } collect: [ :size |
			         | set |
			         set := LinearRegexSet on: #( '(a+)+b' '(a|aa)+c' '.*d' 'a{20}' ).
			         self assert: (set matchingIndicesIn: (String new: size withAll: $a)) equals: #( 4 ).
			         set automaton steps ].
	self assert: steps second <= (steps first * 10)
]

{ #category : 'tests' }
LinearRegexLinearTimeTest >> testStepsCountAllTheWork [
	"The other tests count steps, so a step may not hide work that grows with the pattern, such as copying a list or making a new one. Here that takes about 20 times as long."

	| usual |
	usual := self nanosecondsPerStepWith: 'x?' before: '[ab])*'.
	#( '()' '[ab])*' '[ab]?' '[ab])*' '[ab]??' ')c' ) pairsDo: [ :part :end |
			| found |
			found := self nanosecondsPerStepWith: part before: end.
			self assert: found < (usual * 8) description: [
					'A step with {1} takes {2} ns, and {3} ns with others' format: {
							part.
							found rounded.
							usual rounded } ] ]
]

{ #category : 'tests' }
LinearRegexLinearTimeTest >> testStepsShowWorkThatGrowsWithTheSquare [
	"The count is no use if it cannot tell. Here each scan reads to the end of the text, and nothing remembers it."

	| steps |
	steps := { 100. 1000 } collect: [ :size |
			         | regex text |
			         regex := '.*b|a' asLinearRegex.
			         text := (String new: size withAll: $a) asLinearRegexTextFor: regex isPartial: false.
			         1 to: size do: [ :place |
					         regex engine
						         matchIn: text
						         from: place
						         anchored: false
						         groups: 0 ].
			         regex engine steps ].
	self assert: steps second > (steps first * 50)
]

{ #category : 'tests' }
LinearRegexLinearTimeTest >> testStream [

	| steps |
	steps := { 10000. 100000 } collect: [ :size |
			         | regex |
			         regex := '.*b|a' asLinearRegex.
			         regex matchesOnStream: (String new: size withAll: $a) readStream do: [ :each |  ].
			         regex engine steps ].
	self assert: steps second <= (steps first * 16)
]
