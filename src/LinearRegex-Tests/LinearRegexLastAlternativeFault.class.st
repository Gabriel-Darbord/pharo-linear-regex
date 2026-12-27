"
I have a fault: of two alternatives, I prefer the last one.

```smalltalk
(LinearRegexLastAlternativeFault on: 'a|ab') matchesIn: 'ab'. ""an OrderedCollection('ab')""
```
"
Class {
	#name : 'LinearRegexLastAlternativeFault',
	#superclass : 'LinearRegexFault',
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'faults' }
LinearRegexLastAlternativeFault >> damage: aNode [

	(aNode isKindOf: LinearRegexAlternative) ifTrue: [ aNode parts: aNode parts reversed ]
]
