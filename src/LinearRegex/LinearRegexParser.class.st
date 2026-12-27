"
I read the text of a pattern into a tree of LinearRegexNode. The syntax is the one of RE2, https://github.com/google/re2/wiki/Syntax, as the package `regexp` of Go takes it.

```smalltalk
(LinearRegexParser on: 'a|b*') parse. ""a LinearRegexAlternative""
```
"
Class {
	#name : 'LinearRegexParser',
	#superclass : 'Object',
	#instVars : [
		'pattern',
		'position',
		'options',
		'flags',
		'groupNames',
		'depth',
		'isRepeated',
		'sets',
		'rangeCount',
		'unitedRanges',
		'lastNameEnd'
	],
	#classInstVars : [
		'namedSets'
	],
	#category : 'LinearRegex-Syntax',
	#package : 'LinearRegex',
	#tag : 'Syntax'
}

{ #category : 'accessing' }
LinearRegexParser class >> maximumCount [
	"RE2 refuses more too."

	^ 1000
]

{ #category : 'accessing' }
LinearRegexParser class >> namedSets [
	"Answer a dictionary from the names of `[[:name:]]` to their sets. All of them are in ASCII. A vertical tab is in `[[:space:]]`, but not in `\s`."

	^ namedSets ifNil: [
			  namedSets := (#( 'alnum' #( 48 57 65 90 97 122 ) 'alpha' #( 65 90 97 122 ) 'ascii' #( 0 127 ) 'blank' #( 9 9 32 32 )
			                   'cntrl' #( 0 31 127 127 ) 'digit' #( 48 57 ) 'graph' #( 33 126 ) 'lower' #( 97 122 ) 'perl space'
			                   #( 9 10 12 13 32 32 ) 'print' #( 32 126 ) 'punct' #( 33 47 58 64 91 96 123 126 )
			                   'space' #( 9 13 32 32 ) 'upper' #( 65 90 ) 'word' #( 48 57 65 90 95 95 97 122 )
			                   'xdigit' #( 48 57 65 70 97 102 ) ) pairsCollect: [ :setName :ranges |
				                setName -> (LinearRegexCharacterSet ranges: ranges) ]) asDictionary ]
]

{ #category : 'instance creation' }
LinearRegexParser class >> on: aString [

	^ self on: aString options: LinearRegexOptions new
]

{ #category : 'instance creation' }
LinearRegexParser class >> on: aString options: someOptions [

	^ self new setPattern: aString options: someOptions
]

{ #category : 'parsing - sets' }
LinearRegexParser >> anyCharacter [

	^ (self hasFlag: $s)
		  ifTrue: [ LinearRegexCharacterSet all ]
		  ifFalse: [ (LinearRegexCharacterSet with: Character lf) negated ]
]

{ #category : 'parsing' }
LinearRegexParser >> assertionFor: aCharacter from: begin [

	| kinds |
	kinds := aCharacter = $^
		         ifTrue: [ #( #beginOfLine #beginOfText ) ]
		         ifFalse: [ #( #endOfLine #endOfText ) ].
	^ LinearRegexAssertion new
		  kind: ((self hasFlag: $m)
				   ifTrue: [ kinds first ]
				   ifFalse: [ kinds last ]);
		  from: begin to: begin
]

{ #category : 'reading' }
LinearRegexParser >> atEnd [

	^ position > pattern size
]

{ #category : 'parsing - sets' }
LinearRegexParser >> characters: aSet from: begin [
	"Answer the node of a set. Sets of Unicode are large, so I count the ranges of all different ones."

	(sets includes: aSet) ifFalse: [
			sets add: aSet.
			rangeCount := rangeCount + (aSet ranges size // 2).
			self checkRanges: rangeCount at: begin ].
	^ LinearRegexCharacters new
		  set: aSet;
		  from: begin to: position - 1
]

{ #category : 'parsing - sets' }
LinearRegexParser >> checkRanges: aNumber at: begin [

	aNumber * 16 > options maximumMemory ifTrue: [
		self signalLimit: 'The sets of characters in the pattern need too much memory' at: begin ]
]

{ #category : 'reading' }
LinearRegexParser >> comesNext: aString [
	"Answer whether this text is here, and stay before it."

	position + aString size - 1 <= pattern size ifFalse: [ ^ false ].
	aString withIndexDo: [ :each :index | (pattern at: position + index - 1) = each ifFalse: [ ^ false ] ].
	^ true
]

{ #category : 'parsing - sets' }
LinearRegexParser >> folded: aSet [

	^ (self hasFlag: $i)
		  ifTrue: [ aSet ignoringCase ]
		  ifFalse: [ aSet ]
]

{ #category : 'accessing' }
LinearRegexParser >> groupNames [
	"The names of the groups in their order. A group without a name has nil."

	^ groupNames
]

{ #category : 'testing' }
LinearRegexParser >> hasFlag: aCharacter [

	^ flags includes: aCharacter
]

{ #category : 'testing' }
LinearRegexParser >> isNameCharacter: aCharacter [

	^ aCharacter asInteger < 128 and: [ aCharacter isAlphaNumeric or: [ aCharacter = $_ ] ]
]

{ #category : 'reading' }
LinearRegexParser >> lastNameEnd [
	"Answer the last place in the pattern where `:]` stands, or 0. I look for it once: each `[:` would search the rest of the pattern again."

	^ lastNameEnd ifNil: [
			  lastNameEnd := (pattern size - 1 to: 1 by: -1)
				                 detect: [ :index | (pattern at: index) = $: and: [ (pattern at: index + 1) = $] ] ]
				                 ifNone: [ 0 ] ]
]

{ #category : 'reading' }
LinearRegexParser >> next [

	| character |
	character := pattern at: position.
	position := position + 1.
	^ character
]

{ #category : 'parsing' }
LinearRegexParser >> parse [
	"Answer the tree of the whole pattern."

	| tree |
	pattern size > options maximumPatternSize ifTrue: [
			self
				signalLimit: ('The pattern has more than {1} characters' format: { options maximumPatternSize })
				at: options maximumPatternSize + 1 ].
	position := 1.
	flags := options flags.
	groupNames := OrderedCollection new.
	depth := 0.
	sets := IdentitySet new.
	rangeCount := unitedRanges := 0.
	tree := self parseAlternative.
	self atEnd ifFalse: [ self signal: 'This parenthesis closes no group' at: position ].
	^ tree
]

{ #category : 'parsing' }
LinearRegexParser >> parseAlternative [
	"Read until the end of the pattern, or of the group that I am in."

	| begin parts |
	begin := position.
	parts := OrderedCollection with: self parseSequence.
	[ self peekFor: $| ] whileTrue: [ parts add: self parseSequence ].
	parts size = 1 ifTrue: [ ^ parts first ].
	^ LinearRegexAlternative new
		  parts: parts asArray;
		  from: begin to: position - 1
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parseAssertionFrom: begin [
	"Read the letter of an assertion and answer its kind, or answer nil and stay."

	| index |
	self atEnd ifTrue: [ self signal: 'A character must come after the last backslash' at: begin ].
	index := 'AzbB' indexOf: self peek.
	index = 0 ifTrue: [ ^ nil ].
	self next.
	^ #( #beginOfText #endOfText #wordBorder #noWordBorder ) at: index
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parseCharacterEscapeFrom: begin [
	"The backslash was read. Answer the character."

	| character index |
	self atEnd ifTrue: [ self signal: 'A character must come after the last backslash' at: begin ].
	self refuseEscapeFrom: begin.
	character := self next.
	(character between: $0 and: $7) ifTrue: [ ^ self parseOctalFrom: begin ].
	character = $x ifTrue: [ ^ self parseHexadecimalFrom: begin ].
	index := 'aftnrv' indexOf: character.
	index > 0 ifTrue: [ ^ Character value: (#( 7 12 9 10 13 11 ) at: index) ].
	(character asInteger < 128 and: [ character isAlphaNumeric not ]) ifTrue: [ ^ character ].
	^ self signal: ('A backslash before "{1}" means nothing' format: { character asString }) at: begin
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parseClassEscapeFrom: begin [
	"Read `d`, `pL`, `P{Greek}` and the like, and answer their set. Answer nil and stay if something else comes."

	| character set |
	(self atEnd or: [ ('dDsSwWpP' includes: self peek) not ]) ifTrue: [ ^ nil ].
	character := self next.
	set := self folded: (character asLowercase = $p
			        ifTrue: [ self parsePropertyFrom: begin ]
			        ifFalse: [ self class namedSets at: (#( 'digit' 'perl space' 'word' ) at: ('dsw' indexOf: character asLowercase)) ]).
	^ character isUppercase
		  ifTrue: [ set negated ]
		  ifFalse: [ set ]
]

{ #category : 'parsing - repetition' }
LinearRegexParser >> parseCount [
	"Answer a number, or nil and stay if none comes. A zero before other digits begins no number, as in RE2 and Go. A number that is too great only has to stay so, however long it is."

	| begin count |
	begin := position.
	count := 0.
	[ self atEnd not and: [ self peek between: $0 and: $9 ] ] whileTrue: [
		count := count * 10 + self next digitValue min: self class maximumCount + 1 ].
	(position = begin or: [ position > (begin + 1) and: [ (pattern at: begin) = $0 ] ]) ifTrue: [
			position := begin.
			^ nil ].
	^ count
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parseEscapeInto: parts from: begin [
	"The backslash was read."

	(self peekFor: $Q) ifTrue: [ ^ self parseQuotedInto: parts ].
	parts add: ((self parseAssertionFrom: begin)
			 ifNotNil: [ :kind |
					 LinearRegexAssertion new
						 kind: kind;
						 from: begin to: position - 1 ]
			 ifNil: [ self characters: (self parseSetEscapeFrom: begin) from: begin ])
]

{ #category : 'parsing - groups' }
LinearRegexParser >> parseFlagsFrom: begin [
	"Read `i)`, `i-s:` and the like. Answer whether a group begins, which is what the colon says."

	| isOff wasRead |
	isOff := false.
	wasRead := true.
	[ self atEnd ] whileFalse: [
			| character |
			character := self next.
			(wasRead and: [ ':)' includes: character ]) ifTrue: [ ^ character = $: ].
			(character = $- and: [ isOff not ])
				ifTrue: [
						isOff := true.
						wasRead := false ]
				ifFalse: [
						('imsU' includes: character) ifFalse: [ self signalFlagsAt: position - 1 ].
						wasRead := true.
						flags := flags copyWithout: character.
						isOff ifFalse: [ flags := flags copyWith: character ] ] ].
	self signal: 'The group is never closed' at: begin
]

{ #category : 'parsing - groups' }
LinearRegexParser >> parseGroupBodyFrom: begin [

	| part |
	(depth := depth + 1) > options maximumDepth ifTrue: [
		self signalLimit: ('More than {1} groups are in each other' format: { options maximumDepth }) at: begin ].
	part := self parseAlternative.
	(self peekFor: $)) ifFalse: [ self signal: 'The group is never closed' at: begin ].
	depth := depth - 1.
	^ part
]

{ #category : 'parsing - groups' }
LinearRegexParser >> parseGroupInto: parts from: begin [
	"The parenthesis was read. Flags without a colon, as in `(?i)`, are no group: they hold until the group that they are in ends."

	| outerFlags part |
	outerFlags := flags.
	(self peekFor: $?)
		ifFalse: [ part := self parseGroupNamed: nil from: begin ]
		ifTrue: [
				self refuseGroupFrom: begin.
				part := self parseGroupName ifNotNil: [ :name | self parseGroupNamed: name from: begin ] ifNil: [
						        (self parseFlagsFrom: begin) ifFalse: [ ^ self ].
						        self parseGroupBodyFrom: begin ] ].
	flags := outerFlags.
	isRepeated := false.
	parts add: part
]

{ #category : 'parsing - groups' }
LinearRegexParser >> parseGroupName [
	"Read `P<name>` or `<name>`. Answer nil if there is no name."

	| begin first |
	begin := position.
	self peekFor: $P.
	(self peekFor: $<) ifFalse: [
			position := begin.
			^ nil ].
	first := position.
	[ self atEnd not and: [ self isNameCharacter: self peek ] ] whileTrue: [ self next ].
	(position > first and: [ self peekFor: $> ]) ifFalse: [
		self signal: 'The name of a group has only letters from a to z, digits and _, and ends with >' at: first ].
	^ pattern copyFrom: first to: position - 2
]

{ #category : 'parsing - groups' }
LinearRegexParser >> parseGroupNamed: aName from: begin [

	| number |
	groupNames add: aName.
	number := groupNames size.
	^ LinearRegexGroup new
		  number: number;
		  name: aName;
		  part: (self parseGroupBodyFrom: begin);
		  from: begin to: position - 1
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parseHexadecimalFrom: begin [
	"The x was read. Two digits follow, or some between braces."

	| isBraced code first |
	isBraced := self peekFor: ${.
	first := position.
	code := 0.
	[ self atEnd not and: [ (isBraced or: [ position < (first + 2) ]) and: [ '0123456789abcdefABCDEF' includes: self peek ] ] ]
		whileTrue: [
				code := code * 16 + self next asUppercase digitValue.
				code > LinearRegexCharacterSet maximumCodePoint ifTrue: [ self signal: 'Unicode has no character with this number' at: begin ] ].
	(isBraced
		 ifTrue: [ position > first and: [ self peekFor: $} ] ]
		 ifFalse: [ position = (first + 2) ]) ifFalse: [
		self signal: 'After \x come two hexadecimal digits, or some between braces' at: begin ].
	^ Character value: code
]

{ #category : 'parsing - sets' }
LinearRegexParser >> parseNamedSet [
	"Read `[:alpha:]` or `[:^alpha:]`. Answer nil and stay if something else comes."

	| begin end name isNegated set |
	((self comesNext: '[:') and: [ self lastNameEnd >= (position + 2) ]) ifFalse: [ ^ nil ].
	begin := position.
	end := pattern findString: ':]' startingAt: position + 2.
	name := pattern copyFrom: position + 2 to: end - 1.
	isNegated := name beginsWith: '^'.
	isNegated ifTrue: [ name := name allButFirst ].
	set := self class namedSets
		       at: name
		       ifAbsent: [ self signal: ('There is no set with the name "{1}"' format: { (name truncateTo: 40) }) at: begin ].
	position := end + 2.
	^ isNegated
		  ifTrue: [ (self folded: set) negated ]
		  ifFalse: [ set ]
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parseOctalFrom: begin [
	"The first digit was read. A number that does not begin with 0 has two digits at least, else it would refer to a group."

	| code |
	code := (pattern at: position - 1) digitValue.
	[ position - begin < 4 and: [ self atEnd not and: [ self peek between: $0 and: $7 ] ] ] whileTrue: [
		code := code * 8 + self next digitValue ].
	^ Character value: code
]

{ #category : 'parsing' }
LinearRegexParser >> parsePartInto: parts [
	"Read one character, set, group, or how often the part before is repeated."

	| begin character |
	begin := position.
	self parseRange ifNotNil: [ :range | ^ self repeatLastOf: parts range: range from: begin ].
	isRepeated := false.
	character := self next.
	character = $( ifTrue: [ ^ self parseGroupInto: parts from: begin ].
	character = $\ ifTrue: [ ^ self parseEscapeInto: parts from: begin ].
	parts add: (('^$' includes: character)
			 ifTrue: [ self assertionFor: character from: begin ]
			 ifFalse: [ self characters: (self setFor: character) from: begin ])
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parsePropertyFrom: begin [
	"Read `L`, `{Greek}` or `{^Greek}`. A name is that of a category or of a script of Unicode."

	| name isNegated set |
	self atEnd ifTrue: [ self signal: 'The name of a category or of a script of Unicode must come here' at: begin ].
	name := (self peekFor: ${)
		        ifFalse: [ self next asString ]
		        ifTrue: [
				        | first |
				        first := position.
				        position := pattern indexOf: $} startingAt: position ifAbsent: [ self signal: 'The brace is never closed' at: begin ].
				        position := position + 1.
				        pattern copyFrom: first to: position - 2 ].
	isNegated := name size > 1 and: [ name first = $^ ].
	isNegated ifTrue: [ name := name allButFirst ].
	set := (LinearRegexUnicode setNamed: name) ifNil: [
			       self
				       signal: ('Unicode {1} has no category and no script with the name "{2}"' format: {
							        LinearRegexUnicode version.
							        (name truncateTo: 40) })
				       at: begin ].
	^ isNegated
		  ifTrue: [ (self folded: set) negated ]
		  ifFalse: [ set ]
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parseQuotedInto: parts [
	"Everything until `\E` stands for itself."

	[ self atEnd or: [ self comesNext: '\E' ] ] whileFalse: [
			| begin |
			begin := position.
			isRepeated := false.
			parts add: (self characters: (self folded: (LinearRegexCharacterSet with: self next)) from: begin) ].
	position := position + 2 min: pattern size + 1
]

{ #category : 'parsing - repetition' }
LinearRegexParser >> parseRange [
	"Answer the least and the greatest number of times that comes here, or nil and stay. A brace that begins no range is a character like others."

	| begin minimum maximum |
	(self peekFor: $*) ifTrue: [ ^ #( 0 nil ) ].
	(self peekFor: $+) ifTrue: [ ^ #( 1 nil ) ].
	(self peekFor: $?) ifTrue: [ ^ #( 0 1 ) ].
	begin := position.
	(self peekFor: ${) ifFalse: [ ^ nil ].
	minimum := self parseCount.
	maximum := minimum.
	(minimum isNotNil and: [ self peekFor: $, ]) ifTrue: [ maximum := self parseCount ].
	(minimum isNotNil and: [ self peekFor: $} ]) ifFalse: [
			position := begin.
			^ nil ].
	(minimum max: (maximum ifNil: [ 0 ])) > self class maximumCount ifTrue: [
		self signal: ('A part can be repeated {1} times at most' format: { self class maximumCount }) at: begin ].
	(maximum isNotNil and: [ maximum < minimum ]) ifTrue: [
		self signal: 'The first number of a repetition cannot be greater than the second' at: begin ].
	^ {
		  minimum.
		  maximum }
]

{ #category : 'parsing' }
LinearRegexParser >> parseSequence [

	| begin parts |
	begin := position.
	parts := OrderedCollection new.
	isRepeated := false.
	[ self atEnd or: [ '|)' includes: self peek ] ] whileFalse: [ self parsePartInto: parts ].
	parts size = 1 ifTrue: [ ^ parts first ].
	^ LinearRegexSequence new
		  parts: parts asArray;
		  from: begin to: position - 1
]

{ #category : 'parsing - sets' }
LinearRegexParser >> parseSet [
	"The `[` was read. A `]` that comes first is a character like others."

	| begin parts isNegated isFirst set |
	begin := position - 1.
	parts := OrderedCollection new.
	isNegated := self peekFor: $^.
	isFirst := true.
	[
		self atEnd ifTrue: [ self signalOpenSetAt: begin ].
		isFirst not and: [ self peekFor: $] ] ] whileFalse: [
			isFirst := false.
			parts add: (self parseSetPartOf: begin) ].
	set := self folded: (self unionOf: parts from: begin).
	^ isNegated
		  ifTrue: [ set negated ]
		  ifFalse: [ set ]
]

{ #category : 'parsing - sets' }
LinearRegexParser >> parseSetCharacterOf: begin [

	self atEnd ifTrue: [ self signalOpenSetAt: begin ].
	(self peekFor: $\) ifTrue: [ ^ self parseCharacterEscapeFrom: position - 1 ].
	^ self next
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> parseSetEscapeFrom: begin [
	"The backslash was read. Answer the set of what follows: `d`, `pL`, `P{Greek}`, or one character."

	^ (self parseClassEscapeFrom: begin) ifNil: [
		  self folded: (LinearRegexCharacterSet with: (self parseCharacterEscapeFrom: begin)) ]
]

{ #category : 'parsing - sets' }
LinearRegexParser >> parseSetPartOf: begin [
	"Answer the set of one part: a range, a character, `[:alpha:]`, `\d`. The set of brackets begins at this place."

	| partBegin first last |
	partBegin := position.
	self parseNamedSet ifNotNil: [ :set | ^ set ].
	(self peekFor: $\) ifTrue: [
			(self parseClassEscapeFrom: partBegin) ifNotNil: [ :set | ^ set ].
			position := partBegin ].
	first := self parseSetCharacterOf: begin.
	last := (position < pattern size and: [ self peek = $- and: [ (pattern at: position + 1) ~= $] ] ])
		        ifFalse: [ first ]
		        ifTrue: [
				        self next.
				        self parseSetCharacterOf: begin ].
	last < first ifTrue: [ self signal: 'The end of this range comes before its beginning' at: partBegin ].
	^ LinearRegexCharacterSet from: first to: last
]

{ #category : 'reading' }
LinearRegexParser >> peek [

	^ pattern at: position
]

{ #category : 'reading' }
LinearRegexParser >> peekFor: aCharacter [

	(self atEnd or: [ self peek ~= aCharacter ]) ifTrue: [ ^ false ].
	position := position + 1.
	^ true
]

{ #category : 'parsing - escapes' }
LinearRegexParser >> refuseEscapeFrom: begin [
	"Give a clear answer for what other engines know."

	| character isReference |
	character := self peek.
	isReference := ('kg' includes: character) or: [
			               (character between: $1 and: $9) and: [
				               character > $7 or: [ position = pattern size or: [ ((pattern at: position + 1) between: $0 and: $7) not ] ] ] ].
	isReference ifTrue: [ self signalUnsupported: 'A reference to a group cannot be done in linear time' at: begin ].
	character = $Z ifTrue: [ self signalUnsupported: '\Z is not in the syntax of RE2. The end of the text is \z' at: begin ].
	('CGKRXhHNuU' includes: character) ifTrue: [
		self signalUnsupported: ('\\{1} is not in the syntax of RE2, or cannot be done here' format: { character asString }) at: begin ]
]

{ #category : 'parsing - groups' }
LinearRegexParser >> refuseGroupFrom: begin [
	"Give a clear answer for what other engines know."

	#( #( #( '=' '!' '<=' '<!' ) 'Looking around with (?=, (?!, (?<= or (?<! cannot be done in linear time by this engine' )
	   #( #( '>' ) 'Atomic groups are not in the syntax of RE2' ) #( #( 'P=' ) 'A reference to a group cannot be done in linear time' )
	   #( #( 'P>' '&' 'R)' '0' '1' '2' '3' '4' '5' '6' '7' '8' '9' ) 'A pattern that calls itself or a group cannot be done in linear time' )
	   #( #( '(' ) 'Conditions are not in the syntax of RE2' ) #( #( '#' ) 'Comments are not in the syntax of RE2' )
	   #( #( '|' ) 'Groups that share their numbers are not in the syntax of RE2' )
	   #( #( 'x' ) 'The flag x is not in the syntax of RE2' ) ) do: [ :rule |
		(rule first anySatisfy: [ :each | self comesNext: each ]) ifTrue: [ self signalUnsupported: rule last at: begin ] ]
]

{ #category : 'parsing - repetition' }
LinearRegexParser >> repeatLastOf: parts range: range from: begin [
	"The range was read, and it began at this place."

	| part isGreedy repetition |
	parts ifEmpty: [ self signal: 'There is nothing to repeat before this' at: begin ].
	isRepeated ifTrue: [ self signalRepeatedAt: begin ].
	isGreedy := (self peekFor: $?) not.
	(self hasFlag: $U) ifTrue: [ isGreedy := isGreedy not ].
	part := parts last.
	repetition := LinearRegexRepetition new
		              part: part;
		              minimum: range first;
		              maximum: range last;
		              isGreedy: isGreedy;
		              from: part start to: position - 1.
	repetition greatestCount > self class maximumCount ifTrue: [
			self
				signal: ('A part would be repeated more than {1} times, because of the repetitions in it' format: { self class maximumCount })
				at: begin ].
	parts at: parts size put: repetition.
	isRepeated := true
]

{ #category : 'parsing - sets' }
LinearRegexParser >> setFor: aCharacter [
	"The character was read."

	aCharacter = $. ifTrue: [ ^ self anyCharacter ].
	aCharacter = $[ ifTrue: [ ^ self parseSet ].
	^ self folded: (LinearRegexCharacterSet with: aCharacter)
]

{ #category : 'initialization' }
LinearRegexParser >> setPattern: aString options: someOptions [

	pattern := aString.
	options := someOptions
]

{ #category : 'errors' }
LinearRegexParser >> signal: aString at: anInteger [

	self signal: LinearRegexSyntaxError reason: aString at: anInteger
]

{ #category : 'errors' }
LinearRegexParser >> signal: aClass reason: aString at: anInteger [

	aClass new
		pattern: pattern position: anInteger reason: aString;
		signal
]

{ #category : 'parsing - groups' }
LinearRegexParser >> signalFlagsAt: anInteger [

	self signal: 'After (? can come the flags i, m, s and U, a colon, or the name of a group between < and >' at: anInteger
]

{ #category : 'errors' }
LinearRegexParser >> signalLimit: aString at: anInteger [

	self signal: LinearRegexLimitError reason: aString at: anInteger
]

{ #category : 'errors' }
LinearRegexParser >> signalOpenSetAt: anInteger [

	self signal: 'The set of characters is never closed' at: anInteger
]

{ #category : 'parsing - repetition' }
LinearRegexParser >> signalRepeatedAt: begin [
	"Other engines read `a++` as a repetition that never gives back what it took."

	(pattern at: begin) = $+ ifTrue: [
			self
				signalUnsupported:
				'A repetition cannot be repeated without a group, and possessive repetitions such as a++ are not in the syntax of RE2'
				at: begin ].
	self signal: 'A repetition cannot be repeated without a group' at: begin
]

{ #category : 'errors' }
LinearRegexParser >> signalUnsupported: aString at: anInteger [

	self signal: LinearRegexUnsupportedError reason: aString at: anInteger
]

{ #category : 'parsing - sets' }
LinearRegexParser >> unionOf: someSets from: begin [
	"A union can be small and still be much work: `[\pL\PL]` is one range, made of more than a thousand. So I count what I unite, too."

	someSets asIdentitySet do: [ :each | unitedRanges := unitedRanges + (each ranges size // 2) ].
	self checkRanges: unitedRanges at: begin.
	^ LinearRegexCharacterSet unionOf: someSets
]
