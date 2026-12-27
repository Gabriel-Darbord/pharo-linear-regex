"
I run random patterns over random texts, and compare every match and every group that `LinearRegex` finds with those of a `LinearRegexPikeMachine`, which works in another way. The same seed gives the same patterns.

```smalltalk
| check |
check := LinearRegexRandomCheck seed: 1.
check run: 1000.
check differences. ""an OrderedCollection()""
```

`regexClass:` takes another class, such as one with a fault, to see that I find it.
"
Class {
	#name : 'LinearRegexRandomCheck',
	#superclass : 'Object',
	#instVars : [
		'regexClass',
		'maker',
		'differences',
		'matchCount',
		'refusedCount'
	],
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'instance creation' }
LinearRegexRandomCheck class >> seed: anInteger [

	^ self new setSeed: anInteger
]

{ #category : 'running' }
LinearRegexRandomCheck >> compare: aPattern on: someTexts [

	| regex machine |
	regex := regexClass on: aPattern.
	machine := LinearRegexPikeMachine on: (LinearRegex on: aPattern) program.
	someTexts do: [ :string |
			| expected found |
			expected := machine allMatchesIn: (string asLinearRegexTextFor: regex isPartial: false) groups: regex groupCount.
			matchCount := matchCount + expected size.
			found := (regex allMatchesIn: string) collect: [ :match | match places ] as: Array.
			found = expected ifFalse: [
					differences add: {
							aPattern.
							string.
							expected.
							found } ] ]
]

{ #category : 'accessing' }
LinearRegexRandomCheck >> differences [
	"Each one is an array with the pattern, the text, the right places and those of the class."

	^ differences
]

{ #category : 'initialization' }
LinearRegexRandomCheck >> initialize [

	super initialize.
	regexClass := LinearRegex.
	differences := OrderedCollection new.
	matchCount := 0.
	refusedCount := 0
]

{ #category : 'accessing' }
LinearRegexRandomCheck >> matchCount [
	"How many matches I compared."

	^ matchCount
]

{ #category : 'accessing' }
LinearRegexRandomCheck >> refusedCount [
	"How many patterns could not be read."

	^ refusedCount
]

{ #category : 'accessing' }
LinearRegexRandomCheck >> regexClass: aClass [

	regexClass := aClass
]

{ #category : 'running' }
LinearRegexRandomCheck >> run: aNumber [
	"Compare so many random patterns, each with two texts."

	aNumber timesRepeat: [
			| pattern texts |
			pattern := maker nextPattern.
			texts := {
				         maker nextText.
				         maker nextText }.
			[ self compare: pattern on: texts ]
				on: LinearRegexSyntaxError
				do: [ :error | refusedCount := refusedCount + 1 ] ]
]

{ #category : 'initialization' }
LinearRegexRandomCheck >> setSeed: anInteger [

	maker := LinearRegexCaseMaker seed: anInteger
]
