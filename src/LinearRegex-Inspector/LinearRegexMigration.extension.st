Extension { #name : 'LinearRegexMigration' }

{ #category : '*LinearRegex-Inspector' }
LinearRegexMigration >> inspectionReport: aBuilder [

	<inspectorPresentationOrder: 1 title: 'Report'>
	^ aBuilder newText
		  text: self report;
		  beNotEditable;
		  yourself
]
