Class {
	#name : 'LinearRegexTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'tests - all matches' }
LinearRegexTest >> testAllMatches [

	| regex |
	regex := '(\d)(\d)?' asLinearRegex.
	self assert: (regex matchesIn: '123 4') asArray equals: #( '12' '3' '4' ).
	self assert: (regex matchesIn: '123 4' collect: [ :each | each size ]) asArray equals: #( 2 1 1 ).
	self assert: (regex matchingRangesIn: '123 4') asArray equals: {
			(1 to: 2).
			(3 to: 3).
			(5 to: 5) }.
	self assert: ((regex allMatchesIn: '123 4') collect: [ :each | each group: 2 ] as: Array) equals: #( '2' nil nil )
]

{ #category : 'tests - all matches' }
LinearRegexTest >> testEmptyMatches [
	"An empty match counts, but not right after another match."

	self assert: ('a*' asLinearRegex matchingRangesIn: 'baac') asArray equals: {
			(1 to: 0).
			(2 to: 3).
			(5 to: 4) }.
	self assert: ('' asLinearRegex matchingRangesIn: 'ab') asArray equals: {
			(1 to: 0).
			(2 to: 1).
			(3 to: 2) }.
	self assert: ('' asLinearRegex matchesIn: '') asArray equals: #( '' ).
	self assert: ('a|' asLinearRegex matchingRangesIn: 'aba') asArray equals: {
			(1 to: 1).
			(3 to: 3) }
]

{ #category : 'tests' }
LinearRegexTest >> testEscape [

	| text |
	text := String withAll: ((1 to: 127) collect: [ :each | Character value: each ]).
	self assert: ((LinearRegex escape: text) asLinearRegex matches: text)
]

{ #category : 'tests - matching' }
LinearRegexTest >> testGroupThatDoesNotExist [

	| match |
	match := '(a)' asLinearRegex matchIn: 'a'.
	self should: [ match group: 2 ] raise: SubscriptOutOfBounds.
	self should: [ match group: -1 ] raise: SubscriptOutOfBounds.
	self should: [ match group: 'name' ] raise: KeyNotFound
]

{ #category : 'tests - matching' }
LinearRegexTest >> testMatchIn [

	| match |
	match := '(\w+)@(?<home>\w+)(!)?' asLinearRegex matchIn: 'to ann@home.'.
	self assert: match contents equals: 'ann@home'.
	self assert: match start equals: 4.
	self assert: match stop equals: 11.
	self assert: match range equals: (4 to: 11).
	self assert: match size equals: 8.
	self assert: match groupCount equals: 3.
	self assert: match groups equals: #( 'ann' 'home' nil ).
	self assert: (match group: 0) equals: 'ann@home'.
	self assert: (match group: 'home') equals: 'home'.
	self assert: (match rangeOfGroup: 2) equals: (8 to: 11).
	self assert: (match rangeOfGroup: 3) isNil.
	self assert: match namedGroups asDictionary equals: (Dictionary with: 'home' -> 'home').
	self assert: ('x' asLinearRegex matchIn: 'abc') isNil
]

{ #category : 'tests - matching' }
LinearRegexTest >> testMatches [
	"The whole text must match, also when the preferred way would stop before."

	self assert: ('a|ab' asLinearRegex matches: 'ab').
	self assert: ('a*?' asLinearRegex matches: 'aaa').
	self deny: ('a' asLinearRegex matches: 'ab').
	self deny: ('b' asLinearRegex matches: 'ab').
	self assert: ('' asLinearRegex matches: '').
	self deny: ('' asLinearRegex matches: 'a')
]

{ #category : 'tests - matching' }
LinearRegexTest >> testMatchesPrefix [

	self assert: ('a' asLinearRegex matchesPrefix: 'ab').
	self deny: ('b' asLinearRegex matchesPrefix: 'ab').
	self assert: ('' asLinearRegex matchesPrefix: 'ab')
]

{ #category : 'tests - all matches' }
LinearRegexTest >> testMatchesThatNeedToReadFar [
	"To know that `a` matches, I must read to the end and see that no `b` comes. The groups must be right on both ways that I have for that."

	| regex text matches |
	regex := '(.*b)|(a)' asLinearRegex.
	text := String new: 3000 withAll: $a.
	matches := regex allMatchesIn: text.
	self assert: matches size equals: 3000.
	self assert: (matches collect: [ :each | each start ] as: Array) equals: (1 to: 3000) asArray.
	matches do: [ :each | self assert: each groups equals: #( nil 'a' ) ]
]

{ #category : 'tests - options' }
LinearRegexTest >> testOptions [

	| regex |
	regex := LinearRegex on: '^a.b' options: (LinearRegexOptions new
			          ignoreCase;
			          multiline;
			          dotMatchesNewLine;
			          yourself).
	self assert: (regex matchesIn: 'x' , String lf , 'A' , String lf , 'B') size equals: 1.
	regex := LinearRegex on: 'a+' options: (LinearRegexOptions new
			          preferLazy;
			          yourself).
	self assert: (regex matchesIn: 'aa') size equals: 2
]

{ #category : 'tests' }
LinearRegexTest >> testProcessesCanShareOne [
	"Processes that make states at the same time must not get in each other's way."

	| regex texts expected answers done |
	regex := '([ab]{3,5})c|(b+a)' asLinearRegex.
	texts := (1 to: 8) collect: [ :seed |
			         | maker |
			         maker := Random seed: seed.
			         String
				         new: 3000
				         streamContents: [ :stream | 3000 timesRepeat: [ stream nextPut: ('abc' at: (maker nextInteger: 3)) ] ] ].
	expected := texts collect: [ :text | ('([ab]{3,5})c|(b+a)' asLinearRegex allMatchesIn: text) collect: [ :each | each places ] ].
	answers := Array new: 8.
	done := Semaphore new.
	texts withIndexDo: [ :text :index |
			[
				answers at: index put: ((regex allMatchesIn: text) collect: [ :each |
							 Processor yield.
							 each places ]).
				done signal ] forkAt: Processor activePriority ].
	8 timesRepeat: [ done wait ].
	self assert: answers equals: expected
]

{ #category : 'tests - replacing' }
LinearRegexTest >> testReplace [

	| regex |
	regex := '(\w)(\d+)' asLinearRegex.
	self assert: (regex copy: 'a1 b22 c' replacingMatchesWith: '$1') equals: '$1 $1 c'.
	self assert: (regex copy: 'a1 b22 c' replacingMatchesWithTemplate: '<$2${1}$$$0>') equals: '<1a$a1> <22b$b22> c'.
	self assert: (regex copy: 'a1 b22 c' replacingMatchesUsing: [ :match | (match group: 2) , (match group: 1) ]) equals: '1a 22b c'.
	self assert: (regex copy: 'a1 b22 c' translatingMatchesUsing: [ :each | each reversed ]) equals: '1a 22b c'.
	self assert: (regex copy: 'none' replacingMatchesWith: 'x') equals: 'none'
]

{ #category : 'tests - replacing' }
LinearRegexTest >> testReplaceEmptyMatches [

	self assert: ('x*' asLinearRegex copy: 'abc' replacingMatchesWith: '-') equals: '-a-b-c-'.
	self assert: ('b*' asLinearRegex copy: 'abc' replacingMatchesWith: '-') equals: '-a-c-'
]

{ #category : 'tests - replacing' }
LinearRegexTest >> testReplaceWithGroupThatTookNoPart [

	self assert: ('(a)|b' asLinearRegex copy: 'ab' replacingMatchesWithTemplate: '[$1]') equals: '[a][]'.
	self assert: ('(?<n>a)(b)' asLinearRegex copy: 'ab' replacingMatchesWithTemplate: '${2}${n}') equals: 'ba'
]

{ #category : 'tests - matching' }
LinearRegexTest >> testSearch [

	self assert: ('b' asLinearRegex search: 'ab').
	self deny: ('c' asLinearRegex search: 'ab').
	self assert: ('$' asLinearRegex search: '')
]

{ #category : 'tests - splitting' }
LinearRegexTest >> testSplit [

	self assert: (',' asLinearRegex split: 'a,b,,c') asArray equals: #( 'a' 'b' '' 'c' ).
	self assert: (',' asLinearRegex split: ',a,') asArray equals: #( '' 'a' '' ).
	self assert: (',' asLinearRegex split: '') asArray equals: #( '' ).
	self assert: ('x' asLinearRegex split: 'abc') asArray equals: #( 'abc' ).
	self assert: ('' asLinearRegex split: 'abc') asArray equals: #( 'a' 'b' 'c' )
]

{ #category : 'tests - matching' }
LinearRegexTest >> testSubexpressionsCountAsInRx [

	| match |
	match := '(a)(b)' asLinearRegex matchIn: 'xab'.
	self assert: match subexpressionCount equals: 3.
	self assert: (match subexpression: 1) equals: 'ab'.
	self assert: (match subexpression: 3) equals: 'b'
]

{ #category : 'tests - matching' }
LinearRegexTest >> testWholeMatchIn [

	| regex |
	regex := '(a|ab)(c|bcd)?' asLinearRegex.
	self assert: (regex wholeMatchIn: 'abcd') groups equals: #( 'a' 'bcd' ).
	self assert: (regex wholeMatchIn: 'abc') groups equals: #( 'ab' 'c' ).
	self assert: (regex wholeMatchIn: 'abce') isNil
]

{ #category : 'tests' }
LinearRegexTest >> testWideAndByteStrings [

	| wide |
	wide := 'ab' copyWith: (Character value: 16r3B1).
	self assert: ('\p{Greek}' asLinearRegex matchesIn: wide) size equals: 1.
	self assert: ('b' asLinearRegex copy: 'abc' replacingMatchesWith: wide) equals: 'a' , wide , 'c'.
	self assert: ('b' asLinearRegex matchIn: #ab) contents equals: 'b'
]
