"
I make the tests in the package `LinearRegex-Tests-Rust` from the cases of the regex library of Rust. I read the `.toml` files in its folder `testdata`, and compile one class for each file and one method for each case. `scripts/fetch-rust-tests.sh` gets the files at a fixed commit. I need the project `pharo-toml`.

```smalltalk
LinearRegexRustTestGenerator generateFrom: 'rust-tests/testdata' asFileReference
```

The methods that I made before are removed first. The list of exceptions is in `LinearRegexRustExceptions`, which people write.
"
Class {
	#name : 'LinearRegexRustTestGenerator',
	#superclass : 'Object',
	#instVars : [
		'directory'
	],
	#category : 'LinearRegex-Generator',
	#package : 'LinearRegex-Generator'
}

{ #category : 'generating' }
LinearRegexRustTestGenerator class >> generateFrom: aFileReference [
	"The directory is `testdata` in the regex library of Rust."

	(self new setDirectory: aFileReference) generate
]

{ #category : 'generating' }
LinearRegexRustTestGenerator >> camelCaseOf: aString [

	^ String streamContents: [ :stream |
			  (aString splitOn: [ :each | (each asInteger < 128 and: [ each isAlphaNumeric ]) not ]) do: [ :each |
				  stream nextPutAll: each capitalized ] ]
]

{ #category : 'reading' }
LinearRegexRustTestGenerator >> casesIn: aFileReference [

	^ (aFileReference readStreamDo: [ :stream | TOMLReader parse: stream upToEnd ]) at: 'test'
]

{ #category : 'generating' }
LinearRegexRustTestGenerator >> classFor: aString [

	| name |
	name := 'LinearRegexRust{1}Test' format: { (self camelCaseOf: aString) }.
	^ (LinearRegexRustTest << name asSymbol)
		  tag: 'Tests';
		  package: LinearRegexRustTest package name;
		  install
]

{ #category : 'generating' }
LinearRegexRustTestGenerator >> generate [
	"Make all the tests again."

	| files |
	files := (directory allFiles select: [ :each | each extension = 'toml' ]) sorted: [ :one :other | one base <= other base ].
	files do: [ :each | self generateClassFrom: each ]
]

{ #category : 'generating' }
LinearRegexRustTestGenerator >> generateClassFrom: aFileReference [

	| class used |
	class := self classFor: aFileReference base.
	class comment: ('I hold the cases of `testdata/{1}` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.'
			 format: { (aFileReference relativeTo: directory) pathString }).
	class selectors do: [ :each | class removeSelector: each ].
	used := Set new.
	(self casesIn: aFileReference) do: [ :case |
			| selector number |
			selector := self selectorFor: (case at: 'name').
			number := 1.
			[ used includes: selector ] whileTrue: [
					number := number + 1.
					selector := (self selectorFor: (case at: 'name')) , '_' , number printString ].
			used add: selector.
			class
				compile: (self sourceOf: case named: aFileReference base , '/' , (case at: 'name') selector: selector)
				classified: 'tests' ]
]

{ #category : 'testing' }
LinearRegexRustTestGenerator >> isPlain: aString [

	^ aString allSatisfy: [ :each | each asInteger >= 32 and: [ (each asInteger between: 127 and: 160) not ] ]
]

{ #category : 'reading' }
LinearRegexRustTestGenerator >> matchFrom: anObject [
	"A match can be a place, an array of places, or a dictionary with the number of the pattern as well."

	| spans |
	anObject isDictionary ifTrue: [
			spans := anObject at: 'spans' ifAbsent: [ { (anObject at: 'span') } ].
			^ { (anObject at: 'id') } , (spans collect: [ :each | each ifEmpty: [ nil ] ]) ].
	spans := anObject first isInteger
		         ifTrue: [ { anObject } ]
		         ifFalse: [ anObject ].
	^ { 0 } , (spans collect: [ :each | each ifEmpty: [ nil ] ])
]

{ #category : 'reading' }
LinearRegexRustTestGenerator >> optionsOf: aCase [

	| result |
	result := OrderedCollection new.
	#( 'anchored' 'bounds' 'case-insensitive' 'compiles' 'line-terminator' 'match-kind' 'match-limit' 'search-kind' 'unicode'
	   'utf8' ) do: [ :key |
			aCase at: key ifPresent: [ :value |
					result
						add: key asSymbol;
						add: (value isDictionary
								 ifTrue: [
										 {
											 (value at: 'start').
											 (value at: 'end') } ]
								 ifFalse: [ value ]) ] ].
	^ result asArray
]

{ #category : 'generating' }
LinearRegexRustTestGenerator >> selectorFor: aString [

	^ 'test' , (self camelCaseOf: aString)
]

{ #category : 'initialization' }
LinearRegexRustTestGenerator >> setDirectory: aFileReference [

	directory := aFileReference
]

{ #category : 'generating' }
LinearRegexRustTestGenerator >> sourceOf: aCase named: aString selector: aSelector [

	| patterns |
	patterns := aCase at: 'regex'.
	patterns isString ifTrue: [ patterns := { patterns } ].
	^ String streamContents: [ :stream |
			  stream
				  nextPutAll: aSelector;
				  cr;
				  cr;
				  tab;
				  nextPutAll: 'self'.
			  {
				  ('check:' -> aString).
				  ('patterns:' -> (patterns collect: [ :each |
						    (self isPlain: each)
							    ifTrue: [ each ]
							    ifFalse: [ each utf8Encoded ] ])).
				  ('on:' -> (self textOf: aCase)).
				  ('options:' -> (self optionsOf: aCase)).
				  ('matches:' -> ((aCase at: 'matches') collect: [ :each | self matchFrom: each ])) } do: [ :each |
					  stream
						  cr;
						  tab;
						  tab;
						  nextPutAll: each key;
						  space.
					  self store: each value on: stream ] ]
]

{ #category : 'generating' }
LinearRegexRustTestGenerator >> store: anObject on: aStream [
	"Write a literal. Arrays in arrays have their `#` as well."

	anObject class = Array ifFalse: [ ^ anObject storeOn: aStream ].
	aStream nextPutAll: '#('.
	anObject do: [ :each |
			aStream space.
			self store: each on: aStream ].
	aStream nextPutAll: ' )'
]

{ #category : 'reading' }
LinearRegexRustTestGenerator >> textOf: aCase [
	"Answer a string, or a byte array if it is not text in UTF-8 or has characters that a source cannot show."

	| text bytes |
	text := aCase at: 'haystack'.
	bytes := (aCase at: 'unescape' ifAbsent: [ false ])
		         ifTrue: [ self unescape: text utf8Encoded ]
		         ifFalse: [ text utf8Encoded ].
	^ [
		  text := bytes utf8Decoded.
		  (self isPlain: text)
			  ifTrue: [ text ]
			  ifFalse: [ bytes ] ]
		  on: ZnCharacterEncodingError
		  do: [ :error | bytes ]
]

{ #category : 'reading' }
LinearRegexRustTestGenerator >> unescape: someBytes [
	"Read `\x00`, `\0`, `\n`, `\r`, `\t`, and a backslash before itself or a quote."

	| stream |
	stream := someBytes readStream.
	^ ByteArray streamContents: [ :result |
			  [ stream atEnd ] whileFalse: [
					  | byte next |
					  byte := stream next.
					  next := stream peek ifNil: [ 0 ].
					  (byte = $\ asInteger and: [ '0nrt\''"x' includes: next asCharacter ])
						  ifTrue: [
								  stream next.
								  result nextPut: (next = $x asInteger
										   ifTrue: [ Integer readFrom: (stream next: 2) asString base: 16 ]
										   ifFalse: [ #[ 0 10 13 9 92 39 34 ] at: ('0nrt\''"' indexOf: next asCharacter) ]) ]
						  ifFalse: [ result nextPut: byte ] ] ]
]
