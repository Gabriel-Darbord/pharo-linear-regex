"
I am one case from the tests of the regex library of Rust: patterns, a text, options and the matches that this library finds.

The places in a case count bytes from 0, and the end is the place after the last byte. A match is an array with the number of its pattern, then the place of the match and of each group, with nil for a group that took no part.

```smalltalk
(LinearRegexRustCase
	 named: 'example/one'
	 patterns: #( '(a)(b)?' )
	 on: 'xa'
	 options: #(  )
	 matches: #( #( 0 #( 1 2 ) #( 1 2 ) nil ) )) isRight. ""true""
```

These options change what I do:

- `unicode` is false: a byte is a character, in the pattern as in the text.
- `anchored`: each match must begin where the search begins, that is after the match before.
- `bounds`: the search begins at a place in the text, and what comes before still counts for `\b` and `^`.
- `match-limit`: only so many matches count.
- `case-insensitive`: the same as `(?i)`.
- `compiles` is false: the pattern must be refused.
- `search-kind` is `overlapping`, or `match-kind` is `all`: the library reports each end that a match can have. `LinearRegexSet` only knows which patterns match, so I compare only that.
"
Class {
	#name : 'LinearRegexRustCase',
	#superclass : 'Object',
	#instVars : [
		'name',
		'patterns',
		'text',
		'options',
		'matches',
		'regexClass'
	],
	#category : 'LinearRegex-Tests-Rust-Support',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Support'
}

{ #category : 'instance creation' }
LinearRegexRustCase class >> named: aString patterns: someStrings on: aStringOrBytes options: anArray matches: someMatches [

	^ self new
		  setName: aString
		  patterns: someStrings
		  text: aStringOrBytes
		  options: anArray
		  matches: someMatches
]

{ #category : 'running' }
LinearRegexRustCase >> answer [
	"Answer the matches that LinearRegex finds, or the message of its error."

	^ [
		  self asksForEveryEnd
			  ifTrue: [ self matchingPatterns ]
			  ifFalse: [ self foundMatches ] ]
		  on: LinearRegexSyntaxError
		  do: [ :error | error messageText ]
]

{ #category : 'testing' }
LinearRegexRustCase >> asksForEveryEnd [
	"Answer whether the case asks for overlapping matches."

	^ (options at: #'search-kind' ifAbsent: [ 'leftmost' ]) = 'overlapping' or: [
		  (options at: #'match-kind' ifAbsent: [ '' ]) = 'all' ]
]

{ #category : 'testing' }
LinearRegexRustCase >> does: aMatch fit: anotherMatch [
	"A case that only gives the place of the match says nothing about the groups."

	^ anotherMatch size = 2
		  ifTrue: [ (aMatch first: 2) = anotherMatch ]
		  ifFalse: [ aMatch = anotherMatch ]
]

{ #category : 'private' }
LinearRegexRustCase >> firstGroupsFor: someCounts [
	"Answer the number of the group around each pattern, from how many groups each has."

	| groups |
	groups := OrderedCollection with: 1.
	someCounts allButLastDo: [ :each | groups add: groups last + each + 1 ].
	^ groups
]

{ #category : 'private' }
LinearRegexRustCase >> foundMatches [
	"Several patterns are alternatives of one, each in a group of its own."

	| regex firstGroups counts limit found |
	patterns ifEmpty: [ ^ #(  ) ].
	counts := self regexPatterns collect: [ :each | (self regexOn: each) groupCount ].
	patterns size = 1
		ifTrue: [
				regex := self regexOn: self regexPatterns first.
				firstGroups := #( 0 ) ]
		ifFalse: [
				regex := self regexOn: ('|' join: (self regexPatterns collect: [ :each | '({1})' format: { each } ])).
				firstGroups := self firstGroupsFor: counts ].
	limit := options at: #'match-limit' ifAbsent: [ SmallInteger maxVal ].
	found := OrderedCollection new.
	self placesWith: regex do: [ :places |
			| index first |
			index := firstGroups findFirst: [ :each | (places at: each * 2 + 1) isNotNil ].
			first := firstGroups at: index.
			found size < limit ifTrue: [ found add: (self matchOf: index - 1 from: places groups: (first to: first + (counts at: index))) ] ].
	^ found asArray
]

{ #category : 'initialization' }
LinearRegexRustCase >> initialize [

	super initialize.
	regexClass := LinearRegex
]

{ #category : 'accessing' }
LinearRegexRustCase >> is: aName ifAbsent: aBoolean [

	^ options at: aName ifAbsent: [ aBoolean ]
]

{ #category : 'testing' }
LinearRegexRustCase >> isRight [

	| answer |
	answer := self answer.
	(self is: #compiles ifAbsent: true) ifFalse: [ ^ answer isString ].
	answer isString ifTrue: [ ^ false ].
	self asksForEveryEnd ifTrue: [ ^ answer = (matches collect: [ :each | each first ] as: Set) sorted ].
	^ answer size = matches size and: [
		  (1 to: matches size) allSatisfy: [ :index | self does: (answer at: index) fit: (matches at: index) ] ]
]

{ #category : 'running' }
LinearRegexRustCase >> matchOf: aNumber from: places groups: anInterval [
	"Answer a match as the library writes it, which counts from 0."

	^ { aNumber } , (anInterval collect: [ :each |
			   (places at: each * 2 + 1) ifNotNil: [ :start |
					   {
						   (start - 1).
						   ((places at: each * 2 + 2) - 1) } ] ])
]

{ #category : 'accessing' }
LinearRegexRustCase >> matches [
	"The matches that the library finds."

	^ matches
]

{ #category : 'running' }
LinearRegexRustCase >> matchingPatterns [

	^ ((LinearRegexSet on: self regexPatterns options: self regexOptions) matchingIndicesIn: self searchedBytes) collect: [ :each |
		  each - 1 ]
]

{ #category : 'accessing' }
LinearRegexRustCase >> name [

	^ name
]

{ #category : 'running' }
LinearRegexRustCase >> placesWith: aRegex do: aBlock [
	"If the case is anchored, each match must begin at the end of the match before."

	| bytes finder place lastEnd |
	bytes := self searchedBytes asLinearRegexTextFor: aRegex isPartial: false.
	place := (options at: #bounds ifPresent: [ :bounds | bounds first ] ifAbsent: [ 0 ]) + 1.
	(self is: #anchored ifAbsent: false) ifFalse: [
			^ place = 1
				  ifTrue: [ aRegex placesIn: bytes groups: aRegex groupCount do: aBlock ]
				  ifFalse: [
						  (LinearRegexFinder new
							   setEngine: aRegex engine
							   text: bytes
							   from: place
							   groups: aRegex groupCount) do: aBlock ] ].
	[
		finder := LinearRegexFinder new
			          setEngine: aRegex engine
			          text: bytes
			          from: place
			          groups: aRegex groupCount;
			          lastEnd: lastEnd;
			          isAnchored: true;
			          yourself.
		finder next ifNil: [ false ] ifNotNil: [ :places |
				aBlock value: places.
				place := lastEnd := places second.
				true ] ] whileTrue
]

{ #category : 'accessing' }
LinearRegexRustCase >> regexClass: aClass [
	"Use another class than `LinearRegex`, such as one with a planted fault."

	regexClass := aClass
]

{ #category : 'private' }
LinearRegexRustCase >> regexOn: aPattern [

	^ regexClass on: aPattern options: self regexOptions
]

{ #category : 'running' }
LinearRegexRustCase >> regexOptions [

	| result |
	result := LinearRegexOptions new readsBytesAsCharacters: (self is: #unicode ifAbsent: true) not.
	(self is: #'case-insensitive' ifAbsent: false) ifTrue: [ result ignoreCase ].
	^ result
]

{ #category : 'running' }
LinearRegexRustCase >> regexPatterns [

	| known |
	known := patterns collect: [ :each | self withoutUnicodeFlag: each ].
	^ (self is: #unicode ifAbsent: true)
		  ifTrue: [ known ]
		  ifFalse: [ known collect: [ :each | each utf8Encoded asString ] ]
]

{ #category : 'accessing' }
LinearRegexRustCase >> searchedBytes [
	"The text up to where the search ends."

	| bytes |
	bytes := text isString
		         ifTrue: [ text utf8Encoded ]
		         ifFalse: [ text ].
	^ options at: #bounds ifPresent: [ :bounds | bytes first: bounds second ] ifAbsent: [ bytes ]
]

{ #category : 'initialization' }
LinearRegexRustCase >> setName: aString patterns: someStrings text: aStringOrBytes options: anArray matches: someMatches [
	"A pattern with characters that a source cannot show comes as bytes in UTF-8."

	name := aString.
	patterns := someStrings collect: [ :each |
		            each isString
			            ifTrue: [ each ]
			            ifFalse: [ each utf8Decoded ] ].
	text := aStringOrBytes.
	options := Dictionary newFromPairs: anArray.
	matches := someMatches
]

{ #category : 'running' }
LinearRegexRustCase >> withoutUnicodeFlag: aPattern [
	"`(?u)` and `(?-u)` say whether `\w` and the like know more than ASCII. RE2 has no such flag, so I leave it out. A case that needs it then finds something else."

	| flags |
	flags := LinearRegex on: '\(\?([imsUux-]*)([:)])'.
	^ flags copy: aPattern replacingMatchesUsing: [ :match |
			  | kept |
			  kept := (match group: 1) copyWithout: $u.
			  (kept endsWith: '-') ifTrue: [ kept := kept allButLast ].
			  '(?' , kept , (match group: 2) ]
]
