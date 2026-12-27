"
I am the text that an engine reads. Each element of my contents is one character: a string, or a byte array whose bytes are characters.

An engine reads most characters from my contents itself, as long as they are below my `directLimit`. It asks me for the others. A place is the number of the element that comes after it, from 1. So the last place is one more than the size.

```smalltalk
(LinearRegexText on: 'abc') placeAfter: 1. ""2""
```
"
Class {
	#name : 'LinearRegexText',
	#superclass : 'Object',
	#instVars : [
		'contents',
		'size',
		'isPartial'
	],
	#category : 'LinearRegex-Matching',
	#package : 'LinearRegex',
	#tag : 'Matching'
}

{ #category : 'instance creation' }
LinearRegexText class >> beginningWith: aCollection [
	"More will come after the contents."

	^ self new setContents: aCollection isPartial: true
]

{ #category : 'instance creation' }
LinearRegexText class >> on: aCollection [

	^ self new setContents: aCollection isPartial: false
]

{ #category : 'accessing' }
LinearRegexText >> classAt: anInteger in: anAlphabet [
	"Answer the class of the character that begins at this place, or the edge if the text ends here."

	^ anInteger > size
		  ifTrue: [ anAlphabet edge ]
		  ifFalse: [ anAlphabet classOf: (self codeAt: anInteger) ]
]

{ #category : 'accessing' }
LinearRegexText >> classBefore: anInteger in: anAlphabet [

	^ anInteger = 1
		  ifTrue: [ anAlphabet edge ]
		  ifFalse: [ anAlphabet classOf: (self codeAt: (self placeBefore: anInteger)) ]
]

{ #category : 'accessing' }
LinearRegexText >> codeAt: anInteger [
	"Answer the code point of the character that begins at this place."

	^ (contents at: anInteger) asInteger
]

{ #category : 'private' }
LinearRegexText >> completeSize [

	^ contents size
]

{ #category : 'accessing' }
LinearRegexText >> contents [

	^ contents
]

{ #category : 'accessing' }
LinearRegexText >> copyFrom: anInteger to: anotherInteger [
	"Both are places."

	^ contents copyFrom: anInteger to: anotherInteger - 1
]

{ #category : 'accessing' }
LinearRegexText >> directLimit [
	"An element of my contents that is less than this is a character by itself. The tables of an alphabet hold these characters."

	^ 256
]

{ #category : 'accessing' }
LinearRegexText >> elementsOf: aCollection [
	"Answer what I can hold for this replacement. A string becomes bytes if I am made of bytes."

	^ (aCollection isString and: [ contents isString not ])
		  ifTrue: [ self encode: aCollection ]
		  ifFalse: [ aCollection ]
]

{ #category : 'private' }
LinearRegexText >> encode: aString [

	^ aString asByteArray
]

{ #category : 'testing' }
LinearRegexText >> isPartial [
	"Answer whether more will come after my contents."

	^ isPartial
]

{ #category : 'accessing' }
LinearRegexText >> placeAfter: anInteger [
	"Answer the place after the character that begins at this one."

	^ anInteger + 1
]

{ #category : 'accessing' }
LinearRegexText >> placeBefore: anInteger [
	"Answer the place where the character before this place begins."

	^ anInteger - 1
]

{ #category : 'initialization' }
LinearRegexText >> setContents: aCollection isPartial: aBoolean [

	contents := aCollection.
	isPartial := aBoolean.
	size := isPartial
		        ifTrue: [ self completeSize ]
		        ifFalse: [ contents size ]
]

{ #category : 'accessing' }
LinearRegexText >> size [
	"How many elements I have, without the first bytes of a character whose other bytes did not come yet."

	^ size
]
