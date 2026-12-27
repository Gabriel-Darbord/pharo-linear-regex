Extension { #name : 'String' }

{ #category : '*LinearRegex' }
String >> asLinearRegex [
	"Answer a regular expression that matches in linear time."

	"('\w+' asLinearRegex matchesIn: 'to be') >>> #('to' 'be') asOrderedCollection"

	^ LinearRegex on: self
]

{ #category : '*LinearRegex' }
String >> asLinearRegexTextFor: aRegex isPartial: aBoolean [
	"More comes after a text that is partial."

	^ LinearRegexText new setContents: self isPartial: aBoolean
]
