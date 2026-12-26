Extension { #name : 'LinearRegexMatch' }

{ #category : '*LinearRegex-Inspector' }
LinearRegexMatch >> inspectionGroups: aBuilder [
	"The match and its groups. The match is group 0."

	<inspectorPresentationOrder: 1 title: 'Groups'>
	^ aBuilder newTable
		  addColumn: ((SpStringTableColumn title: 'Group' evaluated: [ :index | index printString ])
				   width: 60;
				   yourself);
		  addColumn: (SpStringTableColumn title: 'Name' evaluated: [ :index | index = 0
						   ifTrue: [ '' ]
						   ifFalse: [ (groupNames at: index) ifNil: [ '' ] ] ]);
		  addColumn: (SpStringTableColumn title: 'Place' evaluated: [ :index | (self rangeOfGroup: index) ifNil: [ '' ] ifNotNil: [ :range | range first printString , ' to: ' , range last printString ] ]);
		  addColumn: (SpStringTableColumn title: 'Text' evaluated: [ :index | (self group: index) ifNil: [ '' ] ifNotNil: [ :found | found printString ] ]);
		  items: (0 to: self groupCount) asArray;
		  yourself
]
