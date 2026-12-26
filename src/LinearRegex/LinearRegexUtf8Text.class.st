"
I am a byte array with text in UTF-8. My places count bytes. A byte that is not part of a correct character counts as one character, the replacement character U+FFFD, as in Go.

```smalltalk
(LinearRegexUtf8Text on: 'né' utf8Encoded) placeAfter: 2. ""4""
```
"
Class {
	#name : 'LinearRegexUtf8Text',
	#superclass : 'LinearRegexText',
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'accessing' }
LinearRegexUtf8Text class >> replacementCode [

	^ 16rFFFD
]

{ #category : 'accessing' }
LinearRegexUtf8Text >> codeAt: anInteger [

	| byte width code |
	byte := contents at: anInteger.
	byte < 128 ifTrue: [ ^ byte ].
	width := self widthAt: anInteger.
	width = 1 ifTrue: [ ^ self class replacementCode ].
	code := byte bitAnd: (127 bitShift: width negated).
	1 to: width - 1 do: [ :offset | code := (code bitShift: 6) + ((contents at: anInteger + offset) bitAnd: 63) ].
	^ code
]

{ #category : 'private' }
LinearRegexUtf8Text >> completeSize [
	"The last three bytes can be the beginning of a character."

	| last |
	last := contents size.
	last to: (last - 2 max: 1) by: -1 do: [ :index |
		(contents at: index) >= 192 ifTrue: [
			^ index + (self expectedWidthOf: (contents at: index)) - 1 > last
				  ifTrue: [ index - 1 ]
				  ifFalse: [ last ] ] ].
	^ last
]

{ #category : 'accessing' }
LinearRegexUtf8Text >> directLimit [

	^ 128
]

{ #category : 'private' }
LinearRegexUtf8Text >> encode: aString [

	^ aString utf8Encoded
]

{ #category : 'private' }
LinearRegexUtf8Text >> expectedWidthOf: aByte [
	"How many bytes a character has that begins with this byte."

	aByte < 194 ifTrue: [ ^ 1 ].
	aByte < 224 ifTrue: [ ^ 2 ].
	aByte < 240 ifTrue: [ ^ 3 ].
	^ aByte < 245
		  ifTrue: [ 4 ]
		  ifFalse: [ 1 ]
]

{ #category : 'private' }
LinearRegexUtf8Text >> greatestSecondByteAfter: aByte [

	aByte = 237 ifTrue: [ ^ 159 ].
	aByte = 244 ifTrue: [ ^ 143 ].
	^ 191
]

{ #category : 'private' }
LinearRegexUtf8Text >> leastSecondByteAfter: aByte [

	aByte = 224 ifTrue: [ ^ 160 ].
	aByte = 240 ifTrue: [ ^ 144 ].
	^ 128
]

{ #category : 'accessing' }
LinearRegexUtf8Text >> placeAfter: anInteger [

	^ anInteger + (self widthAt: anInteger)
]

{ #category : 'accessing' }
LinearRegexUtf8Text >> placeBefore: anInteger [
	"Go back over the bytes that can only be the rest of a character. If the character that begins there does not end here, the last byte is wrong and counts alone."

	| first |
	first := anInteger - 1.
	(contents at: first) < 128 ifTrue: [ ^ first ].
	[ first > 1 and: [ anInteger - first < 4 and: [ (contents at: first) between: 128 and: 191 ] ] ] whileTrue: [ first := first - 1 ].
	^ (self placeAfter: first) = anInteger
		  ifTrue: [ first ]
		  ifFalse: [ anInteger - 1 ]
]

{ #category : 'private' }
LinearRegexUtf8Text >> widthAt: anInteger [
	"Answer how many bytes the character that begins here has. The second byte decides whether it is written too long, stands for half a character, or is beyond Unicode."

	| byte width |
	byte := contents at: anInteger.
	byte < 128 ifTrue: [ ^ 1 ].
	width := self expectedWidthOf: byte.
	width = 1 ifTrue: [ ^ 1 ].
	anInteger + width - 1 > contents size ifTrue: [ ^ 1 ].
	((contents at: anInteger + 1) between: (self leastSecondByteAfter: byte) and: (self greatestSecondByteAfter: byte)) ifFalse: [ ^ 1 ].
	2 to: width - 1 do: [ :offset | ((contents at: anInteger + offset) between: 128 and: 191) ifFalse: [ ^ 1 ] ].
	^ width
]
