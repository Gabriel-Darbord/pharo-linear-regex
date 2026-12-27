"
I make random patterns and texts for the tests. The same seed gives the same cases on every version of Pharo, because I do my own arithmetic.

```smalltalk
| maker |
maker := LinearRegexCaseMaker seed: 1.
maker nextPattern. ""a pattern with most of the syntax, in several scripts""
maker nextText. ""a short text with the letters of the last pattern""
maker nextDamagedPattern. ""a pattern that somebody hit with a hammer""
```

Most patterns can be read. Of those that cannot, all engines must say so.
"
Class {
	#name : 'LinearRegexCaseMaker',
	#superclass : 'Object',
	#instVars : [
		'state',
		'groupNumber',
		'letters'
	],
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'accessing' }
LinearRegexCaseMaker class >> alphabets [
	"The code points of a few letters each, so that patterns and texts meet. Some letters have several forms without case, such as k with the sign of Kelvin, or s with the long s. Some need two, three or four bytes in UTF-8."

	^ #( #( 97 98 ) #( 97 98 99 ) #( 97 98 65 66 ) #( 97 90 48 57 95 45 ) #( 97 98 32 9 ) #( 107 75 115 83 16r212A 16r17F )
	     #( 16r3C3 16r3C2 16r3A3 16r3B1 ) #( 16r436 16r416 16r44F ) #( 16r65E5 16r672C 16r3042 ) #( 97 16r1F600 16r1F601 )
	     #( 16r5D0 16r5D1 49 ) #( 16rE9 16rC9 101 16r301 ) #( 97 46 98 10 ) #( 105 73 16r130 16r131 ) #( 16r1C4 16r1C5 16r1C6 16r10400
	        16r10428 ) )
]

{ #category : 'accessing' }
LinearRegexCaseMaker class >> assertions [

	^ #( '^' '$' '\b' '\B' '\A' '\z' )
]

{ #category : 'accessing' }
LinearRegexCaseMaker class >> classPieces [

	^ #( '\d' '\D' '\w' '\W' '\s' '\S' '\pL' '\PL' '\p{Lu}' '\p{Greek}' '\P{Cyrillic}' '\p{^Han}' '\p{Latin}' '\pN' '[[:alpha:]]'
	     '[[:^digit:]]' '[[:space:]]' '[^a]' '[^\n]' '[a-c]' '[^\pL\d]' '[\w-]' '[]a]' '[^]a]' '[a-]' '\x61' '\x{62}' '\141' '\.'
	     '\Qa.\E' '\t' '\v' )
]

{ #category : 'accessing' }
LinearRegexCaseMaker class >> fragments [
	"What a pattern can break on."

	^ #( '(' ')' '[' ']' '{' '}' '*' '+' '?' '|' '\' '(?' '(?:' '(?i)' '(?-i)' '(?i-s:' '(?P<n>' '(?<n>' '(?P=n)' '(?=' '(?!' '(?<='
	     '(?>' '(?#' '\1' '\8' '\k<n>' '\Q' '\E' '\p{' '\p{Greek}' '\p{Nothing}' '\pX' '\x' '\x{' '\x{110000}' '\xZ1' '\Z' '\C' '\G'
	     '\h' '\u0041' '{2,1}' '{1001}' '{1000}' '{,3}' '{01}' '{1,02}' '{2' '{2}{3}' '**' '*?+' '[[:alpha:]' '[[:foo:]]' '[z-a]' '[a-\d]' '[^' '[]'
	     '[:' ':]' '-' '^' '$' '.' ',' 'a' 'b' '0' '9' '\' '(?U)' '(?m-' '(?ii)' '(?a)' '(?)' '(?i' '\0' '\07' '\d' '\_' '\-' '\a'
	     '\e' )
]

{ #category : 'accessing' }
LinearRegexCaseMaker class >> repetitions [

	^ #( '*' '+' '?' '*?' '+?' '??' '{2}' '{0}' '{1,3}' '{0,2}?' '{2,}' '{1,}?' '{0,}' '{3}?' '{01}' '{1,02}' )
]

{ #category : 'instance creation' }
LinearRegexCaseMaker class >> seed: anInteger [

	^ self new setSeed: anInteger
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> damage: aString [

	| index kind |
	aString ifEmpty: [ ^ self oneOf: self class fragments ].
	index := self nextInteger: aString size.
	kind := self nextInteger: 5.
	kind = 1 ifTrue: [ ^ (aString first: index - 1) , (aString allButFirst: index) ].
	kind = 2 ifTrue: [ ^ (aString first: index) , (aString allButFirst: index - 1) ].
	kind = 3 ifTrue: [ ^ (aString first: index - 1) , (self oneOf: aString) asString , (aString allButFirst: index) ].
	kind = 4 ifTrue: [ ^ aString first: index ].
	^ (aString first: index) , (self oneOf: self class fragments) , (aString allButFirst: index)
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> escapeInSet: aCharacter [

	^ ('-]^[\' includes: aCharacter)
		  ifTrue: [ '\' , aCharacter asString ]
		  ifFalse: [ aCharacter asString ]
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> nextDamagedPattern [
	"Answer a good pattern with one to four changes: a character lost, doubled, replaced or put at another place, a piece put in, or the end cut off."

	| pattern |
	pattern := self nextPattern.
	(self nextInteger: 4) timesRepeat: [ pattern := self damage: pattern ].
	^ pattern
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> nextFragments [

	^ String streamContents: [ :stream |
			  (self nextInteger: 7) timesRepeat: [
					  stream nextPutAll: ((self nextInteger: 3) = 1
							   ifTrue: [ self nextLetter asString ]
							   ifFalse: [ self oneOf: self class fragments ]) ] ]
]

{ #category : 'random' }
LinearRegexCaseMaker >> nextInteger: anInteger [
	"Answer a number from 1 to the argument. The multiplier is the one of Park and Miller."

	state := state * 48271 \\ 2147483647.
	^ state // 8 \\ anInteger + 1
]

{ #category : 'random' }
LinearRegexCaseMaker >> nextLetter [

	^ Character value: (self oneOf: letters)
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> nextPattern [
	"Answer a pattern. One of eight is only pieces in a row, and can seldom be read."

	letters := self oneOf: self class alphabets.
	groupNumber := 0.
	(self nextInteger: 8) = 1 ifTrue: [ ^ self nextFragments ].
	^ String streamContents: [ :stream |
			  (self nextInteger: 5) = 1 ifTrue: [
				  stream nextPutAll: (self oneOf: #( '(?i)' '(?m)' '(?s)' '(?U)' '(?im)' '(?-s)' '(?is-m)' )) ].
			  self writeAlternativeOn: stream depth: 1 + (self nextInteger: 3) ]
]

{ #category : 'texts' }
LinearRegexCaseMaker >> nextText [
	"Answer a short text, mostly with the letters of the last pattern."

	^ String streamContents: [ :stream |
			  (self nextInteger: 16) - 1 timesRepeat: [
					  stream nextPut: ((self nextInteger: 8) = 1
							   ifTrue: [ Character value: (self oneOf: #( 10 11 32 97 95 49 45 46 16rE9 16r3B1 )) ]
							   ifFalse: [ self nextLetter ]) ] ]
]

{ #category : 'random' }
LinearRegexCaseMaker >> oneOf: aCollection [

	^ aCollection at: (self nextInteger: aCollection size)
]

{ #category : 'initialization' }
LinearRegexCaseMaker >> setSeed: anInteger [

	state := anInteger * 7919 \\ 2147483646 + 1.
	letters := self class alphabets first
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> writeAlternativeOn: aStream depth: anInteger [

	self writeSequenceOn: aStream depth: anInteger.
	(self nextInteger: 4) = 1 ifFalse: [ ^ self ].
	(self nextInteger: 2) timesRepeat: [
			aStream nextPut: $|.
			self writeSequenceOn: aStream depth: anInteger ]
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> writeGroupOn: aStream depth: anInteger [

	anInteger = 0 ifTrue: [ ^ aStream nextPutAll: (LinearRegex escape: self nextLetter asString) ].
	aStream nextPutAll: (self oneOf: #( '(' '(' '(' '(?:' '(?:' '(?i:' '(?s:' '(?m-i:' '(?P<' )).
	aStream contents last = $< ifTrue: [
			groupNumber := groupNumber + 1.
			aStream
				<< 'g';
				print: groupNumber;
				<< '>' ].
	self writeAlternativeOn: aStream depth: anInteger - 1.
	aStream nextPut: $)
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> writePartOn: aStream depth: anInteger [

	| kind |
	kind := self nextInteger: 10.
	kind = 1 ifTrue: [ aStream nextPutAll: (self oneOf: self class assertions) ].
	kind = 2 ifTrue: [ aStream nextPutAll: (self oneOf: self class classPieces) ].
	kind = 3 ifTrue: [ aStream nextPut: $. ].
	kind = 4 ifTrue: [ self writeSetOn: aStream ].
	(kind between: 5 and: 7) ifTrue: [ aStream nextPutAll: (LinearRegex escape: self nextLetter asString) ].
	kind >= 8 ifTrue: [ self writeGroupOn: aStream depth: anInteger ].
	(self nextInteger: 5) <= 2 ifTrue: [ aStream nextPutAll: (self oneOf: self class repetitions) ]
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> writeSequenceOn: aStream depth: anInteger [

	(self nextInteger: 12) = 1 ifTrue: [ ^ self ].
	(self nextInteger: 4) timesRepeat: [ self writePartOn: aStream depth: anInteger ]
]

{ #category : 'patterns' }
LinearRegexCaseMaker >> writeSetOn: aStream [

	| codes |
	aStream nextPut: $[.
	(self nextInteger: 4) = 1 ifTrue: [ aStream nextPut: $^ ].
	(self nextInteger: 2) timesRepeat: [ aStream nextPutAll: (self escapeInSet: self nextLetter) ].
	(self nextInteger: 3) = 1 ifTrue: [
			codes := {
				         self nextLetter.
				         self nextLetter } sort: [ :one :other | one <= other ].
			aStream
				nextPutAll: (self escapeInSet: codes first);
				nextPut: $-;
				nextPutAll: (self escapeInSet: codes last) ].
	(self nextInteger: 5) = 1 ifTrue: [
		aStream nextPutAll: (self oneOf: #( '\d' '\W' '\pL' '\P{Lu}' '[:digit:]' '[:^alpha:]' '\p{Greek}' )) ].
	aStream nextPut: $]
]
