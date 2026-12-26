"
The template of a replacement cannot be read, or names a group that the pattern does not have. My pattern is the template.

```smalltalk
'(a)' asLinearRegex copy: 'a' replacingMatchesWithTemplate: '$2'. ""LinearRegexTemplateError""
```
"
Class {
	#name : 'LinearRegexTemplateError',
	#superclass : 'LinearRegexSyntaxError',
	#category : 'LinearRegex-Errors',
	#package : 'LinearRegex',
	#tag : 'Errors'
}

{ #category : 'private' }
LinearRegexTemplateError >> subject [

	^ 'template'
]
