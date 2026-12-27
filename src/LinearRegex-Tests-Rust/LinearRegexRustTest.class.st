"
My subclasses run the tests of the regex library of Rust, https://github.com/rust-lang/regex, from its folder `testdata` at commit fde4946d4a3cb367338a21493ec91ec7106a12b4. These cases are under the MIT licence or the Apache licence 2.0, as you like: see `licenses/rust-regex-MIT.txt`. Those in the files of the folder `fowler` come from the tests that Glenn Fowler wrote at AT&T, by way of RE2 and Go.

`LinearRegexRustTestGenerator` makes the methods of my subclasses. One method is one case, see `LinearRegexRustCase`.

A few cases ask for something that only that library has, or where RE2 decides otherwise. `LinearRegexRustExceptions` has them, each with its reason. Such a test passes only as long as the answer differs, so the list cannot grow old.
"
Class {
	#name : 'LinearRegexRustTest',
	#superclass : 'TestCase',
	#instVars : [
		'collector'
	],
	#category : 'LinearRegex-Tests-Rust-Support',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Support'
}

{ #category : 'accessing' }
LinearRegexRustTest class >> allCases [
	"Answer the cases of my subclasses."

	| cases |
	cases := OrderedCollection new.
	self allSubclassesDo: [ :each |
			each testSelectors do: [ :selector |
					(each selector: selector)
						collector: [ :case | cases add: case ];
						perform: selector ] ].
	^ cases
]

{ #category : 'testing' }
LinearRegexRustTest class >> isAbstract [

	^ self == LinearRegexRustTest
]

{ #category : 'support' }
LinearRegexRustTest >> check: aString patterns: someStrings on: aStringOrBytes options: anArray matches: someMatches [

	| case |
	case := LinearRegexRustCase
		        named: aString
		        patterns: someStrings
		        on: aStringOrBytes
		        options: anArray
		        matches: someMatches.
	collector ifNotNil: [ ^ collector value: case ].
	(LinearRegexRustExceptions reasonFor: aString)
		ifNil: [
				self assert: case isRight description: [
						'{1} has {2}, not {3}' format: {
								aString.
								case answer printString.
								someMatches printString } ] ]
		ifNotNil: [ :reason |
				self deny: case isRight description: [
						'{1} is no exception any more: {2}' format: {
								aString.
								reason } ] ]
]

{ #category : 'accessing' }
LinearRegexRustTest >> collector: aBlock [
	"Give each case to the block instead of checking it."

	collector := aBlock
]
