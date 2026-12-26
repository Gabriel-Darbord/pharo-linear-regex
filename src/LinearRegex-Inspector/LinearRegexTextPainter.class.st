"
I write a text with a colour behind each match of a pattern.

```smalltalk
(LinearRegexTextPainter on: '\d+' asLinearRegex) paint: '12 and 345'.
```

Two colours take turns, so that a reader sees where one match ends and the next one begins. An empty match has no character to paint: the list of `LinearRegexTryPresenter` shows it.
"
Class {
	#name : 'LinearRegexTextPainter',
	#superclass : 'Object',
	#instVars : [
		'regex'
	],
	#category : 'LinearRegex-Inspector-Inspector',
	#package : 'LinearRegex-Inspector',
	#tag : 'Inspector'
}

{ #category : 'accessing' }
LinearRegexTextPainter class >> colors [
	"Light colours, for black letters."

	^ #( 'FDE68A' 'BFDBFE' ) collect: [ :each | Color fromHexString: each ]
]

{ #category : 'instance creation' }
LinearRegexTextPainter class >> on: aLinearRegex [

	^ self new setRegex: aLinearRegex
]

{ #category : 'painting' }
LinearRegexTextPainter >> paint: aString [

	^ self paint: aString matches: (regex allMatchesIn: aString)
]

{ #category : 'painting' }
LinearRegexTextPainter >> paint: aString matches: someMatches [

	| text colors |
	text := aString asText.
	colors := self class colors.
	someMatches withIndexDo: [ :match :index |
			match isEmpty ifFalse: [
					text
						addAttribute: (TextBackgroundColor color: (colors atWrap: index)) from: match start to: match stop;
						addAttribute: (TextColor color: Color black) from: match start to: match stop ] ].
	^ text
]

{ #category : 'initialization' }
LinearRegexTextPainter >> setRegex: aLinearRegex [

	regex := aLinearRegex
]
