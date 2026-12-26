"
I try a pattern on a text that you write. Below it I show the same text with the matches in colours, and a list of the matches with their groups.

```smalltalk
| presenter |
presenter := LinearRegexTryPresenter on: '(\w+)@(\w+)' asLinearRegex.
presenter text: 'ann@home, bob@work'.
presenter matches size. ""2""
```

The inspector shows me for each `LinearRegex`. Send `open` to have me in a window of my own.
"
Class {
	#name : 'LinearRegexTryPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'regex',
		'input',
		'marked',
		'matches'
	],
	#category : 'LinearRegex-Inspector-Inspector',
	#package : 'LinearRegex-Inspector',
	#tag : 'Inspector'
}

{ #category : 'initialization' }
LinearRegexTryPresenter >> addGroupColumns [

	| names |
	names := Dictionary new.
	regex groupNames keysAndValuesDo: [ :index :name | name ifNotNil: [ names at: index put: name ] ].
	1 to: regex groupCount do: [ :number |
			matches addColumn: (SpStringTableColumn
					 title: (names at: number ifAbsent: [ 'Group ' , number printString ])
					 evaluated: [ :each | (each group: number) ifNil: [ '' ] ifNotNil: [ :text | text printString ] ]) ]
]

{ #category : 'layout' }
LinearRegexTryPresenter >> defaultLayout [

	^ SpPanedLayout newTopToBottom
		  add: (SpPanedLayout newLeftToRight
				   add: input;
				   add: marked;
				   yourself);
		  add: matches;
		  yourself
]

{ #category : 'initialization' }
LinearRegexTryPresenter >> initializePresenters [

	input := self newText
		         placeholder: 'Write a text here';
		         whenTextChangedDo: [ self showMatches ];
		         yourself.
	marked := self newText
		          beNotEditable;
		          yourself.
	matches := self newTable
		           addColumn: ((SpIndexTableColumn title: '#')
				            width: 50;
				            yourself);
		           addColumn: ((SpStringTableColumn title: 'Place' evaluated: [ :each | self placeOf: each ])
				            width: 100;
				            yourself);
		           addColumn: (SpStringTableColumn title: 'Match' evaluated: [ :each | each contents printString ]);
		           yourself.
	self addGroupColumns.
	matches whenSelectionChangedDo: [ :selection |
		selection selectedItem ifNotNil: [ :match | marked selectionInterval: match range ] ]
]

{ #category : 'initialization' }
LinearRegexTryPresenter >> initializeWindow: aWindowPresenter [

	super initializeWindow: aWindowPresenter.
	aWindowPresenter
		title: regex pattern;
		initialExtent: 700 @ 500
]

{ #category : 'accessing' }
LinearRegexTryPresenter >> markedText [

	^ marked text
]

{ #category : 'accessing' }
LinearRegexTryPresenter >> matches [
	"The matches in the list."

	^ matches items
]

{ #category : 'private' }
LinearRegexTryPresenter >> placeOf: aMatch [

	^ aMatch isEmpty
		  ifTrue: [ 'before ' , aMatch start printString ]
		  ifFalse: [ aMatch start printString , ' to: ' , aMatch stop printString ]
]

{ #category : 'accessing - model' }
LinearRegexTryPresenter >> setModelBeforeInitialization: aLinearRegex [

	regex := aLinearRegex
]

{ #category : 'private' }
LinearRegexTryPresenter >> showMatches [

	| text found |
	text := input text asString.
	found := regex allMatchesIn: text.
	marked text: ((LinearRegexTextPainter on: regex) paint: text matches: found).
	matches items: found asArray
]

{ #category : 'accessing' }
LinearRegexTryPresenter >> text: aString [

	input text: aString
]
