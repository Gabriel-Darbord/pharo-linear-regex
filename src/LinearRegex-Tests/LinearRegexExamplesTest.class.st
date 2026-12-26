Class {
	#name : 'LinearRegexExamplesTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'accessing' }
LinearRegexExamplesTest >> codeIn: aString [

	| parts |
	parts := aString splitOn: '```'.
	^ parts select: [ :each | each beginsWith: 'smalltalk' ] thenCollect: [ :each | each allButFirst: 9 ]
]

{ #category : 'tests' }
LinearRegexExamplesTest >> testExamplesOfClasses [
	"Each block of code in the comment of a class runs. Some show an error in a pattern."

	LinearRegex package definedClasses , self class package definedClasses do: [ :class |
			(self codeIn: class comment) do: [ :code |
					[ class compiler evaluate: code ]
						on: LinearRegexSyntaxError
						do: [ :error | self assert: (code includesSubstring: error class name) ] ] ]
]

{ #category : 'tests' }
LinearRegexExamplesTest >> testExamplesOfMethods [
	"Each `>>>` in a comment is true."

	| count |
	count := 0.
	LinearRegex package definedClasses do: [ :class |
			class methods , class class methods do: [ :method |
					method ast pharoDocCommentNodes do: [ :node |
							| result |
							count := count + 1.
							result := node expression evaluate.
							self assert: method selector -> result key equals: method selector -> result value ] ] ].
	self assert: count > 10
]
