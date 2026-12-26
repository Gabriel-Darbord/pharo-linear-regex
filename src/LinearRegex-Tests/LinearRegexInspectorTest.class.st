"
I test the panes that the inspector shows for a pattern, a match and a migration.
"
Class {
	#name : 'LinearRegexInspectorTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexInspectorTest >> testGroupsOfAMatch [

	| table |
	table := ('(a)(?<second>b)?' asLinearRegex matchIn: 'xa') inspectionGroups: SpPresenter new.
	self
		assert: (table items collect: [ :each | self textsOf: table in: each ])
		equals: #( #( '0' '' '2 to: 2' '''a''' ) #( '1' '' '2 to: 2' '''a''' ) #( '2' 'second' '' '' ) )
]

{ #category : 'tests' }
LinearRegexInspectorTest >> testPaintedText [

	| text |
	text := (LinearRegexTextPainter on: '\d+' asLinearRegex) paint: '12 and 345'.
	self assert: text asString equals: '12 and 345'.
	self assert: text runs runs asArray equals: #( 2 5 3 )
]

{ #category : 'tests' }
LinearRegexInspectorTest >> testReportOfAMigration [

	| migration |
	migration := LinearRegexMigration on: 'a|ab'.
	self assert: (migration inspectionReport: SpPresenter new) text equals: migration report
]

{ #category : 'tests' }
LinearRegexInspectorTest >> testTitlesOfRepetitions [

	| titles |
	titles := #( 'a*' 'a+?' 'a?' 'a{1}' 'a{2,5}' ) collect: [ :each | each asLinearRegex tree title ].
	self
		assertCollection: titles
		equals: #( '0 times or more, as many as possible' '1 time or more, as few as possible' '0 to 1 time, as many as possible'
			   '1 time' '2 to 5 times, as many as possible' )
]

{ #category : 'tests' }
LinearRegexInspectorTest >> testTree [

	| tree root children |
	tree := '(?<word>[a-z]+)|\d{2}' asLinearRegex inspectionTree: SpPresenter new.
	root := tree roots first.
	children := tree children value: root.
	self assertCollection: (self textsOf: tree in: root) equals: #( '(?<word>[a-z]+)|\d{2}' 'the first that leads to a match' ).
	self assertCollection: (self textsOf: tree in: children first) equals: #( '(?<word>[a-z]+)' 'group 1, word' ).
	self assertCollection: (self textsOf: tree in: children second) equals: #( '\d{2}' '2 times' )
]

{ #category : 'tests' }
LinearRegexInspectorTest >> testTry [

	| presenter |
	presenter := '(\w+)@(?<host>\w+)|$' asLinearRegex inspectionTry.
	presenter build.
	presenter text: 'ann@home'.
	self assert: presenter markedText asString equals: 'ann@home'.
	self assert: (presenter matches collect: [ :each | each contents ]) equals: #( 'ann@home' ).
	self assert: (presenter placeOf: presenter matches first) equals: '1 to: 8'.
	presenter text: ''.
	self assert: (presenter placeOf: presenter matches first) equals: 'before 1'
]

{ #category : 'support' }
LinearRegexInspectorTest >> textsOf: aTable in: anItem [

	^ aTable columns collect: [ :column | column evaluation value: anItem ]
]
