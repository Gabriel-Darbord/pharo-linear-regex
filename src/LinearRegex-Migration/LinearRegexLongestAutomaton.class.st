"
I find where the longest match ends, and not the preferred one: no thread ends because a better one matched. Pharo's own engine chooses its matches so.

```smalltalk
| regex |
regex := 'a|ab' asLinearRegex.
((LinearRegexLongestAutomaton on: regex program maximumMemory: 100000)
	 scan: ('ab' asLinearRegexTextFor: regex isPartial: false)
	 from: 1
	 anchored: true
	 earliest: false) end. ""3""
```
"
Class {
	#name : 'LinearRegexLongestAutomaton',
	#superclass : 'LinearRegexForwardAutomaton',
	#category : 'LinearRegex-Migration-Migration',
	#package : 'LinearRegex-Migration',
	#tag : 'Migration'
}

{ #category : 'states' }
LinearRegexLongestAutomaton >> computeFrom: aState with: aClass [
	"No thread is better than another here, so I sort the instructions: this gives fewer states."

	| kind bit kernel isMatch |
	generation := generation + 1.
	kind := program kindOf: aClass.
	bit := aState kind * 4 + kind + 1.
	kernel := OrderedCollection new.
	isMatch := false.
	aState kernel do: [ :each |
			(self
				 followAll: each
				 with: aClass
				 kinds: bit
				 into: kernel) ifTrue: [ isMatch := true ] ].
	^ self
		  stateFor: kernel asArray sort
		  kind: kind
		  isMatch: isMatch
		  isDead: kernel isEmpty
]

{ #category : 'states' }
LinearRegexLongestAutomaton >> followAll: anInteger with: aClass kinds: aBit into: aKernel [
	"Go on with the ways that are left after a match."

	| isMatch rest |
	isMatch := self
		           follow: anInteger
		           with: aClass
		           kinds: aBit
		           into: aKernel.
	rest := stack copy.
	rest do: [ :each |
			isMatch := (self
				            followAll: each
				            with: aClass
				            kinds: aBit
				            into: aKernel) or: [ isMatch ] ].
	^ isMatch
]
