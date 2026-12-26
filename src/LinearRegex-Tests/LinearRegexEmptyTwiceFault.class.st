"
I have a fault: I report an empty match twice.

```smalltalk
(LinearRegexEmptyTwiceFault on: 'b*') matchesIn: 'a'. ""an OrderedCollection('' '' '' '')""
```
"
Class {
	#name : 'LinearRegexEmptyTwiceFault',
	#superclass : 'LinearRegexFault',
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'private' }
LinearRegexEmptyTwiceFault >> placesIn: aLinearRegexText groups: aNumber do: aBlock [

	super placesIn: aLinearRegexText groups: aNumber do: [ :places |
			aBlock value: places.
			places first = places second ifTrue: [ aBlock value: places ] ]
]
