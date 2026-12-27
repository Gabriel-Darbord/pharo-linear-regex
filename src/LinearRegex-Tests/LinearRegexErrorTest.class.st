Class {
	#name : 'LinearRegexErrorTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'asserting' }
LinearRegexErrorTest >> assert: aPattern signals: anErrorClass at: aPosition [

	| error |
	error := [
		         LinearRegex on: aPattern.
		         nil ]
		         on: LinearRegexSyntaxError
		         do: [ :each | each ].
	self assert: error isNotNil description: aPattern , ' should be refused'.
	self assert: aPattern -> error class equals: aPattern -> anErrorClass.
	self assert: aPattern -> error position equals: aPattern -> aPosition.
	self assert: error pattern equals: aPattern
]

{ #category : 'tests - damaged' }
LinearRegexErrorTest >> testDamagedPatterns [
	"A pattern with random damage can be read, or gives an error with its place. Nothing else may happen."

	| maker refused |
	maker := LinearRegexCaseMaker seed: 7.
	refused := 0.
	5000 timesRepeat: [
			| pattern |
			pattern := maker nextDamagedPattern.
			[ (LinearRegex on: pattern) search: maker nextText ]
				on: LinearRegexSyntaxError
				do: [ :error |
						refused := refused + 1.
						self assert: error position isNotNil.
						self assert: (error position between: 1 and: pattern size + 1).
						self denyEmpty: error reason ] ].
	self assert: refused > 2500.
	self assert: refused < 5000
]

{ #category : 'tests - limits' }
LinearRegexErrorTest >> testLimitsAreCheckedBeforeAnyText [
	"A pattern that was accepted never signals an error for a limit when it meets a text. Small limits make many patterns stop just below them."

	| maker refused accepted |
	maker := LinearRegexCaseMaker seed: 23.
	refused := accepted := 0.
	3000 timesRepeat: [
			| options text regex |
			options := LinearRegexOptions new
				           maximumInstructions: (maker nextInteger: 30);
				           maximumMemory: (maker nextInteger: 3000);
				           yourself.
			text := maker nextText.
			regex := [ LinearRegex on: maker nextPattern options: options ]
				         on: LinearRegexSyntaxError
				         do: [ :error |
						         error class = LinearRegexLimitError ifTrue: [ refused := refused + 1 ].
						         nil ].
			regex ifNotNil: [
					accepted := accepted + 1.
					self assert: (regex matches: text) equals: (regex wholeMatchIn: text) isNotNil.
					self assert: (regex matchesStream: text readStream) equals: (regex matches: text).
					self assert: (regex search: text) equals: (regex allMatchesIn: text) isNotEmpty ] ].
	self assert: refused > 500.
	self assert: accepted > 500
]

{ #category : 'tests' }
LinearRegexErrorTest >> testMessage [

	self
		should: [ LinearRegex on: 'ab(c' ]
		raise: LinearRegexSyntaxError
		whoseDescriptionIncludes: 'The group is never closed, at 3 in the pattern ab(c'
		description: 'The message has the reason, the place and the pattern'.
	self
		should: [ LinearRegex on: '\h' ]
		raise: LinearRegexUnsupportedError
		whoseDescriptionIncludes: '\h is not in the syntax of RE2'
		description: 'The message names the escape'
]

{ #category : 'tests' }
LinearRegexErrorTest >> testMistakes [

	#( '(a' 1 'a)' 2 '[a' 1 'x(a|b' 2 '*a' 1 'a**' 3 'a{2}{3}' 5 '\' 1 'a\q' 2 '[z-a]' 2 'b\p{Nope}' 2 '\p{L' 1 '\x' 1 '\xg1' 1 '\x{110000}'
	   1 '(?<n' 4 '(?z)a' 3 '(?i' 1 '(?i-)a' 5 'a{1001}' 2 'a{3,2}' 2 '[[:nope:]]' 2 ) pairsDo: [ :pattern :position |
		self assert: pattern signals: LinearRegexSyntaxError at: position ]
]

{ #category : 'tests - limits' }
LinearRegexErrorTest >> testPatternAtTheLimitOfInstructions [
	"Whether the whole text matches takes one instruction more than a search. So a pattern that is read must leave room for it."

	| options regex |
	options := LinearRegexOptions new maximumInstructions: 100.
	regex := LinearRegex on: 'a{98}' options: options.
	self assert: (regex matches: (String new: 98 withAll: $a)).
	self deny: (regex matches: 'aaa').
	self should: [ LinearRegex on: 'a{99}' options: options ] raise: LinearRegexLimitError.
	options maximumInstructions: 1.
	self assert: ((LinearRegex on: '' options: options) matches: '')
]

{ #category : 'tests - limits' }
LinearRegexErrorTest >> testPatternThatIsTooDeep [

	| nested |
	nested := [ :depth | (String new: depth withAll: $() , 'a' , (String new: depth withAll: $)) ].
	self assert: ((LinearRegex on: (nested value: 1000)) matches: 'a').
	self assert: (nested value: 1001) signals: LinearRegexLimitError at: 1001.
	self assert: (String new: 90000 withAll: $() signals: LinearRegexLimitError at: 1001
]

{ #category : 'tests - limits' }
LinearRegexErrorTest >> testPatternThatIsTooLong [

	| options |
	options := LinearRegexOptions new maximumPatternSize: 5.
	self assert: ((LinearRegex on: 'abcde' options: options) matches: 'abcde').
	self should: [ LinearRegex on: 'abcdef' options: options ] raise: LinearRegexLimitError
]

{ #category : 'tests - limits' }
LinearRegexErrorTest >> testRepetitionsThatMultiply [
	"RE2 and Go have the same limit of 1000."

	self assert: ((LinearRegex on: '(?:a{10}){100}') matches: (String new: 1000 withAll: $a)).
	self assert: '(?:a{10}){101}' signals: LinearRegexSyntaxError at: 10.
	self assert: '((a{100}){100}){100}' signals: LinearRegexSyntaxError at: 10
]

{ #category : 'tests - limits' }
LinearRegexErrorTest >> testSetsThatNeedTooMuchMemory [

	| options |
	options := LinearRegexOptions new maximumMemory: 1000.
	self should: [ LinearRegex on: '\p{L}\p{Lu}\p{Ll}' options: options ] raise: LinearRegexLimitError
]

{ #category : 'tests' }
LinearRegexErrorTest >> testTemplates [

	| regex |
	regex := '(a)(?<n>b)' asLinearRegex.
	#( '$3' 1 'x$9y' 2 'ab${m}' 3 '$' 1 'a$ b' 2 '${}' 1 ) pairsDo: [ :template :position |
			| error |
			error := [
				         regex copy: 'no match' replacingMatchesWithTemplate: template.
				         nil ]
				         on: LinearRegexTemplateError
				         do: [ :each | each ].
			self assert: template -> error position equals: template -> position ]
]

{ #category : 'tests - limits' }
LinearRegexErrorTest >> testTooManyInstructions [

	self assert: '(?:[ab][cd][ef][gh][ij][kl][mn][op][qr][st][uv]){1000}' signals: LinearRegexLimitError at: 4.
	self should: [ LinearRegex on: 'a{100}' options: (LinearRegexOptions new maximumInstructions: 50) ] raise: LinearRegexLimitError
]

{ #category : 'tests' }
LinearRegexErrorTest >> testWhatCannotBeLinear [
	"Look-around and references are refused, with the place where they stand."

	#( 'a(?=b)' 2 'a(?!b)' 2 '(?<=b)a' 1 'x(?<!b)a' 2 '(a)\1' 4 '(?P<n>a)\k<n>' 9 '(?P=n)' 1 '(?R)' 1 '(?&n)' 1 '(?P>n)' 1 )
		pairsDo: [ :pattern :position |
				self assert: pattern signals: LinearRegexUnsupportedError at: position.
				[ LinearRegex on: pattern ]
					on: LinearRegexUnsupportedError
					do: [ :error | self assert: (error messageText includesSubstring: 'linear time') ] ]
]

{ #category : 'tests' }
LinearRegexErrorTest >> testWhatOtherEnginesHave [

	#( '(?>a)' 1 '(?#x)' 1 '(?|a|b)' 1 '(?(1)a)' 1 'a++' 3 'a\Z' 2 '\G' 1 '\R' 1 '\X' 1 '\K' 1 '\h' 1 '\C' 1 '\u0041' 1 ) pairsDo: [
		:pattern
		:position | self assert: pattern signals: LinearRegexUnsupportedError at: position ]
]
