"
I am a regular expression with a fault that somebody planted. The tests use my subclasses to see that the checks find such a fault.

A subclass changes a node of the tree in `damage:`.

```smalltalk
| check |
check := LinearRegexRandomCheck seed: 1.
check regexClass: LinearRegexGreedyFault.
check run: 1000.
check differences isEmpty. ""false""
```
"
Class {
	#name : 'LinearRegexFault',
	#superclass : 'LinearRegex',
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'faults' }
LinearRegexFault >> damage: aNode [
	"Change what the node does. A subclass can also leave the tree as it is and do something else wrong."
]

{ #category : 'faults' }
LinearRegexFault >> damageAll: aNode [

	self damage: aNode.
	aNode parts do: [ :each | self damageAll: each ]
]

{ #category : 'initialization' }
LinearRegexFault >> setPattern: aString options: someOptions [

	super setPattern: aString options: someOptions.
	self damageAll: tree.
	engine := LinearRegexEngine
		          on: ((LinearRegexCompiler on: aString options: options) compile: tree)
		          maximumMemory: options maximumMemory
]
