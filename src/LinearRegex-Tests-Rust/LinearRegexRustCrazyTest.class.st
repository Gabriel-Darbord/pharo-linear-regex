"
I hold the cases of `testdata/crazy.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustCrazyTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testDate1 [

	self
		check: 'crazy/date1'
		patterns: #( '^(?:19|20)\d\d[- /.](?:0[1-9]|1[012])[- /.](?:0[1-9]|[12][0-9]|3[01])$' )
		on: '1900-01-01'
		options: #( #unicode false )
		matches: #( #( 0 #( 0 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testDate2 [

	self
		check: 'crazy/date2'
		patterns: #( '^(?:19|20)\d\d[- /.](?:0[1-9]|1[012])[- /.](?:0[1-9]|[12][0-9]|3[01])$' )
		on: '1900-00-01'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testDate3 [

	self
		check: 'crazy/date3'
		patterns: #( '^(?:19|20)\d\d[- /.](?:0[1-9]|1[012])[- /.](?:0[1-9]|[12][0-9]|3[01])$' )
		on: '1900-13-01'
		options: #( #unicode false )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmail [

	self
		check: 'crazy/email'
		patterns: #( '(?i-u)\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,4}\b' )
		on: 'mine is jam.slam@gmail.com '
		options: #( )
		matches: #( #( 0 #( 8 26 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmailBig [

	self
		check: 'crazy/email-big'
		patterns: #( '[a-z0-9!#$%&''*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&''*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?' )
		on: 'mine is jam.slam@gmail.com '
		options: #( )
		matches: #( #( 0 #( 8 26 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmailNot [

	self
		check: 'crazy/email-not'
		patterns: #( '(?i-u)\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,4}\b' )
		on: 'mine is jam.slam@gmail '
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty1 [

	self
		check: 'crazy/empty1'
		patterns: #( '' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty10 [

	self
		check: 'crazy/empty10'
		patterns: #( '(?:)+|b' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty11 [

	self
		check: 'crazy/empty11'
		patterns: #( 'b|(?:)+' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty2 [

	self
		check: 'crazy/empty2'
		patterns: #( '' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty3 [

	self
		check: 'crazy/empty3'
		patterns: #( '(?:)' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty4 [

	self
		check: 'crazy/empty4'
		patterns: #( '(?:)*' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty5 [

	self
		check: 'crazy/empty5'
		patterns: #( '(?:)+' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty6 [

	self
		check: 'crazy/empty6'
		patterns: #( '(?:)?' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty7 [

	self
		check: 'crazy/empty7'
		patterns: #( '(?:)(?:)' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty8 [

	self
		check: 'crazy/empty8'
		patterns: #( '(?:)+|z' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testEmpty9 [

	self
		check: 'crazy/empty9'
		patterns: #( 'z|(?:)+' )
		on: 'abc'
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testFloat1 [

	self
		check: 'crazy/float1'
		patterns: #( '[-+]?[0-9]*\.?[0-9]+' )
		on: '0.1'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testFloat2 [

	self
		check: 'crazy/float2'
		patterns: #( '[-+]?[0-9]*\.?[0-9]+' )
		on: '0.1.2'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testFloat3 [

	self
		check: 'crazy/float3'
		patterns: #( '[-+]?[0-9]*\.?[0-9]+' )
		on: 'a1.2'
		options: #( )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testFloat4 [

	self
		check: 'crazy/float4'
		patterns: #( '[-+]?[0-9]*\.?[0-9]+' )
		on: '1.a'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testFloat5 [

	self
		check: 'crazy/float5'
		patterns: #( '^[-+]?[0-9]*\.?[0-9]+$' )
		on: '1.a'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testGreedyManyMany [

	self
		check: 'crazy/greedy-many-many'
		patterns: #( '(?:(?:.*)*)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testGreedyManyOptional [

	self
		check: 'crazy/greedy-many-optional'
		patterns: #( '(?:(?:.?)*)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testGreedyOneManyMany [

	self
		check: 'crazy/greedy-one-many-many'
		patterns: #( '(?:(?:.*)+)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testGreedyOneManyOptional [

	self
		check: 'crazy/greedy-one-many-optional'
		patterns: #( '(?:(?:.?)+)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testGreedyRangeMany [

	self
		check: 'crazy/greedy-range-many'
		patterns: #( '(?:(?:.*){1,2})=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testGreedyRangeMinMany [

	self
		check: 'crazy/greedy-range-min-many'
		patterns: #( '(?:(?:.*){1,})=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testLazyManyMany [

	self
		check: 'crazy/lazy-many-many'
		patterns: #( '(?:(?:.*)*?)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testLazyManyOptional [

	self
		check: 'crazy/lazy-many-optional'
		patterns: #( '(?:(?:.?)*?)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testLazyOneManyMany [

	self
		check: 'crazy/lazy-one-many-many'
		patterns: #( '(?:(?:.*)+?)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testLazyOneManyOptional [

	self
		check: 'crazy/lazy-one-many-optional'
		patterns: #( '(?:(?:.?)+?)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testLazyRangeMany [

	self
		check: 'crazy/lazy-range-many'
		patterns: #( '(?:(?:.*){1,2}?)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testLazyRangeMinMany [

	self
		check: 'crazy/lazy-range-min-many'
		patterns: #( '(?:(?:.*){1,}?)=' )
		on: 'a=b'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNegClassAscii [

	self
		check: 'crazy/neg-class-ascii'
		patterns: #( '[^[:alpha:]Z]' )
		on: 'A1'
		options: #( )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNegClassComma [

	self
		check: 'crazy/neg-class-comma'
		patterns: #( '[^,]' )
		on: ',,x'
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNegClassCommaSpace [

	self
		check: 'crazy/neg-class-comma-space'
		patterns: #( '[^[:space:],]' )
		on: ' ,a'
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNegClassLetter [

	self
		check: 'crazy/neg-class-letter'
		patterns: #( '[^ac]' )
		on: 'acx'
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNegClassLetterComma [

	self
		check: 'crazy/neg-class-letter-comma'
		patterns: #( '[^a,]' )
		on: 'a,x'
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNegClassLetterSpace [

	self
		check: 'crazy/neg-class-letter-space'
		patterns: #( '[^a[:space:]]' )
		on: 'a x'
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNegClassSpace [

	self
		check: 'crazy/neg-class-space'
		patterns: #( '[^[:space:]]' )
		on: ' a'
		options: #( )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNegClassSpaceComma [

	self
		check: 'crazy/neg-class-space-comma'
		patterns: #( '[^,[:space:]]' )
		on: ', a'
		options: #( )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNothingEmpty [

	self
		check: 'crazy/nothing-empty'
		patterns: #( )
		on: ''
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testNothingSomething [

	self
		check: 'crazy/nothing-something'
		patterns: #( )
		on: 'wat'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testRanges [

	self
		check: 'crazy/ranges'
		patterns: #( '(?-u)\b(?:[0-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])\b' )
		on: 'num: 255'
		options: #( )
		matches: #( #( 0 #( 5 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testRangesNot [

	self
		check: 'crazy/ranges-not'
		patterns: #( '(?-u)\b(?:[0-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])\b' )
		on: 'num: 256'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testStartEndEmpty [

	self
		check: 'crazy/start-end-empty'
		patterns: #( '^$' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testStartEndEmptyMany1 [

	self
		check: 'crazy/start-end-empty-many-1'
		patterns: #( '^$^$^$' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testStartEndEmptyMany2 [

	self
		check: 'crazy/start-end-empty-many-2'
		patterns: #( '^^^$$$' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testStartEndEmptyRep [

	self
		check: 'crazy/start-end-empty-rep'
		patterns: #( '(?:^$)*' )
		on: #[97 10 98 10 99]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testStartEndEmptyRepRev [

	self
		check: 'crazy/start-end-empty-rep-rev'
		patterns: #( '(?:$^)*' )
		on: #[97 10 98 10 99]
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) #( 0 #( 1 1 ) ) #( 0 #( 2 2 ) ) #( 0 #( 3 3 ) ) #( 0 #( 4 4 ) ) #( 0 #( 5 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustCrazyTest >> testStartEndEmptyRev [

	self
		check: 'crazy/start-end-empty-rev'
		patterns: #( '$^' )
		on: ''
		options: #( )
		matches: #( #( 0 #( 0 0 ) ) )
]
