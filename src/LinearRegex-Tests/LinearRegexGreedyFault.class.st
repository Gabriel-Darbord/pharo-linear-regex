"
I have a fault: a lazy repetition takes as much as it can.

```smalltalk
(LinearRegexGreedyFault on: 'a+?') matchesIn: 'aa'. ""an OrderedCollection('aa')""
```
"
Class {
	#name : 'LinearRegexGreedyFault',
	#superclass : 'LinearRegexFault',
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'faults' }
LinearRegexGreedyFault >> damage: aNode [

	(aNode isKindOf: LinearRegexRepetition) ifTrue: [ aNode isGreedy: true ]
]
