"
I say one thing that a pattern means in Pharo's own engine and not in `LinearRegex`. A `LinearRegexMigration` answers me.

```smalltalk
| difference |
difference := (LinearRegexMigration on: 'a.c') differences first.
difference place. ""2""
difference isTranslated. ""true""
difference isInPlainText. ""false""
```

- My place is where it stands in the pattern, or nil if it is about the pattern as a whole.
- I am translated if another way to write the pattern gives the same meaning here.
- I am in plain text if I matter for a text that is one line of ASCII without control characters.
"
Class {
	#name : 'LinearRegexDifference',
	#superclass : 'Object',
	#instVars : [
		'place',
		'explanation',
		'isTranslated',
		'isInPlainText'
	],
	#category : 'LinearRegex-Migration-Migration',
	#package : 'LinearRegex-Migration',
	#tag : 'Migration'
}

{ #category : 'instance creation' }
LinearRegexDifference class >> at: anInteger explanation: aString isTranslated: aBoolean isInPlainText: anotherBoolean [

	^ self new
		  setPlace: anInteger
		  explanation: aString
		  isTranslated: aBoolean
		  isInPlainText: anotherBoolean
]

{ #category : 'accessing' }
LinearRegexDifference >> explanation [
	"Two or three sentences. `There` is Pharo's own engine, `here` is LinearRegex."

	^ explanation
]

{ #category : 'testing' }
LinearRegexDifference >> isInPlainText [
	"Answer whether I matter for a text that is one line of ASCII without control characters."

	^ isInPlainText
]

{ #category : 'testing' }
LinearRegexDifference >> isTranslated [
	"Answer whether the pattern can be written so that it has the meaning of Pharo's engine here."

	^ isTranslated
]

{ #category : 'accessing' }
LinearRegexDifference >> place [
	"Answer where I am in the pattern, or nil if I am about all of it."

	^ place
]

{ #category : 'printing' }
LinearRegexDifference >> printOn: aStream [

	super printOn: aStream.
	aStream << '(' << explanation << ')'
]

{ #category : 'initialization' }
LinearRegexDifference >> setPlace: anInteger explanation: aString isTranslated: aBoolean isInPlainText: anotherBoolean [

	place := anInteger.
	explanation := aString.
	isTranslated := aBoolean.
	isInPlainText := anotherBoolean
]
