"
I run the checks that take too long for the tests, or need something outside of Pharo. The script `scripts/compare.sh` calls me, and CI runs it on one version of Pharo.

```smalltalk
| checks |
checks := LinearRegexLongChecks on: 'work' asFileReference count: 50000 seed: 1.
checks writeCases. ""Go then writes work/answers.jsonl""
checks checkGo.
checks writeShortPatterns. ""Go then writes work/short-answers.jsonl""
checks checkShortPatterns.
checks checkPlantedFaults.
checks checkEngines.
checks checkMigration.
```

Each check answers a line for the log. When something is wrong, it signals an error with the first differences.
"
Class {
	#name : 'LinearRegexLongChecks',
	#superclass : 'Object',
	#instVars : [
		'folder',
		'count',
		'seed'
	],
	#category : 'LinearRegex-Comparison',
	#package : 'LinearRegex-Comparison'
}

{ #category : 'instance creation' }
LinearRegexLongChecks class >> on: aFileReference count: aNumber seed: anInteger [

	^ self new setFolder: aFileReference count: aNumber seed: anInteger
]

{ #category : 'accessing' }
LinearRegexLongChecks >> answers [

	^ folder / 'answers.jsonl'
]

{ #category : 'checking' }
LinearRegexLongChecks >> checkDocumentationIn: aFileReference [

	| check |
	check := LinearRegexDocumentationCheck new.
	check checkFolder: aFileReference.
	self refuse: check faults from: 'the documentation'.
	^ 'Documentation: {1} values as written' format: { check count }
]

{ #category : 'checking' }
LinearRegexLongChecks >> checkEngines [
	"The automata against the Pike machine."

	| check |
	check := LinearRegexRandomCheck seed: seed.
	check run: count.
	self refuse: check differences from: 'the Pike machine'.
	^ 'Pike machine: {1} patterns, {2} matches, no difference' format: {
			  count.
			  check matchCount }
]

{ #category : 'checking' }
LinearRegexLongChecks >> checkGo [

	| comparison |
	comparison := LinearRegexGoComparison compare: self questions with: self answers.
	self refuse: comparison differences from: 'Go'.
	^ 'Go: {1} patterns, {2} refused by both, {3} matches, no difference' format: {
			  count.
			  comparison refusedCount.
			  comparison matchCount }
]

{ #category : 'checking' }
LinearRegexLongChecks >> checkMigration [
	"What LinearRegexMigration says against Pharo's own engine."

	| check counts |
	check := LinearRegexMigrationCheck seed: seed.
	check run: count.
	self refuse: check differences from: 'Pharo''s own engine'.
	counts := check counts associations sort collect: [ :each |
			          '{1} {2}' format: {
					          each value.
					          each key } ].
	^ 'Pharo''s own engine: {1} patterns, no difference: {2}' format: {
			  count.
			  (', ' join: counts) }
]

{ #category : 'checking' }
LinearRegexLongChecks >> checkPlantedFaults [
	"The comparison is worth nothing if it cannot find a fault."

	| numbers |
	numbers := {
		           LinearRegexGreedyFault.
		           LinearRegexLastAlternativeFault.
		           LinearRegexEmptyTwiceFault } collect: [ :class |
			           | comparison |
			           comparison := LinearRegexGoComparison new
				                         regexClass: class;
				                         maximumCount: 5000;
				                         compare: self questions with: self answers;
				                         yourself.
			           comparison differences ifEmpty: [ self error: 'The comparison with Go does not find ' , class name ].
			           '{1} {2}' format: {
					           class name.
					           comparison differences size } ].
	^ 'Planted faults found, with so many differences: ' , (', ' join: numbers)
]

{ #category : 'checking' }
LinearRegexLongChecks >> checkShortPatterns [
	"All short patterns against Go."

	| comparison |
	comparison := LinearRegexGoComparison compare: folder / 'short.jsonl' with: folder / 'short-answers.jsonl'.
	self refuse: comparison differences from: 'Go'.
	^ 'Go: all short patterns, {1} refused by both, {2} matches, no difference' format: {
			  comparison refusedCount.
			  comparison matchCount }
]

{ #category : 'accessing' }
LinearRegexLongChecks >> questions [

	^ folder / 'cases.jsonl'
]

{ #category : 'private' }
LinearRegexLongChecks >> refuse: someDifferences from: aString [

	someDifferences ifEmpty: [ ^ self ].
	self error: ('{1} differences from {2}. The first ones: {3}' format: {
				 someDifferences size.
				 aString.
				 (someDifferences asArray first: (someDifferences size min: 5)) printString })
]

{ #category : 'initialization' }
LinearRegexLongChecks >> setFolder: aFileReference count: aNumber seed: anInteger [

	folder := aFileReference.
	count := aNumber.
	seed := anInteger
]

{ #category : 'checking' }
LinearRegexLongChecks >> writeCases [

	LinearRegexGoComparison writeCases: count seed: seed to: self questions.
	^ '{1} random patterns written' format: { count }
]

{ #category : 'checking' }
LinearRegexLongChecks >> writeShortPatterns [

	| number |
	number := 0.
	LinearRegexGoComparison new writeQuestionsTo: folder / 'short.jsonl' with: [ :write |
			LinearRegexShortPatterns new do: [ :pattern :texts |
					number := number + 1.
					write value: pattern value: texts ] ].
	^ '{1} short patterns written' format: { number }
]
