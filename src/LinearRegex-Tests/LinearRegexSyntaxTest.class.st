Class {
	#name : 'LinearRegexSyntaxTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'asserting' }
LinearRegexSyntaxTest >> assert: aPattern in: aString finds: someStrings [

	self assert: (aPattern asLinearRegex matchesIn: aString) asArray equals: someStrings
]

{ #category : 'tests - parts' }
LinearRegexSyntaxTest >> testAlternatives [
	"The first one that matches is taken, not the longest one."

	self assert: 'a|ab' in: 'ab' finds: #( 'a' ).
	self assert: 'ab|a' in: 'ab' finds: #( 'ab' ).
	self assert: 'x||y' in: 'y' finds: #( '' '' ).
	self assert: '(?:a|b)c' in: 'acbc' finds: #( 'ac' 'bc' )
]

{ #category : 'tests - characters' }
LinearRegexSyntaxTest >> testAnyCharacter [

	self assert: 'a.c' in: 'abc ac' finds: #( 'abc' ).
	self assert: ('(?s)a.c' asLinearRegex matches: (String with: $a with: Character lf with: $c)).
	self deny: ('a.c' asLinearRegex matches: (String with: $a with: Character lf with: $c)).
	self assert: ('a.c' asLinearRegex matches: (String with: $a with: Character cr with: $c))
]

{ #category : 'tests - places' }
LinearRegexSyntaxTest >> testBeginAndEndOfLine [

	| text |
	text := 'ab' , String lf , 'ab'.
	self assert: ('(?m)^ab' asLinearRegex matchingRangesIn: text) asArray equals: {
			(1 to: 2).
			(4 to: 5) }.
	self assert: ('(?m)ab$' asLinearRegex matchingRangesIn: text) asArray equals: {
			(1 to: 2).
			(4 to: 5) }.
	self assert: ('(?m)\Aab' asLinearRegex matchingRangesIn: text) asArray equals: { (1 to: 2) }.
	self assert: ('(?m)$' asLinearRegex matchingRangesIn: text) asArray equals: {
			(3 to: 2).
			(6 to: 5) }
]

{ #category : 'tests - places' }
LinearRegexSyntaxTest >> testBeginAndEndOfText [

	| text |
	text := 'ab' , String lf , 'ab'.
	self assert: ('^ab' asLinearRegex matchingRangesIn: text) asArray equals: { (1 to: 2) }.
	self assert: ('ab$' asLinearRegex matchingRangesIn: text) asArray equals: { (4 to: 5) }.
	self assert: ('\Aab' asLinearRegex matchingRangesIn: text) asArray equals: { (1 to: 2) }.
	self assert: ('ab\z' asLinearRegex matchingRangesIn: text) asArray equals: { (4 to: 5) }.
	self deny: ('ab$' asLinearRegex search: 'ab' , String lf)
]

{ #category : 'tests - parts' }
LinearRegexSyntaxTest >> testBraceThatIsNoRepetition [
	"A zero before other digits begins no number, as in RE2 and Go."

	self assert: 'a{,2}' in: 'a{,2}' finds: #( 'a{,2}' ).
	self assert: 'a{x}' in: 'a{x}' finds: #( 'a{x}' ).
	self assert: '{' in: '{' finds: #( '{' ).
	#( 'a{01}' 'a{00}' 'a{1,02}' 'a{01,}' ) do: [ :each | self assert: each in: 'aa' , each finds: { each } ].
	self assert: 'a{0,10}' in: 'aa' finds: #( 'aa' )
]

{ #category : 'tests - sets' }
LinearRegexSyntaxTest >> testClassesAreForAscii [
	"The same as in RE2 and Go. Use `\p{Nd}` and `\p{L}` for other scripts."

	| beta three |
	beta := String with: (Character value: 16r3B2).
	three := String with: (Character value: 16r663).
	{
		beta.
		three } do: [ :each |
			self assert: '\d|\w' in: each finds: #(  ).
			self assert: '\W' in: each finds: { each }.
			self assert: '\S' in: each finds: { each } ].
	self assert: '\d' in: 'a1' finds: #( '1' ).
	self assert: '\w' in: 'a1' finds: #( 'a' '1' ).
	self assert: '\S\D' in: 'ab' finds: #( 'ab' )
]

{ #category : 'tests - places' }
LinearRegexSyntaxTest >> testConditionsCanBeRepeated [

	self assert: '(?:^)*a' in: 'aa' finds: #( 'a' 'a' ).
	self assert: '(?:\b)+a' in: 'aa a' finds: #( 'a' 'a' )
]

{ #category : 'tests - characters' }
LinearRegexSyntaxTest >> testEscapesOfCharacters [

	self assert: '\.\*\\' in: 'a.*\' finds: #( '.*\' ).
	self assert: '\x41\x{42}\103' in: 'ABC' finds: #( 'ABC' ).
	#( $a 7 $f 12 $t 9 $n 10 $r 13 $v 11 ) pairsDo: [ :letter :code |
		self assert: ((String with: $\ with: letter) asLinearRegex matches: (String with: (Character value: code))) ]
]

{ #category : 'tests - flags' }
LinearRegexSyntaxTest >> testFlagEndsWithItsGroup [

	self assert: '(?:(?i)a)b' in: 'Ab AB' finds: #( 'Ab' ).
	self assert: '(?:a|(?i)b|c)d' in: 'Ad BD Cd' finds: #( 'Cd' )
]

{ #category : 'tests - flags' }
LinearRegexSyntaxTest >> testFlags [

	self assert: '(?i)ab' in: 'AB ab' finds: #( 'AB' 'ab' ).
	self assert: 'a(?i)b' in: 'AB aB' finds: #( 'aB' ).
	self assert: '(?i:a)b' in: 'AB Ab' finds: #( 'Ab' ).
	self assert: '(?i)a(?-i)b' in: 'AB Ab' finds: #( 'Ab' ).
	self assert: '(?i)a(?-i:b)c' in: 'AbC ABC' finds: #( 'AbC' ).
	self assert: '(?U)a+' in: 'aa' finds: #( 'a' 'a' ).
	self assert: '(?U)a+?' in: 'aa' finds: #( 'aa' ).
	self assert: '(?is)A.' in: 'ab a' , String lf finds: {
			'ab'.
			('a' , String lf) }
]

{ #category : 'tests - parts' }
LinearRegexSyntaxTest >> testGroupInRepetitionKeepsLastRound [

	self assert: ('(?:(a)|b)*' asLinearRegex matchIn: 'ab') groups equals: #( 'a' ).
	self assert: ('(a|b)*' asLinearRegex matchIn: 'ab') groups equals: #( 'b' ).
	self assert: ('(a*)*' asLinearRegex matchIn: 'b') groups equals: #( '' ).
	self assert: ('(a*)+' asLinearRegex matchIn: 'b') groups equals: #( '' )
]

{ #category : 'tests - parts' }
LinearRegexSyntaxTest >> testGroups [

	| regex |
	regex := '(a)(?:b)(?P<third>c)(?<fourth>d)?' asLinearRegex.
	self assert: regex groupCount equals: 3.
	self assert: regex groupNames equals: #( nil 'third' 'fourth' ).
	self assert: (regex matchIn: 'abc') groups equals: #( 'a' 'c' nil )
]

{ #category : 'tests - parts' }
LinearRegexSyntaxTest >> testLazyRepetitions [

	self assert: 'ab*?' in: 'abb' finds: #( 'a' ).
	self assert: 'ab+?' in: 'abb' finds: #( 'ab' ).
	self assert: 'ab??' in: 'abb' finds: #( 'a' ).
	self assert: 'a{2,3}?' in: 'aaaa' finds: #( 'aa' 'aa' ).
	self assert: '<.+?>' in: '<a><b>' finds: #( '<a>' '<b>' )
]

{ #category : 'tests - sets' }
LinearRegexSyntaxTest >> testNamedSets [

	self assert: '[[:alpha:]]+' in: 'ab1' finds: #( 'ab' ).
	self assert: '[[:^alpha:]]+' in: 'ab1' finds: #( '1' ).
	self assert: '[[:digit:][:space:]x]+' in: 'a1 x' finds: #( '1 x' ).
	self assert: '[[:word:]]+' in: 'a_1-' finds: #( 'a_1' ).
	self assert: '[[:xdigit:]]+' in: 'fag' finds: #( 'fa' )
]

{ #category : 'tests - characters' }
LinearRegexSyntaxTest >> testQuotedText [

	self assert: '\Qa.b*\E+' in: 'a.b** a.b' finds: #( 'a.b**' ).
	self assert: '\Q(' in: 'a(b' finds: #( '(' )
]

{ #category : 'tests - parts' }
LinearRegexSyntaxTest >> testRepetitions [

	self assert: 'ab*' in: 'abb a' finds: #( 'abb' 'a' ).
	self assert: 'ab+' in: 'abb a' finds: #( 'abb' ).
	self assert: 'ab?' in: 'abb a' finds: #( 'ab' 'a' ).
	self assert: 'a{2}' in: 'aaaaa' finds: #( 'aa' 'aa' ).
	self assert: 'a{2,}' in: 'aaaaa a' finds: #( 'aaaaa' ).
	self assert: 'a{2,3}' in: 'aaaaa' finds: #( 'aaa' 'aa' ).
	self assert: 'a{0}b' in: 'ab' finds: #( 'b' )
]

{ #category : 'tests - sets' }
LinearRegexSyntaxTest >> testSets [

	self assert: '[a-c]+' in: 'abcd cab' finds: #( 'abc' 'cab' ).
	self assert: '[^a-c]+' in: 'abcd cab' finds: #( 'd ' ).
	self assert: '[]a]+' in: 'a]b' finds: #( 'a]' ).
	self assert: '[^]a]+' in: 'a]b' finds: #( 'b' ).
	self assert: '[a\-z]+' in: 'a-bz' finds: #( 'a-' 'z' ).
	self assert: '[-a]+' in: 'b-a' finds: #( '-a' ).
	self assert: '[\d\s]+' in: 'a1 2b' finds: #( '1 2' ).
	self assert: '[^\D]' in: 'a1' finds: #( '1' )
]

{ #category : 'tests - tree' }
LinearRegexSyntaxTest >> testTreeKnowsPlaces [

	| tree group |
	tree := 'ab(c|d)+' asLinearRegex tree.
	self assert: tree start equals: 1.
	self assert: tree stop equals: 8.
	group := tree parts last part.
	self assert: group start equals: 3.
	self assert: group stop equals: 7.
	self assert: group number equals: 1
]

{ #category : 'tests - places' }
LinearRegexSyntaxTest >> testWordBorders [

	self assert: '\bcat\b' in: 'cat concat cats' finds: #( 'cat' ).
	self assert: '\Bcat\b' in: 'cat concat cats' finds: #( 'cat' ).
	self assert: ('\b' asLinearRegex matchingRangesIn: 'ab c') size equals: 4.
	self assert: ('\B' asLinearRegex matchingRangesIn: 'ab') asArray equals: { (2 to: 1) }.
	self deny: ('\b' asLinearRegex search: '')
]
