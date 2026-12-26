"
I am the superclass of what a regular expression can signal, so that a program can handle all of it at one place.

```smalltalk
[ LinearRegex on: 'a(' ] on: LinearRegexError do: [ :error | error messageText ]. ""'The group is never closed, at 2 in the pattern a('""
```
"
Class {
	#name : 'LinearRegexError',
	#superclass : 'Error',
	#category : 'LinearRegex-Errors',
	#package : 'LinearRegex',
	#tag : 'Errors'
}
