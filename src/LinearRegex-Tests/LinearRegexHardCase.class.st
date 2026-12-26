"
I am a pattern with a text that can grow, to see whether the work grows only in line with it. The text has a beginning, then the same unit again and again, then an end.

```smalltalk
| case |
case := LinearRegexHardCase pattern: '(a+)+b' unit: 'a'.
{ 1000. 10000 } collect: [ :size | case stepsFor: size ]. ""the second number is ten times the first one""
```

`LinearRegexHardCase known` are patterns that make an engine which goes back take very long. Some are famous: two are in the list of the OWASP foundation, and one each stopped the sites of Cloudflare and of Stack Overflow for some time. `random:seed:` makes others.
"
Class {
	#name : 'LinearRegexHardCase',
	#superclass : 'Object',
	#instVars : [
		'pattern',
		'begin',
		'unit',
		'end'
	],
	#category : 'LinearRegex-Tests-Support',
	#package : 'LinearRegex-Tests',
	#tag : 'Support'
}

{ #category : 'instance creation' }
LinearRegexHardCase class >> known [
	"Answer patterns that are known to be bad for engines that go back."

	^ self knownRows collect: [ :each |
			  self
				  pattern: each first
				  begin: each second
				  unit: each third
				  end: each fourth ]
]

{ #category : 'instance creation' }
LinearRegexHardCase class >> knownRows [
	"Each row has the pattern, then the beginning, the unit and the end of its text."

	^ #( #( '(a+)+b' '' 'a' '' ) #( '(a*)*b' '' 'a' '' ) #( '(a|a)*b' '' 'a' '' ) #( '(a|aa)+$' '' 'a' '!' )
	     #( '(a|b|ab)*c' '' 'ab' '' ) #( '(a*?)*?b' '' 'a' '' ) #( '(?:a*)*(?:a*)*b' '' 'a' '' ) #( '(a?){30}a{30}' '' 'a' '' )
	     #( '((a{1,10}){1,10}){1,9}b' '' 'a' '' ) #( 'a.*a.*a.*a.*b' '' 'a' '' ) #( '(x+x+)+y' '' 'x' '' ) #( '(.*)*x' '' 'a' '' )
	     #( '(.*a){20}' '' 'a' '' ) #( '.*b|a' '' 'a' '' ) #( '(.*b)|(a)' '' 'a' '' ) #( '(?s).*?b|.' '' 'a' '' )
	     #( '^(\w+\s?)*$' '' 'word ' '!' ) #( '(\w+\s+)+\w+!' '' 'word ' '' ) #( '\d*\d*\d*\d*x' '' '7' '' )
	     #( '(\d+)*x' '' '7' '' ) #( '\s+$' '' ' ' 'x' ) #( '^[\s\x{200c}]+|[\s\x{200c}]+$' 'x' ' ' 'x' )
	     #( '([a-zA-Z]+)*$' '' 'a' '!' ) #( '^(([a-z])+.)+[A-Z]([a-z])+$' '' 'a' '!' ) #( '^([a-zA-Z0-9])(([\-.]|[_]+)?([a-zA-Z0-9]+))*(@){1}[a-z0-9]+[.]{1}(([a-z]{2,3})|([a-z]{2,3}[.]{1}[a-z]{2,3}))$'
	        '' 'a' '!' )
	     #( '(?:(?:"|''|\]|\}|\\|\d|(?:nan|infinity|true|false|null|undefined|symbol|math)|`|-|\+)+[)]*;?((?:\s|-|~|!|\{\}|\|\||\+)*.*(?:.*=.*)))'
	        'x=' 'x' '' )
	     #( '^(?:(?:[a-z]+)+\.)+[a-z]{2,}$' '' 'ab.' '!' ) #( '"(?:[^"\\]|\\.)*"' '"' '\\' '' ) #( '<!--.*?-->' '' '<!--' '' )
	     #( '(?s)/\*.*?\*/|/' '' '/*' '' ) #( '([^,]*,){10}x' '' 'a,' '' ) #( '(?:(a)|b|(c))*d' '' 'abc' '' )
	     #( '(?m)^(\s*\S+\s*)*;$' '' 'ab ' '' ) #( '(?i)(k+)+s\b' '' 'kK' '' ) #( '[ab]*a[ab]{12}c' '' 'aabab' '' )
	     #( '(a|b)*a(a|b){20}c' '' 'abbab' '' ) )
]

{ #category : 'measuring' }
LinearRegexHardCase class >> microsecondsToRun: aBlock [
	"The message timeToRun only counts whole milliseconds."

	| start |
	start := Time microsecondClockValue.
	aBlock value.
	^ Time microsecondClockValue - start
]

{ #category : 'instance creation' }
LinearRegexHardCase class >> pattern: aString begin: aBegin unit: aUnit end: anEnd [

	^ self new
		  setPattern: aString
		  begin: aBegin
		  unit: aUnit
		  end: anEnd
]

{ #category : 'instance creation' }
LinearRegexHardCase class >> pattern: aString unit: anotherString [

	^ self
		  pattern: aString
		  begin: ''
		  unit: anotherString
		  end: ''
]

{ #category : 'instance creation' }
LinearRegexHardCase class >> random: aNumber seed: anInteger [
	"Answer so many random patterns that can be read, each with a random unit for its text."

	| maker cases |
	maker := LinearRegexCaseMaker seed: anInteger.
	cases := OrderedCollection new.
	[ cases size = aNumber ] whileFalse: [
			| pattern unit |
			pattern := maker nextPattern.
			unit := maker nextText.
			unit ifNotEmpty: [
					[
						LinearRegex on: pattern.
						cases add: (self pattern: pattern unit: unit) ]
						on: LinearRegexSyntaxError
						do: [ :error | "Take the next one." ] ] ].
	^ cases
]

{ #category : 'as yet unclassified' }
LinearRegexHardCase >> microsecondsFor: aNumber [
	"Answer how long the same work takes."

	| regex text |
	regex := LinearRegex on: pattern.
	text := self textOfSize: aNumber.
	^ self class microsecondsToRun: [ self run: regex on: text ]
]

{ #category : 'accessing' }
LinearRegexHardCase >> pattern [

	^ pattern
]

{ #category : 'printing' }
LinearRegexHardCase >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		nextPutAll: pattern;
		nextPut: $)
]

{ #category : 'running' }
LinearRegexHardCase >> run: aRegex on: aString [

	aRegex allMatchesIn: aString do: [ :match |  ].
	aRegex wholeMatchIn: aString
]

{ #category : 'initialization' }
LinearRegexHardCase >> setPattern: aString begin: aBegin unit: aUnit end: anEnd [

	pattern := aString.
	begin := aBegin.
	unit := aUnit.
	end := anEnd
]

{ #category : 'running' }
LinearRegexHardCase >> stepsFor: aNumber [
	"Answer how much work it is to find every match with its groups in a text of about this size, and to see whether the whole text matches. A new regular expression does it, so the states count too."

	| regex |
	regex := LinearRegex on: pattern.
	self run: regex on: (self textOfSize: aNumber).
	^ regex engine steps + regex wholeEngine steps
]

{ #category : 'accessing' }
LinearRegexHardCase >> textOfSize: aNumber [

	^ (begin species new: aNumber streamContents: [ :stream |
			   stream nextPutAll: begin.
			   [ stream position < (aNumber - end size) ] whileTrue: [ stream nextPutAll: unit ] ]) , end
]

{ #category : 'accessing' }
LinearRegexHardCase >> unit [

	^ unit
]
