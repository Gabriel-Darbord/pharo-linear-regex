"
I measure `LinearRegex` beside other engines, on the same patterns and texts, and write the tables of `docs/measurements.md`.

```smalltalk
LinearRegexBenchmark new comparisonMarkdown. ""a table with all engines that are in the image""
LinearRegexBenchmark new growthMarkdown. ""times for texts of 10,000, 100,000 and 1,000,000 characters""
```

Pharo's own engine is always there. If pharo-pcre2 is loaded, I measure it too: its engine in Pharo, and the native library with and without machine code.

The texts are made of the same words in an order that comes from a seed, so each run has the same ones. I take the best of three rounds, and stop one that takes longer than `seconds`.
"
Class {
	#name : 'LinearRegexBenchmark',
	#superclass : 'Object',
	#instVars : [
		'maker',
		'engines',
		'seconds'
	],
	#category : 'LinearRegex-Comparison',
	#package : 'LinearRegex-Comparison'
}

{ #category : 'initialization' }
LinearRegexBenchmark >> addPCRE2 [
	"The names are looked up, so that this package needs no other project."

	self class environment
		at: #PCRE2CompilerPharoBackend
		ifPresent: [ :backend | engines add: 'pharo-pcre2, in Pharo' -> [ :pattern | self matcherFor: pattern backend: backend ] ].
	self class environment at: #PCRE2CompilerFFIBackend ifPresent: [ :backend |
			engines add: 'pharo-pcre2, native' -> [ :pattern | self matcherFor: pattern backend: backend ].
			engines add: 'the same with JIT' -> [ :pattern |
					(self matcherFor: pattern backend: backend)
						compileJIT;
						yourself ] ]
]

{ #category : 'private' }
LinearRegexBenchmark >> bestTimeOf: aCase for: aSize [

	Smalltalk garbageCollect.
	^ self printTime: ((1 to: 3) collect: [ :each | aCase microsecondsFor: aSize ]) min
]

{ #category : 'private' }
LinearRegexBenchmark >> codeFor: aString [
	"A bar would end the cell of the table. A pattern with a back quote needs two of them around it."

	| text |
	text := aString copyReplaceAll: '|' with: '\|'.
	^ ((text includes: $`)
		   ifTrue: [ '`` {1} ``' ]
		   ifFalse: [ '`{1}`' ]) copyReplaceAll: '{1}' with: text
]

{ #category : 'reporting' }
LinearRegexBenchmark >> comparisonMarkdown [
	"Answer a table with the milliseconds of each engine for each task."

	^ String streamContents: [ :stream |
			  self write: #( 'What' 'Pattern' ) , (engines collect: #key as: Array) on: stream.
			  self write: #( '---' '---' ) , (engines collect: [ :each | '---:' ] as: Array) on: stream.
			  self tasks do: [ :task |
					  self
						  write: {
								  task title.
								  (self codeFor: task pattern) } , (engines collect: [ :each | self measure: task engine: each ] as: Array)
						  on: stream ] ]
]

{ #category : 'tasks' }
LinearRegexBenchmark >> groups: aTitle of: aPattern pharo: anotherPattern on: aText [

	^ self
		  task: aTitle
		  of: aPattern
		  pharo: anotherPattern
		  on: aText
		  action: #groups
]

{ #category : 'reporting' }
LinearRegexBenchmark >> growthMarkdown [
	"Answer a table with the milliseconds that known bad patterns need, for texts of three sizes."

	^ String streamContents: [ :stream |
			  self write: #( 'Pattern' 'The text repeats' '10,000' '100,000' '1,000,000' ) on: stream.
			  self write: #( '---' '---' '---:' '---:' '---:' ) on: stream.
			  LinearRegexHardCase known do: [ :case |
					  self
						  write: {
								  (self codeFor: case pattern).
								  (self codeFor: case unit) } , (#( 10000 100000 1000000 ) collect: [ :size | self bestTimeOf: case for: size ])
						  on: stream ] ]
]

{ #category : 'initialization' }
LinearRegexBenchmark >> initialize [

	super initialize.
	maker := LinearRegexCaseMaker seed: 1.
	seconds := 10.
	engines := OrderedCollection new.
	engines add: 'This engine' -> [ :pattern | LinearRegex on: pattern ].
	engines add: 'Pharo''s own' -> [ :pattern | pattern asRegex ].
	self addPCRE2
]

{ #category : 'texts' }
LinearRegexBenchmark >> log [
	"Answer 200,000 characters of the log of a server."

	^ String new: 200000 streamContents: [ :stream |
			  [ stream position < 199800 ] whileTrue: [
					  stream
						  nextPutAll: ('10.{1}.{2}.7 - - [2026-{3}-{4}:10:00:00 +0000] ' format: {
										   (maker nextInteger: 250).
										   (maker nextInteger: 250).
										   ((maker nextInteger: 12) printStringPadded: 2).
										   ((maker nextInteger: 28) printStringPadded: 2) });
						  nextPutAll: ('"GET /{1}/{2} HTTP/1.1" 200 {3} {4}@example.org' format: {
										   (maker oneOf: self words).
										   (maker oneOf: self words).
										   (maker nextInteger: 99999).
										   (maker oneOf: self words) });
						  nextPut: Character lf ] ]
]

{ #category : 'private' }
LinearRegexBenchmark >> matcherFor: aPattern backend: aClass [

	^ (self class environment at: #PCRE2Compiler) new
		  backend: aClass;
		  compile: aPattern
]

{ #category : 'measuring' }
LinearRegexBenchmark >> measure: aTask engine: anAssociation [

	| task |
	task := aTask.
	anAssociation key = 'This engine' ifFalse: [ task := aTask forOthers ].
	anAssociation key = 'Pharo''s own' ifTrue: [ task := aTask forPharo ifNil: [ ^ 'not possible' ] ].
	^ [ self measure: task with: anAssociation value ]
		  on: Error
		  do: [ :error | '`{1}`' format: { error class name } ]
]

{ #category : 'measuring' }
LinearRegexBenchmark >> measure: aTask with: aBlock [
	"Answer a text with the best time of three rounds."

	| best |
	best := nil.
	3 timesRepeat: [
			| time |
			Smalltalk garbageCollect.
			time := [ LinearRegexHardCase microsecondsToRun: [ aTask runWith: aBlock ] ]
				        valueWithin: seconds seconds
				        onTimeout: [ ^ 'more than {1} s' format: { seconds } ].
			best := best ifNil: [ time ] ifNotNil: [ best min: time ] ].
	^ self printTime: best
]

{ #category : 'private' }
LinearRegexBenchmark >> printTime: aNumber [
	"Answer microseconds as milliseconds, with about two digits."

	| time |
	time := aNumber / 1000.
	time < 1 ifTrue: [ ^ time asFloat printShowingDecimalPlaces: 2 ].
	time < 10 ifTrue: [ ^ time asFloat printShowingDecimalPlaces: 1 ].
	^ time rounded printString
]

{ #category : 'texts' }
LinearRegexBenchmark >> prose [
	"Answer 200,000 characters of words in lines. The word lighthouse comes in now and then."

	^ String new: 200000 streamContents: [ :stream |
			  [ stream position < 199900 ] whileTrue: [
					  12 timesRepeat: [
							  stream nextPutAll: ((maker nextInteger: 2000) = 1
									   ifTrue: [ 'lighthouse' ]
									   ifFalse: [ maker oneOf: self words ]).
							  stream nextPutAll: (maker oneOf: #( ' ' ' ' ' ' ' ' ', ' '. ' )) ].
					  stream nextPut: Character lf ] ]
]

{ #category : 'reporting' }
LinearRegexBenchmark >> randomGrowthMarkdown [
	"Answer a table with the milliseconds of 200 random patterns, for texts of three sizes: the middle one, the slowest one, and how much longer the last size takes than the one before, at most."

	| times |
	times := (LinearRegexHardCase random: 200 seed: 9) collect: [ :case |
			         #( 10000 100000 1000000 ) collect: [ :size |
					         Smalltalk garbageCollect.
					         ((1 to: 3) collect: [ :each | case microsecondsFor: size ]) min ] ].
	^ String streamContents: [ :stream |
			  self write: #( '' '10,000' '100,000' '1,000,000' ) on: stream.
			  self write: #( '---' '---:' '---:' '---:' ) on: stream.
			  self
				  write: { 'The middle one' }
					  , ((1 to: 3) collect: [ :size | self printTime: ((times collect: [ :each | each at: size ]) asSortedCollection at: 100) ])
				  on: stream.
			  self
				  write:
				  { 'The slowest one' } , ((1 to: 3) collect: [ :size | self printTime: (times collect: [ :each | each at: size ]) max ])
				  on: stream.
			  self
				  write: { 'The greatest growth'. '' } , (#( 2 3 ) collect: [ :size |
							   '{1} times' format:
								   { ((times collect: [ :each | (each at: size) / (each at: size - 1) ]) max asFloat printShowingDecimalPlaces: 1) } ])
				  on: stream ]
]

{ #category : 'texts' }
LinearRegexBenchmark >> scripts [
	"Answer 50,000 characters of words in the Greek, Cyrillic and Latin script."

	| words |
	words := #( #( 922 945 955 951 956 941 961 945 ) #( 954 972 963 956 949 ) #( 1055 1088 1080 1074 1077 1090 )
	            #( 1084 1080 1088 ) #( 72 101 108 108 111 ) #( 119 246 114 108 100 ) ) collect: [ :codes |
		         codes collect: [ :each | Character value: each ] as: String ].
	^ String new: 50000 streamContents: [ :stream |
			  [ stream position < 49990 ] whileTrue: [
					  stream
						  nextPutAll: (maker oneOf: words);
						  space ] ]
]

{ #category : 'accessing' }
LinearRegexBenchmark >> seconds: aNumber [

	seconds := aNumber
]

{ #category : 'tasks' }
LinearRegexBenchmark >> task: aTitle of: aPattern on: aText [

	^ self
		  task: aTitle
		  of: aPattern
		  pharo: aPattern
		  on: aText
]

{ #category : 'tasks' }
LinearRegexBenchmark >> task: aTitle of: aPattern pharo: anotherPattern on: aText [

	^ self
		  task: aTitle
		  of: aPattern
		  pharo: anotherPattern
		  on: aText
		  action: #all
]

{ #category : 'tasks' }
LinearRegexBenchmark >> task: aTitle of: aPattern pharo: anotherPattern on: aText action: aSymbol [

	^ LinearRegexBenchmarkTask
		  title: aTitle
		  pattern: aPattern
		  pharoPattern: anotherPattern
		  text: aText
		  action: aSymbol
]

{ #category : 'tasks' }
LinearRegexBenchmark >> tasks [

	| prose log scripts request pharoRequest |
	prose := self prose.
	log := self log.
	scripts := self scripts.
	request := '^(\S+) \S+ \S+ \[([^\]]+)\] "(\S+) (\S+) [^"]*" (\d+) (\d+)'.
	pharoRequest := '^(\S+) \S+ \S+ \[([^]]+)\] "(\S+) (\S+) [^"]*" (\d+) (\d+)'.
	^ {
		  (self task: 'a rare word' of: 'lighthouse' on: prose).
		  (self
			   task: 'the same, upper or lower case'
			   of: '(?i)lighthouse'
			   pharo: nil
			   on: prose).
		  (self task: 'one of three names' of: 'Sherlock|Watson|Holmes' on: prose).
		  (self task: 'each word' of: '\w+' on: prose).
		  (self task: 'words with an end' of: '[a-z]+ing\b' on: prose).
		  (self
			   task: 'each line'
			   of: '.+'
			   pharo: '[^' , String lf , ']+'
			   on: prose).
		  (self
			   groups: 'two words, with groups'
			   of: '(\w+) (\w+)'
			   pharo: '(\w+) (\w+)'
			   on: prose).
		  (self
			   task: 'e-mail addresses'
			   of: '[\w.+-]+@[\w-]+\.[\w.-]+'
			   pharo: '[-\w.+]+@[-\w]+\.[-\w.]+'
			   on: log).
		  (self
			   task: 'quoted texts'
			   of: '"(?:[^"\\]|\\.)*"'
			   pharo: '"([^"\\]|\\.)*"'
			   on: log).
		  (self
			   groups: 'dates, with groups'
			   of: '(\d\d\d\d)-(\d\d)-(\d\d)'
			   pharo: '(\d\d\d\d)-(\d\d)-(\d\d)'
			   on: log).
		  (self
			   groups: 'lines of a log, with groups'
			   of: '(?m)' , request
			   pharo: pharoRequest
			   on: log).
		  (self
			   task: 'Greek words'
			   of: '\p{Greek}+'
			   pharo: nil
			   on: scripts).
		  (self
			   task: 'words with a capital'
			   of: '\p{Lu}\p{Ll}+'
			   pharo: nil
			   on: scripts).
		  (self
			   task: 'many short checks'
			   of: '[\w.+-]+@[\w-]+\.[\w.-]+'
			   pharo: '[-\w.+]+@[-\w]+\.[-\w.]+'
			   on: 'ann@example.org'
			   action: #check).
		  (self
			   task: 'read a pattern, 200 times'
			   of: '(?m)' , request
			   pharo: pharoRequest
			   on: ''
			   action: #read).
		  (self task: 'a bad pattern, 25 letters' of: '(a+)+b' on: (String new: 25 withAll: $a) , ' b').
		  (self task: 'a bad pattern, 10,000 letters' of: '(a+)+b' on: (String new: 10000 withAll: $a) , ' b').
		  (self
			   task: 'a pattern with many states'
			   of: '(a|b)*a(a|b){200}c'
			   pharo: nil
			   on: (String new: 10000 streamContents: [ :stream | 10000 timesRepeat: [ stream nextPut: (maker oneOf: 'ab') ]. stream nextPutAll: '-c' ])) }
]

{ #category : 'texts' }
LinearRegexBenchmark >> words [

	^ #( the of and to in was his that had with for which she not are but from have they all one were her said there who been their
	     would will what when him out them little very some time about could upon more then house morning walking street window
	     evening nothing looking Holmes Watson Sherlock Baker )
]

{ #category : 'private' }
LinearRegexBenchmark >> write: someCells on: aStream [

	aStream nextPut: $|.
	someCells do: [ :each |
			aStream
				space;
				nextPutAll: each;
				nextPutAll: ' |' ].
	aStream nextPut: Character lf
]
