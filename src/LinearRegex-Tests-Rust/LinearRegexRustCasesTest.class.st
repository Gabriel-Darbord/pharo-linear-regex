"
I check the tests of the regex library of Rust as a whole: how many they are, that each exception names a case, and that they find a planted fault.

```smalltalk
LinearRegexRustCasesTest suite run.
```
"
Class {
	#name : 'LinearRegexRustCasesTest',
	#superclass : 'TestCase',
	#instVars : [
		'cases'
	],
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'running' }
LinearRegexRustCasesTest >> setUp [

	super setUp.
	cases := LinearRegexRustTest allCases
]

{ #category : 'tests' }
LinearRegexRustCasesTest >> testEachExceptionIsACase [

	| names |
	names := cases collect: [ :case | case name ] as: Set.
	self assertEmpty: (LinearRegexRustExceptions reasons keys reject: [ :name | names includes: name ])
]

{ #category : 'tests' }
LinearRegexRustCasesTest >> testFindsAPlantedFault [

	self assert: (self wrongWith: LinearRegex) equals: 0.
	self assert: (self wrongWith: LinearRegexGreedyFault) > 0.
	self assert: (self wrongWith: LinearRegexLastAlternativeFault) > 0.
	self assert: (self wrongWith: LinearRegexEmptyTwiceFault) > 0
]

{ #category : 'tests' }
LinearRegexRustCasesTest >> testNumberOfCases [
	"Nobody lost a case on the way from the files of the library."

	self assert: cases size equals: 1207.
	self assert: (cases collect: [ :case | case name ] as: Set) size equals: 1207
]

{ #category : 'support' }
LinearRegexRustCasesTest >> wrongWith: aClass [
	"Answer how many cases go wrong with a class, without the known exceptions."

	^ cases count: [ :case |
			  (LinearRegexRustExceptions reasonFor: case name) isNil and: [
					  (case
						   regexClass: aClass;
						   isRight) not ] ]
]
