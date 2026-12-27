Class {
	#name : 'LinearRegexPartitionTest',
	#superclass : 'TestCase',
	#category : 'LinearRegex-Tests-Tests',
	#package : 'LinearRegex-Tests',
	#tag : 'Tests'
}

{ #category : 'asserting' }
LinearRegexPartitionTest >> assertPartitionOf: someSets [
	"Compare with the definition: two characters are in one class if the same sets have them. It is enough to look at the characters at each end of a range, and at their neighbours."

	| partition codes numbers |
	partition := LinearRegexPartition of: someSets.
	codes := Set withAll: {
			         0.
			         LinearRegexCharacterSet maximumCodePoint }.
	someSets do: [ :set |
			set ranges do: [ :code |
					codes addAll: {
							(code - 1).
							code.
							(code + 1) } ] ].
	codes := (codes select: [ :code | code between: 0 and: LinearRegexCharacterSet maximumCodePoint ]) sorted.
	numbers := Dictionary new.
	codes do: [ :code |
			| owners |
			owners := someSets collect: [ :set | set includes: code ].
			self assert: (partition classOf: code) equals: (numbers at: owners ifAbsentPut: [ numbers size + 1 ]) ].
	self assert: partition size equals: numbers size.
	someSets do: [ :set |
			self
				assert: (self classesIn: set of: partition)
				equals: (codes select: [ :code | set includes: code ] thenCollect: [ :code | partition classOf: code ]) asSet ]
]

{ #category : 'support' }
LinearRegexPartitionTest >> classesIn: aSet of: aPartition [

	| found |
	found := OrderedCollection new.
	aPartition classesIn: aSet do: [ :first :last | found addAll: (first to: last) ].
	self assert: found asSet size equals: found size.
	^ found asSet
]

{ #category : 'tests' }
LinearRegexPartitionTest >> testEdges [

	| all none |
	all := LinearRegexCharacterSet all.
	none := LinearRegexCharacterSet empty.
	self assertPartitionOf: #(  ).
	self assertPartitionOf: { all }.
	self assertPartitionOf: { none }.
	self assertPartitionOf: {
			all.
			none.
			(LinearRegexCharacterSet with: 0).
			(LinearRegexCharacterSet with: 16r10FFFF) }.
	self assertPartitionOf: {
			(LinearRegexCharacterSet from: 0 to: 9).
			(LinearRegexCharacterSet from: 0 to: 9) negated }
]

{ #category : 'tests' }
LinearRegexPartitionTest >> testRandomSets [

	| random |
	random := Random seed: 11.
	200 timesRepeat: [
			self assertPartitionOf: ((1 to: (random nextInteger: 9)) collect: [ :each |
						 | set |
						 set := LinearRegexCharacterSet ranges: ((1 to: (random nextInteger: 4)) flatCollect: [ :range |
									         | first |
									         first := (random nextInteger: 40) - 1.
									         {
										         first.
										         (first + (random nextInteger: 9) - 1) } ]).
						 (random nextInteger: 3) = 1
							 ifTrue: [ set negated ]
							 ifFalse: [ set ] ]) ]
]
