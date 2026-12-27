"
A pattern has something that other engines know, and that cannot be done in linear time or is not in the syntax of RE2: looking around, a reference to a group, an atomic group.

```smalltalk
LinearRegex on: '(?=a)b'. ""LinearRegexUnsupportedError""
```
"
Class {
	#name : 'LinearRegexUnsupportedError',
	#superclass : 'LinearRegexSyntaxError',
	#category : 'LinearRegex-Errors',
	#package : 'LinearRegex',
	#tag : 'Errors'
}
