"
I hold many patterns, and tell which of them match somewhere in a text. I read the text once, however many patterns there are.

```smalltalk
| set |
set := LinearRegexSet on: #( 'error|fatal' 'disk \w+' 'user=(\w+)' ).
set matchingIndicesIn: 'fatal: disk full'. ""#(1 2)""
set matchingPatternsIn: 'user=ann'. ""#('user=(\w+)')""
set search: 'all is well' ""false""
```

I do not know where a pattern matched. Ask the `LinearRegex` for that: `matchingRegexesIn:` answers those that match.

My patterns share the limits of one `LinearRegexOptions`: the greatest number of instructions counts for all of them together. Processes can share me.
"
Class {
	#name : 'LinearRegexSet',
	#superclass : 'Object',
	#instVars : [
		'regexes',
		'automaton'
	],
	#category : 'LinearRegex-Core',
	#package : 'LinearRegex',
	#tag : 'Core'
}

{ #category : 'instance creation' }
LinearRegexSet class >> on: someStrings [
	"Read the patterns. One that cannot be read signals a LinearRegexSyntaxError, which knows the pattern and the place."

	^ self on: someStrings options: LinearRegexOptions new
]

{ #category : 'instance creation' }
LinearRegexSet class >> on: someStrings options: someOptions [

	^ self new setPatterns: someStrings options: someOptions
]

{ #category : 'accessing' }
LinearRegexSet >> automaton [
	"The automaton that reads the texts, for tools. It is nil if I have no pattern."

	^ automaton
]

{ #category : 'matching' }
LinearRegexSet >> matchingIndicesIn: aStringOrBytes [
	"Answer the numbers of the patterns that match somewhere in the text, the least one first."

	"((LinearRegexSet on: #( 'a+' 'b+' 'c+' )) matchingIndicesIn: 'cab') >>> #( 1 2 3 )"

	regexes ifEmpty: [ ^ #(  ) ].
	^ automaton indicesIn: (aStringOrBytes asLinearRegexTextFor: regexes first isPartial: false)
]

{ #category : 'matching' }
LinearRegexSet >> matchingPatternsIn: aStringOrBytes [
	"Answer the patterns that match somewhere in the text."

	"((LinearRegexSet on: #( 'a+' 'b+' 'c+' )) matchingPatternsIn: 'bac') >>> #( 'a+' 'b+' 'c+' )"

	^ (self matchingRegexesIn: aStringOrBytes) collect: [ :each | each pattern ]
]

{ #category : 'matching' }
LinearRegexSet >> matchingRegexesIn: aStringOrBytes [
	"Answer the LinearRegex of each pattern that matches somewhere in the text. Ask it for the places."

	^ (self matchingIndicesIn: aStringOrBytes) collect: [ :each | regexes at: each ]
]

{ #category : 'printing' }
LinearRegexSet >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: regexes size;
		nextPutAll: ' patterns)'
]

{ #category : 'accessing' }
LinearRegexSet >> regexes [
	"The LinearRegex of each pattern, in the order in which I got them."

	^ regexes
]

{ #category : 'matching' }
LinearRegexSet >> search: aStringOrBytes [
	"Answer whether one of the patterns matches somewhere in the text. I stop at the first place that says so."

	"((LinearRegexSet on: #( 'a+' 'b+' )) search: 'cde') >>> false"

	regexes ifEmpty: [ ^ false ].
	^ (automaton
		   scan: (aStringOrBytes asLinearRegexTextFor: regexes first isPartial: false)
		   from: 1
		   anchored: false
		   earliest: true) end isNotNil
]

{ #category : 'initialization' }
LinearRegexSet >> setPatterns: someStrings options: someOptions [

	regexes := someStrings asArray collect: [ :each | LinearRegex on: each options: someOptions ].
	regexes ifNotEmpty: [
			automaton := LinearRegexSetAutomaton
				             on: ((LinearRegexCompiler on: '' options: someOptions) compileAll: regexes)
				             maximumMemory: someOptions maximumMemory ]
]

{ #category : 'accessing' }
LinearRegexSet >> size [
	"How many patterns I have."

	^ regexes size
]
