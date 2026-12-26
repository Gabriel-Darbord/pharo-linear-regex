Class {
	#name : 'LinearRegexStreamTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'tests - moving' }
LinearRegexStreamTest >> testAnchoredSearchStopsWhenItKnows [
	"The first letter says that nothing matches here. The rest of the stream is not read."

	| text |
	text := 'b' , (String new: 100000 withAll: $a).
	#( 'a+' '(?:a|c)b' '^c' ) do: [ :each |
			| regex stream finder |
			regex := each asLinearRegex.
			stream := text readStream.
			finder := LinearRegexStreamFinder
				          on: stream
				          for: regex
				          engine: regex engine
				          groups: 0.
			finder
				isAnchored: true;
				beginAfter: ''.
			self assert: finder next equals: nil.
			self assert: stream position <= LinearRegexStreamFinder blockSize.
			stream reset.
			self deny: (regex matchesStreamPrefix: stream).
			self deny: (regex matchesStream: stream) ]
]

{ #category : 'tests - all matches' }
LinearRegexStreamTest >> testBytes [

	| bytes found |
	bytes := (String new: 5000 withAll: (Character value: 16r3B1)) utf8Encoded.
	found := 0.
	'.' asLinearRegex matchesOnStream: bytes readStream do: [ :each |
			self assert: each equals: #[ 206 177 ].
			found := found + 1 ].
	self assert: found equals: 5000
]

{ #category : 'tests - copying' }
LinearRegexStreamTest >> testCopyStream [

	| text |
	text := String new: 20000 streamContents: [ :stream | 2000 timesRepeat: [ stream nextPutAll: 'ab 12 xyz ' ] ].
	self
		assert:
		(String streamContents: [ :stream | '\d+' asLinearRegex copyStream: text readStream to: stream replacingMatchesWith: '#' ])
		equals: ('\d+' asLinearRegex copy: text replacingMatchesWith: '#').
	self
		assert: (String streamContents: [ :stream |
				 '\w+' asLinearRegex copyStream: text readStream to: stream translatingMatchesUsing: [ :each | each reversed ] ])
		equals: ('\w+' asLinearRegex copy: text translatingMatchesUsing: [ :each | each reversed ])
]

{ #category : 'tests - all matches' }
LinearRegexStreamTest >> testLongStreamNeedsLittleMemory [
	"The finder forgets what no match needs any more."

	| finder regex largest count |
	regex := '\d+' asLinearRegex.
	largest := count := 0.
	finder := LinearRegexStreamFinder
		          on:
		          (String new: 500000 streamContents: [ :stream | 50000 timesRepeat: [ stream nextPutAll: 'ab 12 xyz ' ] ]) readStream
		          for: regex
		          engine: regex engine
		          groups: 0.
	(finder beginAfter: '') do: [ :places |
			count := count + 1.
			largest := largest max: finder text size ].
	self assert: count equals: 50000.
	self assert: largest <= (LinearRegexStreamFinder blockSize * 3)
]

{ #category : 'tests - all matches' }
LinearRegexStreamTest >> testMatchesAcrossBlocks [
	"The stream is read in blocks. A match can lie on the border of two, or be longer than several."

	| block text found |
	block := LinearRegexStreamFinder blockSize.
	text := String streamContents: [ :stream |
			        stream
				        next: block - 2 put: $-;
				        nextPutAll: 'word';
				        next: 10 put: $-;
				        next: block * 5 put: $x;
				        nextPut: $- ].
	found := OrderedCollection new.
	'(\w)(\w*)' asLinearRegex allMatchesOnStream: text readStream do: [ :match |
			found add: {
					match range.
					(match rangeOfGroup: 1).
					match contents size } ].
	self assert: found asArray equals: {
			{
				(block - 1 to: block + 2).
				(block - 1 to: block - 1).
				4 }.
			{
				(block + 13 to: block * 6 + 12).
				(block + 13 to: block + 13).
				(block * 5) } }
]

{ #category : 'tests - all matches' }
LinearRegexStreamTest >> testMatchesOnStream [

	self assert: ('\w+' asLinearRegex matchesOnStream: 'to be or' readStream) asArray equals: #( 'to' 'be' 'or' ).
	self
		assert: ('\w+' asLinearRegex matchesOnStream: 'to be or' readStream collect: [ :each | each size ]) asArray
		equals: #( 2 2 2 )
]

{ #category : 'tests - moving' }
LinearRegexStreamTest >> testMatchesStream [

	| stream |
	stream := 'ab' readStream.
	self deny: ('a' asLinearRegex matchesStream: stream).
	self assert: stream position equals: 0.
	self assert: ('a|ab' asLinearRegex matchesStream: stream).
	self assert: stream atEnd
]

{ #category : 'tests - moving' }
LinearRegexStreamTest >> testMatchesStreamPrefix [

	| stream |
	stream := '12ab' readStream.
	self assert: ('\d+' asLinearRegex matchesStreamPrefix: stream).
	self assert: stream position equals: 2.
	self deny: ('\d+' asLinearRegex matchesStreamPrefix: stream).
	self assert: stream position equals: 2
]

{ #category : 'tests - all matches' }
LinearRegexStreamTest >> testSameAnswersAsOnStrings [

	| maker |
	maker := LinearRegexCaseMaker seed: 22.
	150 timesRepeat: [
			| pattern text |
			pattern := maker nextPattern.
			text := String streamContents: [ :stream |
					        [ stream position < 6000 ] whileTrue: [
							        stream
								        nextPutAll: maker nextText;
								        space ] ].
			[
				| regex found |
				regex := pattern asLinearRegex.
				found := OrderedCollection new.
				regex allMatchesOnStream: text readStream do: [ :match | found add: match places ].
				self
					assert: pattern -> found asArray
					equals: pattern -> ((regex allMatchesIn: text) collect: [ :match | match places ] as: Array) ]
				on: LinearRegexSyntaxError
				do: [ :error | "Other tests look at these." ] ]
]

{ #category : 'tests - moving' }
LinearRegexStreamTest >> testSearchStream [

	| stream regex |
	stream := 'ab 12 cd 34 ef' readStream.
	regex := '\d+' asLinearRegex.
	self assert: (regex searchStream: stream).
	self assert: stream position equals: 5.
	self assert: (regex searchStream: stream).
	self assert: stream position equals: 11.
	self deny: (regex searchStream: stream).
	self assert: stream atEnd
]

{ #category : 'tests - moving' }
LinearRegexStreamTest >> testSearchStreamKnowsWhatCameBefore [

	| stream |
	stream := 'abc abc' readStream.
	stream position: 1.
	self assert: ('\b\w' asLinearRegex searchStream: stream).
	self assert: stream position equals: 5.
	stream position: 1.
	self deny: ('^b' asLinearRegex searchStream: stream)
]

{ #category : 'tests - all matches' }
LinearRegexStreamTest >> testStreamThatCannotGoBack [
	"Finding all matches only reads forward, as this stream of decoded characters does."

	| stream |
	stream := ZnCharacterReadStream on: 'ab 12 34' utf8Encoded readStream.
	self assert: ('\d+' asLinearRegex matchesOnStream: stream) asArray equals: #( '12' '34' )
]
