"
A pattern is over a limit of LinearRegexOptions: it is too long, has too many groups in each other, or would need too many instructions.

```smalltalk
LinearRegex on: '[ab]{900}' options: (LinearRegexOptions new maximumInstructions: 100). ""LinearRegexLimitError""
```
"
Class {
	#name : 'LinearRegexLimitError',
	#superclass : 'LinearRegexSyntaxError',
	#category : 'LinearRegex-Errors',
	#package : 'LinearRegex',
	#tag : 'Errors'
}
