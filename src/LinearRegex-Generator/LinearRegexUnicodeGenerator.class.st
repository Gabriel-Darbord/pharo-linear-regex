"
I write the methods of LinearRegexUnicodeData from the files of the Unicode Character Database. The repository keeps the files that I read, and `scripts/fetch-unicode-data.sh` gets those of another version.

```smalltalk
(LinearRegexUnicodeGenerator on: 'data/18.0.0' asFileReference) generate
```
"
Class {
	#name : 'LinearRegexUnicodeGenerator',
	#superclass : 'Object',
	#instVars : [
		'directory'
	],
	#category : 'LinearRegex-Generator',
	#package : 'LinearRegex-Generator'
}

{ #category : 'instance creation' }
LinearRegexUnicodeGenerator class >> on: aFileReference [
	"The directory has the name of the version of Unicode."

	^ self new setDirectory: aFileReference
]

{ #category : 'private' }
LinearRegexUnicodeGenerator >> caseFolding [
	"Only the simple folding: one character stands for one character."

	| pairs runs |
	pairs := OrderedCollection new.
	self linesOf: 'CaseFolding.txt' do: [ :fields |
			(#( 'C' 'S' ) includes: (fields at: 2)) ifTrue: [
				pairs add: (self integerFrom: fields first) -> (self integerFrom: (fields at: 3)) ] ].
	pairs sort: [ :one :other | one key < other key ].
	runs := OrderedCollection new.
	pairs do: [ :pair |
			| offset run |
			offset := pair value - pair key.
			run := runs ifEmpty: [ nil ] ifNotEmpty: [ runs last ].
			(run isNotNil and: [ run last = offset and: [ self extend: run to: pair key ] ]) ifFalse: [
					runs add: {
							pair key.
							pair key.
							1.
							offset } ] ].
	^ String streamContents: [ :stream |
			  runs
				  do: [ :run | run do: [ :each | stream << (each printStringBase: 16) ] separatedBy: [ stream space ] ]
				  separatedBy: [ stream cr ] ]
]

{ #category : 'private' }
LinearRegexUnicodeGenerator >> categoryNames [
	"Each line has the short name of a category, then its other names."

	^ String streamContents: [ :stream |
			  self linesOf: 'PropertyValueAliases.txt' do: [ :fields |
					  fields first = 'gc' ifTrue: [
							  stream position > 0 ifTrue: [ stream cr ].
							  fields allButFirst do: [ :each | stream << each ] separatedBy: [ stream space ] ] ] ]
]

{ #category : 'private' }
LinearRegexUnicodeGenerator >> compile: aString as: aSelector [

	LinearRegexUnicodeData class
		compile: (String streamContents: [ :stream |
					 stream
						 << aSelector;
						 cr;
						 cr;
						 tab;
						 << '^ '.
					 aString printOn: stream ])
		classified: 'accessing'
]

{ #category : 'private' }
LinearRegexUnicodeGenerator >> extend: aRun to: aCodePoint [
	"Answer whether the character continues the run."

	| step |
	step := aCodePoint - aRun second.
	step > 2 ifTrue: [ ^ false ].
	aRun first = aRun second
		ifTrue: [ aRun at: 3 put: step ]
		ifFalse: [ aRun third = step ifFalse: [ ^ false ] ].
	aRun at: 2 put: aCodePoint.
	^ true
]

{ #category : 'generating' }
LinearRegexUnicodeGenerator >> generate [

	self compile: directory basename as: #version.
	self compile: (self setsFrom: 'DerivedGeneralCategory.txt' without: 'Cn') as: #categories.
	self compile: self categoryNames as: #categoryNames.
	self compile: (self setsFrom: 'Scripts.txt' without: 'Unknown') as: #scripts.
	self compile: self caseFolding as: #caseFolding.
	LinearRegexUnicode forgetTables
]

{ #category : 'private' }
LinearRegexUnicodeGenerator >> integerFrom: aString [

	^ Integer readFrom: aString base: 16
]

{ #category : 'private' }
LinearRegexUnicodeGenerator >> linesOf: aFileName do: aBlock [
	"The block gets the fields of each line that has some."

	(directory / aFileName) contents linesDo: [ :line |
			| text |
			text := (line copyUpTo: $#) trimBoth.
			text ifNotEmpty: [ aBlock value: ((text splitOn: $;) collect: [ :each | each trimBoth ]) ] ]
]

{ #category : 'initialization' }
LinearRegexUnicodeGenerator >> setDirectory: aFileReference [

	directory := aFileReference
]

{ #category : 'private' }
LinearRegexUnicodeGenerator >> setsFrom: aFileName without: aName [
	"What is in no other set is left out."

	| sets |
	sets := Dictionary new.
	self linesOf: aFileName do: [ :fields |
			fields second = aName ifFalse: [
					| ends |
					ends := (fields first substrings: '.') collect: [ :each | self integerFrom: each ].
					(sets at: fields second ifAbsentPut: [ OrderedCollection new ])
						add: ends first;
						add: ends last ] ].
	^ String streamContents: [ :stream |
			  sets keys sort
				  do: [ :name |
						  | position |
						  position := 0.
						  stream << name.
						  (LinearRegexCharacterSet ranges: (sets at: name)) ranges do: [ :each |
								  stream
									  space;
									  << (each - position printStringBase: 16).
								  position := each ] ]
				  separatedBy: [ stream cr ] ]
]
