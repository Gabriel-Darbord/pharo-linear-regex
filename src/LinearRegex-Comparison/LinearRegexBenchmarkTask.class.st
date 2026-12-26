"
I am one thing that `LinearRegexBenchmark` measures: a pattern, a text and what to do with them.

My action is one of these:

- #all: the text of each match,
- #groups: each match with its groups. The other engines always find the groups, so they get the message for #all,
- #check: whether the whole text matches, 10,000 times,
- #read: only read the pattern, 200 times.

Pharo's own engine does not know the whole syntax. `pharoPattern` is how to write the same pattern there, or nil if that is not possible.
"
Class {
	#name : 'LinearRegexBenchmarkTask',
	#superclass : 'Object',
	#instVars : [
		'title',
		'pattern',
		'pharoPattern',
		'text',
		'action'
	],
	#category : 'LinearRegex-Comparison',
	#package : 'LinearRegex-Comparison'
}

{ #category : 'instance creation' }
LinearRegexBenchmarkTask class >> title: aTitle pattern: aPattern pharoPattern: anotherPattern text: aText action: aSymbol [

	^ self new
		  setTitle: aTitle
		  pattern: aPattern
		  pharoPattern: anotherPattern
		  text: aText
		  action: aSymbol
]

{ #category : 'accessing' }
LinearRegexBenchmarkTask >> action [

	^ action
]

{ #category : 'converting' }
LinearRegexBenchmarkTask >> forOthers [
	"Answer the same task for an engine that has no message for all matches with their groups. It finds the groups all the same."

	action = #groups ifFalse: [ ^ self ].
	^ self class
		  title: title
		  pattern: pattern
		  pharoPattern: pharoPattern
		  text: text
		  action: #all
]

{ #category : 'converting' }
LinearRegexBenchmarkTask >> forPharo [
	"Answer the same task for Pharo's own engine, or nil."

	^ pharoPattern ifNotNil: [ :other |
			  self class
				  title: title
				  pattern: other
				  pharoPattern: other
				  text: text
				  action: (action = #groups
						   ifTrue: [ #all ]
						   ifFalse: [ action ]) ]
]

{ #category : 'accessing' }
LinearRegexBenchmarkTask >> pattern [

	^ pattern
]

{ #category : 'accessing' }
LinearRegexBenchmarkTask >> pharoPattern [

	^ pharoPattern
]

{ #category : 'running' }
LinearRegexBenchmarkTask >> runWith: aBlock [
	"The block answers a pattern that somebody can ask, for the text of a pattern. Answer how many matches there are."

	| regex |
	action = #read ifTrue: [
			200 timesRepeat: [ aBlock value: pattern ].
			^ 200 ].
	regex := aBlock value: pattern.
	action = #check ifTrue: [
			^ (1 to: 10000) inject: 0 into: [ :count :each |
					  (regex matches: text)
						  ifTrue: [ count + 1 ]
						  ifFalse: [ count ] ] ].
	action = #groups ifTrue: [ ^ (regex allMatchesIn: text) size ].
	^ (regex matchesIn: text) size
]

{ #category : 'initialization' }
LinearRegexBenchmarkTask >> setTitle: aTitle pattern: aPattern pharoPattern: anotherPattern text: aText action: aSymbol [

	title := aTitle.
	pattern := aPattern.
	pharoPattern := anotherPattern.
	text := aText.
	action := aSymbol
]

{ #category : 'accessing' }
LinearRegexBenchmarkTask >> text [

	^ text
]

{ #category : 'accessing' }
LinearRegexBenchmarkTask >> title [

	^ title
]
