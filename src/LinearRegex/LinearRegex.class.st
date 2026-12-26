"
I am a regular expression whose time grows only in line with the length of the text, whatever the pattern is. So I can run the pattern of a stranger.

My syntax is that of RE2 and of the `regexp` package of Go. I prefer the first of two alternatives, as Perl does.

```smalltalk
| regex |
regex := LinearRegex on: '(?P<user>\w+)@(\w+)'.
regex matches: 'ann@home'. ""true: the whole text""
regex search: 'to ann@home'. ""true: somewhere in it""
(regex matchIn: 'to ann@home') group: 'user'. ""'ann'""
regex matchesIn: 'ann@home, bob@work'. ""an OrderedCollection('ann@home' 'bob@work')""
regex copy: 'ann@home' replacingMatchesWithTemplate: '$2: ${user}'. ""'home: ann'""
```

A text is a string, or a byte array with text in UTF-8. Processes can share me: nothing that they can see changes in me.

A pattern that I cannot read signals a `LinearRegexSyntaxError`, which knows the place. `LinearRegexOptions` has the limits and the flags.
"
Class {
	#name : 'LinearRegex',
	#superclass : 'Object',
	#instVars : [
		'pattern',
		'options',
		'tree',
		'groupNames',
		'engine',
		'wholeEngine'
	],
	#category : 'LinearRegex-Core',
	#package : 'LinearRegex',
	#tag : 'Core'
}

{ #category : 'converting' }
LinearRegex class >> escape: aString [
	"Answer a pattern that matches exactly this text."

	"(LinearRegex escape: '1+1') >>> '1\+1'"

	^ String streamContents: [ :stream |
			  aString do: [ :each |
					  ('\.+*?()|[]{}^$' includes: each) ifTrue: [ stream nextPut: $\ ].
					  stream nextPut: each ] ]
]

{ #category : 'instance creation' }
LinearRegex class >> on: aString [
	"Read the pattern. A pattern that I cannot read signals a LinearRegexSyntaxError, which knows the place."

	^ self on: aString options: LinearRegexOptions new
]

{ #category : 'instance creation' }
LinearRegex class >> on: aString options: someOptions [

	^ self new setPattern: aString options: someOptions
]

{ #category : 'finding' }
LinearRegex >> allMatchesIn: aStringOrBytes [
	"Answer a LinearRegexMatch for each match."

	"(('(\w)=(\w)' asLinearRegex allMatchesIn: 'a=1, b=2') collect: [ :each | each group: 2 ]) >>> #('1' '2') asOrderedCollection"

	| matches |
	matches := OrderedCollection new.
	self allMatchesIn: aStringOrBytes do: [ :each | matches add: each ].
	^ matches
]

{ #category : 'finding' }
LinearRegex >> allMatchesIn: aStringOrBytes do: aBlock [
	"Evaluate the block with a LinearRegexMatch for each match. Matches never overlap."

	| text |
	text := self textOn: aStringOrBytes.
	self placesIn: text groups: self groupCount do: [ :places | aBlock value: (self matchOf: text places: places) ]
]

{ #category : 'streams' }
LinearRegex >> allMatchesOnStream: aStream do: aBlock [
	"Evaluate the block with a LinearRegexMatch for each match, from where the stream stands to its end. I read a block of the stream at a time, and keep only what a match can still need."

	self placesOn: aStream groups: self groupCount do: [ :finder :places |
			| start |
			start := places at: 1.
			aBlock value: (LinearRegexMatch
					 text: (finder text copyFrom: start to: (places at: 2))
					 offset: finder offset + start - 1
					 places: (places collect: [ :each | each ifNotNil: [ each + finder offset ] ])
					 groupNames: groupNames) ]
]

{ #category : 'private' }
LinearRegex >> copy: aStringOrBytes groups: aNumber replacing: aBlock [

	^ aStringOrBytes species new: aStringOrBytes size streamContents: [ :stream |
			  | text begin |
			  text := self textOn: aStringOrBytes.
			  begin := 1.
			  self placesIn: text groups: aNumber do: [ :places |
					  stream
						  nextPutAll: (text copyFrom: begin to: (places at: 1));
						  nextPutAll: (text elementsOf: (aBlock value: text value: places)).
					  begin := places at: 2 ].
			  stream nextPutAll: (text copyFrom: begin to: text size + 1) ]
]

{ #category : 'replacing' }
LinearRegex >> copy: aStringOrBytes replacingMatchesUsing: aBlock [
	"Answer the text with each match replaced by what the block answers for its LinearRegexMatch."

	"('(\d+)' asLinearRegex copy: 'a1b22' replacingMatchesUsing: [ :match | match size asString ]) >>> 'a1b2'"

	^ self
		  copy: aStringOrBytes
		  groups: self groupCount
		  replacing: [ :text :places | aBlock value: (self matchOf: text places: places) ]
]

{ #category : 'replacing' }
LinearRegex >> copy: aStringOrBytes replacingMatchesWith: anotherStringOrBytes [
	"Answer the text with the same replacement for each match. Nothing in the replacement has a special meaning. For groups in it, use #copy:replacingMatchesWithTemplate:."

	"('\d+' asLinearRegex copy: 'a1b22' replacingMatchesWith: '#') >>> 'a#b#'"

	^ self copy: aStringOrBytes groups: 0 replacing: [ :text :places | anotherStringOrBytes ]
]

{ #category : 'replacing' }
LinearRegex >> copy: aStringOrBytes replacingMatchesWithTemplate: aString [
	"Answer the text with each match replaced. In the template, `$1` or `${1}` stands for the first group, `${name}` for the group with a name, `$0` for the whole match, and `$$` for a dollar. A group that took no part gives nothing."

	"('(\w+) (\w+)' asLinearRegex copy: 'hello world' replacingMatchesWithTemplate: '$2 $1') >>> 'world hello'"

	| template |
	template := LinearRegexTemplate on: aString groupNames: groupNames.
	^ self
		  copy: aStringOrBytes
		  groups: self groupCount
		  replacing: [ :text :places | template expand: (self matchOf: text places: places) in: text ]
]

{ #category : 'replacing' }
LinearRegex >> copy: aStringOrBytes translatingMatchesUsing: aBlock [
	"Answer the text with each match replaced by what the block answers for the text of the match."

	"('\w+' asLinearRegex copy: 'to be' translatingMatchesUsing: [ :each | each capitalized ]) >>> 'To Be'"

	^ self
		  copy: aStringOrBytes
		  groups: 0
		  replacing: [ :text :places | aBlock value: (text copyFrom: (places at: 1) to: (places at: 2)) ]
]

{ #category : 'private' }
LinearRegex >> copyStream: aStream to: aWriteStream replacing: aBlock [

	| finder written writeUntil |
	finder := LinearRegexStreamFinder on: aStream for: self engine: engine groups: 0.
	written := 1.
	writeUntil := [ :place |
	              aWriteStream nextPutAll: (finder text copyFrom: written - finder offset to: place - finder offset).
	              written := place ].
	finder
		beforeForgetting: writeUntil;
		beginAfter: #(  );
		do: [ :places |
			writeUntil value: finder offset + (places at: 1).
			aWriteStream nextPutAll: (finder text elementsOf: (aBlock value: (finder text copyFrom: (places at: 1) to: (places at: 2)))).
			written := finder offset + (places at: 2) ].
	writeUntil value: finder offset + finder text size + 1
]

{ #category : 'streams' }
LinearRegex >> copyStream: aStream to: aWriteStream replacingMatchesWith: aStringOrBytes [
	"Write the rest of the first stream to the second one, with the same replacement for each match."

	self copyStream: aStream to: aWriteStream replacing: [ :match | aStringOrBytes ]
]

{ #category : 'streams' }
LinearRegex >> copyStream: aStream to: aWriteStream translatingMatchesUsing: aBlock [
	"Write the rest of the first stream to the second one, with each match replaced by what the block answers for its text."

	self copyStream: aStream to: aWriteStream replacing: aBlock
]

{ #category : 'accessing' }
LinearRegex >> engine [
	"The engine that finds a match anywhere in a text."

	^ engine
]

{ #category : 'private' }
LinearRegex >> finderOn: aStream groups: aNumber [
	"The text begins where the stream stands."

	^ (LinearRegexStreamFinder
		   on: aStream
		   for: self
		   engine: engine
		   groups: aNumber) beginAfter: #(  )
]

{ #category : 'accessing' }
LinearRegex >> groupCount [
	"How many groups the pattern has, without the whole match."

	^ groupNames size
]

{ #category : 'accessing' }
LinearRegex >> groupNames [
	"The names of the groups in their order, with nil for a group without a name."

	^ groupNames
]

{ #category : 'finding' }
LinearRegex >> matchIn: aStringOrBytes [
	"Answer the first match in the text as a LinearRegexMatch, or nil."

	"('(\w+)@(\w+)' asLinearRegex matchIn: 'to ann@home') groups >>> #('ann' 'home')"

	| text |
	text := self textOn: aStringOrBytes.
	^ (engine
		   matchIn: text
		   from: 1
		   anchored: false
		   groups: self groupCount) ifNotNil: [ :places | self matchOf: text places: places ]
]

{ #category : 'private' }
LinearRegex >> matchOf: aLinearRegexText places: anArray [

	^ LinearRegexMatch
		  text: aLinearRegexText contents
		  offset: 0
		  places: anArray
		  groupNames: groupNames
]

{ #category : 'private' }
LinearRegex >> matchPrefixOf: aStream engine: anEngine [

	| begin |
	begin := aStream position.
	^ (self movePast: aStream with: ((LinearRegexStreamFinder
			     on: aStream
			     for: self
			     engine: anEngine
			     groups: 0)
			    isAnchored: true;
			    yourself)) or: [
			  aStream position: begin.
			  false ]
]

{ #category : 'matching' }
LinearRegex >> matches: aStringOrBytes [
	"Answer whether the whole text matches. To look for a match inside the text, use #search:."

	"('a+' asLinearRegex matches: 'aaa') >>> true"

	"('a+' asLinearRegex matches: 'aaab') >>> false"

	^ self wholeEngine matches: (self textOn: aStringOrBytes) from: 1 anchored: true
]

{ #category : 'finding' }
LinearRegex >> matchesIn: aStringOrBytes [
	"Answer the text of each match."

	"('\w+' asLinearRegex matchesIn: 'to be') >>> #('to' 'be') asOrderedCollection"

	^ self matchesIn: aStringOrBytes collect: [ :each | each ]
]

{ #category : 'finding' }
LinearRegex >> matchesIn: aStringOrBytes collect: aBlock [
	"Evaluate the block with the text of each match, and answer what it answered."

	| results |
	results := OrderedCollection new.
	self matchesIn: aStringOrBytes do: [ :each | results add: (aBlock value: each) ].
	^ results
]

{ #category : 'finding' }
LinearRegex >> matchesIn: aStringOrBytes do: aBlock [
	"Evaluate the block with the text of each match. For its place or its groups, use #allMatchesIn:do:."

	| text |
	text := self textOn: aStringOrBytes.
	self placesIn: text groups: 0 do: [ :places | aBlock value: (text copyFrom: (places at: 1) to: (places at: 2)) ]
]

{ #category : 'streams' }
LinearRegex >> matchesOnStream: aStream [
	"Answer the text of each match, from where the stream stands to its end."

	"('\w+' asLinearRegex matchesOnStream: 'to be' readStream) >>> #('to' 'be') asOrderedCollection"

	^ self matchesOnStream: aStream collect: [ :each | each ]
]

{ #category : 'streams' }
LinearRegex >> matchesOnStream: aStream collect: aBlock [

	| results |
	results := OrderedCollection new.
	self matchesOnStream: aStream do: [ :each | results add: (aBlock value: each) ].
	^ results
]

{ #category : 'streams' }
LinearRegex >> matchesOnStream: aStream do: aBlock [
	"Evaluate the block with the text of each match, from where the stream stands to its end."

	self
		placesOn: aStream
		groups: 0
		do: [ :finder :places | aBlock value: (finder text copyFrom: (places at: 1) to: (places at: 2)) ]
]

{ #category : 'matching' }
LinearRegex >> matchesPrefix: aStringOrBytes [
	"Answer whether the text begins with a match."

	"('a+' asLinearRegex matchesPrefix: 'aaab') >>> true"

	^ engine matches: (self textOn: aStringOrBytes) from: 1 anchored: true
]

{ #category : 'streams' }
LinearRegex >> matchesStream: aStream [
	"Answer whether the whole rest of the stream matches. I keep the rest in memory. The stream must be able to go back."

	^ self matchPrefixOf: aStream engine: self wholeEngine
]

{ #category : 'streams' }
LinearRegex >> matchesStreamPrefix: aStream [
	"Answer whether a match begins where the stream stands. The stream then stands after the match, or where it stood. It must be able to go back."

	^ self matchPrefixOf: aStream engine: engine
]

{ #category : 'finding' }
LinearRegex >> matchingRangesIn: aStringOrBytes [
	"Answer the interval of each match."

	"('\w+' asLinearRegex matchingRangesIn: 'to be') >>> { 1 to: 2. 4 to: 5 } asOrderedCollection"

	| ranges |
	ranges := OrderedCollection new.
	self placesIn: (self textOn: aStringOrBytes) groups: 0 do: [ :places | ranges add: ((places at: 1) to: (places at: 2) - 1) ].
	^ ranges
]

{ #category : 'private' }
LinearRegex >> movePast: aStream with: aFinder [
	"Look for a match from where the stream stands. If there is one, leave the stream after it and answer true. What came before counts for `^` and `\b`."

	| begin count context |
	begin := aStream position.
	count := begin min: (aStream isBinary
			         ifTrue: [ 4 ]
			         ifFalse: [ 1 ]).
	count timesRepeat: [ aStream back ].
	context := aStream next: count.
	aFinder beginAfter: context.
	^ aFinder next ifNil: [ false ] ifNotNil: [ :places |
			  aStream position: begin.
			  aStream next: aFinder offset + (places at: 2) - 1 - count.
			  true ]
]

{ #category : 'accessing' }
LinearRegex >> options [

	^ options
]

{ #category : 'accessing' }
LinearRegex >> pattern [

	^ pattern
]

{ #category : 'private' }
LinearRegex >> placesIn: aLinearRegexText groups: aNumber do: aBlock [

	(LinearRegexFinder on: aLinearRegexText engine: engine groups: aNumber) do: aBlock
]

{ #category : 'private' }
LinearRegex >> placesOn: aStream groups: aNumber do: aBlock [

	| finder |
	finder := self finderOn: aStream groups: aNumber.
	finder do: [ :places | aBlock value: finder value: places ]
]

{ #category : 'printing' }
LinearRegex >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: pattern;
		nextPut: $)
]

{ #category : 'accessing' }
LinearRegex >> program [
	"The instructions that the engine runs, for tools."

	^ engine program
]

{ #category : 'matching' }
LinearRegex >> search: aStringOrBytes [
	"Answer whether there is a match anywhere in the text. This is quicker than to ask for the match itself."

	"('a+' asLinearRegex search: 'baaab') >>> true"

	^ engine matches: (self textOn: aStringOrBytes) from: 1 anchored: false
]

{ #category : 'streams' }
LinearRegex >> searchStream: aStream [
	"Look for a match from where the stream stands, and answer whether there is one. The stream then stands after the match, or at its end. It must be able to go back."

	^ self movePast: aStream with: (LinearRegexStreamFinder
			   on: aStream
			   for: self
			   engine: engine
			   groups: 0)
]

{ #category : 'initialization' }
LinearRegex >> setPattern: aString options: someOptions [

	| parser |
	pattern := aString.
	options := someOptions copy.
	parser := LinearRegexParser on: aString options: options.
	tree := parser parse.
	groupNames := parser groupNames asArray.
	engine := LinearRegexEngine
		          on: ((LinearRegexCompiler on: aString options: options) compile: tree)
		          maximumMemory: options maximumMemory
]

{ #category : 'splitting' }
LinearRegex >> split: aStringOrBytes [
	"Answer the parts of the text between the matches."

	"(', *' asLinearRegex split: 'a, b,c') >>> #('a' 'b' 'c') asOrderedCollection"

	| parts |
	parts := OrderedCollection new.
	self split: aStringOrBytes indicesDo: [ :first :last | parts add: (aStringOrBytes copyFrom: first to: last) ].
	^ parts
]

{ #category : 'splitting' }
LinearRegex >> split: aStringOrBytes indicesDo: aBlock [
	"Evaluate the block with the first and the last index of each part between the matches. `aString splitOn: aRegex` comes here. Empty matches split between two characters, but not at the ends of the text."

	| text begin |
	text := self textOn: aStringOrBytes.
	begin := 1.
	self placesIn: text groups: 0 do: [ :places |
			| start end |
			start := places at: 1.
			end := places at: 2.
			(start = end and: [ start = 1 or: [ start > text size ] ]) ifFalse: [
					aBlock value: begin value: start - 1.
					begin := end ] ].
	aBlock value: begin value: text size
]

{ #category : 'private' }
LinearRegex >> textOn: aCollection [

	^ aCollection asLinearRegexTextFor: self isPartial: false
]

{ #category : 'accessing' }
LinearRegex >> tree [
	"The pattern as nodes, for tools."

	^ tree
]

{ #category : 'private' }
LinearRegex >> wholeEngine [
	"The engine for matches that end where the text ends."

	^ wholeEngine ifNil: [
			  wholeEngine := LinearRegexEngine
				                 on: ((LinearRegexCompiler on: pattern options: options) compileWhole: tree)
				                 maximumMemory: options maximumMemory ]
]

{ #category : 'finding' }
LinearRegex >> wholeMatchIn: aStringOrBytes [
	"Answer a LinearRegexMatch if the whole text matches, or nil."

	"('(\d+)-(\d+)' asLinearRegex wholeMatchIn: '10-20') groups >>> #('10' '20')"

	| text |
	text := self textOn: aStringOrBytes.
	^ (self wholeEngine
		   matchIn: text
		   from: 1
		   anchored: true
		   groups: self groupCount) ifNotNil: [ :places | self matchOf: text places: places ]
]
