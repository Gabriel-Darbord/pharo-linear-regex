"
I match a place and no character: `^`, `$`, `\A`, `\z`, `\b`, `\B`. My kind is one of #beginOfText, #endOfText, #beginOfLine, #endOfLine, #wordBorder and #noWordBorder.

```smalltalk
(LinearRegex on: '\b') tree kind. ""#wordBorder""
```
"
Class {
	#name : 'LinearRegexAssertion',
	#superclass : 'LinearRegexNode',
	#instVars : [
		'kind'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'printing' }
LinearRegexAssertion class >> titles [

	^ {
		  (#beginOfText -> 'where the text begins').
		  (#endOfText -> 'where the text ends').
		  (#beginOfLine -> 'where a line begins').
		  (#endOfLine -> 'where a line ends').
		  (#wordBorder -> 'where a word begins or ends').
		  (#noWordBorder -> 'where no word begins or ends') } asDictionary
]

{ #category : 'compiling' }
LinearRegexAssertion >> compileIn: aCompiler before: anInteger [

	^ aCompiler addCondition: kind before: anInteger for: self
]

{ #category : 'private' }
LinearRegexAssertion >> computeIsNullable [

	^ true
]

{ #category : 'accessing' }
LinearRegexAssertion >> kind [

	^ kind
]

{ #category : 'accessing' }
LinearRegexAssertion >> kind: aSymbol [

	kind := aSymbol
]

{ #category : 'printing' }
LinearRegexAssertion >> title [

	^ self class titles at: kind
]
