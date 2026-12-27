Extension { #name : 'ByteArray' }

{ #category : '*LinearRegex' }
ByteArray >> asLinearRegexTextFor: aRegex isPartial: aBoolean [
	"I am text in UTF-8, unless the options of the regular expression say that each of my bytes is a character."

	^ (aRegex options readsBytesAsCharacters
		   ifTrue: [ LinearRegexText ]
		   ifFalse: [ LinearRegexUtf8Text ]) new setContents: self isPartial: aBoolean
]
