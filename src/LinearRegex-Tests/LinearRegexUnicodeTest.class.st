Class {
	#name : 'LinearRegexUnicodeTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'asserting' }
LinearRegexUnicodeTest >> assert: aPattern matchesOnly: someCodes of: otherCodes [

	| regex |
	regex := aPattern asLinearRegex.
	otherCodes do: [ :code |
		self assert: code -> (regex matches: (String with: (Character value: code))) equals: code -> (someCodes includes: code) ]
]

{ #category : 'tests - case' }
LinearRegexUnicodeTest >> testCaseHasMoreThanTwoForms [
	"The sign of Kelvin and the long s are forms of k and s."

	self assert: '(?i)k' matchesOnly: { 75. 107. 16r212A } of: { 75. 107. 16r212A. 76 }.
	self assert: '(?i)S' matchesOnly: { 83. 115. 16r17F } of: { 83. 115. 16r17F. 84 }.
	self assert: '(?i)[^k]' matchesOnly: { 76 } of: { 75. 107. 16r212A. 76 }.
	self assert: '(?i)\x{3C3}' matchesOnly: { 16r3A3. 16r3C3. 16r3C2 } of: { 16r3A3. 16r3C3. 16r3C2. 16r3B1 }
]

{ #category : 'tests - categories' }
LinearRegexUnicodeTest >> testCategories [

	self
		assert: '\p{Lu}'
		matchesOnly: #( 65 16r391 16r410 16r10400 )
		of: #( 65 97 48 16r391 16r3B1 16r410 16r10400 16r10428 16r4E2D ).
	self assert: '\pL' matchesOnly: #( 65 97 16r3B1 16r4E2D ) of: #( 65 97 16r3B1 16r4E2D 48 32 16r1F600 ).
	self assert: '\PL' matchesOnly: #( 48 32 ) of: #( 65 97 48 32 ).
	self assert: '\p{Nd}' matchesOnly: #( 48 16r660 16r966 ) of: #( 48 16r660 16r966 65 16rBD )
]

{ #category : 'tests - categories' }
LinearRegexUnicodeTest >> testCategoriesTogetherAreAll [

	| sets |
	sets := #( 'C' 'L' 'M' 'N' 'P' 'S' 'Z' ) collect: [ :each | LinearRegexUnicode setNamed: each ].
	self assert: (LinearRegexCharacterSet unionOf: sets) equals: LinearRegexCharacterSet all.
	self assert: (sets inject: 0 into: [ :sum :each | sum + each size ]) equals: LinearRegexCharacterSet all size
]

{ #category : 'tests - sets' }
LinearRegexUnicodeTest >> testCharacterSets [

	| set |
	set := LinearRegexCharacterSet unionOf: {
			       (LinearRegexCharacterSet from: 97 to: 99).
			       (LinearRegexCharacterSet from: 98 to: 101).
			       (LinearRegexCharacterSet with: 102).
			       (LinearRegexCharacterSet from: 48 to: 57) }.
	self assert: set ranges equals: #( 48 57 97 102 ).
	self assert: (set includes: 102).
	self deny: (set includes: 103).
	self assert: set negated negated equals: set.
	self assert: set negated size + set size equals: LinearRegexCharacterSet all size.
	self assertEmpty: LinearRegexCharacterSet empty.
	self assertEmpty: LinearRegexCharacterSet all negated
]

{ #category : 'tests - categories' }
LinearRegexUnicodeTest >> testLongNamesOfCategories [

	#( 'Lu' 'Uppercase_Letter' 'uppercase letter' 'UPPERCASE-LETTER' ) do: [ :name |
		self assert: (LinearRegexUnicode setNamed: name) equals: (LinearRegexUnicode setNamed: 'Lu') ].
	self assert: (LinearRegexUnicode setNamed: 'Any') equals: LinearRegexCharacterSet all
]

{ #category : 'tests - scripts' }
LinearRegexUnicodeTest >> testScripts [

	self assert: '\p{Greek}' matchesOnly: #( 16r391 16r3B1 ) of: #( 65 16r391 16r3B1 16r430 16r5D0 ).
	self assert: '\p{^Greek}' matchesOnly: #( 65 16r430 16r5D0 ) of: #( 65 16r391 16r3B1 16r430 16r5D0 ).
	self assert: '\P{Cyrillic}' matchesOnly: #( 65 16r3B1 ) of: #( 65 16r3B1 16r430 ).
	self assert: '\P{^Cyrillic}' matchesOnly: #( 16r430 ) of: #( 65 16r3B1 16r430 ).
	self assert: '[\p{Han}\p{Hiragana}]' matchesOnly: #( 16r4E2D 16r3042 ) of: #( 16r4E2D 16r3042 16r30A2 65 )
]

{ #category : 'tests - case' }
LinearRegexUnicodeTest >> testSharpSHasNoLongForm [
	"A character never matches two: the rule is one to one."

	self deny: ('(?i)ss' asLinearRegex matches: (String with: (Character value: 16rDF)))
]

{ #category : 'tests - characters' }
LinearRegexUnicodeTest >> testWideCharacters [

	| text |
	text := String withAll: (#( 16r1F600 97 16r10FFFF 16r4E2D ) collect: [ :each | Character value: each ]).
	self assert: ('.' asLinearRegex matchesIn: text) size equals: 4.
	self assert: ('[\x{1F600}-\x{10FFFF}]' asLinearRegex matchingRangesIn: text) asArray equals: {
			(1 to: 1).
			(3 to: 3) }.
	self assert: ('[^a]+' asLinearRegex matchingRangesIn: text) asArray equals: {
			(1 to: 1).
			(3 to: 4) }
]
